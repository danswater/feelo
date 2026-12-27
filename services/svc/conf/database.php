<?php

// Same DB_* environment variables as services/application/settings/database.php.
$db_host = getenv('DB_HOST') ?: 'localhost';
if (getenv('DB_PORT')) {
	$db_host .= ':' . getenv('DB_PORT');
}
$db_user = getenv('DB_USER') ?: 'root';
$db_pass = getenv('DB_PASSWORD') ?: '';
$db_schema = getenv('DB_NAME') ?: 'feelo';

// Create connection
$con = mysql_connect($db_host,$db_user,$db_pass);

$conn = mysql_select_db($db_schema, $con);

// Check connection
if (mysqli_connect_errno($con)){
  		echo "Failed to connect to MySQL: " . mysqli_connect_error();
}

?>