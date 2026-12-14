document.addEventListener("DOMContentLoaded", () => {
  const filterButtons = document.querySelectorAll(".filter-btn[data-filter]");
  const appCards = document.querySelectorAll(".app-card[data-category]");
  const appsSection = document.getElementById("apps");
  const navToggle = document.getElementById("navToggle");
  const siteNav = document.getElementById("siteNav");

  function syncFilterUrl(category, keepHash) {
    if (!window.history || !window.history.replaceState) return;
    const url = new URL(window.location.href);
    if (category === "all") {
      url.searchParams.delete("filter");
    } else {
      url.searchParams.set("filter", category);
    }
    if (keepHash) {
      url.hash = "#apps";
    }
    window.history.replaceState(null, "", url.pathname + url.search + url.hash);
  }

  function applyFilter(category, options = {}) {
    if (!filterButtons.length) return;
    filterButtons.forEach((btn) => {
      const isActive = btn.dataset.filter === category;
      btn.classList.toggle("active", isActive);
      btn.setAttribute("aria-pressed", String(isActive));
    });

    appCards.forEach((card) => {
      const match = category === "all" || card.dataset.category === category;
      card.classList.toggle("is-hidden", !match);
    });

    if (options.updateUrl) {
      syncFilterUrl(category, Boolean(options.keepHash));
    }
  }

  filterButtons.forEach((btn) => {
    btn.addEventListener("click", () => {
      applyFilter(btn.dataset.filter, { updateUrl: true });
    });
  });

  // Sync navigation links with catalog filter without unnecessary reloads on homepage
  document.querySelectorAll("[data-nav-filter]").forEach((link) => {
    link.addEventListener("click", (event) => {
      if (filterButtons.length) {
        event.preventDefault();
        applyFilter(link.dataset.navFilter, { updateUrl: true, keepHash: true });
        if (appsSection) {
          appsSection.scrollIntoView({ behavior: "smooth" });
        }
      }
      if (siteNav) {
        siteNav.classList.remove("is-open");
        if (navToggle) navToggle.setAttribute("aria-expanded", "false");
      }
    });
  });

  // Close mobile nav when clicking any regular link inside it
  if (siteNav) {
    siteNav.querySelectorAll("a:not([data-nav-filter])").forEach((link) => {
      link.addEventListener("click", () => {
        siteNav.classList.remove("is-open");
        if (navToggle) navToggle.setAttribute("aria-expanded", "false");
      });
    });
  }

  // Apply filter from URL query parameter (e.g., /?filter=tools#apps)
  const params = new URLSearchParams(window.location.search);
  const initialFilter = params.get("filter");
  if (initialFilter && ["all", "games", "tools"].includes(initialFilter)) {
    applyFilter(initialFilter);
  }

  // Devlog page per-app filter
  const devlogFilters = document.querySelectorAll("[data-devlog-filter]");
  const devlogCards = document.querySelectorAll(".devlog-card[data-app]");

  devlogFilters.forEach((btn) => {
    btn.addEventListener("click", () => {
      const target = btn.dataset.devlogFilter;
      devlogFilters.forEach((b) => {
        const active = b === btn;
        b.classList.toggle("active", active);
        b.setAttribute("aria-pressed", String(active));
      });
      devlogCards.forEach((card) => {
        const match = target === "all" || card.dataset.app === target;
        card.classList.toggle("is-hidden", !match);
      });
    });
  });

  // Mobile navigation toggle
  if (navToggle && siteNav) {
    navToggle.addEventListener("click", () => {
      const expanded = siteNav.classList.toggle("is-open");
      navToggle.setAttribute("aria-expanded", String(expanded));
    });
  }
});
