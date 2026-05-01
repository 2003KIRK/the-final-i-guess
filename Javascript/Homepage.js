// ==================== SYSTEM START ====================
console.log('🔥 HOMEPAGE.JS STARTED - ENHANCED VERSION');

// API Helper with cache prevention
const API_BASE_URL = '/TESDA-ATTENDANCE/php/';

async function apiFetch(endpoint, options = {}) {
    const url = `${API_BASE_URL}${endpoint}?_=${Date.now()}`;
    const defaultOptions = {
        headers: {
            'Content-Type': 'application/json',
            'Cache-Control': 'no-cache, no-store, must-revalidate',
            'Pragma': 'no-cache',
            'Expires': '0'
        }
    };
    
    try {
        const response = await fetch(url, { ...defaultOptions, ...options });
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        return await response.json();
    } catch (error) {
        console.error('API Error:', error);
        throw error;
    }
}

// ==================== DOM CONTENT LOADED ====================
document.addEventListener('DOMContentLoaded', function() {
    console.log('✅ DOM loaded');

    debugElements();
    checkLoginStatus();
    loadDashboardData();
    initLanguageToggle();
    startLiveTime();
    setupNavigation();
    
    // Initialize attendance module
    initAttendanceModule();
    
    // Initialize notification bell
    initStudentNotificationBell();
    loadStudentNotifications();
    
    // ==================== ADD THIS LINE ====================
    loadRequirementsStatus();  // This will load the requirements status on page load
    // ======================================================

    // Auto-refresh notifications every 30 seconds
    setInterval(() => {
        loadStudentNotifications();
    }, 30000);
});
// ==================== GLOBAL ====================
let currentUser = null;
let attendanceRefreshInterval = null;
let isRecordingAttendance = false; // Prevent double submissions

// ==================== DEBUG ====================
function debugElements() {
    console.log('--- DEBUG ---');
    console.log('Sidebar:', !!document.querySelector('.sidebar'));
    console.log('Sections:', document.querySelectorAll('.content-section').length);
}

// ==================== NAVIGATION ====================
function setupNavigation() {
    const sidebar = document.querySelector('.sidebar');

    if (!sidebar) {
        console.error('❌ Sidebar not found');
        return;
    }

    sidebar.addEventListener('click', function(e) {
        const li = e.target.closest('li');
        if (!li) return;

        const page = li.getAttribute('data-page');
        if (!page) return;

        // Handle logout directly without going through navigateTo
        if (page === 'logout') {
            logout();
            return;
        }

        navigateTo(page);
    });
}
function navigateTo(page) {
    console.log('➡️ Navigate:', page);

    // Handle logout FIRST before trying to find sections
    if (page === 'logout') {
        logout();
        return;
    }

    // Active state
    document.querySelectorAll('.sidebar li').forEach(li => li.classList.remove('active'));
    document.querySelectorAll(`[data-page="${page}"]`).forEach(li => li.classList.add('active'));

    // Hide all
    document.querySelectorAll('.content-section').forEach(sec => sec.style.display = 'none');

    const targetId = page === 'attendance-time' ? 'attendance-content' : page + '-content';
    const section = document.getElementById(targetId);

    if (!section) {
        console.error('❌ Section not found:', targetId);
        return;
    }

    section.style.display = 'block';

    switch(page) {
        case 'home':
            loadDashboardData();
            refreshHomeSummary();
            break;

        case 'schedule':
            loadScheduleScript();
            break;

        case 'attendance-time':
            loadAttendance();
            break;

        case 'profile':
            loadProfileData();
            break;

        case 'supervisor':
            loadSupervisorData();
            break;
    }
}
// ==================== LOGIN ====================
async function checkLoginStatus() {
    try {
        const data = await apiFetch('get_session.php');
        if (!data.logged_in) {
            window.location.href = '/TESDA-ATTENDANCE/html/IDLE_home.html';
            return;
        }
        currentUser = data;
        updateUsernameDisplays(data.full_name);
    } catch (error) {
        console.error('Login check error:', error);
        window.location.href = '/TESDA-ATTENDANCE/html/IDLE_home.html';
    }
}

// ==================== DASHBOARD ====================// ==================== DASHBOARD ====================
async function loadDashboardData() {
    try {
        const data = await apiFetch('get_dashboard_data.php');
        if (data.success) {
            updateDashboardUI(data);
        }
    } catch (err) {
        console.error('Dashboard error:', err);
    }
}

function updateDashboardUI(data) {
    updateUsernameDisplays(data.user.full_name);
    document.getElementById('required-hours').innerHTML = `${data.summary.required} <small>hrs</small>`;
    document.getElementById('completed-hours').innerHTML = `${data.summary.completed} <small>hrs</small>`;
    document.getElementById('remaining-hours').innerHTML = `${data.summary.remaining} <small>hrs</small>`;
}

