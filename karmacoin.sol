🧩 Smart Contract Code
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract KarmaCoin {
    mapping(address => uint256) public karmaBalance;

    event KarmaGiven(address indexed from, address indexed to, uint256 amount, string message);

    function giveKarma(address _to, uint256 _amount, string memory _message) public {
        require(_to != msg.sender, "You can't give karma to yourself!");
        require(_amount > 0, "Amount must be greater than 0");

        karmaBalance[_to] += _amount;
        emit KarmaGiven(msg.sender, _to, _amount, _message);
    }

    function checkMyKarma() public view returns (uint256) {
        return karmaBalance[msg.sender];
    }

    function getKarma(address _user) public view returns (uint256) {
        return karmaBalance[_user];
    }
}

⚙️ How to Deploy (Using Remix IDE)

Open Remix IDE

Create a new file → KarmaCoin.sol

Paste the above code

Compile with Solidity version 0.8.20

Deploy to Celo Testnet using MetaMask

Interact with the functions:

giveKarma(address, amount, message) → reward someone

checkMyKarma() → view your karma

getKarma(address) → view someone else’s karma

🧪 Example Transaction

📦 Transaction Hash:
0xf4929a510befd2c85b90ba2de43579ae5dfc1e8ba56d1271dc53fae178095c24
✅ Status: Success
⏰ Timestamp: Oct 29, 2025 – 14:27:07 PM (+05:30 UTC)
🔗 Network: Celo Testnet

🛠️ Future Improvements

Add a leaderboard for top karma holders

Implement karma expiration (time-based decay)

Allow organizations to verify karma givers

Build a frontend dApp using React + ethers.js

📄 License

This project is licensed under the MIT License
.

✨ Author

Debayan Manna
Built for learning and exploring smart contract development 🚀
