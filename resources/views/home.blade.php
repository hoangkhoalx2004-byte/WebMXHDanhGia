@extends('layout.header')

@section('title', 'Trang Chủ')

@section('maincontent')

<style>
    .home-grid {
        display: grid;
        grid-template-columns: 220px 1fr 220px;
        gap: 20px;
        align-items: start;
    }

    /* Sticky sidebars */
    .sidebar-sticky {
        position: sticky;
        top: 84px;
    }

    /* SIDEBAR CARDS */
    .sb-card {
        background: #fff;
        border-radius: 18px;
        border: 1.5px solid var(--border);
        box-shadow: 0 4px 20px rgba(61,31,10,0.07);
        overflow: hidden;
        margin-bottom: 16px;
    }

    .sb-card-header {
        display: flex;
        align-items: center;
        gap: 8px;
        padding: 14px 16px 10px;
        border-bottom: 1px solid var(--border);
    }

    .sb-card-header i {
        color: var(--terracotta);
        font-size: 1rem;
    }

    .sb-card-title {
        font-size: 0.75rem;
        font-weight: 700;
        letter-spacing: 0.07em;
        text-transform: uppercase;
        color: var(--muted);
    }

    .sb-card-body { padding: 14px 16px; }

    /* FILTER */
    .filter-select {
        width: 100%;
        padding: 9px 12px;
        border-radius: 10px;
        border: 1.5px solid var(--border);
        background: var(--cream);
        font-family: 'DM Sans', sans-serif;
        font-size: 0.85rem;
        color: var(--warm-brown);
        font-weight: 500;
        outline: none;
        cursor: pointer;
        transition: border-color 0.2s, box-shadow 0.2s;
        appearance: none;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 16 16'%3E%3Cpath fill='%239a7f6e' d='M7.247 11.14L2.451 5.658C1.885 5.013 2.345 4 3.204 4h9.592a1 1 0 0 1 .753 1.659l-4.796 5.48a1 1 0 0 1-1.506 0z'/%3E%3C/svg%3E");
        background-repeat: no-repeat;
        background-position: right 12px center;
        padding-right: 32px;
        margin-bottom: 10px;
    }

    .filter-select:focus {
        border-color: var(--peach);
        box-shadow: 0 0 0 3px rgba(244,169,106,0.18);
    }

    .filter-select:last-child { margin-bottom: 0; }

    .filter-reset {
        display: inline-flex;
        align-items: center;
        gap: 5px;
        font-size: 0.78rem;
        font-weight: 600;
        color: var(--muted);
        text-decoration: none;
        padding: 5px 10px;
        border-radius: 20px;
        border: 1px solid var(--border);
        margin-top: 10px;
        transition: all 0.2s;
    }
    .filter-reset:hover { color: #c0392b; border-color: #f5c6c2; background: #fdf2f2; }

    /* RIGHT SIDEBAR ITEMS */
    .trending-item {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 8px 0;
        border-bottom: 1px solid var(--border);
        text-decoration: none;
        transition: all 0.15s;
    }
    .trending-item:last-child { border-bottom: none; padding-bottom: 0; }
    .trending-item:first-child { padding-top: 0; }

    .trending-item:hover .trending-name { color: var(--terracotta); }

    .trending-rank {
        width: 22px; height: 22px;
        border-radius: 50%;
        background: var(--light-peach);
        color: var(--terracotta);
        font-size: 0.72rem;
        font-weight: 700;
        display: flex; align-items: center; justify-content: center;
        flex-shrink: 0;
    }
    .trending-rank.top1 { background: var(--terracotta); color: #fff; }
    .trending-rank.top2 { background: var(--peach); color: #fff; }
    .trending-rank.top3 { background: var(--light-peach); color: var(--terracotta); }

    .trending-img {
        width: 36px; height: 36px;
        border-radius: 8px;
        object-fit: cover;
        flex-shrink: 0;
        border: 1px solid var(--border);
    }

    .trending-name {
        font-size: 0.83rem;
        font-weight: 600;
        color: var(--warm-brown);
        line-height: 1.3;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
        transition: color 0.15s;
    }

    .trending-meta {
        font-size: 0.73rem;
        color: var(--muted);
        margin-top: 2px;
    }

    /* CATEGORY PILLS */
    .cat-pills { display: flex; flex-wrap: wrap; gap: 6px; }
    .cat-pill {
        display: inline-flex; align-items: center; gap: 4px;
        padding: 5px 11px;
        border-radius: 20px;
        font-size: 0.78rem;
        font-weight: 600;
        background: var(--cream);
        border: 1.5px solid var(--border);
        color: var(--warm-brown);
        text-decoration: none;
        transition: all 0.2s;
    }
    .cat-pill:hover { background: var(--light-peach); border-color: var(--peach); color: var(--terracotta); }

    /* RESPONSIVE */
    @media (max-width: 1024px) {
        .home-grid { grid-template-columns: 200px 1fr; }
        .sidebar-right { display: none; }
    }
    @media (max-width: 768px) {
        .home-grid { grid-template-columns: 1fr; }
        .sidebar-left { display: none; }
    }
</style>

@if(session('success'))
    <div class="vf-alert vf-alert-success alert-dismissible fade show mb-4" role="alert">
        <i class="bi bi-check-circle-fill"></i> {{ session('success') }}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
@endif

<div class="home-grid">

    {{-- ── SIDEBAR TRÁI: BỘ LỌC ── --}}
    <aside class="sidebar-left sidebar-sticky">
        <div class="sb-card">
            <div class="sb-card-header">
                <i class="bi bi-funnel-fill"></i>
                <span class="sb-card-title">Bộ lọc</span>
            </div>
            <div class="sb-card-body">
                <form method="GET">
                    <select name="district" class="filter-select" onchange="this.form.submit()">
                        <option value="">📍 Tất cả khu vực</option>
                        @foreach(\App\Models\KhuVuc::all() as $khuVuc)
                            <option value="{{ $khuVuc->ma_khu_vuc }}"
                                {{ request('district') == $khuVuc->ma_khu_vuc ? 'selected' : '' }}>
                                {{ $khuVuc->ten_khu_vuc }}
                            </option>
                        @endforeach
                    </select>

                    <select name="category" class="filter-select" onchange="this.form.submit()">
                        <option value="">🍽️ Tất cả phân loại</option>
                        @foreach(\App\Models\PhanLoai::all() as $phanLoai)
                            <option value="{{ $phanLoai->ma_phan_loai }}"
                                {{ request('category') == $phanLoai->ma_phan_loai ? 'selected' : '' }}>
                                {{ $phanLoai->ten_phan_loai }}
                            </option>
                        @endforeach
                    </select>

                    @if(request('district') || request('category'))
                        <a href="{{ url()->current() }}" class="filter-reset">
                            <i class="bi bi-x-circle"></i> Xóa bộ lọc
                        </a>
                    @endif
                </form>
            </div>
        </div>

        {{-- Danh mục nhanh --}}
        <div class="sb-card">
            <div class="sb-card-header">
                <i class="bi bi-grid-fill"></i>
                <span class="sb-card-title">Danh mục</span>
            </div>
            <div class="sb-card-body">
                <div class="cat-pills">
                    @foreach(\App\Models\PhanLoai::take(8)->get() as $pl)
                        <a href="{{ url()->current() }}?category={{ $pl->ma_phan_loai }}" class="cat-pill">
                            {{ $pl->ten_phan_loai }}
                        </a>
                    @endforeach
                </div>
            </div>
        </div>
    </aside>

    {{-- ── NỘI DUNG CHÍNH ── --}}
    <main>
        @include('baiviet.list')
    </main>

    {{-- ── SIDEBAR PHẢI ── --}}
    <aside class="sidebar-right sidebar-sticky">

        {{-- Top nhà hàng --}}
        <div class="sb-card">
            <div class="sb-card-header">
                <i class="bi bi-trophy-fill"></i>
                <span class="sb-card-title">Nhà hàng nổi bật</span>
            </div>
            <div class="sb-card-body">
                @php
                    $topNhaHang = \App\Models\NhaHang::withCount('baiViets')
                        ->orderByDesc('bai_viets_count')
                        ->take(5)->get();
                @endphp
                @forelse($topNhaHang as $i => $nh)
                    <a href="{{ route('nhahang.show', $nh->ma_nha_hang) }}" class="trending-item">
                        <span class="trending-rank {{ $i==0?'top1':($i==1?'top2':($i==2?'top3':'')) }}">{{ $i+1 }}</span>
                        @if($nh->anh_dai_dien)
                            <img src="{{ asset($nh->anh_dai_dien) }}" class="trending-img" alt="">
                        @else
                            <div class="trending-img d-flex align-items-center justify-content-center" style="background:var(--light-peach)">
                                <i class="bi bi-shop" style="color:var(--terracotta);font-size:0.9rem"></i>
                            </div>
                        @endif
                        <div>
                            <div class="trending-name">{{ $nh->ten_nha_hang }}</div>
                            <div class="trending-meta"><i class="bi bi-newspaper me-1"></i>{{ $nh->bai_viets_count }} bài viết</div>
                        </div>
                    </a>
                @empty
                    <p class="text-muted small mb-0">Chưa có dữ liệu.</p>
                @endforelse
            </div>
        </div>

        {{-- Bài viết nhiều like --}}
        <div class="sb-card">
            <div class="sb-card-header">
                <i class="bi bi-fire" style="color:var(--terracotta)"></i>
                <span class="sb-card-title">Trending</span>
            </div>
            <div class="sb-card-body">
                @php
                    $trending = \App\Models\BaiViet::withCount('luotThichs')
                        ->orderByDesc('luot_thichs_count')
                        ->take(4)->get();
                @endphp
                @forelse($trending as $bv)
                    <a href="{{ route('baiviet.show', $bv->ma_bai_viet) }}" class="trending-item">
                        @if($bv->anhBaiViets->first())
                            <img src="{{ asset($bv->anhBaiViets->first()->duong_dan_anh) }}" class="trending-img" alt="">
                        @else
                            <div class="trending-img d-flex align-items-center justify-content-center" style="background:var(--light-peach)">
                                <i class="bi bi-image" style="color:var(--peach);font-size:0.9rem"></i>
                            </div>
                        @endif
                        <div>
                            <div class="trending-name">{{ Str::limit($bv->noi_dung, 45) }}</div>
                            <div class="trending-meta">
                                <i class="bi bi-heart-fill me-1" style="color:#e74c3c"></i>{{ $bv->luot_thichs_count }} lượt thích
                            </div>
                        </div>
                    </a>
                @empty
                    <p class="text-muted small mb-0">Chưa có dữ liệu.</p>
                @endforelse
            </div>
        </div>

    </aside>

</div>

@endsection