// ==================== UPDATE HOURS DISPLAY (NEW FUNCTION) ====================
function updateHoursDisplay(data) {
    const requiredEl = document.getElementById('required-hours');
    const completedEl = document.getElementById('completed-hours');
    const remainingEl = document.getElementById('remaining-hours');
    
    if (requiredEl && completedEl && remainingEl) {
        // Get required hours from database (from root level, not inside summary)
        let required = 500; // Default fallback
        if (data && data.required_hours) {
            required = data.required_hours;
        } else if (data && data.summary && data.summary.required_hours) {
            required = data.summary.required_hours;
        }
        
        // Get completed hours from attendance summary
        let completed = 0;
        if (data && data.summary && data.summary.total_hours_rendered) {
            completed = data.summary.total_hours_rendered;
        }
        
        // Calculate remaining
        let remaining = Math.max(0, required - completed);
        
        // Update displays
        requiredEl.innerHTML = Math.floor(required) + ' <small>hrs</small>';
        completedEl.innerHTML = Math.floor(completed) + ' <small>hrs</small>';
        remainingEl.innerHTML = Math.floor(remaining) + ' <small>hrs</small>';
        
        console.log(`Hours updated: Required=${required}, Completed=${completed}, Remaining=${remaining}`);
    }
}
// ==================== REFRESH HOME SUMMARY ====================
// ==================== REFRESH HOME SUMMARY ====================
async function refreshHomeSummary() {
    try {
        const data = await apiFetch('get_attendance.php');
        
        if (data.success && data.summary) {
            // Update home page summary cards
            const totalDaysEl = document.getElementById('total-days-worked');
            const totalHoursEl = document.getElementById('total-hours-rendered');
            const attendanceRateEl = document.getElementById('attendance-rate');
            const lateCountEl = document.getElementById('late-count');
            
            if (totalDaysEl) totalDaysEl.textContent = data.summary.total_days_worked;
            if (totalHoursEl) totalHoursEl.textContent = data.summary.total_hours_formatted;
            if (attendanceRateEl) attendanceRateEl.textContent = data.summary.attendance_rate + '%';
            if (lateCountEl) lateCountEl.textContent = data.summary.late_count;
            
            // Use required hours from database (data.required_hours from get_attendance.php)
            const required = data.required_hours || 500;
            const completed = data.summary.total_hours_rendered || 0;
            const remaining = Math.max(0, required - completed);
            
            // Update OJT hours display
            const requiredEl = document.getElementById('required-hours');
            const completedEl = document.getElementById('completed-hours');
            const remainingEl = document.getElementById('remaining-hours');
            
            if (requiredEl) requiredEl.innerHTML = Math.floor(required) + ' <small>hrs</small>';
            if (completedEl) completedEl.innerHTML = Math.floor(completed) + ' <small>hrs</small>';
            if (remainingEl) remainingEl.innerHTML = Math.floor(remaining) + ' <small>hrs</small>';
            
            console.log(`📊 Home Summary: Required=${required}, Completed=${completed}, Remaining=${remaining}`);
            
            // Update recent records
            if (data.logs && data.logs.length > 0) {
                const recentBody = document.getElementById('recent-records');
                if (recentBody) {
                    let html = '';
                    const recentLogs = data.logs.slice(0, 5);
                    recentLogs.forEach(log => {
                        let hoursDisplay = '—';
                        if (log.total_hours_rendered && log.total_hours_rendered > 0) {
                            const hours = Math.floor(log.total_hours_rendered);
                            const minutes = Math.round((log.total_hours_rendered - hours) * 60);
                            hoursDisplay = `${hours}h ${minutes}m`;
                        } else if (log.time_in && log.time_out) {
                            const time_in = new Date('1970-01-01T' + log.time_in);
                            const time_out = new Date('1970-01-01T' + log.time_out);
                            const mins = (time_out - time_in) / 60000;
                            const hrs = Math.floor(mins / 60);
                            const minsRemain = Math.round(mins % 60);
                            if (hrs > 0 || minsRemain > 0) {
                                hoursDisplay = `${hrs}h ${minsRemain}m`;
                            }
                        }
                        
                        let statusClass = '';
                        if (log.status === 'Late') statusClass = 'status-late-badge';
                        else if (log.status === 'On Time') statusClass = 'status-ontime-badge';
                        else if (log.status && log.status.includes('Completed')) statusClass = 'status-completed-badge';
                        
                        html += `
                             <tr>
                                <td>${formatDateShort(log.log_date)}</td>
                                <td>${log.time_in_formatted || '—'}</td>
                                <td>${log.time_out_formatted || '—'}</td>
                                <td>${hoursDisplay}</td>
                                <td><span class="${statusClass}">${log.status || '—'}</span></td>
                             </tr>
                        `;
                    });
                    recentBody.innerHTML = html;
                }
            }
        }
    } catch (error) {
        console.error('Error refreshing home summary:', error);
    }
}

// ==================== FORMAT DATE SHORT ====================
function formatDateShort(dateString) {
    if (!dateString) return '—';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric' });
}

// ==================== PROFILE DATA ====================
// ==================== PROFILE FUNCTIONS ====================

// ==================== PROFILE FUNCTIONS ====================

// Load profile data
async function loadProfileData() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_session.php');
        const data = await response.json();
        
        console.log('Profile data:', data);
        
        if (data.logged_in) {
            document.getElementById('profile-fullname').textContent = data.full_name || 'Not set';
            document.getElementById('profile-email').textContent = data.email || 'Not set';
            document.getElementById('profile-school').textContent = data.school || 'Not set';
            document.getElementById('profile-position').textContent = data.position || 'Not set';
            document.getElementById('profile-supervisor').textContent = data.supervisor_name || 'Not assigned';
            document.getElementById('profile-required-hours').textContent = (data.required_hours || '500') + ' hrs';
            
            // Store original values for edit
            window.profileData = data;
            
            // Load dropdowns for edit
            await loadSchoolsDropdown();
            await loadPositionsDropdown();
            await loadAdvisorsDropdown();
        }
    } catch (error) {
        console.error('Error loading profile:', error);
    }
}

// Load schools dropdown
async function loadSchoolsDropdown() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_schools.php');
        const data = await response.json();
        
        if (data.success && data.data) {
            const select = document.getElementById('edit-school');
            if (select) {
                select.innerHTML = '<option value="">Select School</option>';
                data.data.forEach(school => {
                    const option = document.createElement('option');
                    option.value = school.school_name;
                    option.textContent = school.abbreviation ? school.school_name + ' (' + school.abbreviation + ')' : school.school_name;
                    if (window.profileData && window.profileData.school === school.school_name) {
                        option.selected = true;
                    }
                    select.appendChild(option);
                });
            }
        }
    } catch (error) {
        console.error('Error loading schools:', error);
    }
}

// Load positions dropdown
async function loadPositionsDropdown() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_positions.php');
        const data = await response.json();
        
        if (data.success && data.data) {
            const select = document.getElementById('edit-position');
            if (select) {
                select.innerHTML = '<option value="">Select Position</option>';
                data.data.forEach(position => {
                    const option = document.createElement('option');
                    option.value = position.position_name;
                    option.textContent = position.position_name;
                    if (window.profileData && window.profileData.position === position.position_name) {
                        option.selected = true;
                    }
                    select.appendChild(option);
                });
            }
        }
    } catch (error) {
        console.error('Error loading positions:', error);
    }
}

// Load advisors dropdown
async function loadAdvisorsDropdown() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_advisors.php');
        const data = await response.json();
        
        if (data.success && data.data) {
            const select = document.getElementById('edit-supervisor');
            if (select) {
                select.innerHTML = '<option value="">Select Supervisor</option>';
                data.data.forEach(advisor => {
                    const option = document.createElement('option');
                    option.value = advisor.full_name;
                    option.textContent = advisor.title ? advisor.title + ' ' + advisor.full_name : advisor.full_name;
                    if (window.profileData && window.profileData.advisor === advisor.full_name) {
                        option.selected = true;
                    }
                    select.appendChild(option);
                });
            }
        }
    } catch (error) {
        console.error('Error loading advisors:', error);
    }
}

// Edit profile mode
function editProfile() {
    const profileView = document.getElementById('profileView');
    const profileEditView = document.getElementById('profileEditView');
    
    if (profileView) profileView.style.display = 'none';
    if (profileEditView) profileEditView.style.display = 'block';
    
    // Fill edit form with current values
    const fullnameInput = document.getElementById('edit-fullname');
    const emailInput = document.getElementById('edit-email');
    
    if (fullnameInput) fullnameInput.value = window.profileData?.full_name || '';
    if (emailInput) emailInput.value = window.profileData?.email || '';
}

