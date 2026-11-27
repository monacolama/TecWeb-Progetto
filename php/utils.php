<?php
/*
 * Small helpers shared by every page.
 */

/**
 * Escapes a value before printing it in the page (prevents XSS and keeps the output well-formed XML).
 */
function e(string $value): string
{
    return htmlspecialchars($value, ENT_QUOTES | ENT_XML1, "UTF-8");
}

/**
 * Reads a template file from the templates folder.
 *
 * @throws RuntimeException if the file does not exist
 */
function loadTemplate(string $name): string
{
    $path = __DIR__ . "/../templates/" . $name;
    if (!is_readable($path)) {
        throw new RuntimeException("Template not found: " . $name);
    }
    return file_get_contents($path);
}
