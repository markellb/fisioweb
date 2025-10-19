import 'package:flutter/material.dart';
import '../../data/models/workout_model.dart';

class WorkoutDetailsScreen extends StatelessWidget {
  final Workout workout;

  const WorkoutDetailsScreen({
    super.key,
    required this.workout,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(workout.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // TODO: Implement workout editing
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeader(context),
          const SizedBox(height: 24),
          _buildInfoSection(context),
          const SizedBox(height: 24),
          _buildExercisesList(context),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () {
              // TODO: Implement start workout
            },
            child: const Text('Comenzar Entrenamiento'),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          workout.name,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          workout.description,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }

  Widget _buildInfoSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Información',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildInfoRow(
              context,
              Icons.timer,
              'Duración',
              '${workout.estimatedDuration} minutos',
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              context,
              Icons.fitness_center,
              'Grupo Muscular',
              workout.targetMuscleGroup,
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              context,
              Icons.signal_cellular_alt,
              'Dificultad',
              workout.difficulty,
            ),
            const SizedBox(height: 12),
            _buildInfoRow(
              context,
              Icons.format_list_numbered,
              'Ejercicios',
              '${workout.exercises.length} ejercicios',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildExercisesList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ejercicios',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: workout.exercises.length,
          itemBuilder: (context, index) {
            final exercise = workout.exercises[index];
            return _ExerciseCard(exercise: exercise);
          },
        ),
      ],
    );
  }
}

class _ExerciseCard extends StatefulWidget {
  final WorkoutExercise exercise;

  const _ExerciseCard({
    required this.exercise,
  });

  @override
  State<_ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends State<_ExerciseCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        onExpansionChanged: (expanded) {
          setState(() {
            isExpanded = expanded;
          });
        },
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: isExpanded
              ? Text(
                  widget.exercise.exercise.name,
                  style: Theme.of(context).textTheme.titleMedium,
                )
              : Row(
                  children: [
                    if (widget.exercise.exercise.images.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.network(
                            widget.exercise.exercise.images.first,
                            width: 60,
                            height: 60,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 60,
                                height: 60,
                                color: Theme.of(context).colorScheme.surfaceVariant,
                                child: const Icon(Icons.error_outline),
                              );
                            },
                          ),
                        ),
                      ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.exercise.exercise.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.exercise.exercise.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.exercise.exercise.images.isNotEmpty) ...[
                  SizedBox(
                    height: 200,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.exercise.exercise.images.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              widget.exercise.exercise.images[index],
                              width: 200,
                              height: 200,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 200,
                                  height: 200,
                                  color: Theme.of(context).colorScheme.surfaceVariant,
                                  child: const Icon(Icons.error_outline),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                Text(
                  widget.exercise.exercise.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                _buildMusclesSection(
                  context,
                  'Músculos Primarios',
                  widget.exercise.exercise.muscles,
                  widget.exercise.exercise.muscleNames,
                ),
                const SizedBox(height: 12),
                _buildMusclesSection(
                  context,
                  'Músculos Secundarios',
                  widget.exercise.exercise.musclesSecondary,
                  widget.exercise.exercise.muscleSecondaryNames,
                ),
                const SizedBox(height: 16),
                Text(
                  'Series',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                ...widget.exercise.sets.map((set) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        if (set.isWarmup)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Calentamiento',
                              style: TextStyle(
                                color: Colors.orange,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        const SizedBox(width: 8),
                        Text(
                          '${set.reps} repeticiones',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (set.weight != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            '• ${set.weight} kg',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      Icons.timer,
                      size: 16,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Descanso: ${widget.exercise.restBetweenSets} segundos',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMusclesSection(
    BuildContext context,
    String title,
    List<int?> muscleIds,
    List<String> muscleNames,
  ) {
    if (muscleIds.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: muscleIds.asMap().entries.map((entry) {
            final index = entry.key;
            final muscleId = entry.value;
            if (muscleId == null) return const SizedBox.shrink();
            final muscleName = index < muscleNames.length
                ? muscleNames[index]
                : 'Músculo $muscleId';
            return Chip(
              label: Text(muscleName),
              backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
            );
          }).toList(),
        ),
      ],
    );
  }
}