// Cancel edit profile
function cancelEditProfile() {
    const profileView = document.getElementById('profileView');
    const profileEditView = document.getElementById('profileEditView');
    const messageDiv = document.getElementById('profile-message');
    
    if (profileView) profileView.style.display = 'flex';
    if (profileEditView) profileEditView.style.display = 'none';
    if (messageDiv) messageDiv.style.display = 'none';
}

// Save profile changes
async function saveProfile() {
    const full_name = document.getElementById('edit-fullname')?.value || '';
    const email = document.getElementById('edit-email')?.value || '';
    const school = document.getElementById('edit-school')?.value || '';
    const position = document.getElementById('edit-position')?.value || '';
    const advisor = document.getElementById('edit-supervisor')?.value || '';
    const messageDiv = document.getElementById('profile-message');
    
    if (!full_name || !email) {
        if (messageDiv) {
            messageDiv.textContent = 'Name and email are required';
            messageDiv.className = 'profile-message error';
            messageDiv.style.display = 'block';
        }
        return;
    }
    
    const saveBtn = document.querySelector('.btn-save');
    const originalText = saveBtn?.innerHTML;
    if (saveBtn) {
        saveBtn.disabled = true;
        saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
    }
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/update_profile.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                full_name: full_name,
                email: email,
                school: school,
                position: position,
                advisor: advisor
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            if (messageDiv) {
                messageDiv.textContent = 'Profile updated successfully!';
                messageDiv.className = 'profile-message success';
                messageDiv.style.display = 'block';
            }
            
            // Reload profile data
            setTimeout(() => {
                loadProfileData();
                cancelEditProfile();
                // Also update header
                updateUsernameDisplays(full_name);
            }, 1500);
        } else {
            if (messageDiv) {
                messageDiv.textContent = data.message || 'Error updating profile';
                messageDiv.className = 'profile-message error';
                messageDiv.style.display = 'block';
            }
        }
    } catch (error) {
        console.error('Error saving profile:', error);
        if (messageDiv) {
            messageDiv.textContent = 'Error connecting to server';
            messageDiv.className = 'profile-message error';
            messageDiv.style.display = 'block';
        }
    } finally {
        if (saveBtn) {
            saveBtn.disabled = false;
            saveBtn.innerHTML = originalText;
        }
    }
}
// ==================== SUPERVISOR DATA ====================
// Load supervisor data
async function loadSupervisorData() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_session.php');
        const data = await response.json();
        
        console.log('Supervisor data:', data);
        
        // Check if elements exist before setting
        const nameEl = document.getElementById('supervisor-name');
        const titleEl = document.getElementById('supervisor-title');
        const emailEl = document.getElementById('supervisor-email');
        const deptEl = document.getElementById('supervisor-department');
        const contactEl = document.getElementById('supervisor-contact');
        
        if (nameEl) nameEl.textContent = data.supervisor_name || 'Not assigned';
        if (titleEl) titleEl.textContent = data.supervisor_title || 'Not set';
        if (emailEl) emailEl.textContent = data.supervisor_email || 'Not available';
        if (deptEl) deptEl.textContent = data.supervisor_department || 'Not available';
        if (contactEl) contactEl.textContent = 'N/A';
        
    } catch (error) {
        console.error('Error loading supervisor:', error);
    }
}
// ==================== USERNAME ====================
function updateUsernameDisplays(name) {
    const ids = ['username-display','sidebar-username'];
    ids.forEach(id => {
        const el = document.getElementById(id);
        if (el) el.textContent = name;
    });
    const title = document.getElementById('dashboard-title');
    if (title) title.innerHTML = `${name}, Dashboard`;
}

// ==================== SCHEDULE ====================
function loadScheduleScript() {
    if (window.scheduleJsLoaded) {
        if (window.refreshScheduleData) {
            window.refreshScheduleData();
        }
        return;
    }
    const script = document.createElement('script');
    script.src = '/TESDA-ATTENDANCE/Javascript/schedule.js';
    script.onload = () => {
        window.scheduleJsLoaded = true;
        if (window.initializeSchedule) {
            window.initializeSchedule();
        }
    };
    document.head.appendChild(script);
}
// ==================== NOTIFICATION FUNCTIONS ====================

// Global variables
let isNotificationOpen = false;

// Close notification dropdown
function closeNotificationDropdown() {
    const dropdown = document.getElementById('studentNotificationDropdown');
    if (dropdown) {
        dropdown.style.display = 'none';
    }
    isNotificationOpen = false;
}

// Load student notifications
async function loadStudentNotifications() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_student_notifications.php');
        const data = await response.json();
        
        console.log('Student notifications:', data);
        
        const notificationList = document.getElementById('studentNotificationList');
        const notificationCount = document.getElementById('studentNotificationCount');
        
        if (!notificationList) return;
        
        if (data.success && data.notifications) {
            const unreadCount = data.notifications.filter(n => !n.is_read).length;
            if (notificationCount) notificationCount.textContent = unreadCount;
            
            if (data.notifications.length === 0) {
                notificationList.innerHTML = '<div class="notification-item">✨ No new notifications</div>';
                return;
            }
            
            let html = '';
            data.notifications.forEach(notif => {
                let icon = '📋';
                if (notif.message.includes('approved')) icon = '✅';
                if (notif.message.includes('rejected')) icon = '❌';
                if (notif.message.includes('uploaded')) icon = '📎';
                
                html += `
                    <div class="notification-item ${!notif.is_read ? 'unread' : ''}" onclick="markNotificationRead(${notif.id})">
                        <div class="notification-message">${icon} ${notif.message}</div>
                        <div class="notification-date">${formatNotificationDate(notif.created_at)}</div>
                    </div>
                `;
            });
            notificationList.innerHTML = html;
        }
    } catch (error) {
        console.error('Error loading notifications:', error);
        const notificationList = document.getElementById('studentNotificationList');
        if (notificationList) {
            notificationList.innerHTML = '<div class="notification-item">⚠️ Error loading notifications</div>';
        }
    }
}

// Mark single notification as read
async function markNotificationRead(notificationId) {
    try {
        await fetch('/TESDA-ATTENDANCE/php/mark_notification_read.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ notification_id: notificationId })
        });
        loadStudentNotifications();
        const countEl = document.getElementById('studentNotificationCount');
        if (countEl) {
            const current = parseInt(countEl.textContent) || 0;
            if (current > 0) countEl.textContent = current - 1;
        }
    } catch (error) {
        console.error('Error marking notification read:', error);
    }
}

