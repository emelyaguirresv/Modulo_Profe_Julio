<%@ Page Language="C#" AutoEventWireup="true" UnobtrusiveValidationMode="None" CodeBehind="Login.aspx.cs" Inherits="SoftNova.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SoftNova — Acceso al Sistema</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Space+Grotesk:wght@500;700&display=swap" rel="stylesheet" />
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --navy:    #0B1F3A;
            --blue:    #1A5CB8;
            --cyan:    #00C2E0;
            --light:   #F0F4FA;
            --white:   #FFFFFF;
            --gray:    #6B7A94;
            --border:  #D0DAE8;
            --error:   #E03A3A;
            --success: #1AB87A;
        }

        html, body {
            height: 100%;
            font-family: 'Inter', sans-serif;
            background: var(--navy);
            color: var(--white);
        }

        /* ── Fondo animado ── */
        .bg-grid {
            position: fixed; inset: 0; z-index: 0;
            background-image:
                linear-gradient(rgba(0,194,224,.07) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0,194,224,.07) 1px, transparent 1px);
            background-size: 48px 48px;
            animation: gridDrift 20s linear infinite;
        }
        @keyframes gridDrift { to { background-position: 48px 48px; } }

        .bg-glow {
            position: fixed; inset: 0; z-index: 0;
            background: radial-gradient(ellipse 60% 60% at 70% 40%, rgba(26,92,184,.35) 0%, transparent 70%);
        }

        /* ── Layout ── */
        .page {
            position: relative; z-index: 1;
            min-height: 100vh;
            display: grid;
            grid-template-columns: 1fr 480px;
        }

        /* ── Panel izquierdo (branding) ── */
        .brand-panel {
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 60px 72px;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 64px;
        }
        .logo-icon {
            width: 46px; height: 46px;
            background: linear-gradient(135deg, var(--blue), var(--cyan));
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
        }
        .logo-icon svg { width: 24px; height: 24px; fill: var(--white); }
        .logo-name {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 1.6rem; font-weight: 700; letter-spacing: -0.5px;
        }
        .logo-name span { color: var(--cyan); }

        .brand-headline {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 3rem; font-weight: 700; line-height: 1.1;
            letter-spacing: -1px; margin-bottom: 20px;
        }
        .brand-headline em {
            font-style: normal;
            background: linear-gradient(90deg, var(--cyan), #74e0ff);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent;
        }

        .brand-sub {
            font-size: .95rem; color: rgba(255,255,255,.55);
            line-height: 1.6; max-width: 340px; margin-bottom: 52px;
        }

        .stats {
            display: flex; gap: 40px;
        }
        .stat-val {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 1.8rem; font-weight: 700; color: var(--cyan);
        }
        .stat-lbl {
            font-size: .75rem; color: rgba(255,255,255,.45);
            text-transform: uppercase; letter-spacing: .08em; margin-top: 2px;
        }

        /* ── Panel derecho (formulario) ── */
        .form-panel {
            background: rgba(255,255,255,.04);
            backdrop-filter: blur(24px);
            border-left: 1px solid rgba(255,255,255,.08);
            display: flex; align-items: center; justify-content: center;
            padding: 48px 56px;
        }

        .form-box { width: 100%; max-width: 340px; }

        .form-title {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 1.5rem; font-weight: 700; margin-bottom: 6px;
        }
        .form-subtitle {
            font-size: .85rem; color: rgba(255,255,255,.45); margin-bottom: 36px;
        }

        /* ── Campos ── */
        .field { margin-bottom: 20px; }
        .field label {
            display: block; font-size: .78rem; font-weight: 500;
            color: rgba(255,255,255,.6); text-transform: uppercase;
            letter-spacing: .07em; margin-bottom: 8px;
        }

        .input-wrap { position: relative; }
        .input-wrap svg {
            position: absolute; left: 14px; top: 50%; transform: translateY(-50%);
            width: 16px; height: 16px; opacity: .4; pointer-events: none;
        }
        .input-wrap input {
            width: 100%; padding: 12px 14px 12px 42px;
            background: rgba(255,255,255,.06);
            border: 1px solid rgba(255,255,255,.12);
            border-radius: 10px;
            color: var(--white); font-size: .92rem; font-family: 'Inter', sans-serif;
            outline: none; transition: border-color .2s, background .2s;
        }
        .input-wrap input::placeholder { color: rgba(255,255,255,.25); }
        .input-wrap input:focus {
            border-color: var(--cyan);
            background: rgba(0,194,224,.06);
        }
        .input-wrap input.input-error { border-color: var(--error); }

        /* ── Toggle contraseña ── */
        .toggle-pass {
            position: absolute; right: 12px; top: 50%; transform: translateY(-50%);
            background: none; border: none; cursor: pointer; padding: 4px;
            opacity: .4; transition: opacity .2s; color: var(--white);
        }
        .toggle-pass:hover { opacity: .8; }
        .toggle-pass svg { width: 16px; height: 16px; }

        /* ── Recordar / olvidé ── */
        .form-meta {
            display: flex; align-items: center; justify-content: space-between;
            margin-bottom: 28px;
        }
        .remember {
            display: flex; align-items: center; gap: 8px;
            font-size: .82rem; color: rgba(255,255,255,.5); cursor: pointer;
        }
        .remember input[type="checkbox"] {
            width: 15px; height: 15px; accent-color: var(--cyan);
        }
        .forgot {
            font-size: .82rem; color: var(--cyan);
            text-decoration: none; opacity: .8; transition: opacity .15s;
        }
        .forgot:hover { opacity: 1; }

        /* ── Botón ── */
        .btn-login {
            border-style: none;
            border-color: inherit;
            border-width: medium;
            width: 100%; padding: 13px;
            border-radius: 10px; cursor: pointer;
            font-family: 'Space Grotesk', sans-serif;
            font-size: .95rem; font-weight: 600; color: var(--white);
            letter-spacing: .02em;
            transition: opacity .2s, transform .1s;
            position: relative; overflow: hidden;
            top: 0px;
            left: 0px;
        }
        .btn-login:hover { opacity: .92; }
        .btn-login:active { transform: scale(.98); }
        .btn-login:disabled { opacity: .5; cursor: not-allowed; }

        /* ── Mensajes de validación ── */
        .msg {
            display: none; margin-bottom: 18px;
            padding: 11px 14px; border-radius: 8px;
            font-size: .83rem; font-weight: 500;
        }
        .msg-error  { background: rgba(224,58,58,.15); border: 1px solid rgba(224,58,58,.3); color: #ff8080; }
        .msg-success{ background: rgba(26,184,122,.15); border: 1px solid rgba(26,184,122,.3); color: #5effc5; }
        .msg.visible { display: flex; align-items: center; gap: 8px; }

        /* ── Footer del form ── */
        .form-footer {
            margin-top: 28px; text-align: center;
            font-size: .78rem; color: rgba(255,255,255,.25);
        }

        /* ── Responsive ── */
        @media (max-width: 860px) {
            .page { grid-template-columns: 1fr; }
            .brand-panel { display: none; }
            .form-panel { border-left: none; min-height: 100vh; }
        }
    </style>
</head>
<body>
    <div class="bg-grid"></div>
    <div class="bg-glow"></div>

    <form id="form1" runat="server" class="page">

        <!-- ── PANEL BRANDING ── -->
        <div class="brand-panel">
            <div class="logo">
                <div class="logo-icon">
                    <svg viewBox="0 0 24 24"><path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"/></svg>
                </div>
                <span class="logo-name">Soft<span>Nova</span></span>
            </div>

            <h1 class="brand-headline">
                Gestión inteligente<br />para tu <em>empresa digital</em>
            </h1>
            <p class="brand-sub">
                Accede al panel de control y administra clientes, proyectos,
                campañas y más desde un solo lugar.
            </p>

            <div class="stats">
                <div>
                    <div class="stat-val">6+</div>
                    <div class="stat-lbl">Módulos activos</div>
                </div>
                <div>
                    <div class="stat-val">360°</div>
                    <div class="stat-lbl">Visión del negocio</div>
                </div>
                <div>
                    <div class="stat-val">100%</div>
                    <div class="stat-lbl">Web-based</div>
                </div>
            </div>
        </div>

        <!-- ── PANEL FORMULARIO ── -->
        <div class="form-panel">
            <div class="form-box">
                <h2 class="form-title">Bienvenido/a</h2>
                <p class="form-subtitle">Ingresa tus credenciales para continuar.</p>

                <!-- Mensaje de error del servidor -->
                <asp:Panel ID="pnlError" runat="server" CssClass="msg msg-error" Visible="false">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="16" height="16">
                        <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
                    </svg>
                    <asp:Label ID="lblError" runat="server" Text="Usuario o contraseña incorrectos." />
                </asp:Panel>

                <!-- Mensaje de éxito -->
                <asp:Panel ID="pnlSuccess" runat="server" CssClass="msg msg-success" Visible="false">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="16" height="16">
                        <polyline points="20 6 9 17 4 12"/>
                    </svg>
                    <asp:Label ID="lblSuccess" runat="server" Text="Acceso correcto. Redirigiendo…" />
                </asp:Panel>

                <!-- Usuario -->
                <div class="field">
                    <label for="txtUsuario">Usuario</label>
                    <div class="input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/>
                        </svg>
                        <asp:TextBox ID="txtUsuario" runat="server"
                            placeholder="usuario@softnova.com"
                            CssClass="txt-input"
                            MaxLength="100" />
                    </div>
                    <asp:RequiredFieldValidator ID="rfvUsuario" runat="server"
                        ControlToValidate="txtUsuario"
                        ErrorMessage="El usuario es obligatorio."
                        CssClass="val-msg"
                        Display="Dynamic"
                        ForeColor="#ff8080"
                        SetFocusOnError="true" />
                </div>

                <!-- Contraseña -->
                <div class="field">
                    <label for="txtPassword">Contraseña</label>
                    <div class="input-wrap">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                        </svg>
                        <asp:TextBox ID="txtPassword" runat="server"
                            TextMode="Password"
                            placeholder="••••••••"
                            CssClass="txt-input"
                            MaxLength="50" />
                        <button type="button" class="toggle-pass" onclick="togglePass(this)" title="Mostrar contraseña">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server"
                        ControlToValidate="txtPassword"
                        ErrorMessage="La contraseña es obligatoria."
                        CssClass="val-msg"
                        Display="Dynamic"
                        ForeColor="#ff8080"
                        SetFocusOnError="true" />
                </div>

                <!-- Recordar / Olvidé -->
                <div class="form-meta">
                    <label class="remember">
                        <asp:CheckBox ID="chkRecordar" runat="server" />
                        Recordar sesión
                    </label>
                    <a href="#" class="forgot">¿Olvidaste tu contraseña?</a>
                </div>

                <!-- Botón ingresar -->
                <asp:Button ID="btnIngresar" runat="server"
                    Text="Ingresar al sistema"
                    CssClass="btn-login"
                    OnClick="btnIngresar_Click" />

                <div class="form-footer">
                    SoftNova &copy; 2026 &mdash; Sistema de Gestión Empresarial
                </div>
            </div>
        </div>

    </form>

    <script>
        // Toggle mostrar/ocultar contraseña
        function togglePass(btn) {
            var inp = btn.previousElementSibling;
            while (inp && inp.tagName !== 'INPUT') inp = inp.previousElementSibling;
            if (!inp) return;
            inp.type = inp.type === 'password' ? 'text' : 'password';
            btn.style.opacity = inp.type === 'text' ? '0.85' : '0.4';
        }

        // Resaltar campo con error de validación al submit
        document.addEventListener('DOMContentLoaded', function () {
            var form = document.getElementById('form1');
            if (!form) return;
            form.addEventListener('submit', function () {
                ['<%= txtUsuario.ClientID %>', '<%= txtPassword.ClientID %>'].forEach(function (id) {
                    var el = document.getElementById(id);
                    if (el && el.value.trim() === '') el.classList.add('input-error');
                    else if (el) el.classList.remove('input-error');
                });
            });
            // Quitar clase error al escribir
            ['<%= txtUsuario.ClientID %>', '<%= txtPassword.ClientID %>'].forEach(function (id) {
                var el = document.getElementById(id);
                if (el) el.addEventListener('input', function () { this.classList.remove('input-error'); });
            });
        });
    </script>
</body>
</html>
