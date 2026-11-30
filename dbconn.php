<?php

$host = "localhost";
$user = "root";
$password = "";
$dbname = "bhsms";
$charset = "utf8mb4";

$dsn = "mysqli:host=$host;db=$dbname;charset=$charset";

$attributes = [
	PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
	PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
	PDO::ATTR_EMULATE_PREPARES => false
];

try{
	$pdo = new PDO($dsn, $user, $password, $attributes);
}
catch(PDOException $e){
	die("Database connection failed" . $e->getmessage());
}

?>