// Mark all notifications as read
async function markAllStudentNotificationsRead() {
    try {
        await fetch('/TESDA-ATTENDANCE/php/mark_all_notifications_read.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' }
        });
        loadStudentNotifications();
        const countEl = document.getElementById('studentNotificationCount');
        if (countEl) countEl.textContent = '0';
    } catch (error) {
        console.error('Error marking all read:', error);
    }
}

// Initialize notification bell (no overlay)
function initStudentNotificationBell() {
    const bell = document.getElementById('studentNotificationBell');
    const dropdown = document.getElementById('studentNotificationDropdown');
    
    if (bell) {
        bell.addEventListener('click', function(e) {
            e.stopPropagation();
            if (dropdown) {
                const isVisible = dropdown.style.display === 'block';
                if (isVisible) {
                    dropdown.style.display = 'none';
                    isNotificationOpen = false;
                } else {
                    dropdown.style.position = 'fixed';
                    dropdown.style.top = '100px';
                    dropdown.style.right = '20px';
                    dropdown.style.width = '350px';
                    dropdown.style.maxWidth = 'calc(100vw - 40px)';
                    dropdown.style.backgroundColor = 'white';
                    dropdown.style.borderRadius = '12px';
                    dropdown.style.boxShadow = '0 10px 40px rgba(0,0,0,0.2)';
                    dropdown.style.zIndex = '9999';
                    dropdown.style.display = 'block';
                    isNotificationOpen = true;
                    loadStudentNotifications();
                }
            }
        });
    }
    
    // Close dropdown when clicking outside
    document.addEventListener('click', function(e) {
        const bell = document.getElementById('studentNotificationBell');
        const dropdown = document.getElementById('studentNotificationDropdown');
        if (dropdown && dropdown.style.display === 'block') {
            if (!bell.contains(e.target) && !dropdown.contains(e.target)) {
                dropdown.style.display = 'none';
                isNotificationOpen = false;
            }
        }
    });
}

// Format notification date
function formatNotificationDate(dateString) {
    const date = new Date(dateString);
    const now = new Date();
    const diffMs = now - date;
    const diffMins = Math.floor(diffMs / 60000);
    const diffHours = Math.floor(diffMs / 3600000);
    const diffDays = Math.floor(diffMs / 86400000);
    
    if (diffMins < 1) return 'Just now';
    if (diffMins < 60) return `${diffMins} min ago`;
    if (diffHours < 24) return `${diffHours} hour${diffHours > 1 ? 's' : ''} ago`;
    return `${diffDays} day${diffDays > 1 ? 's' : ''} ago`;
}

// ==================== REQUIREMENTS FUNCTIONS ====================
// Trigger file upload
function triggerFileUpload(type) {
    console.log('🎯 Trigger upload for type:', type);
    const fileInput = document.getElementById(`${type}-file`);
    if (fileInput) {
        fileInput.click();
        fileInput.onchange = () => {
            console.log(`📁 File selected for ${type}:`, fileInput.files[0]?.name);
            if (fileInput.files[0]) {
                uploadFile(type, fileInput.files[0]);
            }
        };
    } else {
        console.error(`File input not found for: ${type}-file`);
    }
}
async function uploadFile(type, file) {
    if (!file) return;
    
    const messageDiv = document.getElementById('upload-message');
    const uploadBtn = document.querySelector(`#${type}-card .upload-btn`);
    const originalText = uploadBtn.innerHTML;
    
    // Validate file size (max 5MB)
    const maxSize = 5 * 1024 * 1024;
    if (file.size > maxSize) {
        showUploadMessage('File too large! Maximum size is 5MB.', 'error');
        return;
    }
    
    // Validate file type
    const allowedExtensions = ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'];
    const fileExt = file.name.split('.').pop().toLowerCase();
    if (!allowedExtensions.includes(fileExt)) {
        showUploadMessage('Invalid file type! Please upload PDF, DOC, DOCX, JPG, or PNG files.', 'error');
        return;
    }
    
    uploadBtn.disabled = true;
    uploadBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Uploading...';
    
    const formData = new FormData();
    formData.append('file', file);
    formData.append('type', type);
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/upload_requirement.php', {
            method: 'POST',
            body: formData
        });
        
        // First get the raw text to debug
        const rawText = await response.text();
        console.log('Raw server response:', rawText);
        
        // Try to parse as JSON
        let data;
        try {
            data = JSON.parse(rawText);
        } catch (e) {
            console.error('Failed to parse JSON. Server returned HTML error.');
            showUploadMessage('Server error. Please check if the upload directory exists.', 'error');
            return;
        }
        
        console.log('Upload response:', data);
        
        // In uploadFile function, after successful upload
if (data.success) {
    showUploadMessage(`${getRequirementName(type)} uploaded successfully! Awaiting advisor review.`, 'success');
    // Clear the file input
    const fileInput = document.getElementById(`${type}-file`);
    if (fileInput) fileInput.value = '';
    // Refresh the requirements status
    await loadRequirementsStatus();
}
    } catch (error) {
        console.error('Upload error:', error);
        showUploadMessage('Error uploading file. Please try again.', 'error');
    } finally {
        uploadBtn.disabled = false;
        uploadBtn.innerHTML = originalText;
    }
}

