<?php
$path = __DIR__ . '/uploads/payments/payment_proofs/test.txt';
$content = "Test file created on " . date('Y-m-d H:i:s');

if (file_put_contents($path, $content)) {
    echo "✅ File successfully created at: " . $path;
} else {
    echo "❌ Failed to write file. Check folder permissions.";
}
?>
