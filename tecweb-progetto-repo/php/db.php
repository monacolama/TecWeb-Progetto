<?php
/*
 * Database connection (MySQLi).
 * Credentials live only in php/config.php, which is NOT committed: copy php/config.example.php.
 */

// Turn MySQLi errors into exceptions, so they can be handled with try/catch.
mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

/**
 * Opens a connection to the database.
 *
 * @throws mysqli_sql_exception if the connection fails
 */
function getConnection(): mysqli
{
    require __DIR__ . "/config.php"; // defines $dbHost, $dbUser, $dbPassword, $dbName

    $connection = new mysqli($dbHost, $dbUser, $dbPassword, $dbName);
    $connection->set_charset("utf8mb4");
    return $connection;
}
