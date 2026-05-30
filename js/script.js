// =====================================================
// BETO NUMÉRICO - JavaScript principal
// =====================================================

// --- Menú móvil (hamburguesa) ---
const menuToggle = document.getElementById('menuToggle');
const nav = document.getElementById('nav');

if (menuToggle && nav) {
    menuToggle.addEventListener('click', () => {
        nav.classList.toggle('active');
    });
}

// --- Cerrar menú al hacer clic en un enlace (en móvil) ---
const navLinks = document.querySelectorAll('.nav-link');
navLinks.forEach(link => {
    link.addEventListener('click', () => {
        nav.classList.remove('active');
    });
});

// --- Mensaje de bienvenida en consola (detalle profesional) ---
console.log('%c👋 Bienvenido al proyecto Beto Numérico', 'color: #1E3A8A; font-size: 16px; font-weight: bold;');
console.log('%cProyecto Final · Métodos Numéricos 2026 · UMG Jalapa', 'color: #3B82F6; font-size: 12px;');