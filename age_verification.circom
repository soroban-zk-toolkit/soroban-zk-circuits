
pragma circom 2.0.0;

include "identity.circom";

template AgeVerification(minAge) {
    signal input secret;
    signal input age;
    signal input pub;

    // 1. Verify Identity
    component id = IdentityProof();
    id.secret <== secret;
    id.pub <== pub;

    // 2. Verify Age > minAge
    // We use a bit-decomposition approach for range proof in Circom
    // To prove age >= minAge, we check if age - minAge is non-negative
    // Since we are in a finite field, we check if the difference is within [0, 2^n - 1]
    
    signal diff;
    diff <== age - minAge;

    // Bit decomposition to ensure diff is positive and fits in 32 bits
    // This prevents wrap-around in the prime field
    component n2b = Num2Bits(32);
    n2b.in <== diff;
}

template Num2Bits(n) {
    signal input in;
    signal output out[n];
    var lc1=0;

    for (var i = 0; i&lt;n; i++) {
        out[i] <-- (in >> i) & 1;
        out[i] * (out[i] - 1) === 0;
        lc1 += out[i] * 2**i;
    }

    lc1 === in;
}

component main {public [pub]} = AgeVerification(18);
