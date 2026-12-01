# Task 4 – Adaptive Traffic Timing

## Objective
The controller adjusts green-light duration according to traffic density while enforcing minimum and maximum timing limits.

## Parameters
- Minimum green time: 5 clock cycles
- Maximum green time: 15 clock cycles
- Green extension per density level: 2 clock cycles
- Yellow time: 3 clock cycles
- All-red time: 2 clock cycles

## Adaptive Timing Formula
Green time = minimum green time + (traffic density × green extension), capped at the maximum green time.

For this test, the green duration is 5, 7, 9, 11, 13, 15, 15, and 15 cycles for density levels 0 through 7, respectively.

## Verification
The standalone EDA Playground test checked all eight 3-bit traffic-density values. The measured green durations matched the expected values and remained within the configured limits.

The test also changed traffic density during an active green phase. The current phase retained the duration calculated when that phase began.

## Generic Timer
The generic timer was copied unchanged into the standalone adaptive prototype. Adaptive timing is calculated in the junction controller, not inside the timer.

## Limitation
These results verify the standalone adaptive prototype. Integration with the final AMTGC design and green-wave verification across multiple density combinations must be checked separately.
