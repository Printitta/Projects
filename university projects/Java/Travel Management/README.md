# Travel Management

A multithreaded Java console simulation of travel agencies, tour operators, and tourist destinations. Developed as University Group Project 2.

## Features

- Simulate daily customer arrivals at multiple travel agencies.
- Assign customers to tours according to available seats.
- Use operator threads to transport tour customers to destinations.
- Coordinate daily simulation phases with `CyclicBarrier`.
- Track destination visitor counts and rank tours by total customers.

## Technologies

Java, threads, synchronization, `CyclicBarrier`, collections, file I/O, and randomized simulation. No external libraries are required.

## Configuration

The included `config_1.txt` sets these sample parameters:

| Setting | Meaning | Sample value |
| --- | --- | --- |
| `days` | Number of simulated days | 5 |
| `agency_num_arrival` | Number of agencies; maximum daily arrivals per agency | 5; 50 |
| `tour_num_capacity` | Number of tours; capacity per tour | 4; 50 |
| `place_num` | Number of destinations | 2 |

Keep the comma-separated configuration format when editing values. Random arrivals, destination choices, and thread scheduling mean output varies between runs.

## Run locally

Use JDK 17 or later; the code uses the two-argument `Random.nextInt` API. From this project's folder, run the following in macOS/Linux or Git Bash:

```sh
mkdir -p src/main/Java/Project2_6680091 out
cp config_1.txt src/main/Java/Project2_6680091/config.txt
javac -d out NewMain.java
java -cp out Project2_6680091.NewMain
```

The preparation commands match the original hard-coded configuration path. Keep the working directory set to this project's folder. Edit the copied `config.txt` to change a subsequent simulation.

## Coursework credits

This was a group university project. The original team credits are preserved in [readme.txt](readme.txt).
