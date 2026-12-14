// AEC Connect site scripts: mobile nav, screenshot placeholders and lightbox,
// docs table-of-contents highlighting, and store-listing checks.
(function () {
  "use strict";

  // Mobile navigation
  var toggle = document.querySelector(".nav-toggle");
  var nav = document.getElementById("site-nav");
  if (toggle && nav) {
    toggle.addEventListener("click", function () {
      var open = nav.classList.toggle("open");
      toggle.setAttribute("aria-expanded", String(open));
    });
  }

  // Screenshots: show a labelled placeholder until the image file exists
  document.querySelectorAll(".shot img").forEach(function (img) {
    var fig = img.closest(".shot");
    fig.setAttribute("data-file", img.getAttribute("src"));
    function markMissing() { fig.classList.add("missing"); }
    if (img.complete && img.naturalWidth === 0) markMissing();
    img.addEventListener("error", markMissing);
  });

  // Lightbox for screenshots
  var box = document.querySelector(".lightbox");
  if (box) {
    var boxImg = box.querySelector("img");
    var close = function () { box.hidden = true; boxImg.removeAttribute("src"); };
    document.querySelectorAll(".shot img").forEach(function (img) {
      img.addEventListener("click", function () {
        boxImg.src = img.src;
        boxImg.alt = img.alt;
        box.hidden = false;
      });
    });
    box.addEventListener("click", function (e) {
      if (e.target === box || e.target.classList.contains("lightbox-close")) close();
    });
    document.addEventListener("keydown", function (e) {
      if (e.key === "Escape" && !box.hidden) close();
    });
  }

  // Docs: highlight the section currently on screen in the table of contents
  var tocLinks = document.querySelectorAll(".toc a");
  if (tocLinks.length && "IntersectionObserver" in window) {
    var byId = {};
    tocLinks.forEach(function (a) { byId[a.getAttribute("href").slice(1)] = a; });
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (!entry.isIntersecting) return;
        tocLinks.forEach(function (a) { a.classList.remove("active"); });
        var link = byId[entry.target.id];
        if (link) link.classList.add("active");
      });
    }, { rootMargin: "-30% 0px -60% 0px" });
    Object.keys(byId).forEach(function (id) {
      var section = document.getElementById(id);
      if (section) observer.observe(section);
    });
  }

  // Store listing: character counts against Google Play's limits
  document.querySelectorAll(".counter[data-for]").forEach(function (counter) {
    var field = document.getElementById(counter.getAttribute("data-for"));
    var limit = parseInt(counter.getAttribute("data-limit"), 10);
    if (!field) return;
    var length = field.textContent.trim().length;
    counter.textContent = length + " / " + limit + " characters";
    counter.classList.add(length <= limit ? "ok" : "over");
  });

  // Store listing: check each graphic's pixel size in the browser
  document.querySelectorAll("tr[data-asset]").forEach(function (row) {
    var cell = row.querySelector(".asset-check");
    var probe = new Image();
    probe.onload = function () {
      var w = probe.naturalWidth;
      var h = probe.naturalHeight;
      var ok;
      if (row.getAttribute("data-ratio") === "phone") {
        var longSide = Math.max(w, h);
        var shortSide = Math.min(w, h);
        ok = shortSide >= 320 && longSide <= 3840 && longSide <= shortSide * 2;
        cell.textContent = (ok ? "✓ " : "✗ ") + w + " × " + h + (shortSide >= 1080 ? " (promo size)" : "");
      } else {
        ok = w === parseInt(row.getAttribute("data-w"), 10) && h === parseInt(row.getAttribute("data-h"), 10);
        cell.textContent = (ok ? "✓ " : "✗ ") + w + " × " + h;
      }
      cell.classList.add(ok ? "ok" : "bad");
    };
    probe.onerror = function () {
      cell.textContent = "File not added yet";
      cell.classList.add("bad");
    };
    probe.src = row.getAttribute("data-asset");
  });
})();
