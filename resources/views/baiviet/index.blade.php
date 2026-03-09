@php
    $currentUserId   = session('ma_nguoi_dung');
    $currentUserRole = session('user_role');
    $hasNhaHang = $currentUserId ? \App\Models\NhaHang::where('ma_chu_so_huu',$currentUserId)->exists() : false;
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
        --radius: 16px;
        --transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
    }

    .mgmt-wrapper {
        font-family: 'DM Sans', sans-serif;
        max-width: 1100px;
        margin: 0 auto;
        padding: 0 16px 40px;
    }

    /* HEADER */
    .mgmt-header {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 24px;
        padding-bottom: 16px;
        border-bottom: 2px solid var(--border);
    }

    .mgmt-title {
        font-family: 'Playfair Display', serif;
        font-size: 1.8rem;
        font-weight: 700;
        color: var(--warm-brown);
        margin: 0;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .mgmt-title i { color: var(--terracotta); font-size: 1.5rem; }

    /* CTA BUTTONS */
    .btn-cta {
        display: inline-flex;
        align-items: center;
        gap: 7px;
        padding: 9px 20px;
        border-radius: 50px;
        font-size: 0.88rem;
        font-weight: 600;
        text-decoration: none;
        border: none;
        cursor: pointer;
        transition: var(--transition);
        white-space: nowrap;
    }

    .btn-cta-primary {
        background: var(--terracotta);
        color: #fff;
        box-shadow: 0 4px 14px rgba(201,94,43,0.3);
    }
    .btn-cta-primary:hover { background: #b34e20; color: #fff; transform: translateY(-1px); }

    .btn-cta-warning {
        background: #f5a623;
        color: #fff;
        box-shadow: 0 4px 14px rgba(245,166,35,0.3);
    }
    .btn-cta-warning:hover { background: #d4891a; color: #fff; transform: translateY(-1px); }

    /* ALERTS */
    .mgmt-alert {
        display: flex;
        align-items: center;
        gap: 10px;
        padding: 12px 18px;
        border-radius: 12px;
        margin-bottom: 16px;
        font-size: 0.9rem;
        font-weight: 500;
        border: none;
        position: relative;
    }
    .mgmt-alert-success { background: #edfaf3; color: #1a7a45; border-left: 4px solid #2ecc71; }
    .mgmt-alert-danger  { background: #fdf2f2; color: #922b21; border-left: 4px solid #e74c3c; }
    .mgmt-alert .btn-close {
        position: absolute; right: 14px; top: 50%;
        transform: translateY(-50%); opacity: 0.5; font-size: 0.75rem;
    }

    /* TABLE CARD */
    .mgmt-table-card {
        background: #fff;
        border-radius: var(--radius);
        box-shadow: 0 4px 24px rgba(61,31,10,0.08);
        border: 1.5px solid var(--border);
        overflow: hidden;
    }

    /* TABLE */
    .mgmt-table { width: 100%; border-collapse: collapse; font-size: 0.9rem; }

    .mgmt-table thead tr { background: var(--warm-brown); color: #fff; }
    .mgmt-table thead th {
        padding: 14px 18px;
        font-weight: 600;
        font-size: 0.8rem;
        letter-spacing: 0.06em;
        text-transform: uppercase;
        white-space: nowrap;
        border: none;
    }

    .mgmt-table tbody tr { border-bottom: 1px solid var(--border); transition: background 0.18s; }
    .mgmt-table tbody tr:last-child { border-bottom: none; }
    .mgmt-table tbody tr:hover { background: var(--cream); }
    .mgmt-table td { padding: 13px 18px; color: #4a3020; vertical-align: middle; }

    /* Cells */
    .id-badge {
        display: inline-block;
        background: var(--light-peach);
        color: var(--terracotta);
        font-weight: 700;
        font-size: 0.78rem;
        padding: 3px 10px;
        border-radius: 20px;
        text-align: center;
    }

    .user-cell { font-weight: 600; color: var(--warm-brown); }

    .restaurant-badge {
        display: inline-flex;
        align-items: center;
        gap: 5px;
        background: #fff8f0;
        border: 1px solid var(--peach);
        color: #8b4513;
        font-size: 0.8rem;
        font-weight: 500;
        padding: 3px 10px;
        border-radius: 20px;
    }

    .content-preview {
        color: var(--muted);
        max-width: 260px;
        display: block;
        white-space: nowrap;
        overflow: hidden;
        text-overflow: ellipsis;
    }

    .date-cell { font-size: 0.83rem; color: var(--muted); white-space: nowrap; }

    /* Action buttons */
    .action-group { display: flex; gap: 6px; align-items: center; flex-wrap: nowrap; }

    .btn-act {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        padding: 5px 12px;
        border-radius: 50px;
        font-size: 0.8rem;
        font-weight: 600;
        text-decoration: none;
        border: 1.5px solid transparent;
        cursor: pointer;
        transition: var(--transition);
        background: transparent;
        white-space: nowrap;
    }

    .btn-act-view   { color: #1a6faa; border-color: #aed4f0; background: #eef6fd; }
    .btn-act-view:hover { background: #d4eafb; color: #0d4f7c; }

    .btn-act-edit   { color: #b07d25; border-color: #e8c97a; background: #fdf6e3; }
    .btn-act-edit:hover { background: #f5e0a0; color: #7a5710; }

    .btn-act-delete { color: #c0392b; border-color: #f5c6c2; background: #fdf2f2; }
    .btn-act-delete:hover { background: #f9d4d1; color: #922b21; }

    /* Empty */
    .empty-row td { padding: 60px 20px; text-align: center; color: var(--muted); }
    .empty-row i   { font-size: 3rem; opacity: 0.3; display: block; margin-bottom: 12px; }

    @media (max-width: 768px) {
        .mgmt-table thead th:nth-child(3),
        .mgmt-table td:nth-child(3) { display: none; }
        .content-preview { max-width: 130px; }
    }
</style>

<div class="mgmt-wrapper mt-4">

    {{-- HEADER --}}
    <div class="mgmt-header">
        <h3 class="mgmt-title">
            <i class="bi bi-journal-richtext"></i> Quản lý bài viết
        </h3>

        @if($currentUserId && $currentUserRole === 'chu_quan')
            @if($hasNhaHang)
                <a href="{{ route('baiviet.create') }}" class="btn-cta btn-cta-primary">
                    <i class="bi bi-plus-lg"></i> Tạo bài viết
                </a>
            @else
                <a href="{{ route('nhahang.create', ['ma_chu_so_huu' => $currentUserId]) }}" class="btn-cta btn-cta-warning">
                    <i class="bi bi-shop"></i> Đăng ký Nhà Hàng
                </a>
            @endif
        @endif
    </div>

    {{-- ALERTS --}}
    @if(session('success'))
        <div class="mgmt-alert mgmt-alert-success alert-dismissible fade show" role="alert">
            <i class="bi bi-check-circle-fill"></i> {{ session('success') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif
    @if(session('error'))
        <div class="mgmt-alert mgmt-alert-danger alert-dismissible fade show" role="alert">
            <i class="bi bi-exclamation-circle-fill"></i> {{ session('error') }}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    @endif

    {{-- TABLE --}}
    <div class="mgmt-table-card">
        <table class="mgmt-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Người đăng</th>
                    <th>Nhà hàng</th>
                    <th>Nội dung</th>
                    <th>Ngày tạo</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                @forelse($baiviets as $bv)
                    <tr>
                        <td><span class="id-badge">{{ $bv->ma_bai_viet }}</span></td>
                        <td><span class="user-cell">{{ $bv->nguoiDang->ho_ten ?? 'Người dùng' }}</span></td>
                        <td>
                            @if($bv->nhaHang?->ten_nha_hang)
                                <span class="restaurant-badge">
                                    <i class="bi bi-shop"></i> {{ $bv->nhaHang->ten_nha_hang }}
                                </span>
                            @else
                                <span class="text-muted">—</span>
                            @endif
                        </td>
                        <td>
                            <span class="content-preview" title="{{ $bv->noi_dung }}">
                                {{ Str::limit($bv->noi_dung, 60) }}
                            </span>
                        </td>
                        <td>
                            <span class="date-cell">
                                <i class="bi bi-calendar3 me-1"></i>
                                {{ $bv->thoi_gian_tao ? \Carbon\Carbon::parse($bv->thoi_gian_tao)->format('d/m/Y') : '—' }}
                            </span>
                        </td>
                        <td>
                            <div class="action-group">
                                <a href="{{ route('baiviet.show', $bv->ma_bai_viet) }}" class="btn-act btn-act-view">
                                    <i class="bi bi-eye"></i> Xem
                                </a>
                                @if($currentUserId && $currentUserId == $bv->ma_nguoi_dang)
                                    <a href="{{ route('baiviet.edit', $bv->ma_bai_viet) }}" class="btn-act btn-act-edit">
                                        <i class="bi bi-pencil"></i> Sửa
                                    </a>
                                    <form action="{{ route('baiviet.destroy', $bv->ma_bai_viet) }}" method="POST" class="d-inline">
                                        @csrf @method('DELETE')
                                        <button type="submit" class="btn-act btn-act-delete"
                                                onclick="return confirm('Bạn có chắc muốn xóa bài viết này?')">
                                            <i class="bi bi-trash"></i> Xóa
                                        </button>
                                    </form>
                                @endif
                            </div>
                        </td>
                    </tr>
                @empty
                    <tr class="empty-row">
                        <td colspan="6">
                            <i class="bi bi-journal-x"></i>
                            Chưa có bài viết nào. Hãy đăng ngay!
                        </td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>

</div>