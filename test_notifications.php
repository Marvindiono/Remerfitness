<?php
/**
 * Notification System Test & Debug Page
 * Use this to test and debug your notification system
 */

session_start();

require_once 'Actions/dbconnect.php';
require_once 'notification.php';

// For testing, simulate a logged-in user if not logged in
if (!isset($_SESSION['user_id']) && !isset($_SESSION['id'])) {
    // Try to get a test user from database
    $test_user = $conn->query("SELECT user_id FROM user LIMIT 1");
    if ($test_user && $test_user->num_rows > 0) {
        $user = $test_user->fetch_assoc();
        $_SESSION['user_id'] = $user['user_id'];    
        $_SESSION['user_type'] = 'member';
        $simulated = true;
    } else {
        die('<div style="padding: 20px; background: #f8d7da; color: #721c24; border-radius: 5px; margin: 20px;">
            <h3>⚠️ No User Found</h3>
            <p>Please login first or create a member account!</p>
            <a href="login.php" style="color: #721c24; font-weight: bold;">Go to Login Page</a>
            </div>');
    }
} else {
    $simulated = false;
}

// Get user info from session (supports both user_id and id)
$current_user_id = $_SESSION['user_id'] ?? $_SESSION['id'] ?? null;
$user_type = $_SESSION['user_type'] ?? $_SESSION['role'] ?? 'member';

if (!$current_user_id) {
    die('<div style="padding: 20px; background: #f8d7da; color: #721c24; border-radius: 5px; margin: 20px;">
        <h3>⚠️ Session Error</h3>
        <p>No valid user session found. Please login first.</p>
        <a href="login.php" style="color: #721c24; font-weight: bold;">Go to Login Page</a>
        </div>');
}

// Handle actions
$message = '';
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $notif = new Notification($conn);
        
        if (isset($_POST['create_test'])) {
            // Create test notification
            $success = $notif->create(
                $current_user_id,
                $_POST['type'] ?? 'system',
                $_POST['title'] ?? 'Test Notification',
                $_POST['message'] ?? 'This is a test notification',
                $_POST['target_user_type'] ?? 'member'
            );
            
            if ($success) {
                $message = "✅ Test notification created successfully!";
            } else {
                $error = "❌ Failed to create notification";
            }
        }
        
        if (isset($_POST['create_all_8'])) {
            // Create all 8 member notification types
            $notifications = [
                ['type' => 'membership_expiry', 'title' => 'Membership Expiring Soon', 'message' => 'Hi! Your membership will expire in 3 days. Renew now to continue your workouts!'],
                ['type' => 'payment_due', 'title' => 'Payment Reminder', 'message' => 'Reminder: Your monthly payment of ₱1,200 is due tomorrow.'],
                ['type' => 'class_booking', 'title' => 'Class Booked Successfully', 'message' => 'You have successfully booked Zumba Class with Coach Anna on Oct 28, 2025 at 4:00 PM.'],
                ['type' => 'class_reminder', 'title' => 'Class Starting Soon', 'message' => 'Reminder: Your Boxing Class starts today at 6:00 PM.'],
                ['type' => 'renewal_confirmation', 'title' => 'Membership Renewed', 'message' => 'Thank you! Your membership has been renewed until Dec 30, 2025.'],
                ['type' => 'promo', 'title' => 'Special Promo Alert! 🎉', 'message' => 'Get 10% off on annual membership! Promo valid until Oct 31.'],
                ['type' => 'class_reschedule', 'title' => 'Class Rescheduled', 'message' => 'Your Yoga Class on Oct 27 was rescheduled to Oct 29 at 3:00 PM.'],
                ['type' => 'check_in', 'title' => 'Check-In Successful', 'message' => 'You checked in at REMER Fitness Gym — keep it up!']
            ];
            
            $created = 0;
            foreach ($notifications as $notif_data) {
                if ($notif->create($current_user_id, $notif_data['type'], $notif_data['title'], $notif_data['message'], 'member')) {
                    $created++;
                }
            }
            
            $message = "✅ Created {$created} / 8 test notifications!";
        }
        
        if (isset($_POST['mark_all_read'])) {
            $success = $notif->markAllAsRead($current_user_id, $user_type);
            $message = $success ? "✅ All notifications marked as read!" : "❌ Failed to mark as read";
        }
        
        if (isset($_POST['delete_all_read'])) {
            $success = $notif->deleteAllRead($current_user_id, $user_type);
            $message = $success ? "✅ All read notifications deleted!" : "❌ Failed to delete";
        }
        
        if (isset($_POST['broadcast'])) {
            $count = $notif->broadcastToUserType(
                $_POST['broadcast_user_type'],
                $_POST['broadcast_type'],
                $_POST['broadcast_title'],
                $_POST['broadcast_message']
            );
            $message = "✅ Broadcast sent to {$count} users!";
        }
        
    } catch (Exception $e) {
        $error = "❌ Error: " . $e->getMessage();
    }
}

