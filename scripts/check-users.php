<?php
/*
 * Checks that the users required by the exam rules exist and can log in: admin/admin and user/user.
 * Run by the GitHub pipeline after importing db/schema.sql. It also works locally,
 * with the database configured in php/config.php:  php scripts/check-users.php
 * Not copied to the server (deploy.sh skips the scripts folder).
 */

require_once __DIR__ . "/../php/db.php";

// username => expected role; the password is the same as the username
const REQUIRED_USERS = [
    "admin" => "admin",
    "user"  => "user",
];

try {
    $connection = getConnection();
} catch (mysqli_sql_exception $error) {
    echo "ERROR: cannot connect to the database (check php/config.php): " . $error->getMessage() . "\n";
    exit(1);
}

$statement = $connection->prepare("SELECT password_hash, role FROM `user` WHERE username = ?");
$status = 0;

foreach (REQUIRED_USERS as $username => $role) {
    $statement->bind_param("s", $username);
    $statement->execute();
    $result = $statement->get_result();
    $row = $result->fetch_assoc();
    $result->free();

    if ($row === null) {
        echo "ERROR: user \"$username\" does not exist\n";
        $status = 1;
    } elseif (!password_verify($username, $row["password_hash"])) {
        echo "ERROR: the password of \"$username\" is not \"$username\"\n";
        $status = 1;
    } elseif ($row["role"] !== $role) {
        echo "ERROR: user \"$username\" has role \"" . $row["role"] . "\" instead of \"$role\"\n";
        $status = 1;
    } else {
        echo "OK: $username / $username, role $role\n";
    }
}

$statement->close();
$connection->close();
exit($status);
