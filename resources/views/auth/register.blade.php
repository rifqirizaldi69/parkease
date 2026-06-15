<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Akun - ParkEase</title>
    @vite(['resources/css/app.css', 'resources/js/app.js'])
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* ─── RESET & BASE ─── */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --pk-navy:        #1e3a5f;
            --pk-navy-dark:   #152a45;
            --pk-green:       #22c55e;
            --pk-green-dark:  #16a34a;
            --pk-bg:          #f8fafc;
            --pk-card:        #ffffff;
            --pk-border:      #e2e8f0;
            --pk-text:        #0f172a;
            --pk-muted:       #64748b;
            --pk-error:       #ef4444;
            --pk-success:     #16a34a;
            --radius-card:    24px;
            --radius-input:   12px;
            --shadow-card:    0 4px 24px rgba(0, 0, 0, .07);
            --shadow-btn:     0 4px 14px rgba(34, 197, 94, .32);
            --shadow-btn-hov: 0 6px 20px rgba(34, 197, 94, .4);
            --transition:     .18s ease;
        }

        /* ─── LAYOUT ─── */
        body {
            background: var(--pk-bg);
            font-family: system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            color: var(--pk-text);
            min-height: 100dvh; /* dvh = mobile-safe */
            display: flex;
            align-items: center;
            justify-content: center;
            padding: clamp(16px, 4vw, 40px) 16px;
            position: relative;
            overflow-x: hidden;
            -webkit-font-smoothing: antialiased;
        }

        /* ─── DECORATIVE BG ─── */
        .bg-deco {
            position: fixed; inset: 0;
            pointer-events: none; overflow: hidden;
            z-index: 0;
        }
        .bg-deco::before {
            content: '';
            position: absolute; top: -10%; right: -6%;
            width: 40%; height: 120%;
            background: var(--pk-navy);
            transform: skewX(-12deg);
            opacity: .06;
            border-radius: 0 0 0 48px;
        }
        .bg-deco::after {
            content: '';
            position: absolute; bottom: -8%; left: -6%;
            width: 28%; height: 55%;
            background: var(--pk-green);
            transform: skewX(8deg);
            opacity: .04;
            border-radius: 48px;
        }

        /* ─── CARD ─── */
        .wrapper { width: 100%; max-width: 448px; position: relative; z-index: 1; }

        .card {
            background: var(--pk-card);
            border: 1px solid var(--pk-border);
            border-radius: var(--radius-card);
            padding: clamp(24px, 6vw, 40px) clamp(20px, 5vw, 36px);
            box-shadow: var(--shadow-card);
        }

        /* ─── BRAND ─── */
        .brand { text-align: center; margin-bottom: 28px; }
        .brand-logo {
            font-size: clamp(22px, 5vw, 28px);
            font-weight: 900;
            letter-spacing: .06em;
            color: var(--pk-navy);
            text-decoration: none;
            display: inline-block;
            transition: transform var(--transition);
        }
        .brand-logo:hover { transform: scale(1.04); }
        .brand-logo span { color: var(--pk-green); }
        .brand-sub {
            font-size: 13px;
            color: var(--pk-muted);
            margin-top: 6px;
            line-height: 1.5;
        }

        /* ─── ALERT ERRORS (Laravel session) ─── */
        .alert-errors {
            background: #fef2f2;
            border: 1px solid #fecaca;
            border-radius: var(--radius-input);
            padding: 12px 14px;
            margin-bottom: 18px;
            font-size: 13px;
            color: #b91c1c;
        }
        .alert-errors ul { padding-left: 16px; margin-top: 4px; }
        .alert-errors li { margin-top: 2px; }

        /* ─── FORM ─── */
        .form { display: flex; flex-direction: column; gap: 16px; }

        .field { display: flex; flex-direction: column; }

        .field-label {
            font-size: 13px;
            font-weight: 600;
            color: var(--pk-text);
            margin-bottom: 6px;
        }
        .field-label .req { color: var(--pk-error); margin-left: 2px; }

        /* ─── INPUT WRAPPER ─── */
        .input-wrap { position: relative; }

        .input-icon {
            position: absolute; top: 50%; left: 13px;
            transform: translateY(-50%);
            color: var(--pk-muted);
            font-size: 15px;
            pointer-events: none;
            transition: color var(--transition);
        }

        .input-wrap:focus-within .input-icon { color: var(--pk-green); }

        .field-input {
            width: 100%;
            height: 46px;                       /* consistent touch target (≥44px) */
            padding: 0 14px 0 40px;
            border: 1.5px solid var(--pk-border);
            border-radius: var(--radius-input);
            font-size: 14px;
            color: var(--pk-text);
            background: white;
            outline: none;
            transition: border-color var(--transition), box-shadow var(--transition);
            -webkit-appearance: none;           /* iOS default remove */
            appearance: none;
        }

        /* Extra right padding for inputs with toggle button */
        .field-input.has-toggle { padding-right: 42px; }

        .field-input::placeholder { color: #9ca3af; }

        .field-input:focus {
            border-color: var(--pk-green);
            box-shadow: 0 0 0 3px rgba(34, 197, 94, .14);
        }

        /* Validation states */
        .field-input.is-invalid {
            border-color: var(--pk-error) !important;
            box-shadow: 0 0 0 3px rgba(239, 68, 68, .1) !important;
        }
        .field-input.is-valid {
            border-color: var(--pk-success);
            box-shadow: 0 0 0 3px rgba(22, 163, 74, .1);
        }

        /* ─── TOGGLE PASSWORD ─── */
        .toggle-pw {
            position: absolute; top: 50%; right: 12px;
            transform: translateY(-50%);
            background: none; border: none;
            cursor: pointer;
            color: var(--pk-muted);
            font-size: 15px;
            padding: 6px;
            line-height: 1;
            border-radius: 6px;
            transition: color var(--transition), background var(--transition);
        }
        .toggle-pw:hover { color: var(--pk-navy); background: rgba(0,0,0,.04); }
        .toggle-pw:focus-visible {
            outline: 2px solid var(--pk-green);
            outline-offset: 2px;
        }

        /* ─── PASSWORD STRENGTH ─── */
        .pw-strength { margin-top: 7px; }
        .pw-bars {
            display: flex; gap: 4px; height: 3px; margin-bottom: 4px;
        }
        .pw-bar-seg {
            flex: 1;
            background: var(--pk-border);
            border-radius: 2px;
            transition: background .25s;
        }
        .pw-bar-seg.w { background: #ef4444; }
        .pw-bar-seg.f { background: #f59e0b; }
        .pw-bar-seg.g { background: var(--pk-green); }
        .pw-bar-seg.s { background: #15803d; }
        .pw-label { font-size: 11px; color: var(--pk-muted); min-height: 14px; }

        /* ─── INLINE ERROR (Laravel x-input-error) ─── */
        .inline-error {
            font-size: 11.5px;
            color: var(--pk-error);
            margin-top: 5px;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        /* ─── SUBMIT BUTTON ─── */
        .submit-btn {
            margin-top: 8px;
            width: 100%;
            height: 48px;
            background: var(--pk-green);
            color: white;
            font-size: 14px;
            font-weight: 700;
            border: none;
            border-radius: var(--radius-input);
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition:
                background var(--transition),
                transform .15s ease,
                box-shadow var(--transition);
            box-shadow: var(--shadow-btn);
            position: relative;
            overflow: hidden;
            -webkit-tap-highlight-color: transparent;
        }
        .submit-btn:hover:not(:disabled) {
            background: var(--pk-green-dark);
            transform: translateY(-2px);
            box-shadow: var(--shadow-btn-hov);
        }
        .submit-btn:active:not(:disabled) {
            transform: translateY(0);
            box-shadow: var(--shadow-btn);
        }
        .submit-btn:disabled {
            background: #9ca3af;
            cursor: not-allowed;
            box-shadow: none;
            transform: none;
        }
        .submit-btn:focus-visible {
            outline: 2px solid var(--pk-navy);
            outline-offset: 3px;
        }

        /* Ripple */
        .submit-btn .ripple {
            position: absolute;
            border-radius: 50%;
            background: rgba(255,255,255,.25);
            transform: scale(0);
            animation: ripple-anim .55s linear;
            pointer-events: none;
        }
        @keyframes ripple-anim {
            to { transform: scale(4); opacity: 0; }
        }

        /* Spinner (hidden by default) */
        .btn-spinner {
            display: none;
            width: 17px; height: 17px;
            border: 2.5px solid rgba(255,255,255,.35);
            border-top-color: white;
            border-radius: 50%;
            animation: spin .65s linear infinite;
        }
        @keyframes spin { to { transform: rotate(360deg); } }

        .submit-btn.loading .btn-spinner { display: inline-block; }
        .submit-btn.loading .btn-label,
        .submit-btn.loading .btn-icon { display: none; }

        /* ─── FOOTER ─── */
        .footer {
            margin-top: 22px;
            text-align: center;
            font-size: 13px;
            color: var(--pk-muted);
        }
        .footer a {
            font-weight: 700;
            color: var(--pk-navy);
            text-decoration: none;
            transition: color var(--transition);
        }
        .footer a:hover { color: var(--pk-green); }

        /* ─── RESPONSIVE TWEAKS ─── */
        @media (max-width: 360px) {
            .card { padding: 20px 16px; border-radius: 18px; }
            .brand-logo { font-size: 22px; }
        }
        @media (min-width: 480px) {
            body { padding: 32px 24px; }
        }

        /* ─── REDUCED MOTION ─── */
        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after { transition: none !important; animation: none !important; }
        }
    </style>
</head>
<body>

    <!-- Decorative Background -->
    <div class="bg-deco" aria-hidden="true"></div>

    <div class="wrapper">
        <div class="card" role="main">

            <!-- Brand -->
            <div class="brand">
                <a href="{{ url('/') }}" class="brand-logo">
                    Park<span>Ease</span>
                </a>
                <p class="brand-sub">Buat akun untuk mulai booking slot parkir.</p>
            </div>

            {{-- Laravel session errors (semua field) --}}
            @if ($errors->any())
                <div class="alert-errors" role="alert">
                    <strong>Ada beberapa masalah pada inputmu:</strong>
                    <ul>
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            <form
                id="reg-form"
                method="POST"
                action="{{ route('register') }}"
                class="form"
                novalidate
                autocomplete="on"
            >
                @csrf

                {{-- ── Nama Lengkap ── --}}
                <div class="field">
                    <label class="field-label" for="name">
                        Nama Lengkap <span class="req" aria-hidden="true">*</span>
                    </label>
                    <div class="input-wrap">
                        <i class="fas fa-user input-icon" aria-hidden="true"></i>
                        <input
                            id="name"
                            class="field-input {{ $errors->has('name') ? 'is-invalid' : '' }}"
                            type="text"
                            name="name"
                            value="{{ old('name') }}"
                            required
                            autofocus
                            autocomplete="name"
                            placeholder="Nama Anda"
                            minlength="2"
                            maxlength="100"
                            aria-describedby="err-name"
                            data-validate="name"
                        >
                    </div>
                    <x-input-error :messages="$errors->get('name')" class="inline-error" id="err-name" />
                    <span class="inline-error" id="err-name-client" role="alert" aria-live="polite" style="display:none">
                        <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
                        Nama wajib diisi (min. 2 karakter).
                    </span>
                </div>

                {{-- ── Email ── --}}
                <div class="field">
                    <label class="field-label" for="email">
                        Email <span class="req" aria-hidden="true">*</span>
                    </label>
                    <div class="input-wrap">
                        <i class="fas fa-envelope input-icon" aria-hidden="true"></i>
                        <input
                            id="email"
                            class="field-input {{ $errors->has('email') ? 'is-invalid' : '' }}"
                            type="email"
                            name="email"
                            value="{{ old('email') }}"
                            required
                            autocomplete="email"
                            placeholder="nama@email.com"
                            maxlength="100"
                            inputmode="email"
                            aria-describedby="err-email"
                            data-validate="email"
                        >
                    </div>
                    <x-input-error :messages="$errors->get('email')" class="inline-error" id="err-email" />
                    <span class="inline-error" id="err-email-client" role="alert" aria-live="polite" style="display:none">
                        <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
                        Masukkan alamat email yang valid.
                    </span>
                </div>

                {{-- ── Password ── --}}
                <div class="field">
                    <label class="field-label" for="password">
                        Password <span class="req" aria-hidden="true">*</span>
                    </label>
                    <div class="input-wrap">
                        <i class="fas fa-lock input-icon" aria-hidden="true"></i>
                        <input
                            id="password"
                            class="field-input has-toggle {{ $errors->has('password') ? 'is-invalid' : '' }}"
                            type="password"
                            name="password"
                            required
                            autocomplete="new-password"
                            placeholder="Minimal 8 karakter"
                            minlength="8"
                            maxlength="128"
                            aria-describedby="err-password pw-label"
                            data-validate="password"
                        >
                        <button
                            type="button"
                            class="toggle-pw"
                            id="toggle-pw"
                            aria-label="Tampilkan password"
                            aria-controls="password"
                            aria-pressed="false"
                        >
                            <i class="fas fa-eye" id="pw-eye-icon" aria-hidden="true"></i>
                        </button>
                    </div>

                    {{-- Password strength bar --}}
                    <div class="pw-strength" aria-hidden="true">
                        <div class="pw-bars">
                            <span class="pw-bar-seg" id="pwb-1"></span>
                            <span class="pw-bar-seg" id="pwb-2"></span>
                            <span class="pw-bar-seg" id="pwb-3"></span>
                            <span class="pw-bar-seg" id="pwb-4"></span>
                        </div>
                        <span class="pw-label" id="pw-label"></span>
                    </div>

                    <x-input-error :messages="$errors->get('password')" class="inline-error" id="err-password" />
                    <span class="inline-error" id="err-password-client" role="alert" aria-live="polite" style="display:none">
                        <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
                        Password minimal 8 karakter.
                    </span>
                </div>

                {{-- ── Confirm Password ── --}}
                <div class="field">
                    <label class="field-label" for="password_confirmation">
                        Konfirmasi Password <span class="req" aria-hidden="true">*</span>
                    </label>
                    <div class="input-wrap">
                        <i class="fas fa-check-circle input-icon" aria-hidden="true"></i>
                        <input
                            id="password_confirmation"
                            class="field-input has-toggle"
                            type="password"
                            name="password_confirmation"
                            required
                            autocomplete="new-password"
                            placeholder="Ulangi password"
                            maxlength="128"
                            aria-describedby="err-confirm"
                            data-validate="confirm"
                        >
                        <button
                            type="button"
                            class="toggle-pw"
                            id="toggle-confirm"
                            aria-label="Tampilkan konfirmasi password"
                            aria-controls="password_confirmation"
                            aria-pressed="false"
                        >
                            <i class="fas fa-eye" id="confirm-eye-icon" aria-hidden="true"></i>
                        </button>
                    </div>
                    <span class="inline-error" id="err-confirm" role="alert" aria-live="polite" style="display:none">
                        <i class="fas fa-exclamation-circle" aria-hidden="true"></i>
                        Konfirmasi password tidak cocok.
                    </span>
                </div>

                {{-- ── Submit ── --}}
                <button type="submit" class="submit-btn" id="submit-btn">
                    <i class="fas fa-user-plus btn-icon" aria-hidden="true"></i>
                    <span class="btn-label">Buat Akun Sekarang</span>
                    <span class="btn-spinner" aria-hidden="true"></span>
                </button>
            </form>

            <div class="footer">
                Sudah punya akun?
                <a href="{{ route('login') }}">Masuk di sini</a>
            </div>

        </div>
    </div>

    <script>
    (() => {
        'use strict';

        /* ────────────────────────────────────────────
           UTILITIES
        ──────────────────────────────────────────── */
        const $ = id => document.getElementById(id);
        const q = (sel, ctx = document) => ctx.querySelector(sel);

        /** Debounce — hanya jalankan fn setelah delay ms sejak panggilan terakhir */
        function debounce(fn, delay = 300) {
            let t;
            return (...args) => { clearTimeout(t); t = setTimeout(() => fn(...args), delay); };
        }

        /** Sanitize sederhana — strip HTML tags dari input string */
        function sanitize(str) {
            const d = document.createElement('div');
            d.textContent = str;
            return d.innerHTML;
        }

        /* ────────────────────────────────────────────
           ELEMENT REFS
        ──────────────────────────────────────────── */
        const form     = $('reg-form');
        const nameEl   = $('name');
        const emailEl  = $('email');
        const pwEl     = $('password');
        const confEl   = $('password_confirmation');
        const submitBtn = $('submit-btn');

        /* ────────────────────────────────────────────
           VALIDATION RULES
        ──────────────────────────────────────────── */
        const RULES = {
            name:    v => v.trim().length >= 2 && v.trim().length <= 100,
            email:   v => /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(v.trim()),
            password: v => v.length >= 8,
            confirm:  v => v === pwEl.value && v.length > 0,
        };

        const ERR_MAP = {
            name:     $('err-name-client'),
            email:    $('err-email-client'),
            password: $('err-password-client'),
            confirm:  $('err-confirm'),
        };

        /* ────────────────────────────────────────────
           FIELD STATE HELPERS
        ──────────────────────────────────────────── */
        function setValid(input) {
            input.classList.remove('is-invalid');
            input.classList.add('is-valid');
        }
        function setInvalid(input) {
            input.classList.remove('is-valid');
            input.classList.add('is-invalid');
        }
        function clearState(input) {
            input.classList.remove('is-valid', 'is-invalid');
        }
        function showErr(errEl, show) {
            if (!errEl) return;
            errEl.style.display = show ? 'flex' : 'none';
        }

        /* ────────────────────────────────────────────
           VALIDATE SINGLE FIELD
           Returns true = valid
        ──────────────────────────────────────────── */
        function validateField(key, input, forceShow = false) {
            const val = input.value;
            if (!forceShow && val === '') {
                clearState(input);
                showErr(ERR_MAP[key], false);
                return false;
            }
            const ok = RULES[key](val);
            ok ? setValid(input) : setInvalid(input);
            showErr(ERR_MAP[key], !ok);
            return ok;
        }

        /* ────────────────────────────────────────────
           PASSWORD STRENGTH
        ──────────────────────────────────────────── */
        const STRENGTH_LEVELS = [
            { cls: 'w', label: 'Lemah 🔴' },
            { cls: 'f', label: 'Cukup 🟡' },
            { cls: 'g', label: 'Kuat 🟢' },
            { cls: 's', label: 'Sangat Kuat ✅' },
        ];

        function calcStrength(v) {
            let s = 0;
            if (v.length >= 8)          s++;
            if (/[A-Z]/.test(v))        s++;
            if (/[0-9]/.test(v))        s++;
            if (/[^A-Za-z0-9]/.test(v)) s++;
            return Math.max(0, s - 1);  // 0-3
        }

        function renderStrength(v) {
            const bars   = [1,2,3,4].map(i => $(`pwb-${i}`));
            const label  = $('pw-label');
            const seg    = STRENGTH_LEVELS;

            // reset
            bars.forEach(b => b.className = 'pw-bar-seg');
            label.textContent = '';

            if (!v) return;

            const lvl = calcStrength(v);          // 0–3
            const filled = lvl + 1;               // 1–4 bars filled
            const info = seg[lvl];

            bars.forEach((b, i) => {
                if (i < filled) b.classList.add(info.cls);
            });
            label.textContent = info.label;
        }

        /* ────────────────────────────────────────────
           TOGGLE PASSWORD VISIBILITY
        ──────────────────────────────────────────── */
        function attachToggle(btnId, inputEl, iconId) {
            const btn  = $(btnId);
            const icon = $(iconId);
            if (!btn) return;
            btn.addEventListener('click', () => {
                const isHidden = inputEl.type === 'password';
                inputEl.type = isHidden ? 'text' : 'password';
                icon.className = isHidden ? 'fas fa-eye-slash' : 'fas fa-eye';
                btn.setAttribute('aria-pressed', String(isHidden));
                btn.setAttribute('aria-label', isHidden ? 'Sembunyikan password' : 'Tampilkan password');
            });
        }

        attachToggle('toggle-pw',      pwEl,   'pw-eye-icon');
        attachToggle('toggle-confirm', confEl, 'confirm-eye-icon');

        /* ────────────────────────────────────────────
           RIPPLE EFFECT (submit button)
        ──────────────────────────────────────────── */
        function addRipple(e) {
            const btn  = e.currentTarget;
            const rect = btn.getBoundingClientRect();
            const rip  = document.createElement('span');
            const size = Math.max(rect.width, rect.height);
            rip.className = 'ripple';
            Object.assign(rip.style, {
                width: size + 'px', height: size + 'px',
                left: (e.clientX - rect.left - size / 2) + 'px',
                top:  (e.clientY - rect.top  - size / 2) + 'px',
            });
            btn.appendChild(rip);
            rip.addEventListener('animationend', () => rip.remove());
        }
        submitBtn.addEventListener('click', addRipple);

        /* ────────────────────────────────────────────
           REAL-TIME VALIDATION (debounced)
           Validate on input after 350ms idle
        ──────────────────────────────────────────── */
        const debouncedValidate = {
            name:    debounce(() => validateField('name',     nameEl),  350),
            email:   debounce(() => validateField('email',    emailEl), 400),
            password: debounce(() => {
                validateField('password', pwEl);
                if (confEl.value) validateField('confirm', confEl);
            }, 350),
            confirm: debounce(() => validateField('confirm', confEl), 300),
        };

        nameEl.addEventListener('input', debouncedValidate.name);
        emailEl.addEventListener('input', debouncedValidate.email);
        pwEl.addEventListener('input', () => {
            renderStrength(pwEl.value);
            debouncedValidate.password();
        });
        confEl.addEventListener('input', debouncedValidate.confirm);

        /* Validate on blur (immediate, no debounce) */
        nameEl.addEventListener('blur', () => validateField('name',     nameEl,  true));
        emailEl.addEventListener('blur', () => validateField('email',    emailEl, true));
        pwEl.addEventListener('blur',   () => validateField('password', pwEl,    true));
        confEl.addEventListener('blur', () => validateField('confirm',  confEl,  true));

        /* ────────────────────────────────────────────
           FORM SUBMIT
        ──────────────────────────────────────────── */
        form.addEventListener('submit', function (e) {
            // Run all validations with forceShow = true
            const results = [
                validateField('name',     nameEl,  true),
                validateField('email',    emailEl, true),
                validateField('password', pwEl,    true),
                validateField('confirm',  confEl,  true),
            ];

            const allValid = results.every(Boolean);

            if (!allValid) {
                e.preventDefault();
                // Focus on first invalid field — accessibility
                const firstInvalid = form.querySelector('.is-invalid');
                if (firstInvalid) firstInvalid.focus();
                return;
            }

            // Optimistic UI: disable btn & show spinner
            submitBtn.disabled = true;
            submitBtn.classList.add('loading');
            submitBtn.setAttribute('aria-busy', 'true');
            // Form submits normally to Laravel
        });

        /* ────────────────────────────────────────────
           AUTO-FOCUS FIRST ERROR (Laravel server errors)
           Jika ada is-invalid dari Blade render, focus first
        ──────────────────────────────────────────── */
        const firstServerError = form.querySelector('.is-invalid');
        if (firstServerError) {
            firstServerError.focus();
        }

    })(); // IIFE — no global scope pollution
    </script>
</body>
</html>
