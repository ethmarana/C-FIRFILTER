# C++ FIR Filter with MATLAB Verification

8-tap moving-average FIR filter in C++, checked against MATLAB's `filter`.

    y[n] = (x[n] + x[n-1] + ... + x[n-7]) / 8

- MATLAB: `generate.m` makes the test signal (100 Hz + 1,200 Hz at 8 kHz); `verify.m` checks and plots.
- C++: `fir.cpp` filters `input.csv` into `output.csv`.

## Run
1. MATLAB: `generate`
2. Terminal: `c++ -std=c++17 -O2 fir.cpp -o fir && ./fir`
3. MATLAB: `verify`

With MATLAB Online, download `input.csv` before step 2 and upload `output.csv` after it.

## Input vs. output

![Input vs. filtered output](my_plot.png)

## Results
MATLAB verification passed (MATLAB Online): 8,000 samples, maximum error **0** (limit 1e-10).
