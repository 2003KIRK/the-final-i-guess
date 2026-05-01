// ==================== SUPER ADMIN FUNCTIONS ====================

async function checkUserRole() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_session.php');
        const data = await response.json();
        
        console.log('Role check session:', data);
        
        // Set global flag
        isSuperAdmin = data.is_super_admin === true;
        
        console.log('isSuperAdmin set to:', isSuperAdmin);
        
        if (isSuperAdmin) {
            console.log('👑 Super Admin detected - showing extra options');
            
            // Show super admin only elements
            document.querySelectorAll('.super-admin-only').forEach(el => {
                el.style.display = 'inline-block';
            });
            
            // Show super admin filters in requirements section
            document.querySelectorAll('.super-admin-filters').forEach(el => {
                el.style.display = 'flex';
            });
            
            // Change header badge and title
            const dashboardTitle = document.getElementById('dashboardTitle');
            const welcomeBadge = document.getElementById('welcomeBadge');
            const adminNameSpan = document.getElementById('adminName');
            
            if (dashboardTitle) dashboardTitle.textContent = 'Super Admin Dashboard';
            if (welcomeBadge) welcomeBadge.style.display = 'flex';
            if (adminNameSpan && data.full_name) adminNameSpan.textContent = data.full_name;
            
            // Load data
            loadAdvisorFilter();
            loadOjtHistoryFilters();
            loadOjtHistory();
            loadAllStudentsForReport();
            
            const allStudentFilter = document.getElementById('all-student-filter');
            if (allStudentFilter) allStudentFilter.style.display = 'inline-block';
        }
        
        return isSuperAdmin;
    } catch (error) {
        console.error('Error checking user role:', error);
        return false;
    }
}
// Load all advisors (Super Admin)
async function loadAllAdvisors() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_all_advisors.php');
        const data = await response.json();
        
        if (data.success) {
            const tbody = document.getElementById('advisors-list');
            if (!tbody) return;
            
            let html = '';
            data.advisors.forEach(advisor => {
                // Determine role badge color
                let roleBadgeClass = '';
                if (advisor.role_type === 'super_admin') {
                    roleBadgeClass = 'role-super-admin';
                } else if (advisor.role_type === 'admin') {
                    roleBadgeClass = 'role-admin';
                } else {
                    roleBadgeClass = 'role-advisor';
                }
                
                html += `
                    <tr id="advisor-row-${advisor.id}">
                        <td>${advisor.full_name}</td>
                        <td>${advisor.email}</td>
                        <td><span class="role-badge ${roleBadgeClass}">${advisor.role_display}</span></td>
                        <td>${advisor.student_count} students</td>
                        <td>
                            <button class="edit-btn" onclick="editAdvisor(${advisor.id})">
                                <i class="fas fa-edit"></i> Edit
                            </button>
                            ${advisor.is_super_admin !== 1 ? `
                                <button class="archive-btn" onclick="archiveAdvisor(${advisor.id})">
                                    <i class="fas fa-archive"></i> Archive
                                </button>
                            ` : ''}
                        </td>
                    </tr>
                `;
            });
            
            tbody.innerHTML = html;
        }
    } catch (error) {
        console.error('Error loading advisors:', error);
    }
}

// Edit advisor function
async function editAdvisor(advisorId) {
    try {
        // Fetch advisor details
        const response = await fetch(`/TESDA-ATTENDANCE/php/get_advisor_details.php?id=${advisorId}`);
        const data = await response.json();
        
        if (data.success) {
            document.getElementById('editAdvisorId').value = data.advisor.id;
            document.getElementById('editAdvisorName').value = data.advisor.full_name;
            document.getElementById('editAdvisorEmail').value = data.advisor.email;
            document.getElementById('editAdvisorRole').value = data.advisor.role_type;
            document.getElementById('editAdvisorModal').style.display = 'flex';
        }
    } catch (error) {
        console.error('Error loading advisor:', error);
        showMessage('Error loading advisor details', 'error');
    }
}

// Update advisor
async function updateAdvisor() {
    const advisorId = document.getElementById('editAdvisorId').value;
    const full_name = document.getElementById('editAdvisorName').value;
    const email = document.getElementById('editAdvisorEmail').value;
    const role = document.getElementById('editAdvisorRole').value;
    const messageDiv = document.getElementById('editAdvisorMessage');
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/update_advisor.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
                id: advisorId, 
                full_name: full_name, 
                email: email, 
                role: role 
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            messageDiv.textContent = 'Advisor updated successfully!';
            messageDiv.className = 'modal-message success';
            messageDiv.style.display = 'block';
            
            setTimeout(() => {
                closeEditAdvisorModal();
                loadAllAdvisors();
                loadAdvisorFilter();
            }, 1500);
        } else {
            messageDiv.textContent = data.message || 'Error updating advisor';
            messageDiv.className = 'modal-message error';
            messageDiv.style.display = 'block';
        }
    } catch (error) {
        console.error('Error updating advisor:', error);
        messageDiv.textContent = 'Error connecting to server';
        messageDiv.className = 'modal-message error';
        messageDiv.style.display = 'block';
    }
}

// Archive advisor
async function archiveAdvisor(advisorId) {
    if (!confirm('Archive this advisor? They will no longer be able to login. You can restore them from Archived Advisors tab.')) return;
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/archive_advisor.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ id: advisorId })
        });
        
        const data = await response.json();
        
        if (data.success) {
            showMessage('Advisor archived successfully!', 'success');
            loadAllAdvisors(); // Refresh active list
            loadAdvisorFilter();
        } else {
            showMessage(data.message || 'Error archiving advisor', 'error');
        }
    } catch (error) {
        console.error('Error archiving advisor:', error);
        showMessage('Error archiving advisor', 'error');
    }
}

// Close edit advisor modal
function closeEditAdvisorModal() {
    document.getElementById('editAdvisorModal').style.display = 'none';
    document.getElementById('editAdvisorMessage').className = 'modal-message';
    document.getElementById('editAdvisorMessage').style.display = 'none';
}
// Load advisor filter dropdown
async function loadAdvisorFilter() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_all_advisors.php');
        const data = await response.json();
        
        if (data.success) {
            const filterSelect = document.getElementById('filterAdvisor');
            if (!filterSelect) return;
            
            let options = '<option value="">All Advisors</option>';
            data.advisors.forEach(advisor => {
                options += `<option value="${advisor.full_name}">${advisor.full_name}</option>`;
            });
            filterSelect.innerHTML = options;
        }
    } catch (error) {
        console.error('Error loading advisor filter:', error);
    }
}
// Load archived advisors
async function loadArchivedAdvisors() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_all_advisors.php?show_archived=true');
        const data = await response.json();
        
        if (data.success) {
            const tbody = document.getElementById('archived-advisors-list');
            if (!tbody) return;
            
            let html = '';
            data.advisors.forEach(advisor => {
                html += `
                    <tr id="archived-row-${advisor.id}">
                        <td>${advisor.full_name}</td>
                        <td>${advisor.email}</td>
                        <td>${advisor.role_display}</td>
                        <td>
                            <button class="restore-btn" onclick="restoreAdvisor(${advisor.id})">
                                <i class="fas fa-undo"></i> Restore
                            </button>
                        </td>
                    </tr>
                `;
            });
            
            tbody.innerHTML = html;
        }
    } catch (error) {
        console.error('Error loading archived advisors:', error);
    }
}

// Restore advisor
async function restoreAdvisor(advisorId) {
    if (!confirm('Restore this advisor? They will be able to login again.')) return;
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/restore_advisor.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ id: advisorId })
        });
        
        const data = await response.json();
        
        if (data.success) {
            showMessage('Advisor restored successfully!', 'success');
            loadArchivedAdvisors();
            loadAllAdvisors();
            loadAdvisorFilter();
        } else {
            showMessage(data.message || 'Error restoring advisor', 'error');
        }
    } catch (error) {
        console.error('Error restoring advisor:', error);
        showMessage('Error restoring advisor', 'error');
    }
}
// Load all students (Super Admin)
async function loadAllStudents() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_all_students.php');
        const data = await response.json();
        
        if (data.success) {
            const tbody = document.getElementById('all-students-list');
            if (!tbody) return;
            
            let html = '';
            data.students.forEach(student => {
                html += `
                    <tr id="all-student-row-${student.id}">
                        <td>${student.full_name}</td>
                        <td>${student.advisor}</td>
                        <td>${student.school || '—'}</td>
                        <td>${student.position || '—'}</td>
                        <td class="required-hours-cell">
                            <span class="hours-display">${student.required_hours}</span>
                            <input type="number" class="hours-input" value="${student.required_hours}" style="display:none;" min="0" max="1000">
                        </td>
                        <td>${Math.floor(student.completed_hours)} hrs</td>
                        <td>${Math.floor(student.remaining_hours)} hrs</td>
                        <td>
                            <button class="edit-btn" onclick="editAllStudentHours(${student.id})">
                                <i class="fas fa-edit"></i> Edit
                            </button>
                        </td>
                    </tr>
                `;
            });
            
            tbody.innerHTML = html;
        }
    } catch (error) {
        console.error('Error loading all students:', error);
    }
}

