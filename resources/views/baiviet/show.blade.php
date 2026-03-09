@extends('layout.header')

@section('title', 'Chi tiết bài viết')

@section('maincontent')
@php
    $currentUserId   = session('ma_nguoi_dung');
    $currentUserRole = session('user_role');
    $isOwner = $currentUserId && $currentUserRole === 'chu_quan' && $currentUserId === $baiViet->ma_nguoi_dang;
    $daLike  = $currentUserId && $baiViet->luotThichs->contains('nguoi_dung_id', $currentUserId);
@endphp

<style>
    @import url('https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap');

    :root {
        --cream: #fdf6ee;
        --warm-brown: #3d1f0a;
        --terracotta: #c95e2b;
        --peach: #f4a96a;
        --light-peach: #fde8d5;
        --muted: #9a7f6e;
        --border: #f0e0d0;
        --radius: 20px;
        --transition: all 0.28s cubic-bezier(0.4,0,0.2,1);
    }

    body { background: var(--cream); }

    .detail-wrapper {
        font-family: 'DM Sans', sans-serif;
        max-width: 740px;
        margin: 0 auto;
        padding: 32px 16px 60px;
    }

    /* ── BACK LINK ── */
    .back-link {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        font-size: 0.85rem;
        font-weight: 600;
        color: var(--muted);
        text-decoration: none;
        margin-bottom: 20px;
        transition: color 0.2s;
    }
    .back-link:hover { color: var(--terracotta); }

    /* ── MAIN CARD ── */
    .detail-card {
        background: #fff;
        border-radius: var(--radius);
        box-shadow: 0 8px 40px rgba(61,31,10,0.10);
        border: 1.5px solid var(--border);
        overflow: hidden;
    }

    /* ── MEDIA ── */
    .detail-media {
        background: #1a0a02;
        position: relative;
    }

    .detail-media .carousel,
    .detail-media .carousel-inner,
    .detail-media .carousel-item { height: 460px; }

    .detail-media img { width: 100%; height: 100%; object-fit: cover; display: block; }
    .detail-media video { width: 100%; height: 100%; object-fit: contain; display: block; }

    /* Elegant carousel controls */
    .detail-media .carousel-control-prev,
    .detail-media .carousel-control-next {
        width: 42px; height: 42px;
        background: rgba(255,255,255,0.15);
        backdrop-filter: blur(6px);
        border-radius: 50%;
        top: 50%; transform: translateY(-50%);
        border: 1px solid rgba(255,255,255,0.3);
        opacity: 0;
        transition: opacity 0.25s;
    }
    .detail-card:hover .carousel-control-prev,
    .detail-card:hover .carousel-control-next { opacity: 1; }
    .detail-media .carousel-control-prev { left: 16px; }
    .detail-media .carousel-control-next { right: 16px; }

    /* Media count dots override */
    .media-count {
        position: absolute;
        bottom: 14px; right: 16px;
        background: rgba(0,0,0,0.45);
        backdrop-filter: blur(4px);
        color: #fff;
        font-size: 0.75rem;
        font-weight: 600;
        padding: 4px 12px;
        border-radius: 20px;
        z-index: 10;
        letter-spacing: 0.04em;
    }

    .no-media {
        height: 200px;
        display: flex; align-items: center; justify-content: center;
        background: linear-gradient(135deg, var(--light-peach), var(--peach));
    }
    .no-media i { font-size: 3.5rem; color: rgba(255,255,255,0.6); }

    /* ── BODY ── */
    .detail-body { padding: 28px 32px; }

    /* Author */
    .author-row {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 20px;
    }
    .author-row img {
        width: 50px; height: 50px;
        border-radius: 50%;
        object-fit: cover;
        border: 2.5px solid var(--peach);
        flex-shrink: 0;
    }
    .author-name {
        font-family: 'Playfair Display', serif;
        font-size: 1.1rem;
        font-weight: 700;
        color: var(--warm-brown);
        text-decoration: none;
        display: block;
        transition: color 0.2s;
    }
    .author-name:hover { color: var(--terracotta); }
    .author-time {
        font-size: 0.8rem;
        color: var(--muted);
        display: flex; align-items: center; gap: 4px;
        margin-top: 2px;
    }

    /* Content text */
    .post-content {
        font-size: 1.05rem;
        line-height: 1.8;
        color: #4a3020;
        margin-bottom: 24px;
        white-space: pre-line;
    }

    /* ── ACTION BAR ── */
    .action-bar {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 16px 0;
        border-top: 1.5px solid var(--border);
        border-bottom: 1.5px solid var(--border);
        margin-bottom: 28px;
        gap: 12px;
        flex-wrap: wrap;
    }

    .action-left { display: flex; gap: 10px; align-items: center; }

    .btn-act {
        display: inline-flex; align-items: center; gap: 6px;
        padding: 8px 20px;
        border-radius: 50px;
        font-size: 0.87rem;
        font-weight: 600;
        text-decoration: none;
        cursor: pointer;
        transition: var(--transition);
        border: 1.5px solid transparent;
        background: transparent;
    }

    .btn-like {
        color: #c0392b;
        border-color: #f5c6c2;
        background: #fdf2f2;
    }
    .btn-like:hover { background: #fce0de; }

    .btn-liked {
        color: #fff;
        background: #e74c3c;
        border-color: #e74c3c;
        box-shadow: 0 4px 14px rgba(231,76,60,0.3);
    }
    .btn-liked:hover { background: #c0392b; border-color: #c0392b; }

    .like-count {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        background: rgba(0,0,0,0.08);
        color: inherit;
        font-size: 0.78rem;
        font-weight: 700;
        width: 22px; height: 22px;
        border-radius: 50%;
    }

    .btn-edit {
        color: #b07d25;
        border-color: #e8c97a;
        background: #fdf6e3;
    }
    .btn-edit:hover { background: #f5e0a0; }

    .btn-review {
        color: #fff;
        background: var(--terracotta);
        border-color: var(--terracotta);
        box-shadow: 0 4px 14px rgba(201,94,43,0.25);
    }
    .btn-review:hover {
        background: #b34e20;
        border-color: #b34e20;
        transform: translateY(-1px);
    }

    .review-count {
        background: rgba(255,255,255,0.25);
        color: #fff;
        font-size: 0.78rem;
        font-weight: 700;
        padding: 1px 7px;
        border-radius: 20px;
    }

    /* ── REVIEWS ── */
    .reviews-title {
        font-family: 'Playfair Display', serif;
        font-size: 1.1rem;
        font-weight: 700;
        color: var(--warm-brown);
        margin-bottom: 16px;
        display: flex;
        align-items: center;
        gap: 8px;
    }
    .reviews-title i { color: var(--terracotta); }

    .review-item {
        display: flex;
        gap: 12px;
        padding: 14px 16px;
        background: var(--cream);
        border: 1px solid var(--border);
        border-radius: 14px;
        margin-bottom: 12px;
        transition: box-shadow 0.2s;
    }
    .review-item:hover { box-shadow: 0 4px 16px rgba(61,31,10,0.08); }

    .review-item img {
        width: 40px; height: 40px;
        border-radius: 50%;
        object-fit: cover;
        border: 2px solid var(--peach);
        flex-shrink: 0;
    }

    .review-name {
        font-weight: 600;
        font-size: 0.9rem;
        color: var(--warm-brown);
        text-decoration: none;
    }
    .review-name:hover { color: var(--terracotta); }

    .review-time {
        font-size: 0.75rem;
        color: var(--muted);
    }

    .review-text {
        font-size: 0.88rem;
        color: #5a4035;
        line-height: 1.6;
        margin-top: 4px;
    }

    .empty-reviews {
        text-align: center;
        padding: 36px 20px;
        color: var(--muted);
    }
    .empty-reviews i { font-size: 2.5rem; opacity: 0.3; display: block; margin-bottom: 10px; }

    @media (max-width: 600px) {
        .detail-media .carousel, .detail-media .carousel-inner, .detail-media .carousel-item { height: 260px; }
        .detail-body { padding: 20px 18px; }
        .action-bar { flex-direction: column; align-items: flex-start; }
    }
</style>

<div class="detail-wrapper">

    <a href="javascript:history.back()" class="back-link">
        <i class="bi bi-arrow-left"></i> Quay lại
    </a>

    <div class="detail-card">

        {{-- ── MEDIA ── --}}
        @if($baiViet->anhBaiViets->count() > 0)
            <div class="detail-media">
                <div id="carouselDetail" class="carousel slide" data-bs-ride="carousel">
                    <div class="carousel-inner">
                        @foreach($baiViet->anhBaiViets as $index => $media)
                            <div class="carousel-item {{ $index === 0 ? 'active' : '' }}">
                                @php $ext = strtolower(pathinfo($media->duong_dan_anh, PATHINFO_EXTENSION)); @endphp
                                @if(in_array($ext, ['mp4','webm','ogg']))
                                    <video controls>
                                        <source src="{{ asset($media->duong_dan_anh) }}" type="video/{{ $ext }}">
                                    </video>
                                @else
                                    <img src="{{ asset($media->duong_dan_anh) }}" alt="Ảnh bài viết">
                                @endif
                            </div>
                        @endforeach
                    </div>
                    @if($baiViet->anhBaiViets->count() > 1)
                        <button class="carousel-control-prev" type="button" data-bs-target="#carouselDetail" data-bs-slide="prev">
                            <span class="carousel-control-prev-icon"></span>
                        </button>
                        <button class="carousel-control-next" type="button" data-bs-target="#carouselDetail" data-bs-slide="next">
                            <span class="carousel-control-next-icon"></span>
                        </button>
                        <span class="media-count">
                            <i class="bi bi-images me-1"></i>{{ $baiViet->anhBaiViets->count() }} ảnh
                        </span>
                    @endif
                </div>
            </div>
        @else
            <div class="no-media">
                <i class="bi bi-camera-fill"></i>
            </div>
        @endif

        <div class="detail-body">

            {{-- ── AUTHOR ── --}}
            <div class="author-row">
                <a href="{{ route('trangcanhan.index', $baiViet->nguoiDang->ma_nguoi_dung) }}">
                    <img src="{{ asset($baiViet->nguoiDang->anh_dai_dien ?? 'uploads/anh_nguoi_dung/default.png') }}" alt="Avatar">
                </a>
                <div>
                    <a href="{{ route('trangcanhan.index', $baiViet->nguoiDang->ma_nguoi_dung) }}" class="author-name">
                        {{ $baiViet->nguoiDang->ho_ten ?? 'Người dùng ẩn danh' }}
                    </a>
                    <span class="author-time">
                        <i class="bi bi-clock"></i>
                        {{ \Carbon\Carbon::parse($baiViet->thoi_gian_tao)->diffForHumans() }}
                    </span>
                </div>
            </div>

            {{-- ── CONTENT ── --}}
            <div class="post-content">{{ $baiViet->noi_dung }}</div>

            {{-- ── ACTION BAR ── --}}
            <div class="action-bar">
                <div class="action-left">
                    @if($currentUserId)
                        <form action="{{ route('baiviet.like', $baiViet->ma_bai_viet) }}" method="POST">
                            @csrf
                            <button type="submit" class="btn-act {{ $daLike ? 'btn-liked' : 'btn-like' }}">
                                {{ $daLike ? '❤️ Đã thích' : '🤍 Thích' }}
                                <span class="like-count">{{ $baiViet->luotThichs->count() }}</span>
                            </button>
                        </form>
                    @else
                        <a href="{{ route('login') }}" class="btn-act btn-like">🤍 Thích</a>
                    @endif

                    @if($isOwner)
                        <a href="{{ route('baiviet.edit', $baiViet->ma_bai_viet) }}" class="btn-act btn-edit">
                            <i class="bi bi-pencil-fill"></i> Chỉnh sửa
                        </a>
                    @endif
                </div>

                <a href="{{ route('danhgia.index', $baiViet->ma_bai_viet) }}" class="btn-act btn-review">
                    <i class="bi bi-chat-left-text"></i> Đánh giá
                    <span class="review-count">{{ $baiViet->danhGias()->count() }}</span>
                </a>
            </div>

            {{-- ── REVIEWS ── --}}
            <div class="reviews-title">
                <i class="bi bi-chat-square-heart-fill"></i>
                Đánh giá ({{ $baiViet->danhGias->count() }})
            </div>

            @forelse($baiViet->danhGias as $danhGia)
                <div class="review-item">
                    <a href="{{ route('trangcanhan.index', $danhGia->nguoiDung->ma_nguoi_dung) }}">
                        <img src="{{ asset($danhGia->nguoiDung->anh_dai_dien ?? 'uploads/anh_nguoi_dung/default.png') }}" alt="">
                    </a>
                    <div class="flex-grow-1">
                        <div class="d-flex justify-content-between align-items-center">
                            <a href="{{ route('trangcanhan.index', $danhGia->nguoiDung->ma_nguoi_dung) }}" class="review-name">
                                {{ $danhGia->nguoiDung->ho_ten ?? 'Người dùng' }}
                            </a>
                            <span class="review-time">
                                <i class="bi bi-clock me-1"></i>
                                {{ \Carbon\Carbon::parse($danhGia->thoi_gian_tao)->diffForHumans() }}
                            </span>
                        </div>
                        <p class="review-text mb-0">{{ $danhGia->noi_dung }}</p>
                    </div>
                </div>
            @empty
                <div class="empty-reviews">
                    <i class="bi bi-chat-square"></i>
                    <p class="mb-0">Chưa có đánh giá nào. Hãy là người đầu tiên!</p>
                </div>
            @endforelse

        </div>
    </div>

</div>
@endsection