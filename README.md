# CodeAlpha_CryptoLocking

## Crypto Locking Smart Contract

A Solidity-based smart contract that allows users to deposit Ether for a specified lock period and withdraw their funds only after the lock period expires.

Developed as part of the CodeAlpha Blockchain Development Internship.

## Features

- Deposit Ether into the smart contract.
- Set a custom locking period.
- Store deposit amounts and unlock times using mappings.
- Prevent withdrawals before the lock period expires.
- Allow withdrawals after the lock period.
- Clear deposit records after successful withdrawal.

## Technologies Used

- Solidity
- Remix IDE
- Ethereum Virtual Machine (EVM)
- Remix VM for testing

## Smart Contract Functions

| Function | Description |
|---|---|
| `deposit()` | Deposits Ether and sets a lock period. |
| `withdraw()` | Withdraws funds after the lock expires. |
| `deposits()` | Returns the user's deposit amount and unlock time. |

## Testing

The contract was compiled, deployed, and tested using Remix IDE.

Tests included:
- Successful Ether deposit.
- Deposit details verification.
- Rejection of withdrawal before the lock expires.
- Successful withdrawal after the lock expires.
- Verification that deposit records are cleared.

## Project Screenshots

- CryptoLocking_Code.png
- CryptoLocking_Deployment.png
- CryptoLocking_Deposit.png
- CryptoLocking_DepositDetails.png
- CryptoLocking_EarlyWithdrawal.png
- CryptoLocking_Withdrawal.png
- CryptoLocking_EmptyDeposit.png

## Internship

**Program:** CodeAlpha Blockchain Development Internship

**Project:** Crypto Locking Smart Contract

## Disclaimer

This project was developed and tested using Remix VM for educational purposes. It has not been deployed to a live Ethereum network.
