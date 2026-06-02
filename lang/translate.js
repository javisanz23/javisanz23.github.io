// Diccionario de traducciones
const translations = {
    "es": {
        "nav_profile": "Perfil",
        "nav_about": "Enfoque",
        "nav_skills": "Skills",
        "nav_projects": "Proyectos",
        "nav_contact": "Contacto",
        "hero_available": "Disponible para roles DevOps / Cloud Engineer",
        "hero_role": "DevOps Engineer | Cloud & GitOps Specialist",
        "hero_description": "Diseño, despliego y opero infraestructura en la nube con enfoque práctico en Terraform, contenedores, arquitecturas CI/CD bajo filosofía GitOps, seguridad, observabilidad y troubleshooting para entornos reales."
    },
    "en": {
        "nav_profile": "Profile",
        "nav_about": "Focus",
        "nav_skills": "Skills",
        "nav_projects": "Projects",
        "nav_contact": "Contact",
        "hero_available": "Available for DevOps / Cloud Engineer roles",
        "hero_role": "DevOps Engineer | Cloud & GitOps Specialist",
        "hero_description": "I design, deploy, and operate cloud infrastructure with a practical focus on Terraform, containers, CI/CD architectures under GitOps philosophy, security, observability, and troubleshooting for real-world environments."
    }
};

function setLanguage(lang) {
    // Seleccionar todos los elementos que tienen data-i18n
    const elements = document.querySelectorAll('[data-i18n]');
    
    elements.forEach(el => {
        const key = el.getAttribute('data-i18n');
        if (translations[lang] && translations[lang][key]) {
            el.textContent = translations[lang][key];
        }
    });
}