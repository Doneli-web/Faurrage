<%-- _navbar.jsp : inclure avec <%@ include file="/_navbar.jsp" %> --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} — Gestion des Demandes</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

        :root {
            --brand:       #1d4ed8;
            --brand-dark:  #1e3a8a;
            --brand-light: #eff6ff;
            --surface:     #ffffff;
            --bg:          #f8fafc;
            --border:      #e2e8f0;
            --text:        #0f172a;
            --muted:       #64748b;
            --success:     #16a34a;
            --danger:      #dc2626;
            --warn:        #d97706;
            --radius:      10px;
            --radius-lg:   16px;
            --shadow:      0 1px 3px rgba(0,0,0,.08), 0 1px 2px rgba(0,0,0,.04);
            --shadow-md:   0 4px 16px rgba(0,0,0,.08);
        }

        body {
            font-family: 'Inter', Arial, sans-serif;
            background: var(--bg);
            color: var(--text);
            font-size: 15px;
            line-height: 1.6;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ── HEADER ─────────────────────────────── */
        .site-header {
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            position: sticky; top: 0; z-index: 100;
        }
        .header-inner {
            max-width: 1280px; margin: auto;
            padding: 0 32px;
            height: 60px;
            display: flex; align-items: center; justify-content: space-between;
        }
        .logo {
            display: flex; align-items: center; gap: 10px;
            font-weight: 600; font-size: 16px; color: var(--brand-dark);
            text-decoration: none;
        }
        .logo-icon {
            width: 32px; height: 32px;
            background: var(--brand);
            border-radius: 8px;
            display: flex; align-items: center; justify-content: center;
        }
        .logo-icon svg { fill: white; }

        .main-nav { display: flex; gap: 4px; }
        .main-nav a {
            padding: 6px 14px;
            border-radius: 7px;
            font-size: 14px; font-weight: 500;
            color: var(--muted);
            text-decoration: none;
            transition: background .15s, color .15s;
        }
        .main-nav a:hover, .main-nav a.active {
            background: var(--brand-light);
            color: var(--brand);
        }

        .header-actions { display: flex; gap: 8px; }
        .btn-header {
            display: flex; align-items: center; gap: 6px;
            padding: 7px 16px;
            border-radius: 8px;
            font-size: 14px; font-weight: 500;
            text-decoration: none;
            transition: background .15s;
        }
        .btn-header-primary {
            background: var(--brand); color: white; border: none; cursor: pointer;
        }
        .btn-header-primary:hover { background: var(--brand-dark); }

        /* ── PAGE WRAPPER ────────────────────────── */
        .page-main { flex: 1; }

        .page-header {
            background: var(--surface);
            border-bottom: 1px solid var(--border);
            padding: 28px 32px 24px;
        }
        .page-header-inner {
            max-width: 1280px; margin: auto;
        }
        .breadcrumb {
            display: flex; align-items: center; gap: 6px;
            font-size: 13px; color: var(--muted);
            margin-bottom: 10px;
        }
        .breadcrumb a { color: var(--brand); text-decoration: none; }
        .breadcrumb a:hover { text-decoration: underline; }
        .breadcrumb-sep { color: var(--border); font-size: 16px; }

        .page-title { font-size: 22px; font-weight: 600; color: var(--text); }
        .page-subtitle { font-size: 14px; color: var(--muted); margin-top: 3px; }

        .content-area {
            max-width: 1280px; margin: auto;
            padding: 32px;
        }
        .content-narrow { max-width: 660px; }

        /* ── FORMS ───────────────────────────────── */
        .card {
            background: var(--surface);
            border-radius: var(--radius-lg);
            border: 1px solid var(--border);
            box-shadow: var(--shadow);
            padding: 28px 32px;
        }

        .form-section { margin-bottom: 28px; }
        .form-section-title {
            font-size: 13px; font-weight: 600;
            color: var(--muted); text-transform: uppercase;
            letter-spacing: .06em;
            margin-bottom: 16px;
            padding-bottom: 8px;
            border-bottom: 1px solid var(--border);
        }

        .form-group { margin-bottom: 20px; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }

        label {
            display: block;
            font-size: 13px; font-weight: 500;
            color: var(--text);
            margin-bottom: 7px;
        }
        label .required { color: var(--danger); margin-left: 3px; }

        input, select, textarea {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid var(--border);
            border-radius: var(--radius);
            font-size: 14px; font-family: inherit;
            color: var(--text);
            background: var(--surface);
            transition: border-color .15s, box-shadow .15s;
        }
        input:hover, select:hover, textarea:hover { border-color: #94a3b8; }
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--brand);
            box-shadow: 0 0 0 3px rgba(29,78,216,.12);
        }
        textarea { resize: vertical; min-height: 100px; line-height: 1.5; }

        .input-hint {
            font-size: 12px; color: var(--muted); margin-top: 5px;
        }

        /* reference badge */
        .ref-badge {
            display: inline-flex; align-items: center; gap: 8px;
            background: var(--brand-light);
            color: var(--brand-dark);
            border: 1px solid #bfdbfe;
            border-radius: 8px;
            padding: 8px 16px;
            font-size: 14px; font-weight: 500;
            margin-bottom: 24px;
        }
        .ref-badge svg { opacity: .6; }

        /* montant box */
        .montant-box {
            background: var(--brand-light);
            border: 1px dashed var(--brand);
            border-radius: var(--radius-lg);
            padding: 20px 24px;
            text-align: center;
            margin: 20px 0;
        }
        .montant-label { font-size: 13px; color: var(--muted); margin-bottom: 6px; }
        .montant-value { font-size: 32px; font-weight: 600; color: var(--brand-dark); }

        /* ── BUTTONS ─────────────────────────────── */
        .btn {
            display: inline-flex; align-items: center; gap: 7px;
            padding: 10px 20px;
            border-radius: var(--radius);
            font-size: 14px; font-weight: 500;
            font-family: inherit;
            border: none; cursor: pointer;
            text-decoration: none;
            transition: background .15s, transform .1s;
        }
        .btn:active { transform: scale(.98); }
        .btn-primary { background: var(--brand); color: white; }
        .btn-primary:hover { background: var(--brand-dark); }
        .btn-success { background: var(--success); color: white; }
        .btn-success:hover { background: #15803d; }
        .btn-danger { background: var(--danger); color: white; }
        .btn-danger:hover { background: #b91c1c; }
        .btn-ghost {
            background: transparent; color: var(--muted);
            border: 1px solid var(--border);
        }
        .btn-ghost:hover { background: var(--bg); color: var(--text); }
        .btn-full { width: 100%; justify-content: center; margin-top: 8px; }
        .btn-lg { padding: 13px 24px; font-size: 15px; }

        /* ── TABLES ──────────────────────────────── */
        .table-wrap {
            overflow-x: auto;
            border-radius: var(--radius-lg);
            border: 1px solid var(--border);
            background: var(--surface);
            box-shadow: var(--shadow);
        }
        table { width: 100%; border-collapse: collapse; }
        thead { background: #f1f5f9; }
        th {
            padding: 12px 16px;
            font-size: 12px; font-weight: 600;
            text-transform: uppercase; letter-spacing: .05em;
            color: var(--muted); text-align: left;
            border-bottom: 1px solid var(--border);
        }
        td {
            padding: 14px 16px;
            font-size: 14px; color: var(--text);
            border-bottom: 1px solid var(--border);
            vertical-align: middle;
        }
        tr:last-child td { border-bottom: none; }
        tbody tr:hover { background: #f8fafc; }

        /* ── BADGES ──────────────────────────────── */
        .badge {
            display: inline-flex; align-items: center;
            padding: 3px 10px;
            border-radius: 99px;
            font-size: 12px; font-weight: 500;
        }
        .badge-blue { background: var(--brand-light); color: var(--brand-dark); }
        .badge-green { background: #dcfce7; color: #166534; }
        .badge-amber { background: #fef9c3; color: #854d0e; }
        .badge-gray { background: #f1f5f9; color: var(--muted); }

        /* ── ALERTS ──────────────────────────────── */
        .alert {
            padding: 12px 16px;
            border-radius: var(--radius);
            font-size: 14px; margin-bottom: 20px;
            display: flex; align-items: flex-start; gap: 10px;
        }
        .alert-info { background: var(--brand-light); color: #1e40af; border-left: 3px solid var(--brand); }

        /* ── EMPTY STATE ─────────────────────────── */
        .empty-state {
            text-align: center; padding: 60px 32px;
            color: var(--muted);
        }
        .empty-state svg { opacity: .3; margin-bottom: 16px; }
        .empty-state h3 { font-size: 16px; font-weight: 500; margin-bottom: 6px; color: var(--text); }
        .empty-state p { font-size: 14px; }

        /* ── FOOTER ──────────────────────────────── */
        .site-footer {
            background: var(--surface);
            border-top: 1px solid var(--border);
            padding: 20px 32px;
            margin-top: auto;
        }
        .footer-inner {
            max-width: 1280px; margin: auto;
            display: flex; align-items: center; justify-content: space-between;
        }
        .footer-brand { font-size: 13px; font-weight: 500; color: var(--text); }
        .footer-copy { font-size: 13px; color: var(--muted); }
        .footer-links { display: flex; gap: 16px; }
        .footer-links a { font-size: 13px; color: var(--muted); text-decoration: none; }
        .footer-links a:hover { color: var(--brand); }

        /* ── UTILITIES ───────────────────────────── */
        .flex { display: flex; }
        .items-center { align-items: center; }
        .gap-8 { gap: 8px; }
        .gap-12 { gap: 12px; }
        .mt-4 { margin-top: 4px; }
        .mt-8 { margin-top: 8px; }
        .mt-16 { margin-top: 16px; }
        .mb-8 { margin-bottom: 8px; }
        .mb-16 { margin-bottom: 16px; }
        .text-muted { color: var(--muted); font-size: 13px; }
        .text-right { text-align: right; }
    </style>
</head>
<body>

<header class="site-header">
    <div class="header-inner">
        <a href="${pageContext.request.contextPath}/" class="logo">
            <div class="logo-icon">
                <svg width="18" height="18" viewBox="0 0 24 24">
                    <path d="M3 7a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2v10a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V7Zm2 0v10h14V7H5Zm2 2h10v2H7V9Zm0 4h6v2H7v-2Z"/>
                </svg>
            </div>
            Faurrage
        </a>

        <nav class="main-nav">
            <a href="${pageContext.request.contextPath}/demande/list"
               class="${pageActive == 'demandes' ? 'active' : ''}">Demandes</a>
            <a href="${pageContext.request.contextPath}/devis/add-multi"
               class="${pageActive == 'devis' ? 'active' : ''}">Devis</a>
            <a href="${pageContext.request.contextPath}/devis/search"
               class="${pageActive == 'recherche' ? 'active' : ''}">Recherche</a>
            <a href="${pageContext.request.contextPath}/demande-status/form"
               class="${pageActive == 'status' ? 'active' : ''}">Statuts</a>
        </nav>

        <div class="header-actions">
            <a href="${pageContext.request.contextPath}/demande/add" class="btn btn-header btn-header-primary">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/></svg>
                Nouvelle demande
            </a>
        </div>
    </div>
</header>
