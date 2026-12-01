# AI-Based Traffic Signal Controller Using VLSI

## 1. Project Overview

The **AI-Based Traffic Signal Controller Using VLSI** is a Verilog HDL-based project that explores traffic signal management at two coordinated four-way junctions.

The system consists of traffic-light controllers, a shared pedestrian arbiter, emergency override functionality, a generic timer, and a separate green-wave coordination module. Individual modules and the integrated design are tested using EDA Playground with Icarus Verilog.

The project demonstrates modular digital design and provides a foundation for further development of adaptive and coordinated traffic management systems.

## 2. Project Objectives

- Design traffic signal controllers for two four-way junctions.
- Control North–South and East–West traffic signal phases.
- Develop a reusable timer module for phase timing.
- Implement pedestrian request arbitration for both junctions.
- Provide emergency vehicle priority by forcing both junctions to all-red.
- Develop a separate green-wave coordination module.
- Simulate and verify the behavior of the individual modules and integrated system.

## 3. System Architecture

The project is organized into separate Verilog modules.

- **Generic Timer:** Provides clock-cycle counting and timer completion indication.
- **Junction Controller:** Controls the traffic-light sequence at an individual junction.
- **Pedestrian Arbiter:** Selects pedestrian requests from Junction A and Junction B.
- **Green-Wave Controller:** Generates a delayed enable signal for Junction B based on Junction A's North–South green signal.
- **AMTGC Top-Level:** Connects two junction controllers and the shared pedestrian arbiter.

The green-wave controller has been simulated separately. Its connection to the integrated top-level design requires exact timing verification before the complete green-wave feature can be considered fully verified.

## 4. Design Modules and Simulation Results

### 4.1 Generic Timer

**RTL file:** `rtl/generic_timer.sv`

The generic timer counts clock cycles and indicates when the configured counting interval is complete. It can serve as a reusable timing component for digital control systems.

**Simulation result:** Timer counting and completion behavior were tested.

[Open Generic Timer Simulation](https://courses.edaplayground.com/x/c3eG)

### 4.2 Junction Controller

**RTL file:** `rtl/junction_controller.sv`

The junction controller manages the North–South and East–West traffic signals through green, yellow, and all-red intervals.

The controller also includes an emergency input. When an emergency is active, the signal outputs are forced to all-red.

**Simulation result:** Traffic signal phase sequencing was tested.

[Open Junction Controller Simulation](https://courses.edaplayground.com/x/G4qz)

### 4.3 Pedestrian Arbiter

**RTL file:** `rtl/ped_arbiter.sv`

The pedestrian arbiter receives requests from Junction A and Junction B. It grants a request and uses the grant-completion input to release the current grant and permit another request to be served.

When both requests remain active, the round-robin logic alternates grants between the two junctions.

**Simulation result:** The pedestrian grant sequence A → B → A was demonstrated in the integrated test.

[Open Pedestrian Arbiter Simulation](https://courses.edaplayground.com/x/ijY3)

### 4.4 Green-Wave Coordination

**RTL file:** `rtl/green_wave_controller.sv`

The green-wave coordination module monitors Junction A's North–South green signal and generates a delayed start signal for Junction B.

The delay is configurable through the `DELAY_CYCLES` parameter.

**Simulation results:**
- Junction B's start signal was delayed after Junction A's North–South green signal became active.
- The coordination output reset when Junction A's green signal ended.
- The standalone testbench reported successful delayed-start and reset checks.

[Open Green-Wave Coordination Simulation](https://courses.edaplayground.com/x/7GBF)

**Verification note:** The standalone module passed its simulation. The exact configured delay still needs to be verified in the integrated system.

### 4.5 AMTGC Top-Level Integration

**RTL file:** `rtl/AMTGC_top.sv`

The top-level module connects two junction controllers and a shared pedestrian arbiter. It accepts clock, reset, emergency, pedestrian request, and grant-completion inputs and provides traffic-light outputs for both junctions.

**Original top-level simulation:**

[Open AMTGC Top-Level Simulation](https://courses.edaplayground.com/x/h3yR)

**Integrated simulation:**

[Open AMTGC Integrated Simulation](https://courses.edaplayground.com/x/r9eD)

The integrated testbench reported successful checks for:
- Junction B starting its North–South green phase after Junction A.
- Both junctions displaying all-red during an emergency.
- The first pedestrian grant going to Junction A.
- The next pedestrian grant going to Junction B.
- The arbiter alternating back to Junction A.

The integrated test confirmed that Junction A's green signal was observed at 15 ns and Junction B's at 65 ns. This demonstrates start ordering, but does not prove the intended three-clock-cycle delay. Exact timing verification remains necessary.

## 5. Emergency Override Verification

The emergency override forces both junctions to display all-red signals while the emergency input is active.

The integrated simulation also reported a successful emergency all-red check for both junctions.

[Open Emergency Override Simulation](https://courses.edaplayground.com/x/cA7g)

## 6. Tools and Technologies

| Tool or technology | Purpose |
|---|---|
| Verilog HDL | Hardware description and RTL design |
| EDA Playground | Online Verilog simulation |
| Icarus Verilog | Verilog compilation and simulation |
| Git | Version control |
| GitHub | Source-code hosting and project documentation |

## 7. Repository Structure

```text
AI-Traffic-Signal-Controller/
├── rtl/
│   ├── AMTGC_top.sv
│   ├── generic_timer.sv
│   ├── junction_controller.sv
│   ├── ped_arbiter.sv
│   └── green_wave_controller.sv
├── testbench/
├── simulation/
├── docs/
└── README.md
```

The `rtl` directory contains the Verilog design modules. The other directories are intended for testbenches, simulation-related files, and project documentation, where applicable.

## 8. Verification Summary

| Component or behavior | Status |
|---|---|
| Generic timer | Counting and completion tested |
| Junction controller | Signal sequencing tested |
| Pedestrian arbiter | Request arbitration tested |
| Emergency override | All-red behavior passed |
| Standalone green-wave controller | Delayed-start and reset checks passed |
| Integrated AMTGC design | Five functional checks passed |
| Exact integrated green-wave delay | Requires further verification |
| Adaptive traffic-density timing | Further implementation and verification required |

## 9. Limitations and Future Improvements

The current project provides a modular foundation for a coordinated traffic signal controller. The following improvements can be pursued:

- Verify and correct the exact green-wave delay in the integrated system.
- Fully integrate green-wave coordination into the final top-level design.
- Implement and verify adaptive green timing using traffic-density inputs.
- Integrate pedestrian arbitration with the traffic-light phase sequence.
- Expand system-level testing to cover reset, emergency, pedestrian requests, and normal traffic operation.
- Explore FPGA implementation and hardware validation.

## 10. Conclusion

The **AI-Based Traffic Signal Controller Using VLSI** project demonstrates the design and simulation of modular traffic-control components using Verilog HDL.

The project includes a generic timer, traffic-light sequencing, pedestrian request arbitration, emergency override, and a separately tested green-wave coordination module. The integrated simulation has demonstrated several important behaviors, while exact green-wave timing and additional adaptive features remain areas for further verification and development.

This project provides a starting point for a more comprehensive coordinated traffic management system.
