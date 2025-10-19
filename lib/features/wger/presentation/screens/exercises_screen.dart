import 'package:fisioapp/features/wger/domain/repositories/wger_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/exercise_model.dart';
import '../../data/models/muscle_model.dart';
import '../providers/wger_provider.dart';
import 'exercise_detail_screen.dart';

class ExercisesScreen extends ConsumerStatefulWidget {
  const ExercisesScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ExercisesScreen> createState() => _ExercisesScreenState();
}

class _ExercisesScreenState extends ConsumerState<ExercisesScreen> {
  String _searchQuery = '';
  int? _selectedCategoryId;
  int? _selectedEquipmentId;
  Set<int> _selectedPrimaryMuscles = {};
  Set<int> _selectedSecondaryMuscles = {};
  bool _showOnlyMultimedia = false;
  List<Exercise> _allExercises = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final wgerRepository = ref.read(wgerRepositoryProvider);
    try {
      final exercises = await wgerRepository.getExercises();
      setState(() {
        _allExercises = exercises;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading initial data: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Map<int, String> _getAvailableCategories() {
    final filteredExercises = _getFilteredExercises();
    final categories = <int, String>{};
    for (final exercise in filteredExercises) {
      if (exercise.category != null) {
        categories[exercise.category!] = exercise.categoryName;
      }
    }
    return categories;
  }

  Map<int, String> _getAvailableEquipment() {
    final filteredExercises = _getFilteredExercises();
    final equipment = <int, String>{};
    for (final exercise in filteredExercises) {
      for (final equipmentId in exercise.equipment) {
        if (equipmentId != null) {
          equipment[equipmentId] = exercise.equipmentNames[exercise.equipment.indexOf(equipmentId)];
        }
      }
    }
    return equipment;
  }

  Set<int> _getAvailablePrimaryMuscleIds() {
    final filteredExercises = _getFilteredExercises();
    final muscleIds = <int>{};
    for (final exercise in filteredExercises) {
      muscleIds.addAll(exercise.muscles.where((id) => id != null).cast<int>());
    }
    return muscleIds;
  }

  Set<int> _getAvailableSecondaryMuscleIds() {
    final filteredExercises = _getFilteredExercises();
    final muscleIds = <int>{};
    for (final exercise in filteredExercises) {
      muscleIds.addAll(exercise.musclesSecondary.where((id) => id != null).cast<int>());
    }
    return muscleIds;
  }

  List<Exercise> _getFilteredExercises() {
    var exercises = _allExercises;

    // Filtrar por búsqueda
    if (_searchQuery.isNotEmpty) {
      exercises = exercises.where((e) => 
        e.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    // Filtrar por categoría
    if (_selectedCategoryId != null) {
      exercises = exercises.where((e) => e.category == _selectedCategoryId).toList();
    }

    // Filtrar por equipamiento
    if (_selectedEquipmentId != null) {
      exercises = exercises.where((e) => e.equipment.contains(_selectedEquipmentId)).toList();
    }

    // Filtrar por músculos primarios
    if (_selectedPrimaryMuscles.isNotEmpty) {
      exercises = exercises.where((e) => 
        e.muscles.any((muscleId) => 
          muscleId != null && _selectedPrimaryMuscles.contains(muscleId))).toList();
    }

    // Filtrar por músculos secundarios
    if (_selectedSecondaryMuscles.isNotEmpty) {
      exercises = exercises.where((e) => 
        e.musclesSecondary.any((muscleId) => 
          muscleId != null && _selectedSecondaryMuscles.contains(muscleId))).toList();
    }

    // Filtrar por multimedia
    if (_showOnlyMultimedia) {
      exercises = exercises.where((e) => 
        e.images.isNotEmpty || e.videos.isNotEmpty).toList();
    }

    return exercises;
  }

  @override
  Widget build(BuildContext context) {
    final wgerRepository = ref.watch(wgerRepositoryProvider);
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final availableCategories = _getAvailableCategories();
    final availableEquipment = _getAvailableEquipment();
    final availablePrimaryMuscleIds = _getAvailablePrimaryMuscleIds();
    final availableSecondaryMuscleIds = _getAvailableSecondaryMuscleIds();
    final filteredExercises = _getFilteredExercises();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicios'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Buscar por nombre',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                    });
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButton<int?>(
                        value: _selectedCategoryId,
                        hint: const Text('Categoría'),
                        isExpanded: true,
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Todas'),
                          ),
                          ...availableCategories.entries.map((entry) => DropdownMenuItem<int?>(
                                value: entry.key,
                                child: Text(entry.value),
                              )),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedCategoryId = value;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButton<int?>(
                        value: _selectedEquipmentId,
                        hint: const Text('Equipamiento'),
                        isExpanded: true,
                        items: [
                          const DropdownMenuItem<int?>(
                            value: null,
                            child: Text('Todo'),
                          ),
                          ...availableEquipment.entries.map((entry) => DropdownMenuItem<int?>(
                                value: entry.key,
                                child: Text(entry.value),
                              )),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedEquipmentId = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                FutureBuilder<List<Muscle>>(
                  future: wgerRepository.getMuscles(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const SizedBox.shrink();
                    }
                    final muscles = snapshot.data!;
                    return Column(
                      children: [
                        // Filtro de músculos primarios
                        ExpansionTile(
                          title: const Text('Músculos Primarios'),
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: muscles
                                  .where((muscle) => availablePrimaryMuscleIds.contains(muscle.id))
                                  .map((muscle) => FilterChip(
                                        label: Text(muscle.name),
                                        selected: _selectedPrimaryMuscles.contains(muscle.id),
                                        onSelected: (selected) {
                                          setState(() {
                                            if (selected) {
                                              _selectedPrimaryMuscles.add(muscle.id);
                                            } else {
                                              _selectedPrimaryMuscles.remove(muscle.id);
                                            }
                                          });
                                        },
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                        // Filtro de músculos secundarios
                        ExpansionTile(
                          title: const Text('Músculos Secundarios'),
                          children: [
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: muscles
                                  .where((muscle) => availableSecondaryMuscleIds.contains(muscle.id))
                                  .map((muscle) => FilterChip(
                                        label: Text(muscle.name),
                                        selected: _selectedSecondaryMuscles.contains(muscle.id),
                                        onSelected: (selected) {
                                          setState(() {
                                            if (selected) {
                                              _selectedSecondaryMuscles.add(muscle.id);
                                            } else {
                                              _selectedSecondaryMuscles.remove(muscle.id);
                                            }
                                          });
                                        },
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 8),
                // Filtro de multimedia
                SwitchListTile(
                  title: const Text('Solo ejercicios con multimedia'),
                  value: _showOnlyMultimedia,
                  onChanged: (value) {
                    setState(() {
                      _showOnlyMultimedia = value;
                    });
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: filteredExercises.isEmpty
                ? const Center(child: Text('No se encontraron ejercicios.'))
                : ListView.builder(
                    itemCount: filteredExercises.length,
                    itemBuilder: (context, index) {
                      final exercise = filteredExercises[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: ListTile(
                          title: Text(exercise.name),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (exercise.categoryName.isNotEmpty)
                                Text('Categoría: ${exercise.categoryName}'),
                              if (exercise.equipmentNames.isNotEmpty)
                                Text('Equipamiento: ${exercise.equipmentNames.join(", ")}'),
                              if (exercise.muscleNames.isNotEmpty)
                                Text('Músculos: ${exercise.muscleNames.join(", ")}'),
                              if (exercise.muscleSecondaryNames.isNotEmpty)
                                Text('Músculos Secundarios: ${exercise.muscleSecondaryNames.join(", ")}'),
                              if (exercise.images.isNotEmpty || exercise.videos.isNotEmpty)
                                Text('Multimedia: ${exercise.images.length} imágenes, ${exercise.videos.length} videos'),
                            ],
                          ),
                          onTap: () async {
                            final fullExercise = await wgerRepository.getExercise(exercise.id);
                            if (!mounted) return;
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ExerciseDetailScreen(exercise: fullExercise),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
} 