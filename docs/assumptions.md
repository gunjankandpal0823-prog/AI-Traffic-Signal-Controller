# Design Assumptions

1. The design uses a shared clock for synchronous traffic-controller operation.
2. Traffic light encodings used in the tested design are RED = 3'b100, YELLOW = 3'b010 and GREEN = 3'b001.
3. Green, yellow and red timing values are configurable through parameters where supported by the module.
4. The pedestrian arbiter is intended to alternate service when both junctions request crossing.
5. Emergency activation is intended to force both junctions to all-red; the response timing must be verified against the assignment requirement.
6. Adaptive timing uses a minimum green duration and a maximum cap in the tested prototype.
7. Simulation results apply only to the specific design and testbench versions that were run successfully.
8. Hardware deployment, real sensor inputs and physical traffic safety are outside the scope of the current simulation.
