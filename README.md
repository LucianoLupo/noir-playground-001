# Noir Playground

Practical experiments with Noir, a domain-specific language for writing zero-knowledge proofs.

## Overview

Working implementations of privacy-preserving circuits demonstrating core ZK concepts: private identity verification, merkle tree membership proofs, and privacy-preserving applications. Each circuit is fully tested and includes detailed comments explaining the cryptographic constructions.

## Tech Stack

- **Noir** (1.0.0-beta.14) — ZK circuit language
- **Nargo** — Noir build tool and test runner
- **Solidity** (0.8.19) — Smart contract verifiers (Foundry)
- **TypeScript** — Proof generation tooling (`@noir-lang/noir_js`, `@noir-lang/backend_barretenberg`)
- **Base Sepolia** — Target deployment network

## Circuits

### `basics/`
Foundational Noir patterns: arithmetic constraints, range checks, conditionals, arrays, and Pedersen hashing.

### `age_proof/`
Private age verification. Proves you meet age requirements (e.g., over 18) without revealing your actual age. Includes commitment-based proofs to prevent prover equivocation.

### `merkle_proof/`
Merkle tree membership proofs. Proves "I know a leaf in this tree" without revealing which leaf, using Pedersen hash and path verification.

### `token_mixer/`
Privacy-preserving token mixer (mini Tornado Cash). Deposit funds with a secret commitment, withdraw to a fresh address using ZK proofs to break on-chain linkability. Includes Noir circuit, Solidity verifier, TypeScript prover, and full deployment pipeline.

### `private_voting/`
Anonymous voting system. Proves voter eligibility via Merkle tree membership while keeping vote choice and identity private. Uses nullifiers to prevent double-voting.

## Usage

```bash
# Test individual circuits
cd basics && nargo test
cd age_proof && nargo test
cd merkle_proof && nargo test
cd token_mixer && nargo test
cd private_voting && nargo test

# Generate proofs
cd <circuit_name>
nargo compile
nargo execute
nargo prove
nargo verify
```

## Project Structure

```
circuit_name/
├── Nargo.toml        # Package manifest
├── Prover.toml       # Example inputs
└── src/
    └── main.nr       # Circuit implementation + tests
```

## License

MIT
