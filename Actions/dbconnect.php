
<?php
$db_name = "u767781856_remer_fitness";
$conn = mysqli_connect("localhost", "root", "", $db_name);

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}


mysqli_query($conn, "SET time_zone = '+08:00'");
date_default_timezone_set('Asia/Manila');

?>