// Load requirements status
async function loadRequirementsStatus() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_requirements.php');
        const data = await response.json();
        
        console.log('Requirements status data:', data);
        
        if (data.success) {
            const requirements = ['endorsement', 'moa', 'intent'];
            requirements.forEach(req => {
                const requirement = data.requirements[req];
                const statusSpan = document.getElementById(`${req}-status`);
                const viewBtn = document.getElementById(`${req}-view-btn`);
                const uploadBtn = document.querySelector(`#${req}-card .upload-btn`);
                
                console.log(`Processing ${req}:`, requirement); // Debug
                
                if (requirement && requirement.file_path) {
                    // File exists - show file info and status
                    let statusText = '';
                    let statusClass = '';
                    
                    switch(requirement.status) {
                        case 'pending':
                            statusText = '📄 Pending Review - Waiting for advisor approval';
                            statusClass = 'pending';
                            break;
                        case 'approved':
                            statusText = '✅ Approved! Document has been verified';
                            statusClass = 'approved';
                            break;
                        case 'rejected':
                            statusText = '❌ Rejected - Please upload a new file';
                            statusClass = 'rejected';
                            break;
                        default:
                            statusText = `📄 ${requirement.file_name} (${requirement.status || 'Uploaded'})`;
                            statusClass = 'pending';
                    }
                    
                    if (statusSpan) {
                        statusSpan.innerHTML = statusText;
                        statusSpan.className = `file-status ${statusClass}`;
                        statusSpan.style.display = 'block';
                    }
                    if (viewBtn) {
                        viewBtn.style.display = 'inline-flex';
                        viewBtn.onclick = () => window.open(requirement.file_path, '_blank');
                    }
                    if (uploadBtn) {
                        uploadBtn.textContent = 'Re-Upload';
                    }
                } else {
                    // No file
                    if (statusSpan) {
                        statusSpan.innerHTML = 'No file uploaded';
                        statusSpan.className = 'file-status no-file';
                        statusSpan.style.display = 'block';
                    }
                    if (viewBtn) {
                        viewBtn.style.display = 'none';
                    }
                    if (uploadBtn) {
                        uploadBtn.textContent = 'Upload';
                    }
                }
            });
        }
    } catch (error) {
        console.error('Error loading requirements:', error);
    }
}
// View file - FIXED
function viewFile(type, filePath) {
    console.log('Viewing file:', type, filePath);
    
    if (filePath) {
        // Make sure the path is absolute
        let fullPath = filePath;
        if (!filePath.startsWith('http') && !filePath.startsWith('/TESDA-ATTENDANCE')) {
            fullPath = '/TESDA-ATTENDANCE/' + filePath.replace(/^\/+/, '');
        }
        console.log('Opening:', fullPath);
        window.open(fullPath, '_blank');
    } else {
        // Try to get the file path from the DOM or fetch again
        fetch('/TESDA-ATTENDANCE/php/get_requirements.php')
            .then(r => r.json())
            .then(data => {
                if (data.requirements && data.requirements[type] && data.requirements[type].file_path) {
                    window.open(data.requirements[type].file_path, '_blank');
                } else {
                    showNotification('File not found', 'error');
                }
            })
            .catch(err => {
                console.error('Error fetching file path:', err);
                showNotification('Error opening file', 'error');
            });
    }
}

// Get requirement name
function getRequirementName(type) {
    const names = {
        'endorsement': 'Endorsement Letter',
        'moa': 'Memorandum of Agreement',
        'intent': 'Letter of Intent'
    };
    return names[type] || type;
}

// Show upload message
function showUploadMessage(message, type) {
    const messageDiv = document.getElementById('upload-message');
    messageDiv.textContent = message;
    messageDiv.className = `upload-message ${type}`;
    messageDiv.style.display = 'block';
    
    setTimeout(() => {
        messageDiv.style.display = 'none';
    }, 5000);
}
// ==================== REQUIREMENTS FUNCTIONS ====================

// Load requirements status
async function loadRequirementsStatus() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_requirements.php');
        const data = await response.json();
        
        console.log('Requirements status data:', data);
        
        if (data.success) {
            // Update each requirement card
            const updateCard = (req, requirement) => {
                const statusSpan = document.getElementById(`${req}-status`);
                const viewBtn = document.getElementById(`${req}-view-btn`);
                const uploadBtn = document.querySelector(`#${req}-card .upload-btn`);
                
                if (requirement && requirement.file_path) {
                    // File exists
                    let statusText = '';
                    let statusClass = '';
                    
                    if (requirement.status === 'pending') {
                        statusText = '📄 Pending Review - Waiting for advisor';
                        statusClass = 'pending';
                    } else if (requirement.status === 'approved') {
                        statusText = '✅ Approved!';
                        statusClass = 'approved';
                    } else if (requirement.status === 'rejected') {
                        statusText = '❌ Rejected - Please upload again';
                        statusClass = 'rejected';
                    } else {
                        statusText = `📄 Uploaded (${requirement.status})`;
                        statusClass = 'pending';
                    }
                    
                    if (statusSpan) {
                        statusSpan.textContent = statusText;
                        statusSpan.className = `file-status ${statusClass}`;
                        statusSpan.style.display = 'block';
                    }
                    if (viewBtn) {
                        viewBtn.style.display = 'inline-flex';
                        viewBtn.onclick = () => window.open(requirement.file_path, '_blank');
                    }
                    if (uploadBtn) {
                        uploadBtn.textContent = 'Re-Upload';
                    }
                } else {
                    // No file
                    if (statusSpan) {
                        statusSpan.textContent = 'No file uploaded';
                        statusSpan.className = 'file-status no-file';
                        statusSpan.style.display = 'block';
                    }
                    if (viewBtn) {
                        viewBtn.style.display = 'none';
                    }
                    if (uploadBtn) {
                        uploadBtn.textContent = 'Upload';
                    }
                }
            };
            
            updateCard('endorsement', data.requirements.endorsement);
            updateCard('moa', data.requirements.moa);
            updateCard('intent', data.requirements.intent);
        }
    } catch (error) {
        console.error('Error loading requirements:', error);
    }
}

// Trigger file upload
function triggerFileUpload(type) {
    // Check if THIS SPECIFIC requirement is already approved
    const statusSpan = document.getElementById(`${type}-status`);
    if (statusSpan && statusSpan.textContent === 'Approved ✓') {
        showUploadMessage(`Your ${getRequirementName(type)} is already approved. You cannot upload a new file.`, 'error');
        return;
    }
    
    console.log('🎯 Trigger upload for type:', type);
    const fileInput = document.getElementById(`${type}-file`);
    if (fileInput && !fileInput.disabled) {
        fileInput.click();
        fileInput.onchange = () => {
            console.log(`📁 File selected for ${type}:`, fileInput.files[0]?.name);
            if (fileInput.files[0]) {
                uploadFile(type, fileInput.files[0]);
            }
        };
    } else {
        console.error(`File input not found or disabled for: ${type}-file`);
    }
}

// Upload file
async function uploadFile(type, file) {
    if (!file) return;
    
    const messageDiv = document.getElementById('upload-message');
    const uploadBtn = document.querySelector(`#${type}-card .upload-btn`);
    const originalText = uploadBtn.innerHTML;
    
    // Validate file size (max 5MB)
    const maxSize = 5 * 1024 * 1024;
    if (file.size > maxSize) {
        showUploadMessage('File too large! Maximum size is 5MB.', 'error');
        return;
    }
    
    // Validate file type
    const allowedExtensions = ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'];
    const fileExt = file.name.split('.').pop().toLowerCase();
    if (!allowedExtensions.includes(fileExt)) {
        showUploadMessage('Invalid file type! Please upload PDF, DOC, DOCX, JPG, or PNG files.', 'error');
        return;
    }
    
    uploadBtn.disabled = true;
    uploadBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Uploading...';
    
    const formData = new FormData();
    formData.append('file', file);
    formData.append('type', type);
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/upload_requirement.php', {
            method: 'POST',
            body: formData
        });
        
        const data = await response.json();
        console.log('Upload response:', data);
        
        if (data.success) {
            showUploadMessage(`${getRequirementName(type)} uploaded successfully! Awaiting advisor review.`, 'success');
            // Refresh the requirements status
            await loadRequirementsStatus();
        } else {
            showUploadMessage(data.message || 'Upload failed', 'error');
        }
    } catch (error) {
        console.error('Upload error:', error);
        showUploadMessage('Error uploading file. Please try again.', 'error');
    } finally {
        uploadBtn.disabled = false;
        uploadBtn.innerHTML = originalText;
    }
}

