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
Flovia Lee and Anant Gahlaut

## Summary
In this lab, we learned how flip flops can be used to build counters that divide a high frequency clock signal into slower signals.
We understood how a modulo counter works by counting up to a specific value, then resetting and toggling an output to achieve a precise
frequency division. We also learned how a ripple counter divides the clock by powers of 2, making it simpler but less flexible than a
modulo counter. Overall, we gained practical experience implementing both designs and saw the trade off between accuracy and hardware complexity.

## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
A modulo counter toggles its output every time it reaches a preset count value. That means it takes count clock cycles to go from 0 up to the
limit and then toggles once. To complete a full wave cycle, it must toggle twice, which requires 2 * Count cycles. Since frequency is based on
full cycles, the output frequency is divided by 2 × Count.

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
A ring counter is supposed to start in a one hot state, meaning only one flip flop is high and the rest are low. If the counter is not properly initialized,
the reset or initial conditions can temporarily set multiple flip flops high at the same time. On the first clock edge, this incorrect starting state gets
loaded into the register before the correct shifting behavior stabilizes. As a result, the outputs may briefly appear as all 1s instead of a single
circulating 1. This happens due to improper or incomplete initialization of the flip flops rather than the intended ring counter operation.

### 3 - What width of ring counter would you use to get to an output of ~1KHz?
A ring counter divides the clock frequency by the number of flip flops in the ring. Starting from a known clock (for example 100 MHz), you choose N
so that 100 MHz / N ≈ 1 kHz. Solving this gives N ≈ 100,000 flip flops, since 100,000,000 / 100,000 = 1,000 Hz. So you would need a ring counter
width of about 100,000 stages. In practice, I feel this is impractical in hardware, which is why simpler divider methods are preferred.