// Filter all students by advisor
async function filterAllStudents() {
    const advisor = document.getElementById('filterAdvisor')?.value;
    
    try {
        const url = advisor ? 
            `/TESDA-ATTENDANCE/php/get_all_students.php?advisor=${encodeURIComponent(advisor)}` :
            '/TESDA-ATTENDANCE/php/get_all_students.php';
        
        const response = await fetch(url);
        const data = await response.json();
        
        if (data.success) {
            const tbody = document.getElementById('all-students-list');
            if (!tbody) return;
            
            let html = '';
            data.students.forEach(student => {
                html += `
                    <tr id="all-student-row-${student.id}">
                        <td>${student.full_name}</td>
                        <td>${student.advisor}</td>
                        <td>${student.school || '—'}</td>
                        <td>${student.position || '—'}</td>
                        <td class="required-hours-cell">
                            <span class="hours-display">${student.required_hours}</span>
                            <input type="number" class="hours-input" value="${student.required_hours}" style="display:none;" min="0" max="1000">
                        </td>
                        <td>${Math.floor(student.completed_hours)} hrs</td>
                        <td>${Math.floor(student.remaining_hours)} hrs</td>
                        <td>
                            <button class="edit-btn" onclick="editAllStudentHours(${student.id})">
                                <i class="fas fa-edit"></i> Edit
                            </button>
                        </td>
                    </tr>
                `;
            });
            
            tbody.innerHTML = html;
        }
    } catch (error) {
        console.error('Error filtering students:', error);
    }
}

// Edit all student hours (Super Admin)
function editAllStudentHours(studentId) {
    const row = document.getElementById(`all-student-row-${studentId}`);
    if (!row) return;
    
    const displaySpan = row.querySelector('.hours-display');
    const input = row.querySelector('.hours-input');
    const editBtn = row.querySelector('.edit-btn');
    
    if (displaySpan) displaySpan.style.display = 'none';
    if (input) input.style.display = 'inline-block';
    if (editBtn) editBtn.textContent = 'Save';
    if (editBtn) editBtn.setAttribute('onclick', `saveAllStudentHours(${studentId})`);
}

// Save all student hours (Super Admin)
async function saveAllStudentHours(studentId) {
    const row = document.getElementById(`all-student-row-${studentId}`);
    if (!row) return;
    
    const input = row.querySelector('.hours-input');
    const newHours = parseInt(input ? input.value : 0);
    
    if (isNaN(newHours) || newHours < 0) {
        showMessage('Please enter a valid number of hours', 'error');
        return;
    }
    
    const editBtn = row.querySelector('.edit-btn');
    const originalText = editBtn.textContent;
    editBtn.disabled = true;
    editBtn.textContent = 'Saving...';
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/update_student_hours.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ student_id: studentId, required_hours: newHours })
        });
        
        const data = await response.json();
        
        if (data.success) {
            showMessage('Hours updated successfully!', 'success');
            filterAllStudents(); // Reload filtered list
        } else {
            showMessage('Error: ' + data.message, 'error');
        }
    } catch (error) {
        console.error('Error saving hours:', error);
        showMessage('Error saving hours', 'error');
    } finally {
        editBtn.disabled = false;
        editBtn.textContent = originalText;
    }
}

// Show add advisor modal
function showAddAdvisorModal() {
    document.getElementById('addAdvisorModal').style.display = 'flex';
}

// Close add advisor modal
function closeAddAdvisorModal() {
    document.getElementById('addAdvisorModal').style.display = 'none';
    document.getElementById('newAdvisorName').value = '';
    document.getElementById('newAdvisorEmail').value = '';
    document.getElementById('addAdvisorMessage').className = 'modal-message';
    document.getElementById('addAdvisorMessage').style.display = 'none';
}

// Add new advisor
async function addAdvisor() {
    const name = document.getElementById('newAdvisorName').value;
    const email = document.getElementById('newAdvisorEmail').value;
    const role = document.getElementById('newAdvisorRole').value;
    const messageDiv = document.getElementById('addAdvisorMessage');
    
    if (!name || !email) {
        messageDiv.textContent = 'Please fill in all fields';
        messageDiv.className = 'modal-message error';
        messageDiv.style.display = 'block';
        return;
    }
    
    // Set is_super_admin based on role selection
    const is_super_admin = (role === 'super_admin') ? 1 : 0;
    // For regular advisors, set role as 'advisor'
    const db_role = (role === 'super_admin') ? 'super_admin' : 'advisor';
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/add_advisor.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
                full_name: name, 
                email: email, 
                role: db_role,
                is_super_admin: is_super_admin
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            messageDiv.textContent = 'User added successfully!';
            messageDiv.className = 'modal-message success';
            messageDiv.style.display = 'block';
            
            setTimeout(() => {
                closeAddAdvisorModal();
                loadAllAdvisors();
                loadAdvisorFilter();
            }, 1500);
        } else {
            messageDiv.textContent = data.message || 'Error adding user';
            messageDiv.className = 'modal-message error';
            messageDiv.style.display = 'block';
        }
    } catch (error) {
        console.error('Error adding advisor:', error);
        messageDiv.textContent = 'Error connecting to server';
        messageDiv.className = 'modal-message error';
        messageDiv.style.display = 'block';
    }
}
// ==================== PASSWORD RESET REQUEST FUNCTIONS ====================

// Load reset requests - with working generate button
async function loadResetRequests() {
    console.log('📋 Loading reset requests...');
    try {
        const url = isSuperAdmin ? 
            '/TESDA-ATTENDANCE/php/get_all_reset_requests.php' : 
            '/TESDA-ATTENDANCE/php/get_reset_requests.php';
        
        const response = await fetch(url);
        const data = await response.json();
        
        console.log('📦 Reset Requests API Response:', data);
        
        const tbody = document.getElementById('reset-requests-list');
        const pendingCount = document.getElementById('pending-count');
        
        if (!tbody) {
            console.error('reset-requests-list element not found!');
            return;
        }
        
        if (!data.success) {
            tbody.innerHTML = `</tr><td colspan="6" class="loading-text">Error: ${data.message}</td></tr>`;
            return;
        }
        
        // Update pending count badge - count only real pending status
        if (data.requests && data.requests.length > 0) {
            const pendingRequests = data.requests.filter(r => r.status === 'pending');
            if (pendingCount) pendingCount.textContent = pendingRequests.length;
        } else {
            if (pendingCount) pendingCount.textContent = '0';
        }
        
        // Check if there are no requests
        if (!data.requests || data.requests.length === 0) {
            tbody.innerHTML = '<tr><td colspan="6" class="loading-text">No reset requests found.</td></tr>';
            console.log('No requests found');
            return;
        }
        
        // Build the table HTML
        let html = '';
        for (const request of data.requests) {
            let statusBadge = '';
            let statusText = '';
            
            // Handle all possible status values
            if (request.status === 'pending') {
                statusBadge = '<span class="status-badge-pending">Pending</span>';
                statusText = 'pending';
            } else if (request.status === 'approved') {
                statusBadge = '<span class="status-badge-approved">Code Generated</span>';
                statusText = 'approved';
            } else if (request.status === 'expired') {
                statusBadge = '<span class="status-badge-expired">Expired</span>';
                statusText = 'expired';
            } else if (request.status === 'denied') {
                statusBadge = '<span class="status-badge-denied">Denied</span>';
                statusText = 'denied';
            } else if (request.status === 'used') {
                statusBadge = '<span class="status-badge-used">Used</span>';
                statusText = 'used';
            } else if (!request.status || request.status === '' || request.status === '-') {
                // Handle empty or dash status as pending
                statusBadge = '<span class="status-badge-pending">Pending</span>';
                statusText = 'pending';
            } else {
                statusBadge = '<span class="status-badge-pending">' + request.status + '</span>';
                statusText = request.status;
            }
            
            // Escape special characters for onclick
            const safeName = request.student_name.replace(/'/g, "\\'").replace(/"/g, '&quot;');
            const safeEmail = request.email.replace(/'/g, "\\'").replace(/"/g, '&quot;');
            const userType = request.user_type || 'student';
            
            html += `
                <tr id="request-row-${request.id}">
                    <td>${request.student_name}</td>
                    <td>${request.email}</td>
                    <td>${formatDate(request.requested_at)}</td>
                    <td>${statusBadge}</td>
                    <td class="actions-cell">
            `;
            
            // Show action buttons only for pending/empty status
            if (request.status === 'pending' || !request.status || request.status === '' || request.status === '-') {
                html += `
                    <button class="btn-generate" onclick="generateResetCode(${request.id}, '${safeName}', '${safeEmail}', '${userType}')">
                        <i class="fas fa-key"></i> Generate Code
                    </button>
                    <button class="btn-deny" onclick="denyResetRequest(${request.id})">
                        <i class="fas fa-times"></i> Deny
                    </button>
                `;
            } else if (request.status === 'approved') {
                html += `<span style="color: #4caf50;"><i class="fas fa-check"></i> Code Generated</span>`;
            } else if (request.status === 'denied') {
                html += `<span style="color: #f44336;"><i class="fas fa-times"></i> Request Denied</span>`;
            } else if (request.status === 'used') {
                html += `<span style="color: #9e9e9e;"><i class="fas fa-check-double"></i> Code Used</span>`;
            } else if (request.status === 'expired') {
                html += `<span style="color: #ff9800;"><i class="fas fa-clock"></i> Expired</span>`;
            } else {
                html += '—';
            }
            
            html += `
                    </td>
                </tr>
            `;
        }
        
        tbody.innerHTML = html;
        console.log('✅ Reset requests loaded:', data.requests.length);
        
    } catch (error) {
        console.error('Error loading reset requests:', error);
        const tbody = document.getElementById('reset-requests-list');
        if (tbody) {
            tbody.innerHTML = '<td><td colspan="6" class="loading-text">Error loading requests. Please refresh.</td></tr>';
        }
    }
}
// Generate reset code function
async function generateResetCode(requestId, userName, userEmail, userType = 'student') {
    console.log('🔑 Generating code for:', userName, 'Type:', userType, 'ID:', requestId);
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/approve_password_reset.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
                request_id: requestId, 
                action: 'generate' 
            })
        });
        
        const data = await response.json();
        console.log('Generate response:', data);
        
        if (data.success && data.reset_code) {
            // Show the reset code modal
            const codeDisplay = document.getElementById('resetCodeDisplay');
            const userNameSpan = document.getElementById('codeUserName');
            const userEmailSpan = document.getElementById('codeUserEmail');
            const modal = document.getElementById('showResetCodeModal');
            
            if (codeDisplay) codeDisplay.textContent = data.reset_code;
            if (userNameSpan) userNameSpan.textContent = data.student_name || userName;
            if (userEmailSpan) userEmailSpan.textContent = data.student_email || userEmail;
            if (modal) modal.style.display = 'flex';
            
            // Reload the lists
            loadResetRequests();
            loadNotifications();
        } else {
            showMessage(data.message || 'Error generating code', 'error');
        }
    } catch (error) {
        console.error('Error generating code:', error);
        showMessage('Error generating reset code: ' + error.message, 'error');
    }
}

