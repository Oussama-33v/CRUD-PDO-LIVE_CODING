<?php

// call the envirement variables
$host    = getenv('DB_HOST') ?: 'db';
$db      = getenv('DB_NAME') ?: 'demo_db';
$user    = getenv('DB_USER') ?: 'oussama';
$pass    = getenv('DB_PASS') ?: 'oussama_pass';
$charset = 'utf8mb4';

// declare the DSN
$dsn = "mysql:host=$host;dbname=$db;charset=$charset";

$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
    error_log('Database connection failed: ' . $e->getMessage());
    http_response_code(500);
    exit('Database connection error. Please try again later.');
}