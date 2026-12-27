<?php

$con = Api_Library_Db::connect();

// Check connection
if (mysqli_connect_errno($con)){
  		echo "Failed to connect to MySQL: " . mysqli_connect_error();
}

?>