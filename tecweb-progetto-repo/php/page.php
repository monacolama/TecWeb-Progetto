<?php
/*
 * Builds complete pages from templates/layout.html.
 * The layout holds everything shared (head, header, menu, breadcrumb, footer);
 * each page only provides its own data and the content of <main>.
 */

require_once __DIR__ . "/utils.php";

/*
 * Main menu, in display order. The key identifies the page (see "currentPage" in buildPage()).
 * "lang" is set when the label is not Italian, so screen readers pronounce it correctly.
 */
const MENU_ITEMS = [
    "home" => ["href" => "index.php", "label" => "Home", "lang" => "en"],
    // "events" => ["href" => "events.php", "label" => "Eventi"],
];

/**
 * Returns the <li> elements of the main menu.
 * The current page is plain text, not a link (no circular links).
 */
function buildMenu(string $currentPage): string
{
    $items = "";
    foreach (MENU_ITEMS as $key => $item) {
        $label = e($item["label"]);
        if (isset($item["lang"])) {
            $label = '<span lang="' . e($item["lang"]) . '">' . $label . "</span>";
        }

        if ($key === $currentPage) {
            $items .= '                <li id="current-link" aria-current="page">' . $label . "</li>\n";
        } else {
            $items .= '                <li><a href="' . e($item["href"]) . '">' . $label . "</a></li>\n";
        }
    }
    return rtrim($items, "\n");
}

/**
 * Fills the layout with the page data and returns the complete HTML.
 *
 * Keys of $page:
 *  - title, description, keywords: plain text (escaped here)
 *  - breadcrumb, content: HTML already safe (built by us, user data already escaped with e())
 *  - currentPage: key of MENU_ITEMS
 *  - robots (optional): "index, follow" by default, use "noindex, nofollow" for private pages
 */
function buildPage(array $page): string
{
    $layout = loadTemplate("layout.html");

    $replacements = [
        "{{TITLE}}"       => e($page["title"]),
        "{{DESCRIPTION}}" => e($page["description"]),
        "{{KEYWORDS}}"    => e($page["keywords"]),
        "{{ROBOTS}}"      => e($page["robots"] ?? "index, follow"),
        "{{MENU}}"        => buildMenu($page["currentPage"]),
        "{{BREADCRUMB}}"  => $page["breadcrumb"],
        "{{CONTENT}}"     => $page["content"],
    ];

    return str_replace(array_keys($replacements), array_values($replacements), $layout);
}
