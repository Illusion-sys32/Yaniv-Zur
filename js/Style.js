document.addEventListener("DOMContentLoaded", () => {
    const navToggle = document.querySelector('.nav__hamburger');
    const navLinks = document.getElementById('primary-navigation');

    navToggle && navToggle.addEventListener('click', function () {
        const expanded = this.getAttribute('aria-expanded') === 'true' || false;
        this.setAttribute('aria-expanded', !expanded);
        const visible = navLinks.getAttribute('data-visible') === 'true';
        navLinks.setAttribute('data-visible', String(!visible));
    });

    // Close mobile menu when a link is clicked
    navLinks && navLinks.addEventListener('click', function (e) {
        if (e.target.tagName === 'A' && window.innerWidth < 769) {
            navLinks.setAttribute('data-visible', 'false');
            navToggle.setAttribute('aria-expanded', 'false');
        }
    });

    // Theme toggle (light/dark) with persistence
    const themeToggle = document.getElementById('theme-toggle');
    const logo = document.getElementById('logo');
    const root = document.documentElement;
    const body = document.body;
    const storageKey = 'site-theme';

    function applyTheme(theme) {
        if (theme === 'dark') {
            body.setAttribute('data-theme', 'dark');
        } else {
            body.removeAttribute('data-theme');
        }
    }

    // Initialize theme from localStorage or prefers-color-scheme
    let current = localStorage.getItem(storageKey);
    if (!current) {
        current = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
    }
    applyTheme(current);


    // Ensure menu closes when resizing up to desktop
    window.addEventListener('resize', function () {
        if (window.innerWidth >= 769) {
            navLinks && navLinks.setAttribute('data-visible', 'true');
            navToggle && navToggle.setAttribute('aria-expanded', 'false');
        } else {
            navLinks && navLinks.setAttribute('data-visible', 'false');
        }
    });

});