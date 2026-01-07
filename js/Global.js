document.addEventListener("DOMContentLoaded", () => {

    const footerLinks = document.querySelectorAll(".FooterLink");
    const footerYear = document.querySelector("#Content span")
    footerLinks.forEach(e => {
        e.addEventListener("click", () => {
            window.location = e.getAttribute("url");
        });

    });
    footerYear.textContent = ` ${new Date().getFullYear()} `;


});