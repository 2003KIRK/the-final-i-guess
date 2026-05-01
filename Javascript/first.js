// Idle timeout variables
let idleTimer;
const idleTimeLimit = 30000; // 30 seconds

// Function to reset idle timer
function resetIdleTimer() {
    if (idleTimer) {
        clearTimeout(idleTimer);
    }
    
    idleTimer = setTimeout(function() {
        if (!document.getElementById('idleScreen').classList.contains('hidden')) {
            return;
        }
        
        document.getElementById('loginScreen').classList.add('hidden');
        document.getElementById('idleScreen').classList.remove('hidden');
        
        // Reset to login view
        document.querySelector('.login-view').classList.remove('hidden');
        document.querySelector('.register-view').classList.add('hidden');
        // Hide forgot password views
        const forgotView = document.getElementById('forgotPasswordView');
        const resetCodeView = document.getElementById('resetCodeView');
        if (forgotView) forgotView.classList.add('hidden');
        if (resetCodeView) resetCodeView.classList.add('hidden');
        
        console.log('Returned to idle screen due to inactivity');
    }, idleTimeLimit);
}

// Track user activity
function trackUserActivity() {
    const events = ['mousedown', 'mousemove', 'keypress', 'scroll', 'touchstart', 'click'];
    
    events.forEach(event => {
        document.addEventListener(event, resetIdleTimer);
    });
}

