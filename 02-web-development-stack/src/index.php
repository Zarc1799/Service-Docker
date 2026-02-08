<?php
$conn = new mysqli('db', 'devuser', 'devpassword', 'mi_proyecto');
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
echo "<h1>¡Funciona!</h1>";
echo "<p>Conexión exitosa a MariaDB desde PHP.</p>";
echo "<p>Host: " . gethostname() . "</p>";
?>
