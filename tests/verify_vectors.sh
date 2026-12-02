
#!/bin/bash
set -eu

# Build circuits
make all

# Verify identity vectors
echo "Verifying identity test vectors..."
mkdir -p build/identity_js
node build/identity_js/generate_witness.js build/identity_js/identity.wasm tests/vectors/identity/valid_1.json build/identity_js/witness_1.wtns
node build/identity_js/generate_witness.js build/identity_js/identity.wasm tests/vectors/identity/valid_2.json build/identity_js/witness_2.wtns
echo "Identity vectors verified."

# Verify age_verification vectors
echo "Verifying age_verification test vectors..."
mkdir -p build/age_verification_js
node build/age_verification_js/generate_witness.js build/age_verification_js/age_verification.wasm tests/vectors/age_verification/valid_adult.json build/age_verification_js/witness_adult.wtns
echo "Age verification vectors verified."

echo "ALL TESTS PASSED"
