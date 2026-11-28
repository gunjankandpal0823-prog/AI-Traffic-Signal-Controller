# AMTGC – System Block Diagram

 1. Introduction

The Adaptive Multi-Junction Traffic Grid Controller (AMTGC) is a project designed to control two traffic junctions, Junction A and Junction B. The main idea is to manage traffic signals in a coordinated way, respond to pedestrian requests, and give priority to emergency situations.

 2. Block Diagram

```text

                 Clock and Reset
                       |
                       v
                +--------------+
                |  AMTGC Top   |
                |    Module    |
                +--------------+
                       |
          +------------+------------+
          |            |            |
          v            v            v
    +-----------+ +-----------+ +-----------+
    | Junction A| | Junction B| | Pedestrian|
    | Controller| | Controller| |  Arbiter  |
    +-----------+ +-----------+ +-----------+
          |            |            ^
          v            v            |
     Traffic      Traffic       Pedestrian
     Lights A     Lights B      Requests
          |            |
          +------+-----+
                 |
        Green-Wave Coordination

        Emergency Override
        controls both junctions

        Traffic Density Inputs
        adjust green-light duration
```

 3. Working of the System

The system has two junction controllers, and each one manages its own traffic lights. Both controllers use timers to decide when a signal should change from green to yellow and then to red.

I have planned to use a shared pedestrian arbiter to handle requests from both junctions. A round-robin method can be used so that requests from one junction do not always get priority over the other.

Traffic density will also be considered when deciding how long a green signal should remain active. A higher traffic density can be given a longer green duration, within the limits set in the design.

The two junctions will be coordinated to support a green wave, where the north-south green signal at Junction B starts after a planned delay from Junction A. During an emergency, both junctions should move to an all-red condition within the specified response time.

 4. Design Plan

I plan to use one common clock and reset for the system. The same junction-controller module will be reused for both junctions, with different parameter values where needed. This should make the design easier to maintain and test.

The system will be developed in stages. First, I will test the timer and individual junction controller. After that, I will connect both junctions, add pedestrian arbitration and emergency handling, and then test adaptive timing and green-wave coordination.

 5. Expected Result

The expected result is a controller that can manage both junctions, handle pedestrian requests fairly, adjust green-light duration according to traffic density, and respond safely to emergency inputs. These functions will be checked through simulation as the design is developed.
