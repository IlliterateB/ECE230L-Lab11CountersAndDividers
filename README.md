# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Names

## Summary
This lab implements two clock dividers on the Basys3: a 3-stage ripple counter that divides the input clock by 8 by chaining T-flip-flops, and a modulo counter that uses a 3-bit adder and D-flip-flops to count to 6, toggling and resetting to achieve a divide-by-12. We use the center button as the clock and the up button as reset, with outputs displayed on the LEDs.
## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
It is because the output is a toggle flip-flop, not a direct signal. Each time the counter reaches the target count, it toggles the output, but a full clock cycle requires the counter to reach that value twice, once to go high and once to go low. So if we count to N, we need 2N button presses to complete one full output cycle, meaning we're dividing by 2N.

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
It is because the ring counter isn’t being initialized correctly, so all flip-flops start in the same state and the Q' is being sent back as the input.

### 3 - What width of ring counter would you use to get to an output of ~1KHz?

100,000-bit ring counter
