// script.js
const loginForm = document.getElementById('loginForm');
const transactionForm = document.getElementById('transactionForm');

loginForm.addEventListener('submit', function(event) {
    event.preventDefault();
    const username = document.getElementById('username').value;
    const password = document.getElementById('password').value;

    // Perform authentication (e.g., check credentials via API)

    // For demonstration, show transaction form after login
    transactionForm.style.display = 'block';
});

// Add event listeners and functions for transaction handling
