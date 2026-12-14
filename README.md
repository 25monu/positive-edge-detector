# positive-edge-detector
A positive edge detector (also called a rising-edge detector) is a circuit that produces a short pulse when its input signal changes from 0 to 1.

**What it does**
It watches an input signal and outputs a single-cycle pulse only on a rising edge.
It does not stay high while the input is high — it only reacts to the transition.

**How your module works**

assign posedge_out = (~posedge_detector_q) & in;

posedge_detector_q stores the previous value of in (delayed by one clock).
On a rising edge:
Previous value (posedge_detector_q) = 0
Current value (in) = 1
So ~0 & 1 = 1 → pulse is generated

On the next clock, posedge_detector_q becomes 1, so the output goes back to 0.

**Timing example**

| Clock | in | posedge_detector_q | posedge_out |
| --- | --- | --- | --- |
| 1 | 0 | 0 | 0 |
| 2 | 1 | 0 | 1 (edge) |
| 3 | 1 | 1 | 0 |
| 4 | 0 | 1 | 0 |
| 5 | 1 | 0 | 1 (edge) |

**Waveform:**

<img width="766" height="204" alt="image" src="https://github.com/user-attachments/assets/93652d15-622a-4bad-ae03-dd1c38e8be70" />