// Close code modal
function closeCodeModal() {
    const modal = document.getElementById('showResetCodeModal');
    if (modal) {
        modal.style.display = 'none';
    }
    const messageDiv = document.getElementById('codeMessage');
    if (messageDiv) {
        messageDiv.style.display = 'none';
        messageDiv.className = 'code-message';
    }
}

// Copy reset code to clipboard
async function copyResetCode() {
    const code = document.getElementById('resetCodeDisplay').textContent;
    const messageDiv = document.getElementById('codeMessage');
    
    try {
        await navigator.clipboard.writeText(code);
        messageDiv.textContent = '✓ Code copied to clipboard! Share it with the student.';
        messageDiv.className = 'code-message success';
        messageDiv.style.display = 'block';
        
        setTimeout(() => {
            messageDiv.style.display = 'none';
        }, 3000);
    } catch (err) {
        // Fallback for older browsers
        const textarea = document.createElement('textarea');
        textarea.value = code;
        document.body.appendChild(textarea);
        textarea.select();
        document.execCommand('copy');
        document.body.removeChild(textarea);
        
        messageDiv.textContent = '✓ Code copied to clipboard! Share it with the student.';
        messageDiv.className = 'code-message success';
        messageDiv.style.display = 'block';
        
        setTimeout(() => {
            messageDiv.style.display = 'none';
        }, 3000);
    }
}

// Close modal when clicking outside
window.addEventListener('click', function(e) {
    const modal = document.getElementById('showResetCodeModal');
    if (e.target === modal) {
        closeCodeModal();
    }

});

// Clean up old requests (keep only pending)
async function cleanupResetRequests() {
    const confirmed = confirm('This will remove all APPROVED, EXPIRED, USED, and DENIED reset requests.\n\nPending requests will be kept.\n\nAre you sure?');
    
    if (!confirmed) return;
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/cleanup_reset_requests.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' }
        });
        
        const data = await response.json();
        
        if (data.success) {
            showMessage(data.message, 'success');
            // Reload the requests list
            loadResetRequests();
            // Also reload notifications to update the bell badge
            loadNotifications();
        } else {
            showMessage(data.message || 'Error cleaning up requests', 'error');
        }
    } catch (error) {
        console.error('Error cleaning up:', error);
        showMessage('Error cleaning up requests', 'error');
    }
}
// Global variables for current request
let currentRequestId = null;
let currentStudentName = '';
let currentStudentEmail = '';


// Open reset modal
function openResetModal(requestId, studentName, studentEmail) {
    currentRequestId = requestId;
    currentStudentName = studentName;
    currentStudentEmail = studentEmail;
    
    const modal = document.getElementById('resetPasswordModal');
    const studentNameSpan = document.getElementById('resetStudentName');
    
    if (studentNameSpan) studentNameSpan.textContent = studentName;
    if (modal) modal.style.display = 'flex';
}

// Close reset modal
function closeResetModal() {
    const modal = document.getElementById('resetPasswordModal');
    const modalMessage = document.getElementById('resetModalMessage');
    
    if (modal) modal.style.display = 'none';
    if (modalMessage) {
        modalMessage.style.display = 'none';
        modalMessage.className = 'modal-message';
    }
    currentRequestId = null;
}

// Approve reset request
async function approveResetRequest() {
    if (!currentRequestId) return;
    
    const modalMessage = document.getElementById('resetModalMessage');
    if (modalMessage) modalMessage.style.display = 'none';
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/approve_password_reset.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
                request_id: currentRequestId, 
                action: 'approve' 
            })
        });
        
        const data = await response.json();
        
        if (modalMessage) {
            if (data.success) {
                modalMessage.textContent = data.message;
                modalMessage.className = 'modal-message success';
                modalMessage.style.display = 'block';
                
                // Reload requests after 2 seconds
                setTimeout(() => {
                    closeResetModal();
                    loadResetRequests();
                    loadNotifications();
                }, 2000);
            } else {
                modalMessage.textContent = data.message;
                modalMessage.className = 'modal-message error';
                modalMessage.style.display = 'block';
            }
        }
    } catch (error) {
        console.error('Error approving request:', error);
        if (modalMessage) {
            modalMessage.textContent = 'Error processing request. Please try again.';
            modalMessage.className = 'modal-message error';
            modalMessage.style.display = 'block';
        }
    }
}

// Deny reset request
async function denyResetRequest(requestId) {
    if (!confirm('Are you sure you want to deny this reset request?')) return;
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/approve_password_reset.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
                request_id: requestId, 
                action: 'deny' 
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            showMessage('Reset request denied', 'success');
            loadResetRequests();
            loadNotifications();
        } else {
            showMessage('Error: ' + data.message, 'error');
        }
    } catch (error) {
        console.error('Error denying request:', error);
        showMessage('Error processing request', 'error');
    }
}

// Load notifications for bell dropdown
async function loadNotifications() {
    console.log('🔔 Loading notifications...');
    try {
        let unreadCount = 0;
        let notifications = [];
        
        if (isSuperAdmin) {
            // Super Admin: Get ALL reset requests and count pending ones
            const response = await fetch('/TESDA-ATTENDANCE/php/get_all_reset_requests.php');
            const data = await response.json();
            console.log('Super Admin Notifications API Response:', data);
            
            if (data.success && data.requests) {
                // Filter only pending requests
                notifications = data.requests.filter(r => r.status === 'pending');
                unreadCount = notifications.length;
            }
        } else {
            // Regular advisor: Use regular notifications endpoint
            const response = await fetch('/TESDA-ATTENDANCE/php/get_notifications.php');
            const data = await response.json();
            console.log('Regular Notifications API Response:', data);
            
            if (data.success && data.notifications) {
                notifications = data.notifications;
                unreadCount = notifications.length;
            }
        }
        
        console.log('Unread count:', unreadCount);
        
        const notificationList = document.getElementById('notificationList');
        const notificationCount = document.getElementById('notificationCount');
        const pendingBadge = document.getElementById('pendingBadge');
        
        if (notificationCount) notificationCount.textContent = unreadCount;
        if (pendingBadge) pendingBadge.textContent = unreadCount;
        
        if (!notificationList) return;
        
        if (unreadCount === 0) {
            notificationList.innerHTML = '<div class="notification-item">No pending reset requests</div>';
            return;
        }
        
        let html = '';
        for (const notif of notifications) {
            const name = notif.student_name || notif.requester_name;
            const date = notif.requested_at;
            html += `
                <div class="notification-item" onclick="viewResetRequest(${notif.id})">
                    <div class="student-name">${name}</div>
                    <div class="request-date">${formatDate(date)}</div>
                    <div class="request-message">Requested password reset</div>
                </div>
            `;
        }
        
        notificationList.innerHTML = html;
        console.log('✅ Notifications loaded:', unreadCount);
        
    } catch (error) {
        console.error('Error loading notifications:', error);
        const notificationList = document.getElementById('notificationList');
        if (notificationList) {
            notificationList.innerHTML = '<div class="notification-item">Error loading notifications</div>';
        }
    }
}
// View reset request from notification
function viewResetRequest(requestId) {
    // Switch to reset requests tab
    document.querySelectorAll('.nav-tab').forEach(tab => {
        tab.classList.remove('active');
        if (tab.getAttribute('data-tab') === 'reset-requests') {
            tab.classList.add('active');
        }
    });
    
    document.querySelectorAll('.content-section').forEach(section => {
        section.classList.remove('active-section');
    });
    
    const resetSection = document.getElementById('reset-requests-section');
    if (resetSection) resetSection.classList.add('active-section');
    
    // Highlight the specific request
    setTimeout(() => {
        const row = document.getElementById(`request-row-${requestId}`);
        if (row) {
            row.style.backgroundColor = '#fff3cd';
            row.scrollIntoView({ behavior: 'smooth', block: 'center' });
            setTimeout(() => {
                row.style.backgroundColor = '';
            }, 3000);
        }
    }, 100);
}