// Show notification function
function showNotification(message, type = 'info') {
    // Remove existing notifications
    const existing = document.querySelector('.notification');
    if (existing) existing.remove();
    
    const notification = document.createElement('div');
    notification.className = `notification ${type}`;
    notification.textContent = message;
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 12px 20px;
        border-radius: 8px;
        color: white;
        z-index: 10000;
        animation: slideIn 0.3s ease;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        background: ${type === 'success' ? '#4caf50' : type === 'error' ? '#f44336' : '#2196f3'};
    `;
    
    document.body.appendChild(notification);
    
    setTimeout(() => {
        notification.style.animation = 'slideOut 0.3s ease';
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// Load dropdown data from database
async function loadDropdownData() {
    console.log('Loading dropdown data from database...');
    
    try {
        // Load advisors
        const advisorsRes = await fetch('../php/get_advisors.php');
        const advisorsData = await advisorsRes.json();
        console.log('Advisors loaded:', advisorsData);
        
        if (advisorsData.success && advisorsData.data) {
            const advisorSelect = document.querySelector('select[name="advisor"]');
            if (advisorSelect) {
                advisorSelect.innerHTML = '<option value="" disabled selected>Select Advisor</option>';
                advisorsData.data.forEach(advisor => {
                    const option = document.createElement('option');
                    option.value = advisor.full_name;
                    option.textContent = advisor.title ? advisor.title + ' ' + advisor.full_name : advisor.full_name;
                    advisorSelect.appendChild(option);
                });
                console.log('✓ Advisors dropdown populated');
            }
        } else {
            console.warn('No advisor data received, using fallback');
            loadFallbackAdvisors();
        }
        
        // Load positions
        const positionsRes = await fetch('../php/get_positions.php');
        const positionsData = await positionsRes.json();
        console.log('Positions loaded:', positionsData);
        
        if (positionsData.success && positionsData.data) {
            const positionSelect = document.querySelector('select[name="position"]');
            if (positionSelect) {
                positionSelect.innerHTML = '<option value="" disabled selected>Select Position</option>';
                positionsData.data.forEach(position => {
                    const option = document.createElement('option');
                    option.value = position.position_name;
                    option.textContent = position.position_name;
                    positionSelect.appendChild(option);
                });
                console.log('✓ Positions dropdown populated');
            }
        } else {
            console.warn('No position data received, using fallback');
            loadFallbackPositions();
        }
        
        // Load schools
        const schoolsRes = await fetch('../php/get_schools.php');
        const schoolsData = await schoolsRes.json();
        console.log('Schools loaded:', schoolsData);
        
        if (schoolsData.success && schoolsData.data) {
            const schoolSelect = document.querySelector('select[name="school"]');
            if (schoolSelect) {
                schoolSelect.innerHTML = '<option value="" disabled selected>Select School</option>';
                schoolsData.data.forEach(school => {
                    const option = document.createElement('option');
                    option.value = school.school_name;
                    option.textContent = school.abbreviation ? school.school_name + ' (' + school.abbreviation + ')' : school.school_name;
                    schoolSelect.appendChild(option);
                });
                console.log('✓ Schools dropdown populated');
            }
        } else {
            console.warn('No school data received, using fallback');
            loadFallbackSchools();
        }
        
    } catch (error) {
        console.error('Error loading dropdown data:', error);
        loadFallbackAdvisors();
        loadFallbackPositions();
        loadFallbackSchools();
    }
}

// ==================== FALLBACK FUNCTIONS ====================
function loadFallbackAdvisors() {
    console.log('Loading fallback advisors...');
    const advisorSelect = document.querySelector('select[name="advisor"]');
    if (!advisorSelect) return;
    
    advisorSelect.innerHTML = '<option value="" disabled selected>Select Advisor</option>';
    const advisors = [
        { value: 'JM L Dominguiano', text: 'Sir JM L Dominguiano' },
        { value: 'Carlo M Bautista', text: 'Sir Carlo M Bautista' },
        { value: 'James Lorenz Feraer Lesanque', text: 'Sir James Lorenz Feraer Lesanque' }
    ];
    
    advisors.forEach(advisor => {
        const option = document.createElement('option');
        option.value = advisor.value;
        option.textContent = advisor.text;
        advisorSelect.appendChild(option);
    });
}

function loadFallbackPositions() {
    console.log('Loading fallback positions...');
    const positionSelect = document.querySelector('select[name="position"]');
    if (!positionSelect) return;
    
    positionSelect.innerHTML = '<option value="" disabled selected>Select Position</option>';
    const positions = ['Graphic Designer', 'Developer', 'Analyst', 'Data Analyst', 'Network Technician', 'Technical Support'];
    
    positions.forEach(position => {
        const option = document.createElement('option');
        option.value = position;
        option.textContent = position;
        positionSelect.appendChild(option);
    });
}

function loadFallbackSchools() {
    console.log('Loading fallback schools...');
    const schoolSelect = document.querySelector('select[name="school"]');
    if (!schoolSelect) return;
    
    schoolSelect.innerHTML = '<option value="" disabled selected>Select School</option>';
    const schools = [
        { value: 'Kolehiyo ng Lungsod ng Dasmarinas', text: 'Kolehiyo ng Lungsod ng Dasmarinas (KLD)' },
        { value: 'National College of Science and Technology', text: 'National College of Science and Technology (NCST)' },
        { value: 'De La Salle University - Dasmarinas', text: 'De La Salle University - Dasmarinas (DLSU-D)' }
    ];
    
    schools.forEach(school => {
        const option = document.createElement('option');
        option.value = school.value;
        option.textContent = school.text;
        schoolSelect.appendChild(option);
    });
}

// ==================== FORGOT PASSWORD FUNCTIONS ====================

// Get view elements
const loginView = document.querySelector('.login-view');
const forgotPasswordView = document.getElementById('forgotPasswordView');
const resetCodeView = document.getElementById('resetCodeView');
const forgotLink = document.getElementById('forgotPasswordLink');
const backToLoginBtn = document.getElementById('backToLoginBtn');
const backToForgotBtn = document.getElementById('backToForgotBtn');
const switchToResetBtn = document.getElementById('switchToResetBtn');
const switchToRequestBtn = document.getElementById('switchToRequestBtn');

// Only add event listeners if elements exist
if (forgotLink) {
    forgotLink.addEventListener('click', function(e) {
        e.preventDefault();
        if (loginView) loginView.classList.add('hidden');
        if (forgotPasswordView) forgotPasswordView.classList.remove('hidden');
        if (resetCodeView) resetCodeView.classList.add('hidden');
    });
}

if (backToLoginBtn) {
    backToLoginBtn.addEventListener('click', function() {
        if (forgotPasswordView) forgotPasswordView.classList.add('hidden');
        if (resetCodeView) resetCodeView.classList.add('hidden');
        if (loginView) loginView.classList.remove('hidden');
        clearForgotInputs();
    });
}

if (backToForgotBtn) {
    backToForgotBtn.addEventListener('click', function() {
        if (resetCodeView) resetCodeView.classList.add('hidden');
        if (forgotPasswordView) forgotPasswordView.classList.remove('hidden');
        clearResetInputs();
    });
}

if (switchToResetBtn) {
    switchToResetBtn.addEventListener('click', function(e) {
        e.preventDefault();
        if (forgotPasswordView) forgotPasswordView.classList.add('hidden');
        if (resetCodeView) resetCodeView.classList.remove('hidden');
    });
}

if (switchToRequestBtn) {
    switchToRequestBtn.addEventListener('click', function(e) {
        e.preventDefault();
        if (resetCodeView) resetCodeView.classList.add('hidden');
        if (forgotPasswordView) forgotPasswordView.classList.remove('hidden');
    });
}

function clearForgotInputs() {
    const resetEmail = document.getElementById('resetEmailInput');
    const resetMessage = document.getElementById('resetMessage');
    if (resetEmail) resetEmail.value = '';
    if (resetMessage) {
        resetMessage.className = 'message-box';
        resetMessage.style.display = 'none';
    }
}

function clearResetInputs() {
    const resetEmailCode = document.getElementById('resetEmailCode');
    const resetCode = document.getElementById('resetCode');
    const newPassword = document.getElementById('newPassword');
    const confirmPassword = document.getElementById('confirmPassword');
    const resetCodeMessage = document.getElementById('resetCodeMessage');
    
    if (resetEmailCode) resetEmailCode.value = '';
    if (resetCode) resetCode.value = '';
    if (newPassword) newPassword.value = '';
    if (confirmPassword) confirmPassword.value = '';
    if (resetCodeMessage) {
        resetCodeMessage.className = 'message-box';
        resetCodeMessage.style.display = 'none';
    }
}

// Submit reset request
const submitRequestBtn = document.getElementById('submitResetRequestBtn');
if (submitRequestBtn) {
    submitRequestBtn.addEventListener('click', async function() {
        const email = document.getElementById('resetEmailInput')?.value;
        const messageDiv = document.getElementById('resetMessage');
        
        if (!email) {
            if (messageDiv) {
                messageDiv.textContent = 'Please enter your email address';
                messageDiv.className = 'message-box error';
                messageDiv.style.display = 'block';
            }
            return;
        }
        
        submitRequestBtn.disabled = true;
        submitRequestBtn.textContent = 'Sending...';
        
        try {
            const response = await fetch('../php/request_password_reset.php', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email: email })
            });
            
            const data = await response.json();
            
            if (data.success) {
                if (messageDiv) {
                    messageDiv.textContent = data.message;
                    messageDiv.className = 'message-box success';
                    messageDiv.style.display = 'block';
                }
                
                // Switch to reset code form after 2 seconds
                setTimeout(() => {
                    if (forgotPasswordView) forgotPasswordView.classList.add('hidden');
                    if (resetCodeView) resetCodeView.classList.remove('hidden');
                    clearForgotInputs();
                    const resetEmailCodeField = document.getElementById('resetEmailCode');
                    if (resetEmailCodeField) resetEmailCodeField.value = email;
                }, 2000);
            } else {
                if (messageDiv) {
                    messageDiv.textContent = data.message;
                    messageDiv.className = 'message-box error';
                    messageDiv.style.display = 'block';
                }
            }
        } catch (error) {
            console.error('Error:', error);
            if (messageDiv) {
                messageDiv.textContent = 'Error connecting to server. Please try again.';
                messageDiv.className = 'message-box error';
                messageDiv.style.display = 'block';
            }
        } finally {
            submitRequestBtn.disabled = false;
            submitRequestBtn.textContent = 'Send Request';
        }
    });
}

// Submit password reset with code
const submitResetBtn = document.getElementById('submitPasswordResetBtn');
if (submitResetBtn) {
    submitResetBtn.addEventListener('click', async function() {
        const email = document.getElementById('resetEmailCode')?.value;
        const code = document.getElementById('resetCode')?.value;
        const newPassword = document.getElementById('newPassword')?.value;
        const confirmPassword = document.getElementById('confirmPassword')?.value;
        const messageDiv = document.getElementById('resetCodeMessage');
        
        if (!email || !code || !newPassword || !confirmPassword) {
            if (messageDiv) {
                messageDiv.textContent = 'Please fill in all fields';
                messageDiv.className = 'message-box error';
                messageDiv.style.display = 'block';
            }
            return;
        }
        
        if (newPassword !== confirmPassword) {
            if (messageDiv) {
                messageDiv.textContent = 'Passwords do not match';
                messageDiv.className = 'message-box error';
                messageDiv.style.display = 'block';
            }
            return;
        }
        
        if (newPassword.length < 6) {
            if (messageDiv) {
                messageDiv.textContent = 'Password must be at least 6 characters';
                messageDiv.className = 'message-box error';
                messageDiv.style.display = 'block';
            }
            return;
        }
        
        submitResetBtn.disabled = true;
        submitResetBtn.textContent = 'Resetting...';
        
        try {
            const response = await fetch('../php/reset_password_with_code.php', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email: email, code: code, new_password: newPassword })
            });
            
            const data = await response.json();
            
            if (data.success) {
                if (messageDiv) {
                    messageDiv.textContent = data.message;
                    messageDiv.className = 'message-box success';
                    messageDiv.style.display = 'block';
                }
                
                // Go back to login after 2 seconds
                setTimeout(() => {
                    if (resetCodeView) resetCodeView.classList.add('hidden');
                    if (loginView) loginView.classList.remove('hidden');
                    clearResetInputs();
                }, 2000);
            } else {
                if (messageDiv) {
                    messageDiv.textContent = data.message;
                    messageDiv.className = 'message-box error';
                    messageDiv.style.display = 'block';
                }
            }
        } catch (error) {
            console.error('Error:', error);
            if (messageDiv) {
                messageDiv.textContent = 'Error connecting to server. Please try again.';
                messageDiv.className = 'message-box error';
                messageDiv.style.display = 'block';
            }
        } finally {
            submitResetBtn.disabled = false;
            submitResetBtn.textContent = 'Reset Password';
        }
    });
}

// ==================== LOGIN FORM ====================
const loginForm = document.querySelector('.login-view form');
if (loginForm) {
    loginForm.addEventListener('submit', async function(e) {
        e.preventDefault();
        
        const email = this.querySelector('input[type="email"]').value;
        const password = this.querySelector('input[type="password"]').value;
        
        if (!email || !password) {
            showNotification('Please enter both email and password', 'error');
            return;
        }
        
        const submitBtn = this.querySelector('button[type="submit"]');
        const originalText = submitBtn.textContent;
        submitBtn.textContent = 'Logging in...';
        submitBtn.disabled = true;
        
        try {
            const formData = new URLSearchParams();
            formData.append('email', email);
            formData.append('password', password);
            
            const response = await fetch('../php/login.php', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: formData
            });
            
            const data = await response.json();
            console.log('Login response:', data);
            
            if (data.success) {
                showNotification('Login successful! Redirecting...', 'success');
                
                if (idleTimer) clearTimeout(idleTimer);
                
                setTimeout(() => {
                    window.location.href = data.redirect;
                }, 500);
            } else {
                showNotification(data.message || 'Invalid email or password', 'error');
                submitBtn.disabled = false;
                submitBtn.textContent = originalText;
            }
        } catch (error) {
            console.error('Login error:', error);
            showNotification('Connection error: ' + error.message, 'error');
            submitBtn.disabled = false;
            submitBtn.textContent = originalText;
        }
    });
}

// ==================== REGISTER FORM ====================
const registerForm = document.querySelector('.register-view form');
if (registerForm) {
    registerForm.addEventListener('submit', async function(e) {
        e.preventDefault();
        
        const full_name = this.querySelector('input[placeholder="Full Name"]').value;
        const username = full_name.toLowerCase().replace(/\s+/g, '_').replace(/[^a-z0-9_]/g, '').substring(0, 20) + '_' + Math.floor(Math.random() * 1000);
        const advisor = this.querySelector('select[name="advisor"]').value;
        const position = this.querySelector('select[name="position"]').value;
        const school = this.querySelector('select[name="school"]').value;
        const email = this.querySelector('input[type="email"]').value;
        const password = this.querySelectorAll('input[type="password"]')[0].value;
        
        if (!full_name || !advisor || !position || !school || !email || !password) {
            showNotification('Please fill in all fields', 'error');
            return;
        }
        
        const submitBtn = this.querySelector('button[type="submit"]');
        const originalText = submitBtn.textContent;
        submitBtn.textContent = 'Registering...';
        submitBtn.disabled = true;
        
        try {
            const formData = new FormData();
            formData.append('full_name', full_name);
            formData.append('username', username);
            formData.append('advisor', advisor);
            formData.append('position', position);
            formData.append('school', school);
            formData.append('email', email);
            formData.append('password', password);
            
            const response = await fetch('../php/register.php', {
                method: 'POST',
                body: formData
            });
            
            const data = await response.json();
            
            if (data.success) {
                showNotification('Registration successful! Please login.', 'success');
                document.querySelector('.register-view').classList.add('hidden');
                document.querySelector('.login-view').classList.remove('hidden');
                this.reset();
                const loginEmail = document.querySelector('.login-view input[type="email"]');
                if (loginEmail) loginEmail.value = email;
            } else {
                showNotification('Registration failed: ' + (data.message || 'Unknown error'), 'error');
            }
        } catch (error) {
            console.error('Registration error:', error);
            showNotification('Connection error: ' + error.message, 'error');
        } finally {
            submitBtn.textContent = originalText;
            submitBtn.disabled = false;
        }
    });
}

// ==================== INITIALIZATION ====================
document.addEventListener('DOMContentLoaded', function() {
    console.log('DOM loaded, initializing...');
    
    trackUserActivity();
    resetIdleTimer();
    
    const idleScreen = document.getElementById('idleScreen');
    if (idleScreen) {
        idleScreen.addEventListener('click', function() {
            this.classList.add('hidden');
            document.getElementById('loginScreen').classList.remove('hidden');
            loadDropdownData();
            resetIdleTimer();
        });
    }
    
    const registerTrigger = document.querySelector('.register-trigger');
    if (registerTrigger) {
        registerTrigger.addEventListener('click', function(e) {
            e.preventDefault();
            document.querySelector('.login-view').classList.add('hidden');
            document.querySelector('.register-view').classList.remove('hidden');
            loadDropdownData();
            resetIdleTimer();
        });
    }
    
    const loginTrigger = document.querySelector('.login-trigger');
    if (loginTrigger) {
        loginTrigger.addEventListener('click', function(e) {
            e.preventDefault();
            document.querySelector('.register-view').classList.add('hidden');
            document.querySelector('.login-view').classList.remove('hidden');
            resetIdleTimer();
        });
    }
});

// Add CSS animations for notifications
const style = document.createElement('style');
style.textContent = `
    @keyframes slideIn {
        from { transform: translateX(100%); opacity: 0; }
        to { transform: translateX(0); opacity: 1; }
    }
    @keyframes slideOut {
        from { transform: translateX(0); opacity: 1; }
        to { transform: translateX(100%); opacity: 0; }
    }
`;
document.head.appendChild(style);

// Global error handler
window.addEventListener('error', function(e) {
    console.error('Global error:', e.error || e.message);
});