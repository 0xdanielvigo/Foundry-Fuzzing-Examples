build: 
	forge build

test: 
	forge test

test-counter: 
	forge test --match-path test/counter/stateful/open/StatefulOpenCounter.t.sol 
	forge test --match-path test/counter/stateless/StatelessCounter.t.sol

test-erc4626:
	forge test --match-path test/ERC4626Mock/stateful/handler/HandlersCaller.t.sol