// Mark all notifications as read
async function markAllNotificationsRead() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/mark_notifications_read.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' }
        });
        
        const data = await response.json();
        
        if (data.success) {
            const notificationCount = document.getElementById('notificationCount');
            if (notificationCount) notificationCount.textContent = '0';
            loadNotifications();
        }
    } catch (error) {
        console.error('Error marking notifications read:', error);
    }
}

// Toggle notification dropdown
function initNotificationBell() {
    const bell = document.getElementById('notificationBell');
    const dropdown = document.getElementById('notificationDropdown');
    
    if (bell) {
        bell.addEventListener('click', function(e) {
            e.stopPropagation();
            if (dropdown) {
                const isVisible = dropdown.style.display === 'block';
                dropdown.style.display = isVisible ? 'none' : 'block';
                if (!isVisible) {
                    loadNotifications();
                }
            }
        });
    }
    
    // Close dropdown when clicking outside
    document.addEventListener('click', function() {
        if (dropdown) dropdown.style.display = 'none';
    });
}

// ==================== AUTHENTICATION ====================

async function checkLogin() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_session.php');
        const data = await response.json();
        
        console.log('Session data:', data);
        
        if (!data.logged_in) {
            window.location.href = '/TESDA-ATTENDANCE/html/IDLE_home.html';
            return;
        }
        
        // Check if user is authorized - use is_advisor and is_super_admin flags
        const isAuthorized = data.is_advisor === true || data.is_super_admin === true;
        
        if (!isAuthorized) {
            console.error('Not authorized - redirecting to login');
            window.location.href = '/TESDA-ATTENDANCE/html/IDLE_home.html';
            return;
        }
        
        // Set current advisor ID
        currentAdvisorId = data.user_id;
        
        // Update header with name
        const headerTitle = document.querySelector('.admin-header h1');
        if (headerTitle && data.full_name) {
            if (!headerTitle.innerHTML.includes(data.full_name)) {
                headerTitle.innerHTML += ` - ${data.full_name}`;
            }
        }
        
        // Load all data
        loadStudents();
        loadPatternTable();
        loadStudentSelect();
        loadResetRequests();
        loadNotifications();
        
    } catch (error) {
        console.error('Login check error:', error);
        window.location.href = '/TESDA-ATTENDANCE/html/IDLE_home.html';
    }
}

// ==================== STUDENT MANAGEMENT ====================

// Load students under this advisor
async function loadStudents() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_advisor_students.php');
        
        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }
        
        const data = await response.json();
        console.log('Students data:', data);
        
        if (data.success) {
            const tbody = document.getElementById('students-list');
            const totalStudentsEl = document.getElementById('total-students');
            const totalHoursEl = document.getElementById('total-hours');
            
            if (totalStudentsEl) totalStudentsEl.textContent = data.students.length;
            
            let totalCompleted = 0;
            let html = '';
            
            if (data.students.length === 0) {
                html = '<tr><td colspan="7" class="loading-text">No students assigned to you yet.</td></tr>';
            } else {
                data.students.forEach(student => {
                    totalCompleted += student.completed_hours;
                    html += `
                        <tr id="student-row-${student.id}">
                            <td>${student.full_name}</td>
                            <td>${student.school || '—'}</td>
                            <td>${student.position || '—'}</td>
                            <td class="required-hours-cell">
                                <span class="hours-display">${student.required_hours}</span>
                                <input type="number" class="hours-input" value="${student.required_hours}" style="display:none;" min="0" max="1000">
                            </td>
                            <td>${Math.floor(student.completed_hours)} hrs</td>
                            <td>${Math.floor(student.remaining_hours)} hrs</td>
                            <td>
                                <button class="edit-btn" onclick="editHours(${student.id})">
                                    <i class="fas fa-edit"></i> Edit
                                </button>
                                <button class="save-btn" onclick="saveHours(${student.id})" style="display:none;">
                                    <i class="fas fa-save"></i> Save
                                </button>
                                <button class="cancel-btn" onclick="cancelEdit(${student.id})" style="display:none;">
                                    <i class="fas fa-times"></i> Cancel
                                </button>
                            </td>
                        </tr>
                    `;
                });
            }
            
            if (totalHoursEl) totalHoursEl.textContent = Math.floor(totalCompleted);
            if (tbody) tbody.innerHTML = html;
        } else {
            showMessage('Error loading students: ' + (data.message || 'Unknown error'), 'error');
        }
    } catch (error) {
        console.error('Error loading students:', error);
        showMessage('Error loading students: ' + error.message, 'error');
        const studentsList = document.getElementById('students-list');
        if (studentsList) studentsList.innerHTML = '<tr><td colspan="7" class="loading-text">Error loading students. Please refresh the page.</td></tr>';
    }
}

// Edit hours function
function editHours(studentId) {
    const row = document.getElementById(`student-row-${studentId}`);
    if (!row) return;
    
    const displaySpan = row.querySelector('.hours-display');
    const input = row.querySelector('.hours-input');
    const editBtn = row.querySelector('.edit-btn');
    const saveBtn = row.querySelector('.save-btn');
    const cancelBtn = row.querySelector('.cancel-btn');
    
    if (displaySpan) displaySpan.style.display = 'none';
    if (input) input.style.display = 'inline-block';
    if (editBtn) editBtn.style.display = 'none';
    if (saveBtn) saveBtn.style.display = 'inline-block';
    if (cancelBtn) cancelBtn.style.display = 'inline-block';
}

// Cancel edit
function cancelEdit(studentId) {
    const row = document.getElementById(`student-row-${studentId}`);
    if (!row) return;
    
    const displaySpan = row.querySelector('.hours-display');
    const input = row.querySelector('.hours-input');
    const editBtn = row.querySelector('.edit-btn');
    const saveBtn = row.querySelector('.save-btn');
    const cancelBtn = row.querySelector('.cancel-btn');
    
    if (input && displaySpan) input.value = displaySpan.textContent;
    
    if (displaySpan) displaySpan.style.display = 'inline-block';
    if (input) input.style.display = 'none';
    if (editBtn) editBtn.style.display = 'inline-block';
    if (saveBtn) saveBtn.style.display = 'none';
    if (cancelBtn) cancelBtn.style.display = 'none';
}

// Save hours function
async function saveHours(studentId) {
    const row = document.getElementById(`student-row-${studentId}`);
    if (!row) return;
    
    const input = row.querySelector('.hours-input');
    const newHours = parseInt(input ? input.value : 0);
    
    if (isNaN(newHours) || newHours < 0) {
        showMessage('Please enter a valid number of hours', 'error');
        return;
    }
    
    const saveBtn = row.querySelector('.save-btn');
    const cancelBtn = row.querySelector('.cancel-btn');
    const originalText = saveBtn ? saveBtn.innerHTML : '';
    
    if (saveBtn) {
        saveBtn.disabled = true;
        saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Saving...';
    }
    if (cancelBtn) cancelBtn.disabled = true;
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/update_student_hours.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ student_id: studentId, required_hours: newHours })
        });
        
        const data = await response.json();
        console.log('Save response:', data);
        
        if (data.success) {
            showMessage('Hours updated successfully!', 'success');
            loadStudents();
        } else {
            showMessage('Error: ' + data.message, 'error');
            cancelEdit(studentId);
        }
    } catch (error) {
        console.error('Error saving hours:', error);
        showMessage('Error saving hours: ' + error.message, 'error');
        cancelEdit(studentId);
    } finally {
        if (saveBtn) {
            saveBtn.disabled = false;
            saveBtn.innerHTML = originalText;
        }
        if (cancelBtn) cancelBtn.disabled = false;
    }
}
// Load students for requirements filter
// Load students for requirements filter - simplified
async function loadStudentsForRequirements() {
    console.log('loadStudentsForRequirements called');
    
    try {
        // Use same endpoint for both advisor and super admin
        const response = await fetch('/TESDA-ATTENDANCE/php/get_advisor_students.php');
        const data = await response.json();
        
        console.log('Students data:', data);
        
        const select = document.getElementById('filter-student');
        if (select) {
            let options = '<option value="">-- Choose a student --</option>';
            
            if (data.success && data.students && data.students.length > 0) {
                data.students.forEach(student => {
                    options += `<option value="${student.id}">${student.full_name} (${student.advisor})</option>`;
                });
                select.innerHTML = options;
                console.log('Dropdown populated with', data.students.length, 'students');
            } else {
                select.innerHTML = '<option value="">No students found</option>';
                console.log('No students found');
            }
        }
    } catch (error) {
        console.error('Error loading students:', error);
    }
}
// Load student requirements
async function loadStudentRequirements() {
    const studentId = document.getElementById('filter-student').value;
    
    console.log('Loading requirements for student ID:', studentId);
    
    if (!studentId) {
        document.getElementById('student-info-card').style.display = 'none';
        document.getElementById('requirements-grid').style.display = 'none';
        return;
    }
    
    document.getElementById('student-info-card').style.display = 'flex';
    document.getElementById('requirements-grid').style.display = 'grid';
    
    try {
        const response = await fetch(`/TESDA-ATTENDANCE/php/get_student_requirements.php?student_id=${studentId}`);
        const data = await response.json();
        
        console.log('Requirements data:', data);
        
        if (data.success) {
            // Show student info
            document.getElementById('selected-student-name').textContent = data.student_name;
            
            const studentSchool = document.getElementById('selected-student-school');
            const studentPosition = document.getElementById('selected-student-position');
            if (studentSchool) studentSchool.textContent = data.student_school || 'Not set';
            if (studentPosition) studentPosition.textContent = data.student_position || 'Not set';
            
            // Update each requirement card
            const requirements = ['endorsement', 'moa', 'intent'];
            requirements.forEach(req => {
                const reqData = data.requirements[req];
                const statusSpan = document.getElementById(`${req}-status`);
                const filenameSpan = document.getElementById(`${req}-filename`);
                const dateSpan = document.getElementById(`${req}-date`);
                const commentsSpan = document.getElementById(`${req}-comments`);
                const viewBtn = document.querySelector(`#review-${req} .btn-view`);
                const approveBtn = document.querySelector(`#review-${req} .btn-approve`);
                const rejectBtn = document.querySelector(`#review-${req} .btn-reject`);
                
                if (reqData) {
                    let statusText = '';
                    let statusClass = '';
                    if (reqData.status === 'pending') {
                        statusText = 'PENDING';
                        statusClass = 'pending';
                    } else if (reqData.status === 'approved') {
                        statusText = 'APPROVED';
                        statusClass = 'approved';
                    } else if (reqData.status === 'rejected') {
                        statusText = 'REJECTED';
                        statusClass = 'rejected';
                    }
                    
                    if (statusSpan) {
                        statusSpan.textContent = statusText;
                        statusSpan.className = `status-badge ${statusClass}`;
                    }
                    if (filenameSpan) filenameSpan.textContent = reqData.file_name;
                    if (dateSpan) dateSpan.textContent = new Date(reqData.uploaded_at).toLocaleDateString();
                    if (commentsSpan) commentsSpan.textContent = reqData.comments || '-';
                    
                    if (viewBtn) {
                        viewBtn.disabled = false;
                        viewBtn.onclick = () => window.open(reqData.file_path, '_blank');
                    }
                    if (approveBtn) approveBtn.disabled = false;
                    if (rejectBtn) rejectBtn.disabled = false;
                } else {
                    if (statusSpan) {
                        statusSpan.textContent = 'NO FILE';
                        statusSpan.className = 'status-badge no-file';
                    }
                    if (filenameSpan) filenameSpan.textContent = '-';
                    if (dateSpan) dateSpan.textContent = '-';
                    if (commentsSpan) commentsSpan.textContent = '-';
                    
                    if (viewBtn) viewBtn.disabled = true;
                    if (approveBtn) approveBtn.disabled = true;
                    if (rejectBtn) rejectBtn.disabled = true;
                }
            });
        } else {
            showMessage('Error loading requirements: ' + data.message, 'error');
        }
    } catch (error) {
        console.error('Error loading requirements:', error);
        showMessage('Error loading requirements', 'error');
    }
}

