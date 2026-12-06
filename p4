import random


class TimetableGA:

    def __init__(self):

        # Days and periods
        self.days = [
            "Monday",
            "Tuesday",
            "Wednesday",
            "Thursday",
            "Friday"
        ]

        self.periods = [
            "Period 1",
            "Period 2",
            "Period 3",
            "Period 4"
        ]

        # Subject, teacher and class
        self.subjects = [
            ("Python", "Teacher A", "Class A"),
            ("DBMS", "Teacher B", "Class A"),
            ("Java", "Teacher C", "Class A"),
            ("Operating System", "Teacher D", "Class A"),
            ("Mathematics", "Teacher E", "Class A"),
            ("Computer Networks", "Teacher F", "Class A"),
            ("Python", "Teacher A", "Class B"),
            ("DBMS", "Teacher B", "Class B")
        ]

        # Rooms
        self.rooms = [
            "Room 101",
            "Room 102",
            "Room 103"
        ]

        self.population_size = 50
        self.mutation_rate = 0.1
        self.generations = 100

    # Create one random chromosome
    def create_chromosome(self):

        chromosome = []

        for subject in self.subjects:

            day = random.randint(0, len(self.days) - 1)

            period = random.randint(0, len(self.periods) - 1)

            room = random.randint(0, len(self.rooms) - 1)

            chromosome.append((day, period, room))

        return chromosome

    # Create initial population
    def create_population(self):

        population = []

        for _ in range(self.population_size):
            population.append(self.create_chromosome())

        return population

    # Calculate conflicts
    def calculate_conflicts(self, chromosome):

        conflicts = 0

        for i in range(len(chromosome)):

            for j in range(i + 1, len(chromosome)):

                day1, period1, room1 = chromosome[i]
                day2, period2, room2 = chromosome[j]

                # Same time slot
                if day1 == day2 and period1 == period2:

                    # Same class conflict
                    if self.subjects[i][2] == self.subjects[j][2]:
                        conflicts += 1

                    # Same teacher conflict
                    if self.subjects[i][1] == self.subjects[j][1]:
                        conflicts += 1

                    # Same room conflict
                    if room1 == room2:
                        conflicts += 1

        return conflicts

    # Fitness function
    def calculate_fitness(self, chromosome):

        conflicts = self.calculate_conflicts(chromosome)

        return 1 / (1 + conflicts)

    # Selection
    def selection(self, population):

        population = sorted(
            population,
            key=self.calculate_fitness,
            reverse=True
        )

        # Keep the best individuals
        return population[:10]

    # Crossover
    def crossover(self, parent1, parent2):

        point = random.randint(1, len(parent1) - 1)

        child1 = parent1[:point] + parent2[point:]

        child2 = parent2[:point] + parent1[point:]

        return child1, child2

    # Mutation
    def mutation(self, chromosome):

        for i in range(len(chromosome)):

            if random.random() < self.mutation_rate:

                day = random.randint(0, len(self.days) - 1)

                period = random.randint(0, len(self.periods) - 1)

                room = random.randint(0, len(self.rooms) - 1)

                chromosome[i] = (day, period, room)

        return chromosome

    # Genetic Algorithm
    def genetic_algorithm(self):

        population = self.create_population()

        for generation in range(self.generations):

            # Sort population
            population = sorted(
                population,
                key=self.calculate_fitness,
                reverse=True
            )

            # Best chromosome
            best = population[0]

            best_fitness = self.calculate_fitness(best)

            print(
                "Generation:",
                generation + 1,
                "Fitness:",
                round(best_fitness, 3),
                "Conflicts:",
                self.calculate_conflicts(best)
            )

            # Stop if perfect solution found
            if self.calculate_conflicts(best) == 0:

                print("\nPerfect timetable found!")

                return best

            # Select parents
            parents = self.selection(population)

            new_population = parents.copy()

            # Create new children
            while len(new_population) < self.population_size:

                parent1 = random.choice(parents)
                parent2 = random.choice(parents)

                child1, child2 = self.crossover(parent1, parent2)

                child1 = self.mutation(child1)
                child2 = self.mutation(child2)

                new_population.append(child1)

                if len(new_population) < self.population_size:
                    new_population.append(child2)

            population = new_population

        # Return best solution after all generations
        population = sorted(
            population,
            key=self.calculate_fitness,
            reverse=True
        )

        return population[0]

    # Display Timetable
    def display_timetable(self, chromosome):

        print("\n")
        print("=" * 70)
        print("FINAL TIMETABLE")
        print("=" * 70)

        for day_index, day in enumerate(self.days):

            print("\n" + day)
            print("-" * 70)

            for period_index, period in enumerate(self.periods):

                print(period, end=" : ")

                found = False

                for i, schedule in enumerate(chromosome):

                    day_value, period_value, room = schedule

                    if (day_value == day_index and
                            period_value == period_index):

                        subject = self.subjects[i]

                        print(
                            subject[0],
                            "(",
                            subject[1],
                            ",",
                            subject[2],
                            ",",
                            self.rooms[room],
                            ")",
                            end=" | "
                        )

                        found = True

                if not found:
                    print("Free", end="")

                print()


# Create Object
ga = TimetableGA()


# Run Genetic Algorithm
best_timetable = ga.genetic_algorithm()


# Display Final Timetable
ga.display_timetable(best_timetable)