// Get requirement name
function getRequirementName(type) {
    const names = {
        'endorsement': 'Endorsement Letter',
        'moa': 'Memorandum of Agreement',
        'intent': 'Letter of Intent'
    };
    return names[type] || type;
}

// Show upload message
function showUploadMessage(message, type) {
    const messageDiv = document.getElementById('upload-message');
    messageDiv.textContent = message;
    messageDiv.className = `upload-message ${type}`;
    messageDiv.style.display = 'block';
    
    setTimeout(() => {
        messageDiv.style.display = 'none';
    }, 5000);
}
// ==================== ENHANCED ATTENDANCE SYSTEM ====================

// Initialize Attendance Module
function initAttendanceModule() {
    console.log('📊 Attendance module initializing...');
    
    // Load attendance logs
    loadAttendanceLogs();
    
    // Check today's status
    checkTodayAttendance();
    
    // Update button states
    updateAttendanceButtons();
    
    // Set up auto-refresh every 30 seconds
    if (attendanceRefreshInterval) {
        clearInterval(attendanceRefreshInterval);
    }
    attendanceRefreshInterval = setInterval(() => {
        const attendanceSection = document.getElementById('attendance-content');
        if (attendanceSection && attendanceSection.style.display !== 'none') {
            loadAttendanceLogs();
            checkTodayAttendance();
            updateAttendanceButtons();
        }
        const homeSection = document.getElementById('home-content');
        if (homeSection && homeSection.style.display !== 'none') {
            refreshHomeSummary();
        }
    }, 30000);
    
    console.log('✅ Attendance module ready');
}

// LOAD ATTENDANCE with summary
async function loadAttendance() {
    console.log('📊 Loading attendance with summary...');
    await loadAttendanceLogs();
}

async function loadAttendanceLogs() {
    try {
        const data = await apiFetch('get_attendance.php');
        console.log('📥 Attendance Data:', data);

        if (data.success) {
            renderAttendanceLogs(data.logs || []);
            if (data.summary) {
                updateAttendanceSummaryCards(data.summary);
            }
            window.attendanceSummary = data.summary;
            window.attendanceLogs = data.logs;
            updateRecentRecords(data.logs || []);
            refreshHomeSummary();
            return data;
        }
    } catch (error) {
        console.error('❌ Load error:', error);
        showNotification('Error loading attendance data', 'error');
    }
}

// RENDER ATTENDANCE TABLE
function renderAttendanceLogs(logs) {
    const tbody = document.getElementById('attendance-logs-body');
    if (!tbody) return;

    if (!logs || logs.length === 0) {
        tbody.innerHTML = `<tr><td colspan="6" style="text-align: center; padding: 40px;"><i class="fas fa-calendar-day"></i> No attendance records yet</td></tr>`;
        return;
    }

    let html = '';
    logs.forEach(log => {
        let rowClass = '';
        let statusBadgeClass = '';
        
        if (log.status === 'Late') {
            rowClass = 'late-row';
            statusBadgeClass = 'status-late';
        } else if (log.status === 'On Time') {
            statusBadgeClass = 'status-ontime';
        } else if (log.status && log.status.includes('Completed')) {
            statusBadgeClass = 'status-completed';
        }
        
        let hoursDisplay = '—';
        if (log.total_hours_rendered && log.total_hours_rendered > 0) {
            const hours = Math.floor(log.total_hours_rendered);
            const minutes = Math.round((log.total_hours_rendered - hours) * 60);
            hoursDisplay = `${hours}h ${minutes}m`;
        } else if (log.time_in && log.time_out) {
            const time_in = new Date('1970-01-01T' + log.time_in);
            const time_out = new Date('1970-01-01T' + log.time_out);
            const diffMins = (time_out - time_in) / 60000;
            const hours = Math.floor(diffMins / 60);
            const minutes = Math.round(diffMins % 60);
            if (hours > 0 || minutes > 0) hoursDisplay = `${hours}h ${minutes}m`;
        }
        
        let lateIndicator = '';
        if (log.is_late == 1) {
            lateIndicator = `<span class="late-badge" title="Late by ${log.late_minutes} minutes">⚠️ +${log.late_minutes}m</span>`;
        }
        
        html += `
            <tr class="${rowClass}">
                <td>${formatDate(log.log_date)}</td>
                <td>${log.day_of_week || '—'}</td>
                <td>${log.time_in_formatted || '—'}</td>
                <td>${log.time_out_formatted || '—'}</td>
                <td>${hoursDisplay}</td>
                <td><span class="status-badge ${statusBadgeClass}">${log.status || '—'} ${lateIndicator}</span></td>
            </tr>
        `;
    });
    tbody.innerHTML = html;
}

// UPDATE SUMMARY CARDS
function updateAttendanceSummaryCards(summary) {
    const daysEl = document.getElementById('att-days-worked');
    if (daysEl) daysEl.textContent = summary.total_days_worked;
    const hoursEl = document.getElementById('att-total-hours');
    if (hoursEl) hoursEl.textContent = summary.total_hours_formatted;
    const onTimeEl = document.getElementById('att-ontime-count');
    if (onTimeEl) onTimeEl.textContent = summary.on_time_count;
    const lateEl = document.getElementById('att-late-count');
    if (lateEl) lateEl.textContent = summary.late_count;
    
    const totalDaysHome = document.getElementById('total-days-worked');
    if (totalDaysHome) totalDaysHome.textContent = summary.total_days_worked;
    const totalHoursHome = document.getElementById('total-hours-rendered');
    if (totalHoursHome) totalHoursHome.textContent = summary.total_hours_formatted;
    const attendanceRate = document.getElementById('attendance-rate');
    if (attendanceRate) attendanceRate.textContent = `${summary.attendance_rate}%`;
    const lateCountHome = document.getElementById('late-count');
    if (lateCountHome) lateCountHome.textContent = summary.late_count;
    
    updateCompletedHours(summary.total_hours_rendered);
}

function updateCompletedHours(totalHours) {
    const completedEl = document.getElementById('completed-hours');
    const remainingEl = document.getElementById('remaining-hours');
    if (completedEl) {
        const required = 500;
        const completed = totalHours || 0;
        const remaining = Math.max(0, required - completed);
        completedEl.innerHTML = `${Math.floor(completed)} <small>hrs</small>`;
        if (remainingEl) remainingEl.innerHTML = `${Math.floor(remaining)} <small>hrs</small>`;
    }
}

