# ERC4626 Fuzz Testing Repository

This repository contains a comprehensive suite of tests for the ERC4626 tokenized vault standard. The tests include both **stateless** and **stateful** fuzzing approaches to ensure the correctness and robustness of the implementation. The repository is built using [Foundry](https://getfoundry.sh/), a blazing-fast Ethereum development framework.

## Key Components

### 1. **ERC4626Mock**
The [`ERC4626Mock`](src/ERC4626Mock.sol) contract is a mock implementation of the ERC4626 tokenized vault standard. It overrides key functions such as `deposit`, `mint`, `withdraw`, and `redeem` to include additional checks and logic for testing purposes.

### 2. **Testing Framework**
The tests are written using Foundry's `forge` tool and leverage the `forge-std` library for cheat codes and utilities.

#### **Stateless Tests**
Stateless tests (e.g., [`StatelessCounter.t.sol`](test/counter/stateless/StatelessCounter.t.sol)) focus on individual function calls and their correctness in isolation.

#### **Stateful Tests**
Stateful tests simulate sequences of interactions with the contract to verify its behavior over time:
- **Open Tests**: [`StatefulOpenCounter.t.sol`](test/counter/stateful/open/StatefulOpenCounter.t.sol) tests the `Counter` contract in an open-ended stateful manner.
- **Handler-Based Tests**: [`HandlersCaller.t.sol`](test/ERC4626Mock/stateful/handler/HandlersCaller.t.sol) and [`ERC4626MockHandler.t.sol`](test/ERC4626Mock/stateful/handler/handlers/ERC4626MockHandler.t.sol) use handlers to model user interactions with the `ERC4626Mock` contract.

### 3. **Continuous Integration**
The repository includes a GitHub Actions workflow ([`.github/workflows/test.yml`](.github/workflows/test.yml)) to automatically run tests on every push or pull request.

## How to Use

### Prerequisites
- Install Foundry:  
  ```bash
  curl -L https://foundry.paradigm.xyz | bash
  foundryup

- Install dependencies 
  ```bash
  forge install
  ```
- Run all tests 
  ```bash 
  make test 
  ```
- Run `Counter` tests
	```bash
	make test-counter
	```
- Run `ERC4626Mock` tests
	```bash
	make test-erc4626
	```
	