<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'ViFoodSocial')</title>
    <meta name="csrf-token" content="{{ csrf_token() }}">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --cream: #fdf6ee;
            --warm-brown: #3d1f0a;
            --terracotta: #c95e2b;
            --peach: #f4a96a;
            --light-peach: #fde8d5;
            --muted: #9a7f6e;
            --border: #f0e0d0;
        }

        * { box-sizing: border-box; }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--cream);
            margin: 0;
        }

        /* ── NAVBAR ── */
        .vf-navbar {
            background: rgba(255,255,255,0.97);
            backdrop-filter: blur(12px);
            border-bottom: 1.5px solid var(--border);
            padding: 0 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 2px 16px rgba(61,31,10,0.07);
        }

        .vf-navbar .container {
            display: flex;
            align-items: center;
            gap: 16px;
            height: 64px;
            padding: 0 20px;
        }

        /* LOGO */
        .vf-logo {
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
            flex-shrink: 0;
        }

        .vf-logo-icon {
            width: 36px; height: 36px;
            background: linear-gradient(135deg, var(--terracotta), var(--peach));
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.1rem;
            box-shadow: 0 3px 10px rgba(201,94,43,0.3);
            flex-shrink: 0;
        }

        .vf-logo-text {
            font-family: 'Playfair Display', serif;
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--warm-brown);
            line-height: 1;
        }

        .vf-logo-text span {
            color: var(--terracotta);
        }

        /* SEARCH */
        .vf-search {
            flex: 1;
            max-width: 380px;
            position: relative;
        }

        .vf-search input {
            width: 100%;
            padding: 9px 40px 9px 18px;
            border-radius: 50px;
            border: 1.5px solid var(--border);
            background: var(--cream);
            font-family: 'DM Sans', sans-serif;
            font-size: 0.88rem;
            color: var(--warm-brown);
            outline: none;
            transition: all 0.2s;
        }

        .vf-search input::placeholder { color: var(--muted); }
        .vf-search input:focus {
            border-color: var(--peach);
            background: #fff;
            box-shadow: 0 0 0 3px rgba(244,169,106,0.18);
        }

        .vf-search button {
            position: absolute;
            right: 14px; top: 50%;
            transform: translateY(-50%);
            background: none; border: none;
            color: var(--muted); cursor: pointer;
            font-size: 0.95rem;
            padding: 0;
            transition: color 0.2s;
        }
        .vf-search button:hover { color: var(--terracotta); }

        /* NAV ICONS */
        .vf-nav-icons {
            display: flex;
            align-items: center;
            gap: 4px;
            margin-left: auto;
        }

        .vf-icon-btn {
            width: 40px; height: 40px;
            display: flex; align-items: center; justify-content: center;
            border-radius: 50%;
            color: var(--muted);
            text-decoration: none;
            font-size: 1.2rem;
            position: relative;
            transition: all 0.2s;
            border: none; background: transparent;
        }

        .vf-icon-btn:hover {
            background: var(--light-peach);
            color: var(--terracotta);
        }

        .vf-icon-btn .badge-dot {
            position: absolute;
            top: 6px; right: 6px;
            width: 8px; height: 8px;
            background: #e74c3c;
            border-radius: 50%;
            border: 2px solid #fff;
        }

        .vf-icon-btn .badge-count {
            position: absolute;
            top: 4px; right: 2px;
            background: #e74c3c;
            color: #fff;
            font-size: 0.6rem;
            font-weight: 700;
            padding: 1px 5px;
            border-radius: 20px;
            border: 1.5px solid #fff;
            line-height: 1.4;
        }

        /* DIVIDER */
        .vf-divider {
            width: 1px; height: 28px;
            background: var(--border);
            margin: 0 6px;
            flex-shrink: 0;
        }

        /* USER DROPDOWN */
        .vf-user-btn {
            display: flex; align-items: center; gap: 8px;
            padding: 5px 12px 5px 5px;
            border-radius: 50px;
            border: 1.5px solid var(--border);
            background: transparent;
            cursor: pointer; text-decoration: none;
            transition: all 0.2s;
            color: var(--warm-brown);
        }

        .vf-user-btn:hover {
            border-color: var(--peach);
            background: var(--light-peach);
            color: var(--warm-brown);
        }

        .vf-user-btn img {
            width: 30px; height: 30px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--peach);
        }

        .vf-user-name {
            font-size: 0.85rem;
            font-weight: 600;
            max-width: 100px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        /* DROPDOWN MENU */
        .vf-dropdown {
            border: 1.5px solid var(--border) !important;
            border-radius: 16px !important;
            box-shadow: 0 12px 40px rgba(61,31,10,0.12) !important;
            padding: 8px !important;
            min-width: 210px;
            margin-top: 8px !important;
        }

        .vf-dropdown .dropdown-header {
            font-size: 0.72rem;
            font-weight: 700;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            color: var(--muted);
            padding: 6px 10px 4px;
        }

        .vf-dropdown .dropdown-item {
            border-radius: 10px;
            padding: 9px 12px;
            font-size: 0.88rem;
            font-weight: 500;
            color: var(--warm-brown);
            display: flex; align-items: center; gap: 10px;
            transition: background 0.15s;
        }

        .vf-dropdown .dropdown-item:hover { background: var(--light-peach); color: var(--terracotta); }
        .vf-dropdown .dropdown-item.text-danger:hover { background: #fdf2f2; color: #c0392b !important; }

        .vf-dropdown hr { border-color: var(--border); margin: 6px 0; }

        /* AUTH BUTTONS */
        .btn-login {
            font-size: 0.87rem; font-weight: 600;
            color: var(--warm-brown); text-decoration: none;
            padding: 8px 16px;
            border-radius: 50px;
            border: 1.5px solid var(--border);
            transition: all 0.2s;
            white-space: nowrap;
        }
        .btn-login:hover { border-color: var(--peach); background: var(--light-peach); color: var(--warm-brown); }

        .btn-register {
            font-size: 0.87rem; font-weight: 700;
            color: #fff; text-decoration: none;
            padding: 8px 20px;
            border-radius: 50px;
            background: var(--terracotta);
            box-shadow: 0 4px 14px rgba(201,94,43,0.28);
            transition: all 0.2s;
            white-space: nowrap;
        }
        .btn-register:hover { background: #b34e20; color: #fff; transform: translateY(-1px); }

        /* MOBILE TOGGLE */
        .vf-toggler {
            display: none;
            background: none; border: none;
            color: var(--warm-brown); font-size: 1.4rem;
            cursor: pointer; padding: 4px;
            margin-left: auto;
        }

        /* GLOBAL ALERTS */
        .vf-alerts {
            max-width: 900px;
            margin: 16px auto 0;
            padding: 0 16px;
        }

        .vf-alert {
            display: flex; align-items: center; gap: 10px;
            padding: 12px 18px;
            border-radius: 12px;
            margin-bottom: 10px;
            font-size: 0.88rem; font-weight: 500;
            border: none; position: relative;
        }
        .vf-alert-success { background: #edfaf3; color: #1a7a45; border-left: 4px solid #2ecc71; }
        .vf-alert-danger  { background: #fdf2f2; color: #922b21; border-left: 4px solid #e74c3c; }
        .vf-alert-warning { background: #fffbea; color: #7d6008; border-left: 4px solid #f1c40f; }
        .vf-alert .btn-close { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); opacity: 0.4; font-size: 0.7rem; }

        /* MAIN CONTENT */
       .vf-main { max-width: 1400px; margin: 24px auto; padding: 0 32px 60px; }

        /* MOBILE MENU */
        .vf-mobile-menu {
            display: none;
            background: #fff;
            border-top: 1.5px solid var(--border);
            padding: 16px 20px;
        }

        .vf-mobile-menu.open { display: block; }

        .vf-mobile-search { margin-bottom: 14px; }
        .vf-mobile-search input {
            width: 100%; padding: 10px 18px;
            border-radius: 50px; border: 1.5px solid var(--border);
            background: var(--cream); font-family: 'DM Sans', sans-serif;
            font-size: 0.88rem; outline: none;
        }
        .vf-mobile-search input:focus { border-color: var(--peach); }

        .vf-mobile-links { display: flex; flex-direction: column; gap: 4px; }
        .vf-mobile-link {
            display: flex; align-items: center; gap: 10px;
            padding: 10px 12px; border-radius: 12px;
            color: var(--warm-brown); text-decoration: none;
            font-size: 0.9rem; font-weight: 500;
            transition: background 0.15s;
        }
        .vf-mobile-link:hover { background: var(--light-peach); color: var(--terracotta); }
        .vf-mobile-link i { font-size: 1.1rem; color: var(--muted); }
        .vf-mobile-link.danger { color: #c0392b; }
        .vf-mobile-link.danger i { color: #e74c3c; }
        .vf-mobile-hr { border-color: var(--border); margin: 8px 0; }

        @media (max-width: 768px) {
            .vf-search, .vf-nav-icons, .vf-divider { display: none !important; }
            .vf-toggler { display: block; }
        }
    </style>
</head>
<body>

@php
    $currentUserId = session('ma_nguoi_dung');
    $soThongBaoChuaDoc = $currentUserId
        ? \App\Models\ThongBao::where('ma_nguoi_nhan', $currentUserId)->where('da_doc', 0)->count()
        : 0;
@endphp

{{-- ── NAVBAR ── --}}
<nav class="vf-navbar">
    <div class="container">

        {{-- LOGO --}}
        <a href="{{ route('home') }}" class="vf-logo">
            <div class="vf-logo-icon">🍜</div>
            <div class="vf-logo-text">Vi<span>Food</span></div>
        </a>

        {{-- SEARCH (desktop) --}}
        <form class="vf-search" method="GET" action="{{ route('home') }}">
            <input name="keyword" value="{{ request('keyword') }}" placeholder="Tìm món ngon, nhà hàng...">
            <button type="submit"><i class="bi bi-search"></i></button>
        </form>

        @if($currentUserId)
            @php
                $user   = \App\Models\NguoiDung::find($currentUserId);
                $avatar = $user->anh_dai_dien
                    ? (Str::startsWith($user->anh_dai_dien, 'http') ? $user->anh_dai_dien : asset($user->anh_dai_dien))
                    : asset('uploads/anh_nguoi_dung/default.png');
            @endphp

            {{-- ICONS (desktop) --}}
            <div class="vf-nav-icons">
                <a href="{{ url('/') }}" class="vf-icon-btn" title="Trang chủ"><i class="bi bi-house"></i></a>
                <a href="{{ route('nhahang.index') }}" class="vf-icon-btn" title="Khám phá"><i class="bi bi-compass"></i></a>
                <a href="{{ route('luu_baiviet.index') }}" class="vf-icon-btn" title="Đã lưu"><i class="bi bi-bookmark"></i></a>
                <a href="{{ route('tinnhan.index') }}" class="vf-icon-btn" title="Tin nhắn"><i class="bi bi-chat-left-text"></i></a>
                <a href="{{ route('thongbao.index') }}" class="vf-icon-btn" title="Thông báo">
                    <i class="bi bi-bell"></i>
                    @if($soThongBaoChuaDoc > 0)
                        <span class="badge-count">{{ $soThongBaoChuaDoc > 9 ? '9+' : $soThongBaoChuaDoc }}</span>
                    @endif
                </a>

                <div class="vf-divider"></div>

                {{-- USER DROPDOWN --}}
                <div class="dropdown">
                    <a href="#" class="vf-user-btn dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                        <img src="{{ $avatar }}" alt="{{ $user->ho_ten }}">
                        <span class="vf-user-name d-none d-xl-block">{{ $user->ho_ten }}</span>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end vf-dropdown">
                        <li><h6 class="dropdown-header">Tài khoản cá nhân</h6></li>
                        <li>
                            <a class="dropdown-item" href="{{ route('trangcanhan.index', ['id' => $currentUserId]) }}">
                                <i class="bi bi-person-circle" style="color:var(--terracotta)"></i> Trang cá nhân
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="{{ route('baiviet.create') }}">
                                <i class="bi bi-plus-square" style="color:#3498db"></i> Đăng bài viết
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="{{ route('nhahang.create') }}">
                                <i class="bi bi-shop" style="color:#27ae60"></i> Đăng ký nhà hàng
                            </a>
                        </li>
                        <li><hr class="vf-dropdown"></li>
                        <li>
                            <a class="dropdown-item text-danger" href="{{ route('logout') }}">
                                <i class="bi bi-box-arrow-right"></i> Đăng xuất
                            </a>
                        </li>
                    </ul>
                </div>
            </div>

        @else
            <div class="vf-nav-icons">
                <a href="{{ route('login') }}" class="btn-login">Đăng nhập</a>
                <a href="{{ route('register') }}" class="btn-register">Đăng ký</a>
            </div>
        @endif

        {{-- MOBILE TOGGLE --}}
        <button class="vf-toggler" onclick="toggleMobileMenu()" id="mobileToggle">
            <i class="bi bi-list" id="toggleIcon"></i>
        </button>

    </div>

    {{-- MOBILE MENU --}}
    <div class="vf-mobile-menu" id="mobileMenu">
        <form class="vf-mobile-search" method="GET" action="{{ route('home') }}">
            <input name="keyword" value="{{ request('keyword') }}" placeholder="Tìm món ngon, nhà hàng...">
        </form>

        @if($currentUserId)
            <div class="vf-mobile-links">
                <a href="{{ url('/') }}" class="vf-mobile-link"><i class="bi bi-house"></i> Trang chủ</a>
                <a href="{{ route('nhahang.index') }}" class="vf-mobile-link"><i class="bi bi-compass"></i> Khám phá nhà hàng</a>
                <a href="{{ route('luu_baiviet.index') }}" class="vf-mobile-link"><i class="bi bi-bookmark"></i> Đã lưu</a>
                <a href="{{ route('tinnhan.index') }}" class="vf-mobile-link"><i class="bi bi-chat-left-text"></i> Tin nhắn</a>
                <a href="{{ route('thongbao.index') }}" class="vf-mobile-link">
                    <i class="bi bi-bell"></i> Thông báo
                    @if($soThongBaoChuaDoc > 0)
                        <span style="background:#e74c3c;color:#fff;font-size:0.7rem;padding:1px 7px;border-radius:20px;font-weight:700;margin-left:auto">{{ $soThongBaoChuaDoc }}</span>
                    @endif
                </a>
                <hr class="vf-mobile-hr">
                <a href="{{ route('trangcanhan.index', ['id' => $currentUserId]) }}" class="vf-mobile-link"><i class="bi bi-person-circle"></i> Trang cá nhân</a>
                <a href="{{ route('baiviet.create') }}" class="vf-mobile-link"><i class="bi bi-plus-square"></i> Đăng bài viết</a>
                <a href="{{ route('nhahang.create') }}" class="vf-mobile-link"><i class="bi bi-shop"></i> Đăng ký nhà hàng</a>
                <hr class="vf-mobile-hr">
                <a href="{{ route('logout') }}" class="vf-mobile-link danger"><i class="bi bi-box-arrow-right"></i> Đăng xuất</a>
            </div>
        @else
            <div class="vf-mobile-links">
                <a href="{{ route('login') }}" class="vf-mobile-link"><i class="bi bi-box-arrow-in-right"></i> Đăng nhập</a>
                <a href="{{ route('register') }}" class="vf-mobile-link"><i class="bi bi-person-plus"></i> Đăng ký</a>
            </div>
        @endif
    </div>
</nav>

{{-- ── ALERTS ── --}}
<div class="vf-alerts">
    @foreach(['success' => ['bi-check-circle-fill','vf-alert-success'], 'error' => ['bi-exclamation-circle-fill','vf-alert-danger'], 'warning' => ['bi-exclamation-triangle-fill','vf-alert-warning']] as $type => [$icon, $cls])
        @if(session($type))
            <div class="vf-alert {{ $cls }} alert-dismissible fade show" role="alert">
                <i class="bi {{ $icon }}"></i>
                {{ session($type) }}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        @endif
    @endforeach
</div>

{{-- ── MAIN CONTENT ── --}}
<div class="vf-main">
    @yield('maincontent')
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function toggleMobileMenu() {
        const menu = document.getElementById('mobileMenu');
        const icon = document.getElementById('toggleIcon');
        const isOpen = menu.classList.toggle('open');
        icon.className = isOpen ? 'bi bi-x-lg' : 'bi bi-list';
    }
</script>
@stack('scripts')
</body>
</html>