<?php
include 'db.php';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name     = $_POST['name'];
    $phone    = $_POST['phone'];
    $email    = $_POST['email'];
    $password = $_POST['password']; // plain text from form
    $role     = 'owner';            // force role to owner
    $credit_limit = 0.00;           // owners don’t need a credit limit

    // ✅ Hash before storing
    $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

    $stmt = $conn->prepare("INSERT INTO users (name, phone, email, password, role, credit_limit) 
                            VALUES (?, ?, ?, ?, ?, ?)");
    $stmt->bind_param("sssssd", $name, $phone, $email, $hashedPassword, $role, $credit_limit);

    if ($stmt->execute()) {
        echo "Owner registration successful. <a href='../frontend/login.html'>Login here</a>";
    } else {
        echo "Error: " . $stmt->error;
    }

    $stmt->close();
    $conn->close();
}
?>
