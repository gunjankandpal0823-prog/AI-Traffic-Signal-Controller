# Adaptive AMTGC Integration Verification

## Objective
Verify adaptive green timing for two traffic junctions, initial green-wave start coordination, emergency all-red behavior, and shared pedestrian arbitration.

## Test Configuration
- Minimum green time: 5 clock cycles
- Maximum green time: 15 clock cycles
- Extension per density level: 2 clock cycles
- Green-wave start delay: 3 clock cycles
- Density combinations tested: (0,0), (1,7), (3,5), (7,0), and (7,7)

## Results
All five density combinations passed the adaptive green-duration checks for both junctions. Each measured green duration matched the expected value and remained within the configured safety limits.

The test observed a three-cycle difference between the initial north-south green starts of Junction A and Junction B for all five combinations.

Emergency testing confirmed that both junctions displayed all-red while emergency was asserted. Pedestrian arbitration granted requests in the order A, B, A.

## Limitations
This simulation verifies the initial green-wave offset, not continuous coordination across every subsequent cycle when the junctions have different adaptive durations. Pedestrian arbitration is tested, but pedestrian crossing phases are not integrated into this prototype.

## Conclusion
The standalone adaptive integration prototype passed all checks included in its testbench. Further verification is required before claiming complete Task 4 and Task 5 compliance.