// Get notification stats
try {
    $notif = new Notification($conn);
    $unread_count = $notif->getUnreadCount($current_user_id, $user_type);
    $all_notifications = $notif->getUserNotifications($current_user_id, 50, false, $user_type);
} catch (Exception $e) {
    $error = "❌ Error loading notifications: " . $e->getMessage();
    $unread_count = 0;
    $all_notifications = [];
}

// Check database connection
$db_status = ($conn && $conn->ping()) ? "✅ Connected" : "❌ Not Connected";

// Check if notifications table exists
$table_exists = false;
try {
    $result = $conn->query("SHOW TABLES LIKE 'notifications'");
    $table_exists = ($result && $result->num_rows > 0);
} catch (Exception $e) {
    $table_exists = false;
}

// Get total notification count
$total_in_db = 0;
try {
    $result = $conn->query("SELECT COUNT(*) as total FROM notifications");
    if ($result) {
        $row = $result->fetch_assoc();
        $total_in_db = $row['total'];
    }
} catch (Exception $e) {
    $total_in_db = 0;
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notification System Test - Remer Fitness Gym</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/remixicon@3.5.0/fonts/remixicon.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        .test-container {
            max-width: 1200px;
            margin: 0 auto;
        }
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            margin-bottom: 20px;
        }
        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            font-weight: bold;
        }
        .status-badge {
            padding: 0.5rem 1rem;
            border-radius: 10px;
            font-weight: bold;
        }
        .status-success { background: #d4edda; color: #155724; }
        .status-error { background: #f8d7da; color: #721c24; }
        .status-info { background: #d1ecf1; color: #0c5460; }
        .status-warning { background: #fff3cd; color: #856404; }
        .notification-item {
            padding: 1rem;
            border-bottom: 1px solid #eee;
            transition: all 0.3s;
        }
        .notification-item:hover {
            background: #f8f9fa;
        }
        .notification-item.unread {
            background: linear-gradient(90deg, #e7f3ff 0%, #ffffff 100%);
            border-left: 3px solid #667eea;
        }
        .btn-gradient {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            color: white;
        }
        .btn-gradient:hover {
            background: linear-gradient(135deg, #764ba2 0%, #667eea 100%);
            color: white;
        }
        .alert-simulated {
            background: #fff3cd;
            border: 2px solid #ffc107;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="test-container">
        <?php if ($simulated): ?>
        <div class="alert-simulated">
            <h5><i class="ri-information-line"></i> Simulated Session</h5>
            <p class="mb-0">You're not logged in, so we simulated a user session for testing. For best results, please <a href="login.php" style="font-weight: bold;">login as a real member</a>.</p>
        </div>
        <?php endif; ?>

        <div class="card">
            <div class="card-header">
                <i class="ri-notification-4-line"></i> Notification System Test & Debug
            </div>
            <div class="card-body">
                <h5 class="mb-3">System Status</h5>
                
                <div class="row g-3 mb-4">
                    <div class="col-md-3">
                        <div class="status-badge <?= $conn ? 'status-success' : 'status-error' ?>">
                            <i class="ri-database-2-line"></i> Database: <?= $db_status ?>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="status-badge <?= $table_exists ? 'status-success' : 'status-error' ?>">
                            <i class="ri-table-line"></i> Table: <?= $table_exists ? '✅ Exists' : '❌ Missing' ?>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="status-badge status-info">
                            <i class="ri-user-line"></i> User ID: <?= $current_user_id ?>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="status-badge status-info">
                            <i class="ri-shield-user-line"></i> Type: <?= ucfirst($user_type) ?>
                        </div>
                    </div>
                </div>

                <div class="row g-3 mb-4">
                    <div class="col-md-4">
                        <div class="status-badge status-warning">
                            <i class="ri-notification-badge-line"></i> Unread: <?= $unread_count ?>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="status-badge status-info">
                            <i class="ri-file-list-line"></i> Your Total: <?= count($all_notifications) ?>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="status-badge status-info">
                            <i class="ri-database-line"></i> DB Total: <?= $total_in_db ?>
                        </div>
                    </div>
                </div>

                <?php if ($message): ?>
                    <div class="alert alert-success alert-dismissible fade show">
                        <?= $message ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <?php endif; ?>

                <?php if ($error): ?>
                    <div class="alert alert-danger alert-dismissible fade show">
                        <?= $error ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <?php endif; ?>

                <?php if (!$table_exists): ?>
                    <div class="alert alert-warning">
                        <strong>⚠️ Warning:</strong> The notifications table doesn't exist. 
                        Please run the SQL from <code>notifications_table.sql</code> in your database.
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <div class="row">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <i class="ri-add-circle-line"></i> Create Test Notification
                    </div>
                    <div class="card-body">
                        <form method="POST">
                            <div class="mb-3">
                                <label class="form-label">Type</label>
                                <select name="type" class="form-select" required>
                                    <option value="membership_expiry">🕒 Membership Expiry</option>
                                    <option value="payment_due">💰 Payment Due</option>
                                    <option value="class_booking">🏋️ Class Booking</option>
                                    <option value="class_reminder">⏰ Class Reminder</option>
                                    <option value="renewal_confirmation">🧾 Renewal Confirmation</option>
                                    <option value="promo">🏅 Promo</option>
                                    <option value="class_reschedule">🏃 Class Reschedule</option>
                                    <option value="check_in">📊 Check-In</option>
                                    <option value="announcement">📢 Announcement</option>
                                    <option value="system">⚙️ System</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Title</label>
                                <input type="text" name="title" class="form-control" value="Test Notification" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Message</label>
                                <textarea name="message" class="form-control" rows="3" required>This is a test notification message.</textarea>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Target User Type</label>
                                <select name="target_user_type" class="form-select" required>
                                    <option value="member" selected>Members</option>
                                    <option value="all">All Users</option>
                                    <option value="admin">Admins</option>
                                    <option value="staff">Staff</option>
                                    <option value="coach">Coaches</option>
                                    <option value="cashier">Cashiers</option>
                                </select>
                            </div>
                            <button type="submit" name="create_test" class="btn btn-gradient w-100 mb-2">
                                <i class="ri-send-plane-line"></i> Create Single Notification
                            </button>
                            <button type="submit" name="create_all_8" class="btn btn-success w-100">
                                <i class="ri-notification-badge-line"></i> Create All 8 Member Notifications
                            </button>
                        </form>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">
                        <i class="ri-broadcast-line"></i> Broadcast Notification
                    </div>
                    <div class="card-body">
                        <form method="POST">
                            <div class="mb-3">
                                <label class="form-label">Broadcast To</label>
                                <select name="broadcast_user_type" class="form-select" required>
                                    <option value="member">All Members</option>
                                    <option value="admin">All Admins</option>
                                    <option value="staff">All Staff</option>
                                    <option value="coach">All Coaches</option>
                                    <option value="cashier">All Cashiers</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Type</label>
                                <select name="broadcast_type" class="form-select" required>
                                    <option value="announcement">Announcement</option>
                                    <option value="promo">Promo</option>
                                    <option value="system">System</option>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Title</label>
                                <input type="text" name="broadcast_title" class="form-control" value="Important Announcement" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Message</label>
                                <textarea name="broadcast_message" class="form-control" rows="2" required>This is a broadcast message to all selected users.</textarea>
                            </div>
                            <button type="submit" name="broadcast" class="btn btn-gradient w-100">
                                <i class="ri-broadcast-line"></i> Send Broadcast
                            </button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-6">
                <div class="card">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <span><i class="ri-notification-3-line"></i> Your Notifications (<?= $unread_count ?> unread)</span>
                        <div>
                            <form method="POST" class="d-inline">
                                <button type="submit" name="mark_all_read" class="btn btn-sm btn-light me-1" title="Mark all as read">
                                    <i class="ri-check-double-line"></i>
                                </button>
                            </form>
                            <form method="POST" class="d-inline">
                                <button type="submit" name="delete_all_read" class="btn btn-sm btn-light" title="Delete read notifications">
                                    <i class="ri-delete-bin-line"></i>
                                </button>
                            </form>
                        </div>
                    </div>
                    <div class="card-body p-0" style="max-height: 600px; overflow-y: auto;">
                        <?php if (empty($all_notifications)): ?>
                            <div class="text-center py-5">
                                <i class="ri-notification-off-line display-1 text-muted"></i>
                                <p class="text-muted mt-3">No notifications yet</p>
                                <p class="text-muted">Click "Create All 8 Member Notifications" to test</p>
                            </div>
                        <?php else: ?>
                            <?php foreach ($all_notifications as $notification): ?>
                                <div class="notification-item <?= !$notification['is_read'] ? 'unread' : '' ?>">
                                    <div class="d-flex justify-content-between align-items-start">
                                        <div class="flex-grow-1">
                                            <strong class="d-block mb-1">
                                                <?= htmlspecialchars($notification['title']) ?>
                                                <?php if (!$notification['is_read']): ?>
                                                    <span class="badge bg-primary ms-2">New</span>
                                                <?php endif; ?>
                                            </strong>
                                            <p class="mb-1 text-muted small">
                                                <?= htmlspecialchars($notification['message']) ?>
                                            </p>
                                            <small class="text-muted">
                                                <i class="ri-time-line"></i> <?= date('M j, Y g:i A', strtotime($notification['created_at'])) ?>
                                                <span class="badge bg-secondary ms-2"><?= $notification['type'] ?></span>
                                            </small>
                                        </div>
                                    </div>
                                </div>
                            <?php endforeach; ?>
                        <?php endif; ?>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">
                        <i class="ri-code-line"></i> Quick Actions
                    </div>
                    <div class="card-body">
                        <div class="d-grid gap-2">
                            <a href="member_shop.php" class="btn btn-outline-primary">
                                <i class="ri-shopping-bag-line"></i> Go to Member Shop (Test Popup)
                            </a>
                            <a href="notifications.php" class="btn btn-outline-success">
                                <i class="ri-notification-4-line"></i> View Full Notifications Page
                            </a>
                            <button type="button" class="btn btn-outline-info" onclick="location.reload()">
                                <i class="ri-refresh-line"></i> Refresh Page
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <i class="ri-bug-line"></i> Debug Information
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-6">
                        <h6>Session Data:</h6>
                        <pre class="bg-light p-3 rounded" style="font-size: 12px;"><?php print_r($_SESSION); ?></pre>
                    </div>
                    <div class="col-md-6">
                        <h6>Database Info:</h6>
                        <pre class="bg-light p-3 rounded" style="font-size: 12px;"><?php
                        if ($conn) {
                            echo "Host: " . $conn->host_info . "\n";
                            echo "Database: " . (method_exists($conn, 'get_server_info') ? $conn->get_server_info() : 'N/A') . "\n";
                            echo "Character Set: " . $conn->character_set_name() . "\n";
                            echo "Total Notifications in DB: " . $total_in_db . "\n";
                        } else {
                            echo "Connection not available";
                        }
                        ?></pre>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>