function updateRecentRecords(logs) {
    const recentBody = document.getElementById('recent-records');
    if (!recentBody) return;
    if (!logs || logs.length === 0) {
        recentBody.innerHTML = '<tr><td colspan="5" style="text-align: center;">No records found</td></tr>';
        return;
    }
    const recentLogs = logs.slice(0, 5);
    let html = '';
    recentLogs.forEach(log => {
        let hoursDisplay = '—';
        if (log.total_hours_rendered && log.total_hours_rendered > 0) {
            const hours = Math.floor(log.total_hours_rendered);
            const minutes = Math.round((log.total_hours_rendered - hours) * 60);
            hoursDisplay = `${hours}h ${minutes}m`;
        } else if (log.time_in && log.time_out) {
            const time_in = new Date('1970-01-01T' + log.time_in);
            const time_out = new Date('1970-01-01T' + log.time_out);
            const mins = (time_out - time_in) / 60000;
            const hrs = Math.floor(mins / 60);
            const minsRemain = Math.round(mins % 60);
            if (hrs > 0 || minsRemain > 0) hoursDisplay = `${hrs}h ${minsRemain}m`;
        }
        let statusClass = '';
        if (log.status === 'Late') statusClass = 'status-late-badge';
        else if (log.status === 'On Time') statusClass = 'status-ontime-badge';
        else if (log.status && log.status.includes('Completed')) statusClass = 'status-completed-badge';
        html += `
            <tr>
                <td>${formatDateShort(log.log_date)}</td>
                <td>${log.time_in_formatted || '—'}</td>
                <td>${log.time_out_formatted || '—'}</td>
                <td>${hoursDisplay}</td>
                <td><span class="${statusClass}">${log.status || '—'}</span></td>
            </tr>
        `;
    });
    recentBody.innerHTML = html;
}

// CHECK TODAY'S ATTENDANCE STATUS
async function checkTodayAttendance() {
    try {
        const data = await apiFetch('get_attendance.php');
        if (data.success && data.logs) {
            const today = new Date().toISOString().split('T')[0];
            const todayLog = data.logs.find(log => log.log_date === today);
            const statusMessage = document.getElementById('today-status-message');
            const statusText = document.getElementById('attendance-status-text');
            
            // Add schedule info if available
            if (data.today_schedule_start && statusMessage) {
                const scheduleInfo = document.createElement('div');
                scheduleInfo.className = 'schedule-info';
                scheduleInfo.style.fontSize = '12px';
                scheduleInfo.style.marginTop = '5px';
                scheduleInfo.style.color = '#666';
                scheduleInfo.innerHTML = `📅 Today's schedule: ${data.today_schedule_start} start time`;
                if (!statusMessage.querySelector('.schedule-info')) {
                    statusMessage.appendChild(scheduleInfo);
                }
            }
            
            if (todayLog) {
                if (todayLog.time_in && !todayLog.time_out) {
                    if (statusMessage) statusMessage.innerHTML = `<span class="status-working">🟢 Currently Working (Timed in at ${todayLog.time_in_formatted})</span>${statusMessage.querySelector('.schedule-info')?.outerHTML || ''}`;
                    if (statusText) statusText.innerHTML = `You are currently working. Timed in at ${todayLog.time_in_formatted}. Don't forget to time out!`;
                } else if (todayLog.time_in && todayLog.time_out) {
                    let hoursDisplay = '—';
                    if (todayLog.total_hours_rendered && todayLog.total_hours_rendered > 0) {
                        const hours = Math.floor(todayLog.total_hours_rendered);
                        const minutes = Math.round((todayLog.total_hours_rendered - hours) * 60);
                        hoursDisplay = `${hours}h ${minutes}m`;
                    }
                    if (statusMessage) statusMessage.innerHTML = `<span class="status-completed">✅ Completed (${hoursDisplay} worked)</span>${statusMessage.querySelector('.schedule-info')?.outerHTML || ''}`;
                    if (statusText) statusText.innerHTML = `You have completed today's shift. Total hours: ${hoursDisplay}`;
                } else {
                    if (statusMessage) statusMessage.innerHTML = `<span class="status-late">${todayLog.status}</span>${statusMessage.querySelector('.schedule-info')?.outerHTML || ''}`;
                    if (statusText) statusText.innerHTML = `You timed in at ${todayLog.time_in_formatted}. ${todayLog.status === 'Late' ? 'You were late today.' : 'You were on time.'}`;
                }
            } else {
                if (statusMessage) statusMessage.innerHTML = `<span class="status-not-started">⏰ Not yet timed in</span>${statusMessage.querySelector('.schedule-info')?.outerHTML || ''}`;
                if (statusText) statusText.innerHTML = 'You have not timed in today. Click Time In to start your day.';
            }
        }
    } catch (error) {
        console.error('Error checking today attendance:', error);
    }
}

// UPDATE BUTTON STATES
async function updateAttendanceButtons() {
    const timeInBtn = document.getElementById('time-in-btn');
    const timeOutBtn = document.getElementById('time-out-btn');
    if (!timeInBtn || !timeOutBtn) return;
    try {
        const data = await apiFetch('get_attendance.php');
        if (data.success && data.logs) {
            const today = new Date().toISOString().split('T')[0];
            const todayLog = data.logs.find(log => log.log_date === today);
            if (todayLog) {
                if (todayLog.time_in && !todayLog.time_out) {
                    timeInBtn.disabled = true;
                    timeOutBtn.disabled = false;
                    timeInBtn.style.opacity = '0.5';
                    timeOutBtn.style.opacity = '1';
                } else if (todayLog.time_in && todayLog.time_out) {
                    timeInBtn.disabled = true;
                    timeOutBtn.disabled = true;
                    timeInBtn.style.opacity = '0.5';
                    timeOutBtn.style.opacity = '0.5';
                } else {
                    timeInBtn.disabled = false;
                    timeOutBtn.disabled = true;
                    timeInBtn.style.opacity = '1';
                    timeOutBtn.style.opacity = '0.5';
                }
            } else {
                timeInBtn.disabled = false;
                timeOutBtn.disabled = true;
                timeInBtn.style.opacity = '1';
                timeOutBtn.style.opacity = '0.5';
            }
        }
    } catch (error) {
        console.error('Error updating buttons:', error);
    }
}

