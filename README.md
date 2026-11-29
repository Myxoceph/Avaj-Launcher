# Avaj-Launcher

A small **aircraft weather simulation in Java**, the 42 introduction to Java and object-oriented design. Aircraft read their weather from a tower every cycle, move accordingly, and land when they reach the ground.

## What it does

The program reads a scenario file, creates the aircraft it describes, registers them with a weather tower and runs the given number of weather changes. Every event is written to `simulation.txt`:

```
###[Tower says]: Balloon#B1(1) registered to weather tower.
###[Tower says]: JetPlane#J1(2) registered to weather tower.
###[Tower says]: Helicopter#H1(3) registered to weather tower.
Balloon#B1(1): It's Ghiaccio! White Album is freezing the entire vessel!
JetPlane#J1(2): Curse you Enya and your Justice! This fog is everywhere, we are drifting blindly!
Balloon#B1(1): OH MY GOD!! Joseph Joestar is piloting the landing?! Brace yourselves and prepare for impact!!!
###[Tower says]: Balloon#B1(1) unregistered from weather tower.
Helicopter#H1(3): Out of my way, Weather Report! This heavy downpour is destroying our altitude!
```

The aircraft messages are JoJo's Bizarre Adventure themed, one line per weather type, and the output is colour-coded with ANSI codes.

### Scenario file

```
25
Balloon B1 2 3 20
JetPlane J1 23 44 32
Helicopter H1 654 33 20
```

- The first line is the number of simulation cycles (a positive integer, at most 1000).
- Each following line is `TYPE NAME LONGITUDE LATITUDE HEIGHT`.
- Height is clamped to 0–100. An aircraft that reaches height 0 lands and is unregistered from the tower.

### Weather rules

Weather is one of `SUN`, `RAIN`, `FOG` or `SNOW`, derived deterministically from the aircraft's current coordinates.

| | SUN | RAIN | FOG | SNOW |
|---|---|---|---|---|
| **JetPlane** | latitude +10, height +2 | latitude +5 | latitude +1 | height −7 |
| **Helicopter** | longitude +10, height +2 | longitude +5 | longitude +1 | height −12 |
| **Balloon** | longitude +2, height +4 | height −5 | height −3 | height −15 |

## Design

The project follows the UML diagram from the subject and uses three design patterns:

- **Observer**: `Tower` keeps a list of `Flyable` observers and notifies them when the weather changes; `WeatherTower` is the concrete subject.
- **Singleton**: `WeatherProvider` and `AircraftFactory` have a single instance.
- **Factory**: `AircraftFactory.newAircraft(...)` builds the right `Flyable` from the type string and assigns unique IDs.

Invalid input raises custom exceptions (`InvalidFileException`, `InvalidScenarioException`) with a clear message: missing file, empty lines, bad cycle count, unknown aircraft type, wrong number of fields and so on.

## Build and run

Requirements: a JDK (8 or newer) and `make`.

```bash
make                  # compiles everything into bin/
make run              # asks for the scenario file, then runs it
# or directly:
java -cp bin main.Main scenario.txt
cat simulation.txt
```

## Project structure

```
src/
├── main/Main.java              entry point, output to simulation.txt
├── simulation/                 Flyable, Tower
├── weather/                    WeatherTower, WeatherProvider
├── aircraft/                   Aircraft, Balloon, Helicopter, JetPlane, Coordinates, AircraftFactory
├── exception/                  custom exceptions
└── utils/                      Parser, Colors
```
