<%-- 
    Document   : Login
    Created on : 14 Jan 2026, 11:40:23
    Author     : tharsi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ocean View Resort - Login</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }

        .login-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
            max-width: 900px;
            width: 100%;
            display: flex;
            min-height: 500px;
        }

        .login-left {
            flex: 1;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            padding: 60px 40px;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-left h1 {
            font-size: 2.5em;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .login-left .subtitle {
            font-size: 1.2em;
            margin-bottom: 30px;
            opacity: 0.9;
        }

        .feature-list {
            list-style: none;
            margin-top: 30px;
        }

        .feature-list li {
            padding: 15px 0;
            display: flex;
            align-items: center;
            gap: 15px;
            font-size: 1.05em;
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }

        .feature-list li:last-child {
            border-bottom: none;
        }

        .feature-list .icon {
            font-size: 1.5em;
        }

        .login-right {
            flex: 1;
            padding: 60px 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .login-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .login-header h2 {
            color: #2a5298;
            font-size: 2em;
            margin-bottom: 10px;
        }

        .login-header p {
            color: #6c757d;
            font-size: 0.95em;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #495057;
            font-weight: 500;
            font-size: 0.95em;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #667eea;
            font-size: 1.2em;
        }

        .form-control {
            width: 100%;
            padding: 14px 15px 14px 45px;
            border: 2px solid #dee2e6;
            border-radius: 10px;
            font-size: 1em;
            transition: all 0.3s ease;
            outline: none;
        }

        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .form-control.error {
            border-color: #dc3545;
        }

        .error-message {
            color: #dc3545;
            font-size: 0.85em;
            margin-top: 5px;
            display: none;
        }

        .error-message.show {
            display: block;
        }

        .password-toggle {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #6c757d;
            font-size: 1.1em;
            user-select: none;
        }

        .password-toggle:hover {
            color: #667eea;
        }

        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            font-size: 0.9em;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            color: #495057;
        }

        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
        }

        .forgot-password {
            color: #667eea;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .forgot-password:hover {
            color: #2a5298;
            text-decoration: underline;
        }

        .btn-login {
            width: 100%;
            padding: 15px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1em;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .btn-login:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .divider {
            text-align: center;
            margin: 25px 0;
            position: relative;
        }

        .divider::before {
            content: '';
            position: absolute;
            left: 0;
            top: 50%;
            width: 100%;
            height: 1px;
            background: #dee2e6;
        }

        .divider span {
            background: white;
            padding: 0 15px;
            position: relative;
            color: #6c757d;
            font-size: 0.9em;
        }

        .help-link {
            text-align: center;
            margin-top: 20px;
        }

        .help-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: color 0.3s ease;
        }

        .help-link a:hover {
            color: #2a5298;
            text-decoration: underline;
        }

        .alert {
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: none;
            animation: slideDown 0.3s ease;
        }

        .alert.show {
            display: block;
        }

        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .alert-info {
            background: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .loading-spinner {
            display: none;
            width: 20px;
            height: 20px;
            border: 3px solid rgba(255,255,255,0.3);
            border-top-color: white;
            border-radius: 50%;
            animation: spin 0.8s linear infinite;
            margin: 0 auto;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .default-credentials {
            background: #fff3cd;
            border: 1px solid #ffc107;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 20px;
            font-size: 0.9em;
        }

        .default-credentials strong {
            color: #856404;
        }

        .default-credentials code {
            background: rgba(0,0,0,0.1);
            padding: 2px 6px;
            border-radius: 3px;
            font-family: 'Courier New', monospace;
        }

        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
            }

            .login-left {
                padding: 40px 30px;
            }

            .login-left h1 {
                font-size: 2em;
            }

            .login-right {
                padding: 40px 30px;
            }

            .feature-list {
                margin-top: 20px;
            }
        }

        /* Animation for page load */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .login-container {
            animation: fadeInUp 0.6s ease;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <!-- Left Side - Branding -->
        <div class="login-left">
            <h1>🏖️ Ocean View Resort</h1>
            <p class="subtitle">Advanced Reservation Management System</p>
            
            <ul class="feature-list">
                <li>
                    <span class="icon">✓</span>
                    <span>Secure User Authentication</span>
                </li>
                <li>
                    <span class="icon">✓</span>
                    <span>Real-time Room Availability</span>
                </li>
                <li>
                    <span class="icon">✓</span>
                    <span>Automated Billing System</span>
                </li>
                <li>
                    <span class="icon">✓</span>
                    <span>Guest Management</span>
                </li>
                <li>
                    <span class="icon">✓</span>
                    <span>Comprehensive Reporting</span>
                </li>
            </ul>
        </div>

        <!-- Right Side - Login Form -->
        <div class="login-right">
            <div class="login-header">
                <h2>Welcome Back!</h2>
                <p>Please login to access your dashboard</p>
            </div>

            <!-- Alert Messages -->
            <div id="alertBox" class="alert"></div>

            <!-- Default Credentials Info -->
            <div class="default-credentials">
                <strong>⚠️ Default Login Credentials:</strong><br>
                Username: <code>admin</code><br>
                Password: <code>admin123</code>
            </div>

            <!-- Login Form -->
            <form id="loginForm">
                <div class="form-group">
                    <label for="username">Username</label>
                    <div class="input-wrapper">
                        <span class="input-icon">👤</span>
                        <input 
                            type="text" 
                            id="username" 
                            name="username" 
                            class="form-control" 
                            placeholder="Enter your username"
                            autocomplete="username"
                        >
                    </div>
                    <div class="error-message" id="usernameError">Please enter your username</div>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <div class="input-wrapper">
                        <span class="input-icon">🔒</span>
                        <input 
                            type="password" 
                            id="password" 
                            name="password" 
                            class="form-control" 
                            placeholder="Enter your password"
                            autocomplete="current-password"
                        >
                        <span class="password-toggle" onclick="togglePassword()">👁️</span>
                    </div>
                    <div class="error-message" id="passwordError">Please enter your password</div>
                </div>

                <div class="form-options">
                    <label class="remember-me">
                        <input type="checkbox" id="rememberMe" name="rememberMe">
                        <span>Remember me</span>
                    </label>
                    <a href="#" class="forgot-password" onclick="showForgotPassword(event)">Forgot Password?</a>
                </div>

                <button type="submit" class="btn-login" id="loginBtn">
                    <span id="btnText">Login</span>
                    <div class="loading-spinner" id="loadingSpinner"></div>
                </button>
            </form>

            <div class="divider">
                <span>Need Help?</span>
            </div>

            <div class="help-link">
                <a href="help.html" target="_blank">
                    <span>📖</span>
                    <span>View Help Center</span>
                </a>
            </div>
        </div>
    </div>

    <script>
        // DOM Elements
        const loginForm = document.getElementById('loginForm');
        const usernameInput = document.getElementById('username');
        const passwordInput = document.getElementById('password');
        const loginBtn = document.getElementById('loginBtn');
        const btnText = document.getElementById('btnText');
        const loadingSpinner = document.getElementById('loadingSpinner');
        const alertBox = document.getElementById('alertBox');
        const rememberMeCheckbox = document.getElementById('rememberMe');

        // Default credentials
        const DEFAULT_USERNAME = 'admin';
        const DEFAULT_PASSWORD = 'admin123';

        // Additional valid users (you can add more)
        const VALID_USERS = [
            { username: 'admin', password: 'admin123', role: 'Administrator' },
            { username: 'staff', password: 'staff123', role: 'Staff' },
            { username: 'manager', password: 'manager123', role: 'Manager' }
        ];

        // Check for remembered user on page load
        window.addEventListener('load', function() {
            const rememberedUser = localStorage.getItem('rememberedUser');
            if (rememberedUser) {
                usernameInput.value = rememberedUser;
                rememberMeCheckbox.checked = true;
            }

            // Check if user is already logged in
            const isLoggedIn = sessionStorage.getItem('isLoggedIn');
            if (isLoggedIn === 'true') {
                showAlert('You are already logged in!', 'info');
                setTimeout(() => {
                    redirectToDashboard();
                }, 1500);
            }
        });

        // Toggle password visibility
        function togglePassword() {
            const passwordInput = document.getElementById('password');
            const passwordToggle = document.querySelector('.password-toggle');
            
            if (passwordInput.type === 'password') {
                passwordInput.type = 'text';
                passwordToggle.textContent = '🙈';
            } else {
                passwordInput.type = 'password';
                passwordToggle.textContent = '👁️';
            }
        }

        // Form validation
        function validateForm() {
            let isValid = true;
            
            // Reset errors
            clearErrors();

            // Validate username
            if (usernameInput.value.trim() === '') {
                showError('username', 'Please enter your username');
                isValid = false;
            }

            // Validate password
            if (passwordInput.value.trim() === '') {
                showError('password', 'Please enter your password');
                isValid = false;
            }

            return isValid;
        }

        // Show error message
        function showError(fieldName, message) {
            const input = document.getElementById(fieldName);
            const errorDiv = document.getElementById(fieldName + 'Error');
            
            input.classList.add('error');
            errorDiv.textContent = message;
            errorDiv.classList.add('show');
        }

        // Clear all errors
        function clearErrors() {
            const inputs = document.querySelectorAll('.form-control');
            const errors = document.querySelectorAll('.error-message');
            
            inputs.forEach(input => input.classList.remove('error'));
            errors.forEach(error => error.classList.remove('show'));
        }

        // Show alert message
        function showAlert(message, type) {
            alertBox.textContent = message;
            alertBox.className = 'alert alert-' + type + ' show';
            
            setTimeout(() => {
                alertBox.classList.remove('show');
            }, 5000);
        }

        // Handle form submission
        loginForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            if (!validateForm()) {
                return;
            }

            const username = usernameInput.value.trim();
            const password = passwordInput.value.trim();

            // Show loading state
            showLoadingState();

            // Simulate API call (replace with actual backend call)
            setTimeout(() => {
                authenticateUser(username, password);
            }, 1000);
        });

        // Authenticate user
        function authenticateUser(username, password) {
            // Check against valid users
            const user = VALID_USERS.find(u => u.username === username && u.password === password);

            if (user) {
                // Success
                handleLoginSuccess(user);
            } else {
                // Failure
                handleLoginFailure();
            }
        }

        // Handle successful login
        function handleLoginSuccess(user) {
            hideLoadingState();
            showAlert('Login successful! Redirecting...', 'success');

            // Store user session
            sessionStorage.setItem('isLoggedIn', 'true');
            sessionStorage.setItem('username', user.username);
            sessionStorage.setItem('userRole', user.role);
            sessionStorage.setItem('loginTime', new Date().toISOString());

            // Handle remember me
            if (rememberMeCheckbox.checked) {
                localStorage.setItem('rememberedUser', user.username);
            } else {
                localStorage.removeItem('rememberedUser');
            }

            // Record login attempt
            recordLoginAttempt(user.username, true);

            // Redirect to dashboard
            setTimeout(() => {
                redirectToDashboard();
            }, 1500);
        }

        // Handle failed login
        function handleLoginFailure() {
            hideLoadingState();
            showAlert('Invalid username or password. Please try again.', 'error');
            
            // Record failed attempt
            recordLoginAttempt(usernameInput.value, false);
            
            // Clear password field
            passwordInput.value = '';
            passwordInput.focus();

            // Shake animation
            loginForm.style.animation = 'shake 0.5s';
            setTimeout(() => {
                loginForm.style.animation = '';
            }, 500);
        }

        // Show loading state
        function showLoadingState() {
            loginBtn.disabled = true;
            btnText.style.display = 'none';
            loadingSpinner.style.display = 'block';
        }

        // Hide loading state
        function hideLoadingState() {
            loginBtn.disabled = false;
            btnText.style.display = 'block';
            loadingSpinner.style.display = 'none';
        }

        // Record login attempt (for security tracking)
        function recordLoginAttempt(username, success) {
            const attempts = JSON.parse(localStorage.getItem('loginAttempts') || '[]');
            attempts.push({
                username: username,
                success: success,
                timestamp: new Date().toISOString(),
                ip: 'Client-side' // In real app, get from backend
            });
            
            // Keep only last 10 attempts
            if (attempts.length > 10) {
                attempts.shift();
            }
            
            localStorage.setItem('loginAttempts', JSON.stringify(attempts));
        }

        // Redirect to dashboard
        function redirectToDashboard() {
            // In real application, redirect to actual dashboard
            // window.location.href = 'dashboard.html';
            
            // For demo purposes, show alert
            alert('Login Successful!\n\nRedirecting to Dashboard...\n\nNote: Create dashboard.html file for actual redirect.');
            
            // You can uncomment this when dashboard.html is ready
            // window.location.href = 'dashboard.html';
        }

        // Show forgot password dialog
        function showForgotPassword(event) {
            event.preventDefault();
            const email = prompt('Enter your registered email address:');
            
            if (email) {
                if (validateEmail(email)) {
                    showAlert('Password reset link sent to ' + email, 'success');
                    // In real app, make API call to send reset email
                } else {
                    showAlert('Please enter a valid email address', 'error');
                }
            }
        }

        // Validate email format
        function validateEmail(email) {
            const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return re.test(email);
        }

        // Clear error on input
        usernameInput.addEventListener('input', function() {
            if (this.value.trim() !== '') {
                this.classList.remove('error');
                document.getElementById('usernameError').classList.remove('show');
            }
        });

        passwordInput.addEventListener('input', function() {
            if (this.value.trim() !== '') {
                this.classList.remove('error');
                document.getElementById('passwordError').classList.remove('show');
            }
        });

        // Add shake animation CSS
        const style = document.createElement('style');
        style.textContent = `
            @keyframes shake {
                0%, 100% { transform: translateX(0); }
                25% { transform: translateX(-10px); }
                75% { transform: translateX(10px); }
            }
        `;
        document.head.appendChild(style);

        // Prevent multiple form submissions
        let isSubmitting = false;
        loginForm.addEventListener('submit', function(e) {
            if (isSubmitting) {
                e.preventDefault();
                return false;
            }
        });

        // Session timeout warning (30 minutes)
        let sessionTimeout;
        function resetSessionTimeout() {
            clearTimeout(sessionTimeout);
            sessionTimeout = setTimeout(() => {
                const isLoggedIn = sessionStorage.getItem('isLoggedIn');
                if (isLoggedIn === 'true') {
                    alert('Your session has expired. Please login again.');
                    sessionStorage.clear();
                    window.location.reload();
                }
            }, 30 * 60 * 1000); // 30 minutes
        }

        // Reset timeout on user activity
        ['mousedown', 'keydown', 'scroll', 'touchstart'].forEach(event => {
            document.addEventListener(event, resetSessionTimeout);
        });

        // Initialize session timeout
        resetSessionTimeout();
    </script>
</body>
</html>