// View requirement file
function viewRequirementFile(filePath) {
    if (filePath) {
        window.open(filePath, '_blank');
    }
}

// Update requirement status
async function updateRequirementStatus(requirementType, status) {
    const studentId = document.getElementById('filter-student').value;
    const commentTextarea = document.getElementById(`${requirementType}-comment-text`);
    const comments = commentTextarea ? commentTextarea.value : '';
    
    if (!studentId) {
        showMessage('Please select a student first', 'error');
        return;
    }
    
    let confirmMsg = status === 'approved' ? 'Approve' : 'Reject and Delete';
    if (!confirm(`Are you sure you want to ${confirmMsg} this requirement? ${status === 'rejected' ? 'The file will be permanently deleted.' : ''}`)) return;
    
    const button = event.target;
    const originalText = button.innerHTML;
    button.disabled = true;
    button.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/update_requirement_status.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
                student_id: studentId,
                requirement_type: requirementType,
                status: status,
                comments: comments
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            showMessage(data.message, 'success');
            loadStudentRequirements(); // Refresh
            if (commentTextarea) commentTextarea.value = '';
        } else {
            showMessage(data.message || 'Error updating status', 'error');
        }
    } catch (error) {
        console.error('Error updating status:', error);
        showMessage('Error updating status', 'error');
    } finally {
        button.disabled = false;
        button.innerHTML = originalText;
    }
}

// ==================== PATTERN TABLE ====================

// Load pattern table
function loadPatternTable() {
    const pattern = [
        { week: 'Week 1', days: ['Onsite', 'Onsite', 'Onsite', 'Rest', 'WFH', 'WFH'] },
        { week: 'Week 2', days: ['WFH', 'Onsite', 'Onsite', 'Onsite', 'Rest', 'WFH'] },
        { week: 'Week 3', days: ['WFH', 'WFH', 'Onsite', 'Onsite', 'Onsite', 'Rest'] },
        { week: 'Week 4', days: ['Rest', 'WFH', 'WFH', 'Onsite', 'Onsite', 'Onsite'] }
    ];
    
    const tbody = document.getElementById('pattern-table');
    if (!tbody) return;
    
    let html = '';
    pattern.forEach(week => {
        html += '<tr>';
        html += `<td><strong>${week.week}</strong></td>`;
        week.days.forEach(day => {
            let dayClass = '';
            if (day === 'Onsite') dayClass = 'onsite';
            else if (day === 'WFH') dayClass = 'wfh';
            else if (day === 'Rest') dayClass = 'rest';
            html += `<td class="${dayClass}">${day}</td>`;
        });
        html += '</tr>';
    });
    
    tbody.innerHTML = html;
}

// ==================== ATTENDANCE REPORTS ====================

// Verify advisor session
async function verifyAdvisorSession() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_session.php');
        const data = await response.json();
        
        console.log('Session verification:', data);
        
        if (!data.logged_in) {
            window.location.href = '/TESDA-ATTENDANCE/html/IDLE_home.html';
            return false;
        }
        
        if (!data.is_advisor && !data.is_admin) {
            console.error('User is not an advisor');
            window.location.href = '/TESDA-ATTENDANCE/html/Homepage.html';
            return false;
        }
        
        return true;
    } catch (error) {
        console.error('Session verification error:', error);
        return false;
    }
}

// Load student select dropdown for reports
async function loadStudentSelect() {
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_advisor_students.php');
        const data = await response.json();
        
        if (data.success) {
            const select = document.getElementById('report-student');
            if (!select) return;
            
            let options = '<option value="">Select a student...</option>';
            data.students.forEach(student => {
                options += `<option value="${student.id}">${student.full_name}</option>`;
            });
            select.innerHTML = options;
        }
    } catch (error) {
        console.error('Error loading students for report:', error);
    }
}

// Load attendance report
// Load attendance report (updated for Super Admin)
async function loadAttendanceReport() {
    let studentId;
    
    if (isSuperAdmin) {
        // For Super Admin, get student ID from the all-students table or filter
        studentId = document.getElementById('all-report-student')?.value;
        if (!studentId) {
            // Try to get from the regular report student select
            studentId = document.getElementById('report-student')?.value;
        }
    } else {
        studentId = document.getElementById('report-student')?.value;
    }
    
    if (!studentId) {
        showMessage('Please select a student', 'error');
        return;
    }
    
    try {
        const response = await fetch(`/TESDA-ATTENDANCE/php/get_student_attendance.php?student_id=${studentId}`);
        const data = await response.json();
        
        if (data.success) {
            displayAttendanceReport(data);
        } else {
            showMessage('Error loading report: ' + data.message, 'error');
        }
    } catch (error) {
        console.error('Error loading report:', error);
        showMessage('Error loading report', 'error');
    }
}
// Load all students for Super Admin report dropdown
async function loadAllStudentsForReport() {
    if (!isSuperAdmin) return;
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/get_all_students.php');
        const data = await response.json();
        
        if (data.success) {
            const select = document.getElementById('all-report-student');
            if (select) {
                let options = '<option value="">Select a student...</option>';
                data.students.forEach(student => {
                    options += `<option value="${student.id}">${student.full_name} (${student.advisor})</option>`;
                });
                select.innerHTML = options;
            }
        }
    } catch (error) {
        console.error('Error loading all students:', error);
    }
}

// Display attendance report
function displayAttendanceReport(data) {
    const container = document.getElementById('attendance-report');
    if (!container) return;
    
    if (!data.logs || data.logs.length === 0) {
        container.innerHTML = '<p class="loading-text">No attendance records found for this student.</p>';
        return;
    }
    
    let html = `
        <h3>${data.student_name} - Attendance Summary</h3>
        <div class="stats-summary" style="margin-bottom: 20px;">
            <div class="stat-badge">
                <i class="fas fa-calendar-check"></i>
                <span>${data.summary.total_days_worked}</span> Days Worked
            </div>
            <div class="stat-badge">
                <i class="fas fa-clock"></i>
                <span>${data.summary.total_hours_formatted}</span> Total Hours
            </div>
            <div class="stat-badge">
                <i class="fas fa-chart-line"></i>
                <span>${data.summary.attendance_rate}%</span> Attendance Rate
            </div>
            <div class="stat-badge">
                <i class="fas fa-exclamation-triangle"></i>
                <span>${data.summary.late_count}</span> Late Days
            </div>
        </div>
        
        <div class="table-container">
            <table class="report-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Day</th>
                        <th>Time In</th>
                        <th>Time Out</th>
                        <th>Hours</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
    `;
    
    data.logs.forEach(log => {
        let statusClass = '';
        if (log.status === 'Late') statusClass = 'status-late';
        else if (log.status === 'On Time') statusClass = 'status-ontime';
        else if (log.status && log.status.includes('Completed')) statusClass = 'status-completed';
        
        html += `
            <tr>
                <td>${formatDate(log.log_date)}</td>
                <td>${log.day_of_week || '—'}</td>
                <td>${log.time_in_formatted || '—'}</td>
                <td>${log.time_out_formatted || '—'}</td>
                <td>${log.hours_display || '—'}</td>
                <td><span class="status-badge ${statusClass}">${log.status || '—'}</span></td>
            </tr>
        `;
    });
    
    html += `
                </tbody>
            </table>
        </div>
    `;
    
    container.innerHTML = html;
}

