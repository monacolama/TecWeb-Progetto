/*
 * script.js - the only JavaScript file of the site, loaded with defer.
 * Progressive enhancement: every page must also work without this file.
 */

// Run only on browsers that support what we use (feature test, not browser sniffing).
if ("querySelector" in document && "addEventListener" in window) {
    document.addEventListener("DOMContentLoaded", function () {
        // Call here the init functions of each feature, for example:
        // initEventForm();
    });
}
