all: compile

compile:
	circom membership.circom --r1cs --wasm --sym -o build
	circom range_proof.circom --r1cs --wasm --sym -o build
	circom identity_main.circom --r1cs --wasm --sym -o build/identity
	circom nullifier.circom --r1cs --wasm --sym -o build
	circom age_verification.circom --r1cs --wasm --sym -o build

clean:
	rm -rf build
