# Technical Report: AI-Based Traffic Signal Controller Using VLSI

## 1. Introduction

The project implements an adaptive, coordinated traffic signal controller using Verilog HDL. It is designed to manage two four-way junctions, coordinate traffic flow, provide pedestrian crossing access, and prioritize emergency situations.

## 2. System Architecture

The system contains the following modules:

- **generic_timer:** A reusable timer intended to support configurable timing operations.
- **junction_controller:** Controls the North-South and East-West traffic signal sequence.
- **ped_arbiter:** Manages pedestrian requests from both junctions and alternates grants to provide fair service.
- **AMTGC_top:** Integrates the two junction controllers and the shared pedestrian arbiter.

The design uses a common clock and reset. Named port connections are used to connect the modules.

## 3. Design Decisions

### Modular design
Separate modules improve readability, reuse, testing, and maintenance.

### Traffic sequencing
The junction controller manages the traffic signal phases. Green and yellow phases allow orderly traffic movement, while red signals provide a safe stopping condition.

### Green-wave coordination
A coordination mechanism is intended to delay the start of North-South traffic at Junction B relative to Junction A, improving traffic flow between the junctions.

### Pedestrian fairness
A shared arbiter handles requests from both junctions. The integrated simulation demonstrated alternating grants between Junction A and Junction B.

### Emergency handling
The controller includes emergency handling that forces both junctions to all-red during the tested emergency condition.

## 4. Verification and Simulation

The following results were observed in the existing EDA Playground simulations:

| Test | Observed result |
|---|---|
| Generic timer | Timer completion was observed in simulation |
| Junction controller | North-South and East-West signal phases were observed |
| Pedestrian arbiter | Requests were served alternately |
| Green-wave coordination | Standalone coordination delay test passed |
| Integrated green-wave test | Junction B North-South green followed Junction A |
| Emergency handling | Both junctions showed all-red during the tested emergency |
| Pedestrian fairness | Grants alternated between A and B, including a return to A |

The integrated test reported PASS for green-wave coordination, emergency all-red, and pedestrian arbitration.

These results establish basic functionality for the scenarios tested. They do not establish that every required corner case has been verified.

## 5. Limitations and Further Verification

The following requirements need additional evidence before they can be considered fully verified:

- Adaptive timing across all traffic-density values and configured minimum/maximum limits.
- Emergency handling during every traffic phase and pedestrian service.
- Reset during operation and rapid emergency assertion/deassertion.
- Extended pedestrian fairness testing, including more than 100 requests.
- Randomized testing, coverage reporting, and waveform evidence.
- Verification of all required timer corner cases.

Only tests actually executed should be reported as passed.

## 6. Conclusion

The project demonstrates a modular Verilog implementation of a coordinated traffic signal system with two junction controllers, pedestrian arbitration, green-wave coordination, and emergency all-red behavior. Existing simulation results support the basic operation of these features. Further verification and documentation are required to demonstrate compliance with all advanced assignment requirements.
