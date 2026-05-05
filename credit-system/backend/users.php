<?php
session_start();
include '../frontend/navbar.php';
include 'db.php';
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Users</title>
  <link rel="stylesheet" href="../frontend/style.css">
</head>
<body>
  <h2>Users</h2>
  <?php
  if ($_SESSION['role'] === 'owner') {
      $sql = "SELECT id, name, email, phone, role FROM users ORDER BY role, name";
      $result = $conn->query($sql);

      echo "<table>
              <tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Role</th></tr>";

      if ($result && $result->num_rows > 0) {
          while ($row = $result->fetch_assoc()) {
              echo "<tr>
                      <td>".$row['id']."</td>
                      <td>".$row['name']."</td>
                      <td>".$row['email']."</td>
                      <td>".$row['phone']."</td>
                      <td>".$row['role']."</td>
                    </tr>";
          }
      } else {
          echo "<tr><td colspan='5'>No users found</td></tr>";
      }
      echo "</table>";
  } else {
      echo "<p style='text-align:center;'>Access denied. Customers cannot view all users.</p>";
  }

  $conn->close();
  ?>
  <footer><h4>Powered by Credit System</h4></footer>
</body>
</html>