// ==================== SCHEDULE SETTINGS ====================

// Update schedule time
async function updateScheduleTime() {
    const month = document.getElementById('schedule-month')?.value;
    const startTime = document.getElementById('start-time')?.value;
    const endTime = document.getElementById('end-time')?.value;
    
    const updateBtn = document.querySelector('#update-btn');
    if (!updateBtn) return;
    
    const originalText = updateBtn.innerHTML;
    updateBtn.disabled = true;
    updateBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Updating...';
    
    try {
        const response = await fetch('/TESDA-ATTENDANCE/php/update_schedule_time.php', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({ 
                month: month, 
                start_time: startTime, 
                end_time: endTime 
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            showMessage('Schedule time updated successfully!', 'success');
        } else {
            showMessage('Error: ' + data.message, 'error');
            if (data.message.includes('Unauthorized') || data.message.includes('Not logged in')) {
                setTimeout(() => {
                    window.location.href = '/TESDA-ATTENDANCE/html/IDLE_home.html';
                }, 2000);
            }
        }
    } catch (error) {
        console.error('Error updating schedule:', error);
        showMessage('Error updating schedule. Please try again.', 'error');
    } finally {
        updateBtn.disabled = false;
        updateBtn.innerHTML = originalText;
    }
}

// ==================== UTILITY FUNCTIONS ====================

// Format date
function formatDate(dateString) {
    if (!dateString) return '—';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', { month: 'short', day: 'numeric', year: 'numeric' });
}

// Show message
function showMessage(message, type) {
    const messageDiv = document.getElementById('message');
    if (!messageDiv) return;
    
    messageDiv.textContent = message;
    messageDiv.className = `message ${type}`;
    messageDiv.style.display = 'block';
    
    setTimeout(() => {
        messageDiv.style.display = 'none';
        messageDiv.className = 'message';
    }, 3000);
}

function initNavigation() {
    const tabs = document.querySelectorAll('.nav-tab');
    
    tabs.forEach(tab => {
        tab.addEventListener('click', () => {
            const tabName = tab.getAttribute('data-tab');
            
            // Update active tab
            tabs.forEach(t => t.classList.remove('active'));
            tab.classList.add('active');
            
            // Show corresponding section
            document.querySelectorAll('.content-section').forEach(section => {
                section.classList.remove('active-section');
            });
            
            // Handle special tab names
            let sectionId = '';
            if (tabName === 'all-advisors') sectionId = 'all-advisors-section';
            else if (tabName === 'ojt-history') sectionId = 'ojt-history-section';
            else if (tabName === 'archived-advisors') sectionId = 'archived-advisors-section';
            else if (tabName === 'students') sectionId = 'students-section';
            else if (tabName === 'schedule') sectionId = 'schedule-section';
            else if (tabName === 'attendance') sectionId = 'attendance-section';
            else if (tabName === 'reset-requests') sectionId = 'reset-requests-section';
            else if (tabName === 'requirements') sectionId = 'requirements-section';
            else sectionId = `${tabName}-section`;
            
            const targetSection = document.getElementById(sectionId);
            if (targetSection) targetSection.classList.add('active-section');
            
            // Load data based on tab
            if (tabName === 'all-advisors' && isSuperAdmin) loadAllAdvisors();
            else if (tabName === 'ojt-history' && isSuperAdmin) loadOjtHistory();
            else if (tabName === 'archived-advisors' && isSuperAdmin) loadArchivedAdvisors();
            else if (tabName === 'students') loadStudents();
            else if (tabName === 'reset-requests') loadResetRequests();
            else if (tabName === 'requirements') {
                // Call this when Requirements tab is clicked
                loadStudentsForRequirements();
                // Reset display
                const requirementsGrid = document.getElementById('requirements-grid');
                const studentInfoCard = document.getElementById('student-info-card');
                if (requirementsGrid) requirementsGrid.style.display = 'none';
                if (studentInfoCard) studentInfoCard.style.display = 'none';
                const filterStudent = document.getElementById('filter-student');
                if (filterStudent) filterStudent.value = '';
            }
        });
    });
}
// Logout function
function logout() {
    if (confirm('Are you sure you want to logout?')) {
        window.location.href = '/TESDA-ATTENDANCE/php/logout.php';
    }
}// ==================== OJT HISTORY LOG FUNCTIONS ====================

// Load OJT History
async function loadOjtHistory() {
    const advisor = document.getElementById('filter-advisor')?.value || '';
    const school = document.getElementById('filter-school')?.value || '';
    const year = document.getElementById('filter-year')?.value || '';
    const status = document.getElementById('filter-status')?.value || '';
    
    console.log('Loading OJT History with filters:', { advisor, school, year, status });
    
    let url = `/TESDA-ATTENDANCE/php/get_ojt_history.php?`;
    if (advisor) url += `advisor=${encodeURIComponent(advisor)}&`;
    if (school) url += `school=${encodeURIComponent(school)}&`;
    if (year) url += `year=${year}&`;
    if (status) url += `status=${status}&`;
    
    try {
        const response = await fetch(url);
        const data = await response.json();
        
        console.log('OJT History Response:', data);
        
        if (data.success) {
            renderOjtHistoryTable(data.students || []);
            updateOjtHistoryStats(data.summary || {});
        } else {
            console.error('Error:', data.message);
            const tbody = document.getElementById('history-list');
            if (tbody) tbody.innerHTML = '<tr><td colspan="10" class="loading-text">Error loading history</td</tr>';
        }
    } catch (error) {
        console.error('Error loading OJT history:', error);
        const tbody = document.getElementById('history-list');
        if (tbody) tbody.innerHTML = '<tr><td colspan="10" class="loading-text">Error loading history</td</tr>';
    }
}

// Render OJT History Table
function renderOjtHistoryTable(students) {
    const tbody = document.getElementById('history-list');
    if (!tbody) return;
    
    if (!students || students.length === 0) {
        tbody.innerHTML = '<tr><td colspan="10" class="loading-text">No OJT records found</td</tr>';
        return;
    }
    
    let html = '';
    students.forEach(student => {
        const statusClass = student.status === 'active' ? 'status-active' : 'status-completed';
        const statusText = student.status === 'active' ? 'Active' : 'Completed';
        
        html += `
            <tr>
                <td>${student.full_name}</td>
                <td>${student.school || '—'}</td>
                <td>${student.position || '—'}</td>
                <td>${student.advisor || '—'}</td>
                <td>${student.required_hours} hrs}%
                <td>${student.completed_hours} hrs}%
                <td>${student.remaining_hours} hrs}%
                <td>${student.start_date || 'N/A'}%
                <td>${student.last_activity || 'N/A'}%
                <td><span class="${statusClass}">${statusText}</span>}
            </tr>
        `;
    });
    
    tbody.innerHTML = html;
}

// Update OJT History Stats
function updateOjtHistoryStats(summary) {
    const totalEl = document.getElementById('total-students-count');
    const activeEl = document.getElementById('active-count');
    const completedEl = document.getElementById('completed-count');
    const hoursEl = document.getElementById('total-hours-completed');
    
    if (totalEl) totalEl.textContent = summary.total_students || 0;
    if (activeEl) activeEl.textContent = summary.active_count || 0;
    if (completedEl) completedEl.textContent = summary.completed_count || 0;
    if (hoursEl) hoursEl.textContent = (summary.total_hours || 0).toFixed(1);
}

// Reset OJT Filters
function resetOjtFilters() {
    const advisorSelect = document.getElementById('filter-advisor');
    const schoolSelect = document.getElementById('filter-school');
    const yearSelect = document.getElementById('filter-year');
    const statusSelect = document.getElementById('filter-status');
    
    if (advisorSelect) advisorSelect.value = '';
    if (schoolSelect) schoolSelect.value = '';
    if (yearSelect) yearSelect.value = '';
    if (statusSelect) statusSelect.value = '';
    
    loadOjtHistory();
}

// Load filter options for OJT History Log
async function loadOjtHistoryFilters() {
    try {
        // Load advisors
        const advisorRes = await fetch('/TESDA-ATTENDANCE/php/get_all_advisors.php');
        const advisorData = await advisorRes.json();
        if (advisorData.success) {
            const advisorSelect = document.getElementById('filter-advisor');
            if (advisorSelect) {
                let options = '<option value="">All Advisors</option>';
                advisorData.advisors.forEach(advisor => {
                    options += `<option value="${advisor.full_name}">${advisor.full_name}</option>`;
                });
                advisorSelect.innerHTML = options;
                console.log('Advisor filter loaded:', advisorData.advisors.length);
            }
        }
        
        // Load schools
        const schoolRes = await fetch('/TESDA-ATTENDANCE/php/get_schools.php');
        const schoolData = await schoolRes.json();
        if (schoolData.success) {
            const schoolSelect = document.getElementById('filter-school');
            if (schoolSelect) {
                let options = '<option value="">All Schools</option>';
                schoolData.data.forEach(school => {
                    options += `<option value="${school.school_name}">${school.school_name}</option>`;
                });
                schoolSelect.innerHTML = options;
                console.log('School filter loaded:', schoolData.data.length);
            }
        }
        
        // Load years from attendance logs
        const yearRes = await fetch('/TESDA-ATTENDANCE/php/get_ojt_years.php');
        const yearData = await yearRes.json();
        if (yearData.success) {
            const yearSelect = document.getElementById('filter-year');
            if (yearSelect) {
                let options = '<option value="">All Years</option>';
                yearData.years.forEach(year => {
                    options += `<option value="${year}">${year}</option>`;
                });
                yearSelect.innerHTML = options;
                console.log('Year filter loaded:', yearData.years.length);
            }
        }
    } catch (error) {
        console.error('Error loading filters:', error);
    }
}
// ==================== EXPORT FUNCTIONS ====================

// Export to Excel with proper formatting
function exportOjtToExcel() {
    // Get current filter values for report title
    const advisorSelect = document.getElementById('filter-advisor');
    const schoolSelect = document.getElementById('filter-school');
    const yearSelect = document.getElementById('filter-year');
    const statusSelect = document.getElementById('filter-status');
    
    const advisor = advisorSelect?.options[advisorSelect.selectedIndex]?.text || 'All';
    const school = schoolSelect?.options[schoolSelect.selectedIndex]?.text || 'All';
    const year = yearSelect?.value || 'All';
    const status = statusSelect?.options[statusSelect.selectedIndex]?.text || 'All';
    
    // Get summary stats
    const totalStudents = document.getElementById('total-students-count')?.textContent || '0';
    const activeCount = document.getElementById('active-count')?.textContent || '0';
    const completedCount = document.getElementById('completed-count')?.textContent || '0';
    const totalHours = document.getElementById('total-hours-completed')?.textContent || '0';
    
    // Get table data
    const table = document.querySelector('.history-table');
    if (!table) {
        showMessage('No data to export', 'error');
        return;
    }
    
    // Prepare data for worksheet
    const wsData = [];
    
    // Add Title and Report Info
    wsData.push(['OJT HISTORY LOG REPORT']);
    wsData.push(['Generated:', new Date().toLocaleString()]);
    wsData.push([]);
    wsData.push(['FILTERS APPLIED:']);
    wsData.push(['Advisor:', advisor]);
    wsData.push(['School:', school]);
    wsData.push(['Year:', year]);
    wsData.push(['Status:', status]);
    wsData.push([]);
    wsData.push(['SUMMARY STATISTICS:']);
    wsData.push(['Total Students', 'Active OJTs', 'Completed OJTs', 'Total Hours Completed']);
    wsData.push([totalStudents, activeCount, completedCount, totalHours]);
    wsData.push([]);
    wsData.push(['DETAILED OJT RECORDS:']);
    
    // Get headers
    const headers = [];
    const thead = table.querySelector('thead tr');
    if (thead) {
        thead.querySelectorAll('th').forEach(th => {
            headers.push(th.textContent.trim());
        });
    }
    wsData.push(headers);
    
    // Get data rows
    const tbody = table.querySelector('tbody');
    if (tbody) {
        tbody.querySelectorAll('tr').forEach(row => {
            const rowData = [];
            row.querySelectorAll('td').forEach(cell => {
                let text = cell.textContent.trim();
                text = text.replace(/\s+/g, ' ').trim();
                rowData.push(text);
            });
            if (rowData.length > 0 && rowData[0] !== 'No OJT records found' && rowData[0] !== 'Loading OJT History...') {
                wsData.push(rowData);
            }
        });
    }
    
    // Add footer
    wsData.push([]);
    wsData.push(['Report generated by OJT Management System']);
    wsData.push(['DLSU-D TESDA Center']);
    wsData.push([`Generated on: ${new Date().toLocaleString()}`]);
    
    // Create worksheet
    const ws = XLSX.utils.aoa_to_sheet(wsData);
    
    // Apply styles to cells
    const range = XLSX.utils.decode_range(ws['!ref']);
    
    // Style for Title (first row)
    for (let C = range.s.c; C <= range.e.c; ++C) {
        const address = XLSX.utils.encode_cell({r: 0, c: C});
        if (!ws[address]) continue;
        ws[address].s = {
            font: { bold: true, sz: 16, color: { rgb: "1E4A2F" } },
            alignment: { horizontal: "center", vertical: "center" }
        };
    }
    
    // Style for Headers (row 14 - where DETAILED OJT RECORDS header is)
    const headerRow = wsData.findIndex(row => row[0] === 'DETAILED OJT RECORDS:') + 1;
    for (let C = range.s.c; C <= range.e.c; ++C) {
        const address = XLSX.utils.encode_cell({r: headerRow, c: C});
        if (!ws[address]) continue;
        ws[address].s = {
            font: { bold: true, color: { rgb: "FFFFFF" } },
            fill: { fgColor: { rgb: "1E4A2F" } },
            alignment: { horizontal: "center", vertical: "center" }
        };
    }
    
    // Style for table headers
    const tableHeaderRow = wsData.findIndex(row => row[0] === 'Student Name');
    for (let C = range.s.c; C <= range.e.c; ++C) {
        const address = XLSX.utils.encode_cell({r: tableHeaderRow, c: C});
        if (!ws[address]) continue;
        ws[address].s = {
            font: { bold: true, color: { rgb: "FFFFFF" } },
            fill: { fgColor: { rgb: "2E8B57" } },
            alignment: { horizontal: "center", vertical: "center" }
        };
    }
    
    // Set column widths
    ws['!cols'] = [
        {wch: 25}, // Student Name
        {wch: 20}, // School
        {wch: 15}, // Position
        {wch: 25}, // Advisor
        {wch: 12}, // Required
        {wch: 12}, // Completed
        {wch: 12}, // Remaining
        {wch: 12}, // Start Date
        {wch: 12}, // Last Activity
        {wch: 10}  // Status
    ];
    
    // Create workbook and add worksheet
    const wb = XLSX.utils.book_new();
    XLSX.utils.book_append_sheet(wb, ws, 'OJT History Log');
    
    // Generate filename with date
    const filename = `OJT_History_Report_${new Date().toISOString().slice(0, 19).replace(/:/g, '-')}.xlsx`;
    
    // Save file
    XLSX.writeFile(wb, filename);
    showMessage('Excel report downloaded successfully!', 'success');
}

function exportOjtToPDF() {
    // Get current filter values
    const advisorSelect = document.getElementById('filter-advisor');
    const schoolSelect = document.getElementById('filter-school');
    const yearSelect = document.getElementById('filter-year');
    const statusSelect = document.getElementById('filter-status');
    
    const advisor = advisorSelect?.options[advisorSelect.selectedIndex]?.text || 'All';
    const school = schoolSelect?.options[schoolSelect.selectedIndex]?.text || 'All';
    const year = yearSelect?.value || 'All';
    const status = statusSelect?.options[statusSelect.selectedIndex]?.text || 'All';
    
    // Get summary stats
    const totalStudents = document.getElementById('total-students-count')?.textContent || '0';
    const activeCount = document.getElementById('active-count')?.textContent || '0';
    const completedCount = document.getElementById('completed-count')?.textContent || '0';
    const totalHours = document.getElementById('total-hours-completed')?.textContent || '0';
    
    // Get table HTML
    const table = document.querySelector('.history-table');
    if (!table) {
        showMessage('No data to export', 'error');
        return;
    }
    
    // Clone table to avoid modifying original
    const tableClone = table.cloneNode(true);
    
    // Create print window content with Excel-style formatting
    const printContent = `
    <!DOCTYPE html>
    <html>
    <head>
        <title>OJT History Log Report</title>
        <meta charset="UTF-8">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            body {
                font-family: 'Segoe UI', Arial, sans-serif;
                margin: 20px;
                padding: 20px;
                background: white;
            }
            .header {
                text-align: center;
                margin-bottom: 20px;
                padding: 15px;
                background: #1e4a2f;
                color: white;
                border-radius: 5px;
            }
            .header h1 {
                margin: 0;
                font-size: 24px;
            }
            .header p {
                margin: 5px 0;
                opacity: 0.9;
            }
            .filters-section {
                background: #f0f0f0;
                padding: 15px;
                margin-bottom: 20px;
                border-radius: 5px;
                border-left: 4px solid #1e4a2f;
            }
            .filters-section h3 {
                margin: 0 0 10px 0;
                color: #1e4a2f;
                font-size: 14px;
            }
            .filter-grid {
                display: flex;
                flex-wrap: wrap;
                gap: 20px;
            }
            .filter-item {
                font-size: 12px;
                background: white;
                padding: 5px 10px;
                border-radius: 3px;
                display: inline-block;
            }
            .filter-item strong {
                color: #1e4a2f;
            }
            .summary-section {
                background: #e8f5e8;
                padding: 15px;
                margin-bottom: 20px;
                border-radius: 5px;
                border: 1px solid #c8e6c8;
            }
            .summary-stats {
                display: flex;
                justify-content: space-around;
                text-align: center;
                flex-wrap: wrap;
            }
            .stat-box {
                padding: 10px 20px;
                background: white;
                border-radius: 8px;
                min-width: 120px;
                box-shadow: 0 1px 3px rgba(0,0,0,0.1);
            }
            .stat-number {
                font-size: 28px;
                font-weight: bold;
                color: #1e4a2f;
            }
            .stat-label {
                font-size: 11px;
                color: #666;
                margin-top: 5px;
            }
            .data-title {
                margin: 20px 0 10px 0;
                padding: 8px;
                background: #2e8b57;
                color: white;
                border-radius: 5px;
                font-size: 14px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 10px;
                font-size: 11px;
            }
            th {
                background: #2e8b57;
                color: white;
                padding: 10px 8px;
                text-align: left;
                border: 1px solid #1a5a3a;
            }
            td {
                padding: 8px;
                border: 1px solid #ddd;
                text-align: left;
            }
            tr:nth-child(even) {
                background: #f9f9f9;
            }
            tr:hover {
                background: #f0f7f0;
            }
            .status-active {
                background: #4caf50;
                color: white;
                padding: 3px 8px;
                border-radius: 12px;
                display: inline-block;
                font-size: 10px;
                font-weight: bold;
            }
            .status-completed {
                background: #2196f3;
                color: white;
                padding: 3px 8px;
                border-radius: 12px;
                display: inline-block;
                font-size: 10px;
                font-weight: bold;
            }
            .footer {
                margin-top: 20px;
                padding-top: 10px;
                text-align: center;
                font-size: 10px;
                color: #999;
                border-top: 1px solid #ddd;
            }
            @media print {
                body {
                    margin: 0;
                    padding: 10px;
                }
                .summary-stats {
                    break-inside: avoid;
                }
                table {
                    break-inside: auto;
                }
                tr {
                    break-inside: avoid;
                    break-after: auto;
                }
            }
        </style>
    </head>
    <body>
        <div class="header">
            <h1>📊 OJT HISTORY LOG REPORT</h1>
            <p>DLSU-D TESDA Center - Student OJT Tracking System</p>
            <p>Generated: ${new Date().toLocaleString()}</p>
        </div>
        
        <div class="filters-section">
            <h3>🔍 Applied Filters:</h3>
            <div class="filter-grid">
                <div class="filter-item"><strong>👨‍🏫 Advisor:</strong> ${escapeHtml(advisor)}</div>
                <div class="filter-item"><strong>🏫 School:</strong> ${escapeHtml(school)}</div>
                <div class="filter-item"><strong>📅 Year:</strong> ${escapeHtml(year)}</div>
                <div class="filter-item"><strong>🏁 Status:</strong> ${escapeHtml(status)}</div>
            </div>
        </div>
        
        <div class="summary-section">
            <h3>📈 Summary Statistics:</h3>
            <div class="summary-stats">
                <div class="stat-box">
                    <div class="stat-number">${totalStudents}</div>
                    <div class="stat-label">Total Students</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">${activeCount}</div>
                    <div class="stat-label">Active OJTs</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">${completedCount}</div>
                    <div class="stat-label">Completed OJTs</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">${totalHours}</div>
                    <div class="stat-label">Total Hours</div>
                </div>
            </div>
        </div>
        
        <div class="data-title">
            📋 DETAILED OJT RECORDS
        </div>
        ${tableClone.outerHTML}
        
        <div class="footer">
            <p>Report generated from OJT Management System | DLSU-D TESDA Center</p>
            <p>This is an official report of student OJT progress and history. For inquiries, contact the TESDA Office.</p>
        </div>
        
        <script>
            window.onload = function() {
                setTimeout(function() {
                    window.print();
                }, 500);
            }
        </` + `script>
    </body>
    </html>
    `;
    
    // Open print window
    const printWindow = window.open('', '_blank');
    printWindow.document.write(printContent);
    printWindow.document.close();
}
// Export to CSV (clean, no HTML)
function exportOjtToCSV() {
    // Get current filter values
    const advisorSelect = document.getElementById('filter-advisor');
    const schoolSelect = document.getElementById('filter-school');
    const yearSelect = document.getElementById('filter-year');
    const statusSelect = document.getElementById('filter-status');
    
    const advisor = advisorSelect?.options[advisorSelect.selectedIndex]?.text || 'All';
    const school = schoolSelect?.options[schoolSelect.selectedIndex]?.text || 'All';
    const year = yearSelect?.value || 'All';
    const status = statusSelect?.options[statusSelect.selectedIndex]?.text || 'All';
    
    // Get summary stats
    const totalStudents = document.getElementById('total-students-count')?.textContent || '0';
    const activeCount = document.getElementById('active-count')?.textContent || '0';
    const completedCount = document.getElementById('completed-count')?.textContent || '0';
    const totalHours = document.getElementById('total-hours-completed')?.textContent || '0';
    
    // Get table data
    const table = document.querySelector('.history-table');
    if (!table) {
        showMessage('No data to export', 'error');
        return;
    }
    
    const rows = [];
    
    // Add Report Header
    rows.push(['OJT HISTORY LOG REPORT']);
    rows.push([`Generated: ${new Date().toLocaleString()}`]);
    rows.push([]);
    rows.push(['FILTERS APPLIED:']);
    rows.push([`Advisor: ${advisor}`]);
    rows.push([`School: ${school}`]);
    rows.push([`Year: ${year}`]);
    rows.push([`Status: ${status}`]);
    rows.push([]);
    rows.push(['SUMMARY STATISTICS:']);
    rows.push([`Total Students: ${totalStudents}`]);
    rows.push([`Active OJTs: ${activeCount}`]);
    rows.push([`Completed OJTs: ${completedCount}`]);
    rows.push([`Total Hours Completed: ${totalHours}`]);
    rows.push([]);
    rows.push(['DETAILED OJT RECORDS:']);
    rows.push([]);
    
    // Get headers
    const headers = [];
    const thead = table.querySelector('thead tr');
    if (thead) {
        thead.querySelectorAll('th').forEach(th => {
            headers.push(th.textContent.trim());
        });
        rows.push(headers);
    }
    
    // Get data rows
    const tbody = table.querySelector('tbody');
    if (tbody) {
        tbody.querySelectorAll('tr').forEach(row => {
            const rowData = [];
            row.querySelectorAll('td').forEach(cell => {
                let text = cell.textContent.trim();
                // Remove any HTML tags
                text = text.replace(/<[^>]*>/g, '').replace(/\s+/g, ' ').trim();
                // Remove status badge classes, keep just the text
                if (text.includes('Active')) text = 'Active';
                if (text.includes('Completed')) text = 'Completed';
                rowData.push(text);
            });
            if (rowData.length > 0 && rowData[0] !== 'No OJT records found' && rowData[0] !== 'Loading OJT History...') {
                rows.push(rowData);
            }
        });
    }
    
    // Convert to CSV string
    const csvRows = rows.map(row => {
        return row.map(cell => {
            // Escape quotes and wrap in quotes if contains comma
            const cellStr = String(cell).replace(/"/g, '""');
            return cellStr.includes(',') ? `"${cellStr}"` : cellStr;
        }).join(',');
    }).join('\n');
    
    // Add BOM for UTF-8 encoding
    const blob = new Blob(["\uFEFF" + csvRows], { type: 'text/csv;charset=utf-8;' });
    const link = document.createElement('a');
    const url = URL.createObjectURL(blob);
    link.setAttribute('href', url);
    link.setAttribute('download', `OJT_History_Report_${new Date().toISOString().slice(0, 19).replace(/:/g, '-')}.csv`);
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    URL.revokeObjectURL(url);
    
    showMessage('CSV report downloaded successfully!', 'success');
}
// Helper function to escape HTML
function escapeHtml(text) {
    if (!text) return '';
    const div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}
// ==================== INITIALIZATION ====================

// Initialize when DOM is ready
document.addEventListener('DOMContentLoaded', async () => {
    console.log('✅ Advisor Dashboard Initialized');
    await checkLogin();
    await checkUserRole(); // Check if super admin
    initNavigation();
    initNotificationBell();
    
    // Load initial data
    loadStudents();
    loadPatternTable();
    loadStudentSelect();
    loadResetRequests();
    loadNotifications();
    
    // If Super Admin, load additional data
    if (isSuperAdmin) {
        console.log('👑 Loading Super Admin specific data...');
        loadOjtHistoryFilters();
        loadOjtHistory();
        loadStudentsForRequirements(); // Load all students for requirements dropdown
    }
    
    // Initialize Requirements section elements
    const requirementsSection = document.getElementById('requirements-section');
    if (requirementsSection) {
        const requirementsGrid = document.getElementById('requirements-grid');
        const studentInfoCard = document.getElementById('student-info-card');
        if (requirementsGrid) requirementsGrid.style.display = 'none';
        if (studentInfoCard) studentInfoCard.style.display = 'none';
    }
    
    // Also pre-load students for requirements dropdown if Super Admin
    if (isSuperAdmin) {
        const filterStudent = document.getElementById('filter-student');
        if (filterStudent && filterStudent.options.length <= 1) {
            loadStudentsForRequirements();
        }
    }
    
    // Auto-refresh notifications every 30 seconds
    setInterval(() => {
        const resetSection = document.getElementById('reset-requests-section');
        if (resetSection && resetSection.classList.contains('active-section')) {
            loadResetRequests();
        }
        loadNotifications();
        
        // Auto-refresh OJT History if Super Admin and on that tab
        if (isSuperAdmin) {
            const ojtSection = document.getElementById('ojt-history-section');
            if (ojtSection && ojtSection.classList.contains('active-section')) {
                loadOjtHistory();
            }
        }
    }, 30000);
});