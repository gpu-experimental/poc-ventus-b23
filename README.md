
# Description
The hardware does not correctly implement the vfexp instruction (typically used in activation functions for neural networks). It returns NaN for certain valid inputs.

# Requirement

ventus-env commit id: 7e9790708d58ebf697d74fa8dadbaafa1232ca1d

# Build

```bash
cd ventus-env/
source env.sh
git clone this repo to the dir poc/
cd poc
make
VENTUS_BACKEND=rtlsim  make run
```

The printed result should include:
```
out[0] = nan
out[1] = nan
out[2] = nan
out[3] = nan
out[4] = nan
out[5] = nan
out[6] = nan
out[7] = nan
out[8] = nan
out[9] = nan
out[a] = nan
out[b] = nan
out[c] = nan
out[d] = nan
out[e] = nan
out[f] = nan
out[10] = nan
out[11] = nan
out[12] = nan
out[13] = nan
out[14] = nan
out[15] = nan
out[16] = nan
out[17] = nan
out[18] = nan
out[19] = nan
out[1a] = nan
out[1b] = nan
out[1c] = nan
out[1d] = nan
out[1e] = nan
out[1f] = nan
Bug Triggered!
```

# Cross check

To better illustrate that this finding deviates from the hardware specificatios, we may refer to the spike results (golden reference model):

```bash
VENTUS_BACKEND=spike  make run
```

It would print:
```
out[0] = 1.01005
out[1] = 1.01005
out[2] = 1.01005
out[3] = 1.01005
out[4] = 1.01005
out[5] = 1.01005
out[6] = 1.01005
out[7] = 1.01005
out[8] = 1.01005
out[9] = 1.01005
out[a] = 1.01005
out[b] = 1.01005
out[c] = 1.01005
out[d] = 1.01005
out[e] = 1.01005
out[f] = 1.01005
out[10] = 1.01005
out[11] = 1.01005
out[12] = 1.01005
out[13] = 1.01005
out[14] = 1.01005
out[15] = 1.01005
out[16] = 1.01005
out[17] = 1.01005
out[18] = 1.01005
out[19] = 1.01005
out[1a] = 1.01005
out[1b] = 1.01005
out[1c] = 1.01005
out[1d] = 1.01005
out[1e] = 1.01005
out[1f] = 1.01005
Bug Not triggered!
```