// RECORD ATTENDANCE (Time In/Out) - IMPROVED
async function recordAttendance(type) {
    console.log('⏱️ Recording:', type);
    
    if (isRecordingAttendance) {
        console.log('Already recording, please wait...');
        showNotification('Please wait, processing previous request...', 'warning');
        return;
    }
    
    const button = type === 'time_in' ? document.getElementById('time-in-btn') : document.getElementById('time-out-btn');
    if (!button) return;
    
    isRecordingAttendance = true;
    button.disabled = true;
    const originalText = button.innerHTML;
    button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
    
    try {
        const response = await fetch(`${API_BASE_URL}record_attendance.php?_=${Date.now()}`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json', 'Cache-Control': 'no-cache' },
            body: JSON.stringify({ type }),
            signal: AbortSignal.timeout(10000)
        });
        
        if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
        const data = await response.json();
        console.log('✅ Response:', data);
        
        if (data.success) {
            showNotification(data.message, 'success');
            await loadAttendanceLogs();
            await checkTodayAttendance();
            await updateAttendanceButtons();
            if (type === 'time_out' && data.hours_rendered) showNotification(`Hours Rendered: ${data.hours_rendered}`, 'info');
            if (data.is_late) showNotification(`⚠️ You were late by ${data.late_minutes} minutes`, 'warning');
        } else {
            showNotification(data.message, 'error');
        }
    } catch (err) {
        console.error('❌ Error:', err);
        if (err.name === 'AbortError') {
            showNotification('Request timeout. Please try again.', 'error');
        } else {
            showNotification('Error connecting to server. Please try again.', 'error');
        }
    } finally {
        setTimeout(() => {
            button.disabled = false;
            button.innerHTML = originalText;
            isRecordingAttendance = false;
        }, 1000);
    }
}

// ==================== HELPER FUNCTIONS ====================

function formatDate(dateString) {
    if (!dateString) return '—';
    return new Date(dateString).toLocaleDateString(undefined, { year: 'numeric', month: 'short', day: 'numeric' });
}

function showNotification(message, type = 'info') {
    const notification = document.createElement('div');
    notification.className = `notification notification-${type}`;
    notification.innerHTML = `<div class="notification-content"><i class="fas ${type === 'success' ? 'fa-check-circle' : type === 'error' ? 'fa-exclamation-circle' : type === 'warning' ? 'fa-exclamation-triangle' : 'fa-info-circle'}"></i><span>${message}</span></div>`;
    notification.style.cssText = `position: fixed; top: 20px; right: 20px; padding: 12px 20px; background: ${type === 'success' ? '#4caf50' : type === 'error' ? '#f44336' : type === 'warning' ? '#ff9800' : '#2196f3'}; color: white; border-radius: 5px; z-index: 10000; animation: slideIn 0.3s ease; box-shadow: 0 2px 10px rgba(0,0,0,0.2); font-size: 14px; font-weight: 500;`;
    document.body.appendChild(notification);
    setTimeout(() => {
        notification.style.animation = 'slideOut 0.3s ease';
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// ==================== UTILITY FUNCTIONS ====================
// ==================== LOGOUT FUNCTION ====================
// ==================== LOGOUT FUNCTION ====================
function logout() {
    console.log('🔴 Logout function called');
    
    if (confirm('Are you sure you want to logout?')) {
        console.log('✅ User confirmed logout');
        
        // Show notification
        showNotification('Logging out...', 'info');
        
        // Clear local storage
        try {
            localStorage.clear();
            sessionStorage.clear();
            console.log('✅ Storage cleared');
        } catch (e) {
            console.error('Error clearing storage:', e);
        }
        
        // Clear intervals
        if (attendanceRefreshInterval) {
            clearInterval(attendanceRefreshInterval);
            console.log('✅ Interval cleared');
        }
        
        // Clear any pending timeouts
        if (window.autoRefreshTimeout) {
            clearTimeout(window.autoRefreshTimeout);
        }
        
        // Redirect to logout page
        console.log('🚪 Redirecting to logout.php');
        window.location.href = '/TESDA-ATTENDANCE/php/logout.php';
    } else {
        console.log('❌ User cancelled logout');
    }
}

function initLanguageToggle() {
    const langItems = document.querySelectorAll('.lang-item');
    if (langItems.length) {
        langItems.forEach(btn => {
            btn.addEventListener('click', () => {
                langItems.forEach(b => b.classList.remove('active'));
                btn.classList.add('active');
            });
        });
    }
}

function startLiveTime() {
    setInterval(() => {
        const now = new Date();
        const time = document.getElementById('live-time');
        const date = document.getElementById('live-date');
        if (time) {
            let h = now.getHours();
            const m = now.getMinutes().toString().padStart(2,'0');
            const ampm = h >= 12 ? 'pm' : 'am';
            h = h % 12 || 12;
            time.textContent = `${h}:${m} ${ampm}`;
        }
        if (date) date.textContent = now.toLocaleDateString();
    }, 1000);
}

function showLoading() {
    if (!document.getElementById('loading-overlay')) {
        const overlay = document.createElement('div');
        overlay.id = 'loading-overlay';
        overlay.innerHTML = '<div class="spinner"></div><p>Loading...</p>';
        overlay.style.cssText = `position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(255,255,255,0.9); display: flex; flex-direction: column; justify-content: center; align-items: center; z-index: 9999;`;
        document.body.appendChild(overlay);
    }
}

function hideLoading() {
    const overlay = document.getElementById('loading-overlay');
    if (overlay) overlay.remove();
}

function changeMonth(direction) {
    console.log(`Change month: ${direction > 0 ? 'Next' : 'Previous'}`);
}

// Add CSS animations
const style = document.createElement('style');
style.textContent = `
    @keyframes slideIn { from { transform: translateX(100%); opacity: 0; } to { transform: translateX(0); opacity: 1; } }
    @keyframes slideOut { from { transform: translateX(0); opacity: 1; } to { transform: translateX(100%); opacity: 0; } }
    .status-late { background: #ff9800 !important; color: #fff !important; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    .status-ontime { background: #4caf50 !important; color: #fff !important; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    .status-completed { background: #2196f3 !important; color: #fff !important; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    .status-late-badge { background: #ff9800; color: white; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    .status-ontime-badge { background: #4caf50; color: white; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    .status-completed-badge { background: #2196f3; color: white; padding: 4px 8px; border-radius: 4px; font-size: 12px; }
    .late-badge { display: inline-block; background: #f44336; color: white; padding: 2px 6px; border-radius: 3px; font-size: 10px; margin-left: 5px; }
    .late-row { background: #fff3e0; }
    .status-working { background: #2196f3; padding: 5px 10px; border-radius: 5px; color: white; display: inline-block; }
    .status-not-started { background: #9e9e9e; padding: 5px 10px; border-radius: 5px; color: white; display: inline-block; }
`;
document.head.appendChild(style);

console.log('✅ Homepage.js fully loaded with enhanced features');