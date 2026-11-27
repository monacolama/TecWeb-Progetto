<?php
require_once "php/page.php";

try {
    echo buildPage([
        "title"       => "[Nome del sito]: [descrizione breve con parola chiave]",
        "description" => "[Descrizione della home con parole chiave, massimo 145 caratteri.]",
        "keywords"    => "[parola chiave 1], [parola chiave 2], [parola chiave 3]",
        "breadcrumb"  => '<span lang="en">Home</span>',
        "content"     => loadTemplate("home.html"),
        "currentPage" => "home",
    ]);
} catch (Throwable $error) {
    http_response_code(500);
    echo "Il sito non è al momento disponibile. Riprova più tardi.";
}
