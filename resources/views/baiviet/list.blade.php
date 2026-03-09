@php
    $currentUserId   = session('ma_nguoi_dung');
    $currentUserRole = session('user_role'); // 'chu_quan', 'nhahang', 'user'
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
        --card-bg: #ffffff;
        --border: #f0e0d0;
        --shadow: 0 4px 24px rgba(61, 31, 10, 0.09);
        --shadow-hover: 0 12px 48px rgba(61, 31, 10, 0.18);
        --radius: 20px;
        --transition: all 0.35s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .bv-wrapper {
        max-width: 900px;
        margin: 0 auto;
        padding: 0 16px;
        font-family: 'DM Sans', sans-serif;
    }

    /* ── HORIZONTAL CARD ── */
    .bv-card {
        display: flex;
        background: var(--card-bg);
        border-radius: var(--radius);
        box-shadow: var(--shadow);
        border: 1.5px solid var(--border);
        overflow: hidden;
        margin-bottom: 24px;
        transition: var(--transition);
        position: relative;
    }

    .bv-card:hover {
        box-shadow: var(--shadow-hover);
        transform: translateY(-3px);
        border-color: var(--peach);
    }

    /* LEFT: Media */
    .bv-media {
        flex: 0 0 260px;
        width: 260px;
        position: relative;
        overflow: hidden;
        background: linear-gradient(135deg, #fde8d5, #f4a96a);
    }

    .bv-media .carousel,
    .bv-media .carousel-inner,
    .bv-media .carousel-item {
        height: 100%;
    }

    .bv-media img,
    .bv-media video {
        width: 100%;
        height: 100%;
        object-fit: cover;
        display: block;
    }

    .bv-media .no-img {
        width: 100%;
        height: 100%;
        min-height: 200px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: linear-gradient(135deg, #fde8d5 0%, #f4a96a 100%);
    }

    .bv-media .no-img i {
        font-size: 3rem;
        color: rgba(255,255,255,0.65);
    }

    /* Carousel controls – small, elegant */
    .bv-media .carousel-control-prev,
    .bv-media .carousel-control-next {
        width: 32px;
        background: rgba(61,31,10,0.25);
        border-radius: 50%;
        top: 50%;
        transform: translateY(-50%);
        height: 32px;
        opacity: 0;
        transition: opacity 0.2s;
    }

    .bv-card:hover .carousel-control-prev,
    .bv-card:hover .carousel-control-next {
        opacity: 1;
    }

    .bv-media .carousel-control-prev { left: 8px; }
    .bv-media .carousel-control-next { right: 8px; }
    .bv-media .carousel-control-prev-icon,
    .bv-media .carousel-control-next-icon { width: 14px; height: 14px; }

    /* Media count badge */
    .media-badge {
        position: absolute;
        bottom: 10px;
        right: 10px;
        background: rgba(0,0,0,0.45);
        color: #fff;
        font-size: 0.72rem;
        font-weight: 600;
        padding: 3px 9px;
        border-radius: 20px;
        letter-spacing: 0.03em;
        z-index: 10;
        backdrop-filter: blur(4px);
    }

    /* RIGHT: Content */
    .bv-content {
        flex: 1;
        padding: 22px 26px;
        display: flex;
        flex-direction: column;
        min-width: 0;
    }

    /* Author row */
    .bv-author {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 12px;
    }

    .bv-author img {
        width: 42px;
        height: 42px;
        border-radius: 50%;
        object-fit: cover;
        border: 2px solid var(--peach);
        flex-shrink: 0;
    }

    .bv-author-name {
        font-family: 'Playfair Display', serif;
        font-size: 1.05rem;
        font-weight: 700;
        color: var(--warm-brown);
        text-decoration: none;
        display: block;
        transition: color 0.2s;
    }
    .bv-author-name:hover { color: var(--terracotta); }

    .bv-author-time {
        font-size: 0.78rem;
        color: var(--muted);
        display: flex;
        align-items: center;
        gap: 4px;
        margin-top: 1px;
    }

    /* Body text */
    .bv-body {
        font-size: 0.94rem;
        color: #5a4035;
        line-height: 1.7;
        flex-grow: 1;
        margin-bottom: 16px;
        display: -webkit-box;
        -webkit-line-clamp: 3;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }

    /* Footer actions */
    .bv-footer {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding-top: 14px;
        border-top: 1px solid var(--border);
        margin-top: auto;
    }

    /* Buttons */
    .btn-bv {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 6px 14px;
        border-radius: 50px;
        font-size: 0.83rem;
        font-weight: 600;
        cursor: pointer;
        transition: var(--transition);
        border: 1.5px solid transparent;
        text-decoration: none;
    }

    .btn-bv-edit {
        color: #b07d25;
        border-color: #e8c97a;
        background: #fdf6e3;
    }
    .btn-bv-edit:hover { background: #f5e0a0; color: #7a5710; }

    .btn-bv-delete {
        color: #c0392b;
        border-color: #f5c6c2;
        background: #fdf2f2;
    }
    .btn-bv-delete:hover { background: #f9d4d1; color: #922b21; }

    .btn-bv-save {
        color: var(--terracotta);
        border-color: var(--peach);
        background: var(--light-peach);
    }
    .btn-bv-save:hover { background: #f9cfb0; }

    .btn-bv-saved {
        color: #fff;
        border-color: var(--terracotta);
        background: var(--terracotta);
    }
    .btn-bv-saved:hover { background: #b34e20; }

    .btn-bv-detail {
        font-size: 0.85rem;
        font-weight: 700;
        color: var(--terracotta);
        text-decoration: none;
        display: flex;
        align-items: center;
        gap: 4px;
        transition: gap 0.2s;
    }
    .btn-bv-detail:hover { gap: 8px; color: var(--warm-brown); }

    /* Empty state */
    .bv-empty {
        text-align: center;
        padding: 80px 20px;
        color: var(--muted);
    }
    .bv-empty i { font-size: 4rem; opacity: 0.35; display: block; margin-bottom: 16px; }
    .bv-empty p { font-size: 1rem; }

    /* Responsive */
    @media (max-width: 640px) {
        .bv-card { flex-direction: column; }
        .bv-media { flex: none; width: 100%; height: 200px; }
        .bv-content { padding: 16px; }
    }
</style>

<div class="bv-wrapper">
    @forelse($baiviets as $bv)
        <div class="bv-card">

            {{-- ── LEFT: MEDIA ── --}}
            <div class="bv-media">
                @if($bv->anhBaiViets && $bv->anhBaiViets->count() > 0)
                    <div id="carousel{{ $bv->ma_bai_viet }}" class="carousel slide h-100" data-bs-ride="carousel">
                        <div class="carousel-inner h-100">
                            @foreach($bv->anhBaiViets as $index => $media)
                                <div class="carousel-item h-100 {{ $index === 0 ? 'active' : '' }}">
                                    @php $ext = strtolower(pathinfo($media->duong_dan_anh, PATHINFO_EXTENSION)); @endphp
                                    @if(in_array($ext, ['mp4','webm','ogg']))
                                        <video class="w-100 h-100" autoplay muted loop playsinline style="object-fit:cover;">
                                            <source src="{{ asset($media->duong_dan_anh) }}" type="video/{{ $ext }}">
                                        </video>
                                    @else
                                        <img src="{{ asset($media->duong_dan_anh) }}" alt="Ảnh bài viết">
                                    @endif
                                </div>
                            @endforeach
                        </div>
                        @if($bv->anhBaiViets->count() > 1)
                            <button class="carousel-control-prev" type="button"
                                    data-bs-target="#carousel{{ $bv->ma_bai_viet }}" data-bs-slide="prev">
                                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            </button>
                            <button class="carousel-control-next" type="button"
                                    data-bs-target="#carousel{{ $bv->ma_bai_viet }}" data-bs-slide="next">
                                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            </button>
                            <span class="media-badge">
                                <i class="bi bi-images"></i> {{ $bv->anhBaiViets->count() }}
                            </span>
                        @endif
                    </div>
                @else
                    <div class="no-img">
                        <i class="bi bi-camera-fill"></i>
                    </div>
                @endif
            </div>

            {{-- ── RIGHT: CONTENT ── --}}
            <div class="bv-content">

                {{-- Author --}}
                @php
                    $avatar = $bv->nhaHang?->anh_dai_dien
                        ? asset($bv->nhaHang->anh_dai_dien)
                        : ($bv->nguoiDang?->anh_dai_dien
                            ? asset($bv->nguoiDang->anh_dai_dien)
                            : 'https://ui-avatars.com/api/?name='.urlencode($bv->nhaHang?->ten_nha_hang ?? 'F').'&background=c95e2b&color=fff');
                    $ten = $bv->nhaHang?->ten_nha_hang ?? ($bv->nguoiDang?->ten ?? 'Người dùng');
                    $ma  = $bv->nhaHang?->ma_nha_hang;
                @endphp
                <div class="bv-author">
                    <a href="{{ $ma ? route('nhahang.show', $ma) : '#' }}">
                        <img src="{{ $avatar }}" alt="{{ $ten }}">
                    </a>
                    <div>
                        <a href="{{ $ma ? route('nhahang.show', $ma) : '#' }}" class="bv-author-name">{{ $ten }}</a>
                        <span class="bv-author-time">
                            <i class="bi bi-clock"></i>
                            {{ $bv->thoi_gian_tao ? \Carbon\Carbon::parse($bv->thoi_gian_tao)->diffForHumans() : '' }}
                        </span>
                    </div>
                </div>

                {{-- Body --}}
                <p class="bv-body">{{ $bv->noi_dung ?? 'Không có nội dung.' }}</p>

                {{-- Footer --}}
                @php
                    $isOwner = $currentUserId && $currentUserRole === 'chu_quan' && $currentUserId === $bv->ma_nguoi_dang;
                    $daLuu   = $currentUserId && in_array($bv->ma_bai_viet, $luuBaiVietIds ?? []);
                @endphp
                <div class="bv-footer">
                    <div class="d-flex gap-2 flex-wrap">
                        @if($isOwner)
                            <a href="{{ route('baiviet.edit', $bv->ma_bai_viet) }}" class="btn-bv btn-bv-edit">
                                <i class="bi bi-pencil-fill"></i> Chỉnh sửa
                            </a>
                            <form action="{{ route('baiviet.destroy', $bv->ma_bai_viet) }}" method="POST" class="d-inline">
                                @csrf @method('DELETE')
                                <button type="submit" class="btn-bv btn-bv-delete"
                                        onclick="return confirm('Xóa bài viết này?')">
                                    <i class="bi bi-trash-fill"></i> Xóa
                                </button>
                            </form>
                        @else
                            @if($currentUserId)
                                <form action="{{ route('baiviet.save', $bv->ma_bai_viet) }}" method="POST" class="d-inline">
                                    @csrf
                                    <button type="submit" class="btn-bv {{ $daLuu ? 'btn-bv-saved' : 'btn-bv-save' }}">
                                        <i class="bi {{ $daLuu ? 'bi-bookmark-fill' : 'bi-bookmark' }}"></i>
                                        {{ $daLuu ? 'Đã lưu' : 'Lưu' }}
                                    </button>
                                </form>
                            @endif
                        @endif
                    </div>

                    <a href="{{ route('baiviet.show', $bv->ma_bai_viet) }}" class="btn-bv-detail">
                        Xem chi tiết <i class="bi bi-arrow-right"></i>
                    </a>
                </div>
            </div>

        </div>
    @empty
        <div class="bv-empty">
            <i class="bi bi-journal-x"></i>
            <p>Chưa có bài viết nào. Hãy đăng ngay!</p>
        </div>
    @endforelse
</div>
