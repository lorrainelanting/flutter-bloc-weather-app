import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:generic_app/l10n/app_localizations.dart';
import 'package:generic_app/injection/injection.dart';
import 'package:location/location.dart';
import 'package:temperature/temperature.dart';
import 'package:weather/weather.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../dashboard/bloc/dashboard_event.dart';
import '../../saved_cities/bloc/saved_cities_bloc.dart';
import '../bloc/default_location_bloc.dart';
import '../bloc/temperature_unit_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = getIt<FirebaseAuth>().currentUser;
    final displayName = user?.displayName?.trim();
    final email = user?.email?.trim();
    final accountName = displayName != null && displayName.isNotEmpty
        ? displayName
        : email;

    return BlocListener<DefaultLocationBloc, DefaultLocationState>(
      listenWhen: (previous, current) =>
          previous.isSaving &&
          !current.isSaving &&
          current.errorMessage == null,
      listener: (context, state) {
        context.read<DashboardBloc>().add(
          const DashboardDefaultLocationChanged(),
        );
      },
      child: BlocBuilder<TemperatureUnitBloc, TemperatureUnitState>(
        builder: (context, temperatureState) {
          return BlocBuilder<DefaultLocationBloc, DefaultLocationState>(
            builder: (context, locationState) {
              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(
                        child: Icon(Icons.person_outline),
                      ),
                      title: Text(
                        accountName?.isNotEmpty == true
                            ? accountName!
                            : l10n.settingsAccountUnavailable,
                      ),
                      subtitle:
                          displayName != null &&
                              displayName.isNotEmpty &&
                              email?.isNotEmpty == true
                          ? Text(email!)
                          : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    l10n.settingsTemperatureUnit,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<TemperatureUnit>(
                    segments: const [
                      ButtonSegment(
                        value: TemperatureUnit.celsius,
                        label: Text('°C'),
                      ),
                      ButtonSegment(
                        value: TemperatureUnit.fahrenheit,
                        label: Text('°F'),
                      ),
                    ],
                    selected: {temperatureState.unit},
                    onSelectionChanged: temperatureState.isLoading
                        ? null
                        : (selection) {
                            context.read<TemperatureUnitBloc>().add(
                              TemperatureUnitSetRequested(selection.first),
                            );
                          },
                  ),
                  if (temperatureState.errorMessage != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      l10n.settingsPreferenceError(
                        temperatureState.errorMessage!,
                      ),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.location_on_outlined),
                    title: Text(l10n.settingsDefaultLocation),
                    subtitle: Text(
                      locationState.location?.displayName ??
                          l10n.settingsDeviceLocationDescription,
                    ),
                    onTap: locationState.isLoading || locationState.isSaving
                        ? null
                        : () => unawaited(_editDefaultLocation(context)),
                    trailing: IconButton(
                      tooltip: l10n.settingsEditLocation,
                      onPressed:
                          locationState.isLoading || locationState.isSaving
                          ? null
                          : () => unawaited(_editDefaultLocation(context)),
                      icon: const Icon(Icons.edit_location_alt_outlined),
                    ),
                  ),
                  if (locationState.location != null)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        onPressed:
                            locationState.isLoading || locationState.isSaving
                            ? null
                            : () => _setDefaultLocation(context, null),
                        icon: const Icon(Icons.my_location),
                        label: Text(l10n.settingsUseDeviceLocation),
                      ),
                    ),
                  if (locationState.errorMessage != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      l10n.settingsPreferenceError(locationState.errorMessage!),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () async {
                      await getIt<SignOutUseCase>()();
                      if (context.mounted) {
                        context
                            .read<NavigationService>()
                            .pushNamedAndRemoveUntil(
                              AppRoutes.login,
                              (route) => false,
                            );
                      }
                    },
                    icon: const Icon(Icons.logout),
                    label: Text(l10n.signOut),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _editDefaultLocation(BuildContext context) async {
    final location = await showModalBottomSheet<WeatherLocation>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => BlocProvider(
        create: (_) => getIt<SavedCitiesBloc>(),
        child: const _LocationPickerSheet(),
      ),
    );
    if (!context.mounted || location == null) return;
    _setDefaultLocation(context, location);
  }

  void _setDefaultLocation(BuildContext context, WeatherLocation? location) {
    context.read<DefaultLocationBloc>().add(
      DefaultLocationSetRequested(
        location == null
            ? null
            : DefaultLocation(
                name: location.name,
                country: location.country,
                state: location.state,
                latitude: location.latitude,
                longitude: location.longitude,
              ),
      ),
    );
  }
}

class _LocationPickerSheet extends StatefulWidget {
  const _LocationPickerSheet();

  @override
  State<_LocationPickerSheet> createState() => _LocationPickerSheetState();
}

class _LocationPickerSheetState extends State<_LocationPickerSheet> {
  final _searchController = TextEditingController();
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _search(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: 350),
      () => context.read<SavedCitiesBloc>().add(SavedCitySearchChanged(query)),
    );
  }

  void _submitSearch(String query) {
    _searchDebounce?.cancel();
    context.read<SavedCitiesBloc>().add(SavedCitySearchChanged(query));
  }

  void _clearSearch() {
    _searchDebounce?.cancel();
    _searchController.clear();
    context.read<SavedCitiesBloc>().add(const SavedCitySearchChanged(''));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.8,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.settingsChooseLocation,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  textInputAction: TextInputAction.search,
                  onChanged: _search,
                  onSubmitted: _submitSearch,
                  decoration: InputDecoration(
                    hintText: l10n.savedCitiesSearchHint,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _searchController,
                      builder: (context, value, _) => value.text.isEmpty
                          ? const SizedBox.shrink()
                          : IconButton(
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).deleteButtonTooltip,
                              onPressed: _clearSearch,
                              icon: const Icon(Icons.close),
                            ),
                    ),
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: BlocBuilder<SavedCitiesBloc, SavedCitiesState>(
                    builder: (context, state) {
                      if (state.errorMessage != null) {
                        return Center(child: Text(state.errorMessage!));
                      }
                      if (state.isSearching) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (state.suggestions.isNotEmpty) {
                        return ListView.separated(
                          itemCount: state.suggestions.length,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (context, index) {
                            final location = state.suggestions[index];
                            return ListTile(
                              leading: const Icon(Icons.location_on_outlined),
                              title: Text(location.name),
                              subtitle: Text(
                                [
                                  if (location.state?.isNotEmpty ?? false)
                                    location.state!,
                                  location.country,
                                ].where((part) => part.isNotEmpty).join(', '),
                              ),
                              onTap: () => Navigator.of(context).pop(location),
                            );
                          },
                        );
                      }
                      if (state.searchQuery.length >= 2) {
                        return Center(child: Text(l10n.savedCitiesNoResults));
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
