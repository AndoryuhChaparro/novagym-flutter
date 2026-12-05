document.addEventListener('DOMContentLoaded', () => {
    // Referencias principales de vistas
    const mainHomeView = document.getElementById('main-home-view');
    const viewRoleClient = document.getElementById('view-role-client');
    const viewRoleCoach = document.getElementById('view-role-coach');
    const viewRoleReception = document.getElementById('view-role-reception');
    const logoutLinks = document.querySelectorAll('[data-logout="true"]');
    const navLogoHome = document.getElementById('nav-logo-home');

    // Función para ocultar vistas de roles
    function hideRoleViews() {
        if (viewRoleClient) viewRoleClient.classList.add('hidden');
        if (viewRoleCoach) viewRoleCoach.classList.add('hidden');
        if (viewRoleReception) viewRoleReception.classList.add('hidden');
    }

    // Control de navegación suave para el menú superior
    const navLinks = document.querySelectorAll('nav ul li a');
    navLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            const href = link.getAttribute('href');

            if (href && href.startsWith('#')) {
                e.preventDefault();

                // Asegurar que la vista principal está visible
                hideRoleViews();
                if (mainHomeView) mainHomeView.classList.remove('hidden');

                // Marcar enlace activo
                navLinks.forEach(l => l.classList.remove('active'));
                link.classList.add('active');

                // Mover scroll al destino
                if (href === '#' || href === '#inicio') {
                    window.scrollTo({ top: 0, behavior: 'smooth' });
                } else {
                    const targetId = href.substring(1);
                    const targetSection = document.getElementById(targetId);
                    if (targetSection) {
                        targetSection.scrollIntoView({ behavior: 'smooth' });
                    }
                }
            }
        });
    });

    // Logo y enlaces de cerrar sesión
    logoutLinks.forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            hideRoleViews();
            if (mainHomeView) mainHomeView.classList.remove('hidden');
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    });

    if (navLogoHome) {
        navLogoHome.addEventListener('click', (e) => {
            e.preventDefault();
            hideRoleViews();
            if (mainHomeView) mainHomeView.classList.remove('hidden');
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    // Referencias y control de Modales (Registro y Login)
    const modalRegister = document.getElementById('modal-register-overlay');
    const btnOpenRegister = document.getElementById('btn-open-register');
    const btnOpenHero = document.getElementById('btn-hero-start');
    const btnCloseRegister = document.getElementById('btn-close-register');
    const formStep = document.getElementById('modal-form-step');
    const successStep = document.getElementById('modal-success-step');
    const registerForm = document.getElementById('form-registro-datos');
    const btnSwitchToLogin = document.getElementById('btn-switch-to-login');

    const modalLogin = document.getElementById('modal-login-overlay');
    const btnOpenLogin = document.getElementById('btn-open-login');
    const btnCloseLogin = document.getElementById('btn-close-login');
    const loginForm = document.getElementById('form-login-datos');
    const loginRoleSelect = document.getElementById('login-role-select');

    function openRegister(e) {
        if (e) { e.preventDefault(); e.stopPropagation(); }
        if (formStep && successStep) {
            formStep.classList.remove('hidden');
            successStep.classList.add('hidden');
        }
        if (modalRegister) modalRegister.classList.add('active');
    }

    function closeRegister(e) {
        if (e) { e.preventDefault(); e.stopPropagation(); }
        if (modalRegister) modalRegister.classList.remove('active');
    }

    function openLogin(e) {
        if (e) { e.preventDefault(); e.stopPropagation(); }
        if (modalLogin) modalLogin.classList.add('active');
    }

    function closeLogin(e) {
        if (e) { e.preventDefault(); e.stopPropagation(); }
        if (modalLogin) modalLogin.classList.remove('active');
    }

    if (btnOpenRegister) btnOpenRegister.addEventListener('click', openRegister);
    if (btnOpenHero) btnOpenHero.addEventListener('click', openRegister);
    if (btnCloseRegister) btnCloseRegister.addEventListener('click', closeRegister);
    if (btnOpenLogin) btnOpenLogin.addEventListener('click', openLogin);
    if (btnCloseLogin) btnCloseLogin.addEventListener('click', closeLogin);

    if (registerForm) {
        registerForm.addEventListener('submit', (e) => {
            e.preventDefault();
            const inputs = registerForm.querySelectorAll('input[type="text"], input[type="email"], input[type="password"]');
            let isValid = true;
            inputs.forEach(input => { if (!input.value.trim()) isValid = false; });
            if (!isValid) { alert("Por favor completa todos los campos."); return; }
            if (formStep && successStep) {
                formStep.classList.add('hidden');
                successStep.classList.remove('hidden');
            }
        });
    }

    if (btnSwitchToLogin) {
        btnSwitchToLogin.addEventListener('click', (e) => {
            e.preventDefault();
            closeRegister(e);
            openLogin(e);
        });
    }

    // Login con redirección de rol para sustentación
    if (loginForm) {
        loginForm.addEventListener('submit', (e) => {
            e.preventDefault();
            closeLogin(e);
            if (mainHomeView) mainHomeView.classList.add('hidden');
            hideRoleViews();

            const selectedRole = loginRoleSelect ? loginRoleSelect.value : 'client';

            if (selectedRole === 'client' && viewRoleClient) {
                viewRoleClient.classList.remove('hidden');
            } else if (selectedRole === 'coach' && viewRoleCoach) {
                viewRoleCoach.classList.remove('hidden');
            } else if (selectedRole === 'reception' && viewRoleReception) {
                viewRoleReception.classList.remove('hidden');
            }

            window.scrollTo({ top: 0, behavior: 'smooth' });
        });
    }

    // Control de selección de planes de membresía
    window.selectPlan = function(planName) {
        const badge = document.getElementById('selected-plan-badge');
        if (badge) {
            badge.textContent = `PLAN SELECCIONADO: ${planName.toUpperCase()}`;
        }
        if (formStep && successStep) {
            formStep.classList.remove('hidden');
            successStep.classList.add('hidden');
        }
        if (modalRegister) {
            modalRegister.classList.add('active');
        }
    };

    // Referencias y control Modal PQR
    const modalPqr = document.getElementById('modal-pqr-overlay');
    const btnOpenPqr = document.getElementById('btn-open-pqr');
    const btnClosePqr = document.getElementById('btn-close-pqr');
    const btnClosePqrSuccess = document.getElementById('btn-close-pqr-success');
    const pqrFormStep = document.getElementById('pqr-form-step');
    const pqrSuccessStep = document.getElementById('pqr-success-step');
    const pqrForm = document.getElementById('form-pqr-datos');

    function openPqrModal(e) {
        if (e) { e.preventDefault(); e.stopPropagation(); }
        if (pqrFormStep && pqrSuccessStep) {
            pqrFormStep.classList.remove('hidden');
            pqrSuccessStep.classList.add('hidden');
        }
        if (modalPqr) modalPqr.classList.add('active');
    }

    function closePqrModal(e) {
        if (e) { e.preventDefault(); e.stopPropagation(); }
        if (modalPqr) modalPqr.classList.remove('active');
    }

    if (btnOpenPqr) btnOpenPqr.addEventListener('click', openPqrModal);
    if (btnClosePqr) btnClosePqr.addEventListener('click', closePqrModal);
    if (btnClosePqrSuccess) btnClosePqrSuccess.addEventListener('click', closePqrModal);

    if (pqrForm) {
        pqrForm.addEventListener('submit', (e) => {
            e.preventDefault();
            if (pqrFormStep && pqrSuccessStep) {
                pqrFormStep.classList.add('hidden');
                pqrSuccessStep.classList.remove('hidden');
            }
        });
    }

    // Cerrar modales al hacer clic fuera de la tarjeta
    window.addEventListener('click', (e) => {
        if (e.target === modalRegister) closeRegister(e);
        if (e.target === modalLogin) closeLogin(e);
        if (e.target === modalPqr) closePqrModal(e);
    });
});