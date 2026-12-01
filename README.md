# AI-Based Traffic Signal Controller Using VLSI

## Project Overview

The AI-Based Traffic Signal Controller Using VLSI is a Verilog/SystemVerilog-based traffic management system designed to coordinate two four-way traffic junctions, improve traffic flow through green-wave coordination, provide fair pedestrian crossing access, and prioritize emergency vehicles.

The design uses modular RTL components and simulation-based verification.

## Objectives

- Control two coordinated traffic junctions (Junction A and Junction B).
- Implement North-South (NS) and East-West (EW) traffic signal sequencing.
- Coordinate the NS green phases of both junctions using green-wave timing.
- Provide fair pedestrian request arbitration.
- Force both junctions to all-red during an emergency.
- Verify functionality using individual and integrated testbenches.

## Features

- Two-junction traffic signal control.
- NS/EW signal sequencing.
- Green-wave coordination between Junction A and Junction B.
- Shared pedestrian arbiter with alternating grants.
- Emergency override with all-red signals.
- Reusable parameterized generic timer.
- Modular RTL design and simulation-based verification.

## Repository Structure

```text
AI-Traffic-Signal-Controller/
├── rtl/
│   ├── generic_timer.sv
│   ├── junction_controller.sv
│   ├── ped_arbiter.sv
│   └── AMTGC_top.sv
├── testbench/
├── simulation/
├── docs/
└── README.md
```

*Note: Keep the existing assignment-prescribed folder structure. If additional files already exist in your repository, retain them.*

## RTL Modules

### 1. Generic Timer
**File:** `rtl/generic_timer.sv`

A reusable, parameterized timer module that counts clock cycles and generates a `done` pulse when the configured target is reached.

[Open Generic Timer Simulation](https://courses.edaplayground.com/x/c3eG)

### 2. Junction Controller
**File:** `rtl/junction_controller.sv`

Controls NS/EW signal sequencing, phase timing, pedestrian phases, and emergency behavior for an individual junction.

[Open Junction Controller Simulation](https://courses.edaplayground.com/x/G4qz)

### 3. Pedestrian Arbiter
**File:** `rtl/ped_arbiter.sv`

Arbitrates pedestrian requests from both junctions and alternates grants to provide fair service when requests are simultaneous.

[Open Pedestrian Arbiter Simulation](https://courses.edaplayground.com/x/ijY3)

### 4. Green-Wave Controller

Coordinates the start of Junction B's NS phase relative to Junction A's NS green phase using a configurable delay.

[Open Green-Wave Coordination Simulation](https://courses.edaplayground.com/x/7GBF)

### 5. AMTGC Top Module
**File:** `rtl/AMTGC_top.sv`

Integrates the junction controllers, green-wave coordination, and pedestrian arbitration into the complete traffic control system.

[Open Integrated Simulation](https://courses.edaplayground.com/x/r9eD)

## Simulation Results

The following checks passed in the integrated simulation:

| Test | Result |
|---|---|
| Green-wave coordination | PASS |
| Both junctions all-red during emergency | PASS |
| First pedestrian grant to Junction A | PASS |
| Next pedestrian grant to Junction B | PASS |
| Arbiter alternates back to Junction A | PASS |

The standalone Green-Wave simulation also passed its configured three-clock-cycle delay check and single-cycle start-pulse check.

## Task 4: Adaptive Timing Integration

**EDA Playground:** https://courses.edaplayground.com/x/d8En

**Adaptive Integration Test:** https://courses.edaplayground.com/x/LzGC

### Verified Results
- Tested all eight traffic-density levels in the standalone adaptive prototype.
- Verified minimum green time of 5 cycles and maximum green time of 15 cycles.
- Tested five density combinations in the adaptive integration prototype.
- Verified the initial 3-cycle green-wave start offset for all five combinations.
- Verified emergency all-red and pedestrian grant alternation in the integration test.

### Verification Limitation
Continuous green-wave synchronization across subsequent cycles with different adaptive green durations and the remaining Task 5 corner cases have not yet been fully verified.

## Tools and Technologies

- Verilog/SystemVerilog
- EDA Playground
- Icarus Verilog simulator
- Git and GitHub

## How to Run the Simulations

1. Open the relevant EDA Playground simulation link.
2. Review the design and testbench source code.
3. Select the appropriate HDL language and simulator settings.
4. Click **Run**.
5. Inspect the console output for PASS/FAIL messages.

## Conclusion

The project demonstrates a modular VLSI-based traffic signal controller with coordinated junction timing, pedestrian request arbitration, and emergency all-red control. The standalone and integrated simulations provide functional verification of the tested features.

## Project Repository

[AI-Traffic-Signal-Controller on GitHub](https://github.com/gunjankandpal0823-prog/AI-Traffic-Signal-Controller)
