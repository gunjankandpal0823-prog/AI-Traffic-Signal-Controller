# AI-Based Traffic signal controller using VLSI

## Project Overview 
- A smart traffic signal controller designed using Verilog HDL

## Features 
- Two coordinated traffic junctions
- North-South and East-west signal sequencing
- Green-wave coordination
- Pedestrian crossing support
- Emergency vehicle priority

## Tools
- Verilog HDL
- EDA playground
- Icarus Verilog

## Simulation Results

 **1. Generic Timer**
The timer module was tested using EDA Playground.

[Open Timer Simulation](https://courses.edaplayground.com/x/c3eG)

 **2. Junction Controller**
The junction controller was simulated using Icarus Verilog on EDA Playground. The observed output includes North–South green and yellow phases, East–West green and yellow phases, and all-red intervals.

[Open Junction Controller Simulation](https://courses.edaplayground.com/x/G4qz)

 **3. Pedestrian Arbiter**

The pedestrian arbiter was simulated using Icarus Verilog on EDA Playground. The test demonstrated alternating grants between Junction A and Junction B when both pedestrian requests remained active.

[Open Pedestrian Arbiter Simulation](https://courses.edaplayground.com/x/ijY3)

Simulation tool: EDA Playground with Icarus Verilog  a
Current progress: Timer and basic single-junction controller simulations completed. Two-junction integration and advanced features remain in progress.

 **4. AMTGC Top-Level Integration**

The top-level integration was simulated using Icarus Verilog on EDA Playground. The test connected two junction controllers and the pedestrian arbiter. The observed output showed both junctions cycling through their basic traffic-light phases and the arbiter granting pedestrian requests.

[Open AMTGC Top-Level Simulation](https://courses.edaplayground.com/x/cA7g)

Note: Emergency override, green-wave coordination, and adaptive traffic timing are not yet implemented in this version.

**5. Emergency Override Test**

The emergency override was tested using Icarus Verilog on EDA Playground. During the test, an emergency signal forced both junctions to display all-red signals. The testbench confirmed that both junctions remained all-red while the emergency signal was active.

[Open AMTGC Emergency Override Simulation](https://courses.edaplayground.com/x/cA7g)

Current Progress: Basic timer, single-junction controller, pedestrian arbiter, top-level integration, and an initial emergency override test have been completed. Full pedestrian integration, green-wave coordination, adaptive traffic timing, and comprehensive verification remain in progress.
