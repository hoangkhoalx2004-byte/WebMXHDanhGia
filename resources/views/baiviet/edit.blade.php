<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chỉnh sửa bài viết</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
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
            --transition: all 0.25s cubic-bezier(0.4,0,0.2,1);
        }

        * { box-sizing: border-box; }
        body {
            background: var(--cream);
            font-family: 'DM Sans', sans-serif;
            min-height: 100vh;
        }

        .edit-wrapper {
            max-width: 700px;
            margin: 0 auto;
            padding: 36px 16px 60px;
        }

        /* BACK LINK */
        .back-link {
            display: inline-flex; align-items: center; gap: 6px;
            font-size: 0.85rem; font-weight: 600;
            color: var(--muted); text-decoration: none;
            margin-bottom: 22px;
            transition: color 0.2s;
        }
        .back-link:hover { color: var(--terracotta); }

        /* PAGE TITLE */
        .page-title {
            font-family: 'Playfair Display', serif;
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--warm-brown);
            margin-bottom: 24px;
            display: flex; align-items: center; gap: 10px;
        }
        .page-title i { color: var(--terracotta); font-size: 1.4rem; }

        /* CARD */
        .edit-card {
            background: #fff;
            border-radius: var(--radius);
            box-shadow: 0 8px 40px rgba(61,31,10,0.10);
            border: 1.5px solid var(--border);
            padding: 32px;
        }

        /* ALERTS */
        .alert-custom {
            display: flex; align-items: flex-start; gap: 10px;
            padding: 12px 18px;
            border-radius: 12px;
            margin-bottom: 20px;
            font-size: 0.88rem;
            font-weight: 500;
            border: none;
            position: relative;
        }
        .alert-custom i { margin-top: 2px; flex-shrink: 0; }
        .alert-err  { background: #fdf2f2; color: #922b21; border-left: 4px solid #e74c3c; }
        .alert-ok   { background: #edfaf3; color: #1a7a45; border-left: 4px solid #2ecc71; }
        .alert-custom .btn-close {
            position: absolute; right: 12px; top: 50%;
            transform: translateY(-50%); opacity: 0.4; font-size: 0.75rem;
        }

        /* SECTION LABEL */
        .section-label {
            font-size: 0.8rem;
            font-weight: 700;
            letter-spacing: 0.07em;
            text-transform: uppercase;
            color: var(--muted);
            margin-bottom: 8px;
            display: flex; align-items: center; gap: 6px;
        }
        .section-label i { color: var(--peach); }

        /* TEXTAREA */
        .edit-textarea {
            width: 100%;
            border: 1.5px solid var(--border);
            border-radius: 12px;
            padding: 14px 16px;
            font-family: 'DM Sans', sans-serif;
            font-size: 0.95rem;
            color: #4a3020;
            line-height: 1.7;
            resize: none;
            background: var(--cream);
            transition: border-color 0.2s, box-shadow 0.2s;
            outline: none;
        }
        .edit-textarea:focus {
            border-color: var(--peach);
            box-shadow: 0 0 0 3px rgba(244,169,106,0.2);
            background: #fff;
        }

        /* DIVIDER */
        .section-divider {
            height: 1px;
            background: var(--border);
            margin: 24px 0;
        }

        /* CURRENT IMAGES */
        .images-grid { display: flex; flex-wrap: wrap; gap: 10px; }

        .img-item {
            position: relative;
            width: 110px; height: 110px;
            border-radius: 12px;
            overflow: hidden;
            border: 2px solid var(--border);
            transition: var(--transition);
            flex-shrink: 0;
        }
        .img-item img {
            width: 100%; height: 100%;
            object-fit: cover; display: block;
        }

        /* Delete overlay */
        .img-item input[type="checkbox"] { display: none; }
        .img-delete-label {
            position: absolute; inset: 0;
            display: flex; flex-direction: column;
            align-items: center; justify-content: center;
            background: rgba(220,53,69,0);
            cursor: pointer;
            transition: background 0.2s;
            border-radius: 10px;
        }
        .img-delete-label .del-icon {
            opacity: 0; font-size: 1.5rem; color: #fff;
            transition: opacity 0.2s;
        }
        .img-delete-label .del-text {
            opacity: 0; font-size: 0.72rem; color: #fff;
            font-weight: 700; margin-top: 4px;
            transition: opacity 0.2s;
        }
        .img-item:hover .img-delete-label { background: rgba(220,53,69,0.55); }
        .img-item:hover .del-icon,
        .img-item:hover .del-text { opacity: 1; }

        /* Checked = marked for deletion */
        .img-item.marked { border-color: #e74c3c; }
        .img-item.marked .img-delete-label { background: rgba(220,53,69,0.7); }
        .img-item.marked .del-icon,
        .img-item.marked .del-text { opacity: 1; }
        .img-item.marked::after {
            content: '✕';
            position: absolute; top: 6px; right: 8px;
            color: #fff; font-weight: 900; font-size: 1rem;
        }

        /* FILE INPUT */
        .file-drop {
            border: 2px dashed var(--peach);
            border-radius: 14px;
            padding: 22px;
            text-align: center;
            background: #fff9f4;
            cursor: pointer;
            transition: var(--transition);
            position: relative;
        }
        .file-drop:hover { background: var(--light-peach); border-color: var(--terracotta); }
        .file-drop input[type="file"] {
            position: absolute; inset: 0;
            opacity: 0; cursor: pointer; width: 100%; height: 100%;
        }
        .file-drop i { font-size: 2rem; color: var(--peach); display: block; margin-bottom: 6px; }
        .file-drop p { margin: 0; font-size: 0.85rem; color: var(--muted); font-weight: 500; }
        .file-drop span { font-size: 0.78rem; color: #bbb; }

        /* PREVIEW GRID */
        .preview-grid { display: flex; flex-wrap: wrap; gap: 10px; margin-top: 14px; }
        .preview-item {
            width: 100px; height: 100px;
            border-radius: 10px; overflow: hidden;
            border: 2px solid var(--peach);
        }
        .preview-item img { width: 100%; height: 100%; object-fit: cover; }

        /* BUTTONS */
        .form-footer {
            display: flex; align-items: center;
            justify-content: space-between;
            gap: 12px; flex-wrap: wrap;
            margin-top: 28px;
            padding-top: 20px;
            border-top: 1.5px solid var(--border);
        }

        .btn-submit {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 10px 28px;
            border-radius: 50px;
            font-size: 0.9rem; font-weight: 700;
            color: #fff;
            background: var(--terracotta);
            border: none; cursor: pointer;
            box-shadow: 0 4px 16px rgba(201,94,43,0.3);
            transition: var(--transition);
            text-decoration: none;
        }
        .btn-submit:hover { background: #b34e20; transform: translateY(-1px); color: #fff; }

        .btn-cancel {
            display: inline-flex; align-items: center; gap: 7px;
            padding: 10px 22px;
            border-radius: 50px;
            font-size: 0.87rem; font-weight: 600;
            color: var(--muted);
            background: transparent;
            border: 1.5px solid var(--border);
            cursor: pointer; text-decoration: none;
            transition: var(--transition);
        }
        .btn-cancel:hover { border-color: var(--muted); color: var(--warm-brown); }

        /* ACCESS DENIED */
        .denied-card {
            text-align: center;
            background: #fff;
            border-radius: var(--radius);
            border: 1.5px solid #f5c6c2;
            padding: 48px 32px;
            box-shadow: 0 8px 40px rgba(61,31,10,0.08);
        }
        .denied-card i { font-size: 3rem; color: #e74c3c; opacity: 0.6; display: block; margin-bottom: 16px; }
        .denied-card p { color: #922b21; font-weight: 500; margin-bottom: 20px; }

        @media (max-width: 600px) {
            .edit-card { padding: 20px 16px; }
            .form-footer { flex-direction: column-reverse; }
            .btn-submit, .btn-cancel { width: 100%; justify-content: center; }
        }
    </style>
</head>
<body>

@php
    $currentUserId   = session('ma_nguoi_dung');
    $currentUserRole = session('user_role');
    $isOwner = $currentUserId && $currentUserRole === 'chu_quan' && $currentUserId === $baiViet->ma_nguoi_dang;
@endphp

<div class="edit-wrapper">

    <a href="{{ route('baiviet.index') }}" class="back-link">
        <i class="bi bi-arrow-left"></i> Quay lại
    </a>

    @if(!$isOwner)
        <div class="denied-card">
            <i class="bi bi-shield-lock-fill"></i>
            <p>Bạn không có quyền chỉnh sửa bài viết này.</p>
            <a href="{{ route('baiviet.index') }}" class="btn-submit">
                <i class="bi bi-arrow-left"></i> Về trang bài viết
            </a>
        </div>
    @else

        <div class="page-title">
            <i class="bi bi-pencil-square"></i> Chỉnh sửa bài viết
        </div>

        <div class="edit-card">

            {{-- ALERTS --}}
            @if($errors->any())
                <div class="alert-custom alert-err">
                    <i class="bi bi-exclamation-circle-fill"></i>
                    <ul class="mb-0 ps-3">
                        @foreach($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif
            @if(session('success'))
                <div class="alert-custom alert-ok alert-dismissible fade show">
                    <i class="bi bi-check-circle-fill"></i> {{ session('success') }}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            @endif
            @if(session('error'))
                <div class="alert-custom alert-err alert-dismissible fade show">
                    <i class="bi bi-exclamation-circle-fill"></i> {{ session('error') }}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            @endif

            <form action="{{ route('baiviet.update', $baiViet->ma_bai_viet) }}" method="POST" enctype="multipart/form-data">
                @csrf @method('PUT')
                <input type="hidden" name="ma_nha_hang" value="{{ $baiViet->ma_nha_hang }}">

                {{-- NỘI DUNG --}}
                <div class="mb-4">
                    <div class="section-label"><i class="bi bi-pencil"></i> Nội dung bài viết</div>
                    <textarea name="noi_dung" id="noi_dung" class="edit-textarea" rows="6" required
                              placeholder="Chia sẻ cảm nhận của bạn...">{{ old('noi_dung', $baiViet->noi_dung) }}</textarea>
                </div>

                {{-- ẢNH HIỆN CÓ --}}
                @if($baiViet->anhBaiViets && $baiViet->anhBaiViets->count() > 0)
                    <div class="section-divider"></div>
                    <div class="mb-4">
                        <div class="section-label"><i class="bi bi-images"></i> Ảnh hiện có <small style="font-size:0.75rem;text-transform:none;letter-spacing:0">(hover để chọn xóa)</small></div>
                        <div class="images-grid" id="current-images">
                            @foreach($baiViet->anhBaiViets as $media)
                                <div class="img-item" id="item-{{ $media->ma_anh }}">
                                    <img src="{{ asset($media->duong_dan_anh) }}" alt="">
                                    <label class="img-delete-label" for="xoa{{ $media->ma_anh }}">
                                        <i class="bi bi-trash-fill del-icon"></i>
                                        <span class="del-text">Xóa ảnh</span>
                                    </label>
                                    <input type="checkbox" name="xoa_anh[]" value="{{ $media->ma_anh }}"
                                           id="xoa{{ $media->ma_anh }}"
                                           onchange="toggleMark(this, 'item-{{ $media->ma_anh }}')">
                                </div>
                            @endforeach
                        </div>
                    </div>
                @endif

                {{-- THÊM ẢNH MỚI --}}
                <div class="section-divider"></div>
                <div class="mb-2">
                    <div class="section-label"><i class="bi bi-cloud-upload"></i> Thêm ảnh mới</div>
                    <div class="file-drop">
                        <input type="file" name="anh_bai_viet[]" id="anh_bai_viet" multiple accept="image/*">
                        <i class="bi bi-cloud-arrow-up"></i>
                        <p>Kéo thả hoặc nhấn để chọn ảnh</p>
                        <span>Hỗ trợ JPG, PNG, WEBP</span>
                    </div>
                    <div class="preview-grid" id="preview"></div>
                </div>

                {{-- FOOTER --}}
                <div class="form-footer">
                    <a href="{{ route('baiviet.index') }}" class="btn-cancel">
                        <i class="bi bi-x"></i> Huỷ
                    </a>
                    <button type="submit" class="btn-submit">
                        <i class="bi bi-check-lg"></i> Lưu thay đổi
                    </button>
                </div>
            </form>
        </div>
    @endif
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Preview ảnh mới
    document.getElementById('anh_bai_viet').addEventListener('change', function () {
        const preview = document.getElementById('preview');
        preview.innerHTML = '';
        for (let file of this.files) {
            const reader = new FileReader();
            reader.onload = (e) => {
                const wrap = document.createElement('div');
                wrap.className = 'preview-item';
                const img = document.createElement('img');
                img.src = e.target.result;
                wrap.appendChild(img);
                preview.appendChild(wrap);
            };
            reader.readAsDataURL(file);
        }
    });

    // Toggle "marked for deletion" style
    function toggleMark(checkbox, itemId) {
        const item = document.getElementById(itemId);
        if (checkbox.checked) {
            item.classList.add('marked');
        } else {
            item.classList.remove('marked');
        }
    }
</script>
</body>
</html>