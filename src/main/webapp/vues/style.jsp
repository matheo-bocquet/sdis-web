<%@page contentType="text/html" pageEncoding="UTF-8"%>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://maxst.icons8.com/vue-static/landings/line-awesome/line-awesome/1.3.0/css/line-awesome.min.css">
<style>
    :root {
        --primary: #DA001B;
        --primary-dark: #b50016;
        --primary-light: rgba(218, 0, 27, 0.08);
        --sidebar-bg: #1a1a2e;
        --sidebar-hover: rgba(255,255,255,0.07);
        --sidebar-active: rgba(218, 0, 27, 0.25);
        --sidebar-border: rgba(255,255,255,0.06);
        --white: #ffffff;
        --bg: #f0f2f5;
        --surface: #ffffff;
        --border: #e5e7eb;
        --text-primary: #111827;
        --text-secondary: #6b7280;
        --text-muted: #9ca3af;
        --shadow-sm: 0 1px 3px rgba(0,0,0,0.08), 0 1px 2px rgba(0,0,0,0.06);
        --shadow-md: 0 4px 12px rgba(0,0,0,0.08);
        --shadow-lg: 0 10px 30px rgba(0,0,0,0.1);
        --radius: 10px;
        --radius-sm: 6px;
        --radius-lg: 14px;
        --sidebar-w: 240px;
        --header-h: 62px;
        --transition: all 0.2s ease;
    }

    *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

    body {
        font-family: 'Inter', sans-serif;
        background: var(--bg);
        color: var(--text-primary);
        line-height: 1.5;
        font-size: 14px;
    }

    /* ─── SIDEBAR ─── */
    .sidebar {
        position: fixed;
        top: 0; left: 0; bottom: 0;
        width: var(--sidebar-w);
        background: var(--sidebar-bg);
        z-index: 200;
        display: flex;
        flex-direction: column;
        transition: var(--transition);
    }

    .side-header {
        height: var(--header-h);
        display: flex;
        align-items: center;
        padding: 0 20px;
        border-bottom: 1px solid var(--sidebar-border);
        flex-shrink: 0;
    }

    .side-header .logo-icon {
        width: 34px; height: 34px;
        background: var(--primary);
        border-radius: var(--radius-sm);
        display: flex; align-items: center; justify-content: center;
        margin-right: 10px;
        flex-shrink: 0;
    }

    .side-header .logo-icon i { color: white; font-size: 18px; }

    .side-header h3 {
        color: white;
        font-size: 15px;
        font-weight: 700;
        letter-spacing: 0.3px;
    }

    .side-header h3 span { color: var(--primary); }

    .side-content {
        flex: 1;
        overflow-y: auto;
        padding: 12px 0 20px;
    }

    .side-content::-webkit-scrollbar { width: 4px; }
    .side-content::-webkit-scrollbar-track { background: transparent; }
    .side-content::-webkit-scrollbar-thumb { background: rgba(255,255,255,0.15); border-radius: 4px; }

    .profile {
        padding: 16px 18px 18px;
        display: flex;
        align-items: center;
        gap: 12px;
        border-bottom: 1px solid var(--sidebar-border);
        margin-bottom: 8px;
    }

    .profile-avatar {
        width: 40px; height: 40px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary), #ff4d63);
        display: flex; align-items: center; justify-content: center;
        flex-shrink: 0;
    }

    .profile-avatar i { color: white; font-size: 20px; }

    .profile-info h4 {
        color: white;
        font-size: 13px;
        font-weight: 600;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
        max-width: 160px;
    }

    .profile-info small {
        color: var(--text-muted);
        font-size: 11px;
    }

    .nav-section {
        padding: 0 10px;
        margin-bottom: 4px;
    }

    .nav-label {
        color: rgba(255,255,255,0.3);
        font-size: 10px;
        font-weight: 600;
        letter-spacing: 1px;
        text-transform: uppercase;
        padding: 8px 8px 4px;
        display: block;
    }

    .side-menu ul { list-style: none; padding: 0 10px; }

    .side-menu li { margin-bottom: 2px; }

    .side-menu a {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 9px 12px;
        border-radius: var(--radius-sm);
        text-decoration: none;
        color: rgba(255,255,255,0.65);
        font-size: 13.5px;
        font-weight: 500;
        transition: var(--transition);
        position: relative;
    }

    .side-menu a i {
        font-size: 18px;
        width: 20px;
        text-align: center;
        flex-shrink: 0;
    }

    .side-menu a:hover {
        background: var(--sidebar-hover);
        color: white;
    }

    .side-menu a.active {
        background: var(--sidebar-active);
        color: white;
    }

    .side-menu a.active::before {
        content: '';
        position: absolute;
        left: 0; top: 25%; bottom: 25%;
        width: 3px;
        background: var(--primary);
        border-radius: 0 3px 3px 0;
    }

    .sidebar-divider {
        height: 1px;
        background: var(--sidebar-border);
        margin: 8px 18px;
    }

    /* ─── HEADER ─── */
    #menu-toggle { display: none; }

    .main-content {
        margin-left: var(--sidebar-w);
        min-height: 100vh;
        transition: var(--transition);
    }

    header {
        position: fixed;
        top: 0;
        left: var(--sidebar-w);
        right: 0;
        height: var(--header-h);
        background: var(--surface);
        border-bottom: 1px solid var(--border);
        z-index: 100;
        display: flex;
        align-items: center;
        padding: 0 24px;
        transition: var(--transition);
    }

    .header-content {
        display: flex;
        align-items: center;
        justify-content: space-between;
        width: 100%;
    }

    .header-left { display: flex; align-items: center; gap: 16px; }

    .menu-btn {
        display: none;
        background: none;
        border: none;
        cursor: pointer;
        font-size: 22px;
        color: var(--text-secondary);
        padding: 4px;
    }

    .breadcrumb {
        display: flex;
        align-items: center;
        gap: 6px;
        font-size: 13px;
        color: var(--text-secondary);
    }

    .breadcrumb span { color: var(--text-muted); }

    .header-right { display: flex; align-items: center; gap: 16px; }

    .header-date {
        font-size: 12.5px;
        color: var(--text-secondary);
        font-weight: 500;
    }

    .header-user {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 6px 12px;
        border-radius: var(--radius);
        background: var(--bg);
        cursor: pointer;
    }

    .header-user-avatar {
        width: 32px; height: 32px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary), #ff4d63);
        display: flex; align-items: center; justify-content: center;
    }

    .header-user-avatar i { color: white; font-size: 16px; }

    .header-user span { font-size: 13px; font-weight: 600; color: var(--text-primary); }

    /* ─── MAIN ─── */
    main {
        padding-top: var(--header-h);
        min-height: 100vh;
    }

    .page-header {
        background: var(--surface);
        padding: 24px 28px 20px;
        border-bottom: 1px solid var(--border);
    }

    .page-header-inner {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 16px;
        flex-wrap: wrap;
    }

    .page-title-group h1 {
        font-size: 20px;
        font-weight: 700;
        color: var(--text-primary);
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .page-title-group h1 i { color: var(--primary); font-size: 22px; }

    .page-title-group p {
        margin-top: 3px;
        font-size: 13px;
        color: var(--text-secondary);
    }

    .page-content { padding: 24px 28px; }

    /* ─── CARDS ─── */
    .card {
        background: var(--surface);
        border-radius: var(--radius);
        box-shadow: var(--shadow-sm);
        border: 1px solid var(--border);
    }

    .card-header {
        padding: 16px 20px;
        border-bottom: 1px solid var(--border);
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        flex-wrap: wrap;
    }

    .card-header h2 {
        font-size: 15px;
        font-weight: 600;
        color: var(--text-primary);
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .card-header h2 i { color: var(--primary); }

    .card-body { padding: 20px; }

    /* ─── STAT CARDS ─── */
    .stats-row {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 16px;
        margin-bottom: 24px;
    }

    .stat-card {
        background: var(--surface);
        border-radius: var(--radius);
        padding: 20px;
        box-shadow: var(--shadow-sm);
        border: 1px solid var(--border);
        display: flex;
        align-items: center;
        gap: 16px;
        transition: transform 0.2s, box-shadow 0.2s;
    }

    .stat-card:hover { transform: translateY(-2px); box-shadow: var(--shadow-md); }

    .stat-icon {
        width: 48px; height: 48px;
        border-radius: var(--radius-sm);
        background: var(--primary-light);
        display: flex; align-items: center; justify-content: center;
        flex-shrink: 0;
    }

    .stat-icon i { color: var(--primary); font-size: 22px; }

    .stat-icon.blue { background: rgba(59,130,246,0.1); }
    .stat-icon.blue i { color: #3b82f6; }
    .stat-icon.green { background: rgba(16,185,129,0.1); }
    .stat-icon.green i { color: #10b981; }
    .stat-icon.orange { background: rgba(245,158,11,0.1); }
    .stat-icon.orange i { color: #f59e0b; }

    .stat-info .stat-value {
        font-size: 26px;
        font-weight: 700;
        color: var(--text-primary);
        line-height: 1;
    }

    .stat-info .stat-label {
        font-size: 12.5px;
        color: var(--text-secondary);
        margin-top: 4px;
    }

    /* ─── TABLE ─── */
    .table-wrap { overflow-x: auto; }

    table { width: 100%; border-collapse: collapse; }

    thead tr { background: var(--bg); }

    th {
        padding: 11px 16px;
        text-align: left;
        font-size: 11.5px;
        font-weight: 600;
        color: var(--text-secondary);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-bottom: 1px solid var(--border);
        white-space: nowrap;
    }

    td {
        padding: 13px 16px;
        font-size: 13.5px;
        color: var(--text-primary);
        border-bottom: 1px solid var(--border);
        vertical-align: middle;
    }

    tbody tr:last-child td { border-bottom: none; }
    tbody tr:hover { background: #fafafa; }

    /* ─── BADGES ─── */
    .badge {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 3px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 500;
    }

    .badge-red { background: rgba(218,0,27,0.1); color: var(--primary); }
    .badge-blue { background: rgba(59,130,246,0.1); color: #3b82f6; }
    .badge-green { background: rgba(16,185,129,0.1); color: #059669; }
    .badge-gray { background: #f3f4f6; color: #6b7280; }
    .badge-orange { background: rgba(245,158,11,0.1); color: #d97706; }

    /* ─── BUTTONS ─── */
    .btn {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 8px 16px;
        border-radius: var(--radius-sm);
        font-size: 13px;
        font-weight: 500;
        cursor: pointer;
        border: none;
        text-decoration: none;
        transition: var(--transition);
        white-space: nowrap;
    }

    .btn-primary { background: var(--primary); color: white; }
    .btn-primary:hover { background: var(--primary-dark); }

    .btn-secondary { background: var(--bg); color: var(--text-primary); border: 1px solid var(--border); }
    .btn-secondary:hover { background: var(--border); }

    .btn-ghost { background: transparent; color: var(--text-secondary); }
    .btn-ghost:hover { background: var(--bg); color: var(--text-primary); }

    .btn-danger { background: rgba(218,0,27,0.1); color: var(--primary); }
    .btn-danger:hover { background: rgba(218,0,27,0.2); }

    .btn-sm { padding: 5px 10px; font-size: 12px; }
    .btn-icon { padding: 7px; border-radius: var(--radius-sm); background: var(--bg); color: var(--text-secondary); border: 1px solid var(--border); cursor: pointer; transition: var(--transition); display: inline-flex; align-items: center; justify-content: center; }
    .btn-icon:hover { background: var(--border); color: var(--text-primary); }

    /* ─── SEARCH ─── */
    .search-input {
        position: relative;
        display: flex;
        align-items: center;
    }

    .search-input i {
        position: absolute;
        left: 11px;
        color: var(--text-muted);
        font-size: 16px;
        pointer-events: none;
    }

    .search-input input {
        padding: 8px 12px 8px 34px;
        border: 1px solid var(--border);
        border-radius: var(--radius-sm);
        font-size: 13px;
        color: var(--text-primary);
        background: var(--surface);
        outline: none;
        transition: var(--transition);
        width: 260px;
        font-family: 'Inter', sans-serif;
    }

    .search-input input:focus { border-color: var(--primary); box-shadow: 0 0 0 3px var(--primary-light); }

    /* ─── FORMS ─── */
    .form-card {
        background: var(--surface);
        border-radius: var(--radius);
        box-shadow: var(--shadow-sm);
        border: 1px solid var(--border);
        padding: 28px;
    }

    .form-grid {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 20px;
    }

    .form-group { display: flex; flex-direction: column; gap: 6px; }
    .form-group.full { grid-column: 1 / -1; }

    .form-group label {
        font-size: 13px;
        font-weight: 600;
        color: var(--text-primary);
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .form-group label i { color: var(--primary); font-size: 15px; }

    .form-group input,
    .form-group select,
    .form-group textarea {
        padding: 10px 13px;
        border: 1px solid var(--border);
        border-radius: var(--radius-sm);
        font-size: 13.5px;
        color: var(--text-primary);
        background: var(--surface);
        font-family: 'Inter', sans-serif;
        transition: var(--transition);
        outline: none;
    }

    .form-group input:focus,
    .form-group select:focus,
    .form-group textarea:focus {
        border-color: var(--primary);
        box-shadow: 0 0 0 3px var(--primary-light);
    }

    .form-group select {
        appearance: none;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 24 24' fill='none' stroke='%236b7280' stroke-width='2.5'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
        background-repeat: no-repeat;
        background-position: right 12px center;
        padding-right: 34px;
    }

    .form-group small { font-size: 11.5px; color: var(--text-muted); }

    .form-actions {
        display: flex;
        justify-content: flex-end;
        gap: 10px;
        margin-top: 24px;
        padding-top: 20px;
        border-top: 1px solid var(--border);
    }

    .alert {
        display: flex;
        align-items: flex-start;
        gap: 10px;
        padding: 13px 16px;
        border-radius: var(--radius-sm);
        margin-bottom: 20px;
        font-size: 13px;
        font-weight: 500;
    }

    .alert i { font-size: 18px; flex-shrink: 0; margin-top: 1px; }
    .alert-danger { background: rgba(218,0,27,0.08); color: var(--primary); border: 1px solid rgba(218,0,27,0.2); }
    .alert-success { background: rgba(16,185,129,0.08); color: #059669; border: 1px solid rgba(16,185,129,0.2); }

    /* ─── PROFILE CARD ─── */
    .profile-card-hero {
        background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
        padding: 28px 28px 32px;
        border-radius: var(--radius) var(--radius) 0 0;
        display: flex;
        align-items: center;
        gap: 20px;
        color: white;
    }

    .profile-card-avatar {
        width: 80px; height: 80px;
        border-radius: 50%;
        background: rgba(255,255,255,0.2);
        display: flex; align-items: center; justify-content: center;
        flex-shrink: 0;
        border: 3px solid rgba(255,255,255,0.3);
    }

    .profile-card-avatar i { font-size: 42px; color: white; }

    .profile-card-hero h2 { font-size: 22px; font-weight: 700; margin-bottom: 6px; }

    .profile-hero-meta { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 8px; }

    .profile-hero-badge {
        display: inline-flex;
        align-items: center;
        gap: 5px;
        background: rgba(255,255,255,0.2);
        padding: 4px 12px;
        border-radius: 20px;
        font-size: 12.5px;
        font-weight: 500;
    }

    /* ─── INFO ROWS ─── */
    .info-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 0; }

    .info-row {
        display: flex;
        flex-direction: column;
        gap: 3px;
        padding: 14px 20px;
        border-bottom: 1px solid var(--border);
    }

    .info-row:nth-child(odd) { border-right: 1px solid var(--border); }

    .info-row-label {
        font-size: 11px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        color: var(--text-muted);
        display: flex;
        align-items: center;
        gap: 5px;
    }

    .info-row-label i { color: var(--primary); font-size: 13px; }
    .info-row-value { font-size: 14px; font-weight: 500; color: var(--text-primary); }

    /* ─── GRID CARDS ─── */
    .grid-cards {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(290px, 1fr));
        gap: 16px;
    }

    .grid-card {
        background: var(--surface);
        border: 1px solid var(--border);
        border-radius: var(--radius);
        overflow: hidden;
        transition: transform 0.2s, box-shadow 0.2s;
        box-shadow: var(--shadow-sm);
    }

    .grid-card:hover { transform: translateY(-3px); box-shadow: var(--shadow-md); }

    .grid-card-top {
        background: linear-gradient(135deg, var(--primary), #ff4d63);
        padding: 18px;
        display: flex;
        align-items: center;
        justify-content: center;
        min-height: 90px;
    }

    .grid-card-top i { font-size: 36px; color: white; }

    .grid-card-body { padding: 16px; }
    .grid-card-body h3 { font-size: 15px; font-weight: 600; margin-bottom: 6px; color: var(--text-primary); }
    .grid-card-body p { font-size: 12.5px; color: var(--text-secondary); line-height: 1.5; }

    .grid-card-footer {
        padding: 12px 16px;
        border-top: 1px solid var(--border);
        display: flex;
        align-items: center;
        justify-content: space-between;
        background: var(--bg);
    }

    /* ─── MEMBER CARD ─── */
    .member-card {
        display: flex;
        background: var(--surface);
        border: 1px solid var(--border);
        border-radius: var(--radius-sm);
        overflow: hidden;
        transition: transform 0.2s;
    }

    .member-card:hover { transform: translateY(-2px); }

    .member-card-avatar {
        width: 72px;
        background: linear-gradient(135deg, var(--primary), #ff4d63);
        display: flex; align-items: center; justify-content: center;
        flex-shrink: 0;
    }

    .member-card-avatar i { color: white; font-size: 28px; }
    .member-card-avatar.vehicle { background: linear-gradient(135deg, #3b82f6, #60a5fa); }

    .member-card-body { flex: 1; padding: 13px 15px; }
    .member-card-body h3 { font-size: 14px; font-weight: 600; margin-bottom: 4px; }
    .member-card-body p { font-size: 12px; color: var(--text-secondary); display: flex; align-items: center; gap: 4px; margin-bottom: 2px; }
    .member-card-body p i { color: var(--primary); font-size: 13px; }

    /* ─── EMPTY STATE ─── */
    .empty-state {
        text-align: center;
        padding: 50px 20px;
        color: var(--text-secondary);
    }

    .empty-state i { font-size: 48px; color: var(--border); margin-bottom: 12px; display: block; }
    .empty-state h3 { font-size: 16px; font-weight: 600; margin-bottom: 8px; color: var(--text-primary); }
    .empty-state p { font-size: 13px; margin-bottom: 16px; }

    /* ─── SECTION HEADER ─── */
    .section-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        gap: 12px;
        margin-bottom: 16px;
        flex-wrap: wrap;
    }

    .section-title {
        font-size: 15px;
        font-weight: 600;
        color: var(--text-primary);
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .section-title i { color: var(--primary); }

    /* ─── RESPONSIVE ─── */
    @media (max-width: 992px) {
        .sidebar { left: calc(-1 * var(--sidebar-w)); }
        .main-content { margin-left: 0; }
        header { left: 0; }
        .menu-btn { display: flex; }

        #menu-toggle:checked ~ .sidebar { left: 0; }
        #menu-toggle:checked ~ .main-content { margin-left: var(--sidebar-w); }
        #menu-toggle:checked ~ .main-content header { left: var(--sidebar-w); }
    }

    @media (max-width: 768px) {
        .page-content { padding: 16px; }
        .page-header { padding: 16px; }
        .stats-row { grid-template-columns: repeat(2, 1fr); }
        .form-grid { grid-template-columns: 1fr; }
        .form-group.full { grid-column: 1; }
        .grid-cards { grid-template-columns: 1fr; }
        .info-grid { grid-template-columns: 1fr; }
        .info-row:nth-child(odd) { border-right: none; }
        .search-input input { width: 200px; }

        #menu-toggle:checked ~ .main-content { margin-left: 0; }
        #menu-toggle:checked ~ .sidebar { width: 100%; z-index: 300; }
    }

    @media (max-width: 480px) {
        .stats-row { grid-template-columns: 1fr; }
    }
</style>
