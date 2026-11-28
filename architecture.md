# Task 1 – System Architecture Planning
## Adaptive Multi-Junction Traffic Grid Controller (AMTGC)

 1. Objective
Design a traffic controller for two four-way junctions, Junction A and Junction B. The system coordinates traffic signals, handles pedestrian requests fairly, adapts green-light duration according to traffic density, and prioritizes emergency vehicles.

 2. Overall Architecture
The design uses one common clock and reset.

- Junction A Controller: Controls north-south and east-west traffic lights at Junction A.
- Junction B Controller: Controls north-south and east-west traffic lights at Junction B.
- Generic Timer: Provides reusable timing functionality for green, yellow, and all-red phases.
- Pedestrian Arbiter: Receives pedestrian requests from both junctions and grants service fairly using round-robin arbitration.
- Emergency Override: Overrides normal operation and forces both junctions to all-red.
- Adaptive Timing Logic: Uses traffic-density inputs to select green durations within configured minimum and maximum limits.
- Green-Wave Coordination: Coordinates the north-south green phases of Junction A and Junction B.

 3. Traffic Signal Sequence
Each junction follows this normal sequence:

NS_GREEN → NS_YELLOW → ALL_RED → EW_GREEN → EW_YELLOW → ALL_RED → NS_GREEN

A pedestrian phase may be inserted when a valid pedestrian request is granted. All-red intervals separate conflicting vehicle movements.

 4. Interface Plan
| Module | Main Inputs | Main Outputs |
|---|---|---|
| generic_timer | clk, reset, start, count_target | done |
| junction_controller | clk, reset, density, pedestrian grant, emergency | Traffic lights, phase status, pedestrian request |
| ped_arbiter | clk, reset, requests from A and B | Grants to A and B |
| amtgc_top | Clock, reset, density inputs, pedestrian requests, emergency | Traffic lights for both junctions |

 5. Design Decisions
- Use a single clock domain.
- Use synchronous active-high reset.
- Implement each junction as a Moore finite-state machine.
- Reuse the same parameterized junction-controller module for both junctions.
- Use a generic timer rather than hard-coded timing counters in the state machine.
- Sample traffic density at the beginning of each green phase and hold the selected duration stable throughout that phase.
- Use round-robin arbitration to prevent either junction from being permanently denied pedestrian service.
- Give emergency handling priority over normal traffic operation.
- Force both junctions to all-red within a maximum of two clock cycles after emergency detection.
- Resume normal operation only through a safe, explicitly defined restart sequence.
- Coordinate the junctions so Junction B's north-south green begins within the configured offset after Junction A's north-south green begins.

 6. Verification Plan
The following scenarios will be tested during simulation:

1. Timer operation for multiple target counts.
2. Timer reset during counting.
3. Zero timer target.
4. Normal traffic sequence at Junction A.
5. Normal traffic sequence at Junction B.
6. Correct yellow and all-red transitions.
7. Pedestrian request during a yellow phase.
8. Simultaneous pedestrian requests at both junctions.
9. Fair arbitration without starvation.
10. Emergency activation during each normal traffic phase.
11. Emergency activation during pedestrian service.
12. Emergency deactivation and safe recovery.
13. Minimum traffic density.
14. Maximum traffic density.
15. All supported density values.
16. Green-wave coordination across multiple density combinations.
17. Reset asserted during active simulation.
18. Back-to-back emergency activations.
19. More than 100 pedestrian requests.
20. Randomized traffic and pedestrian activity.

 7. Expected Outcome
The planned controller should provide safe signal transitions, bounded emergency response, fair pedestrian service, adaptive green timing, and coordinated operation of both junctions. Each property must be verified through simulation before it is reported as achieved.

 8. Implementation Status
This document records the proposed architecture and verification plan. The design decisions will be checked and refined during RTL implementation and simulation. No verification result is claimed at this planning stage.
