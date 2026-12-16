# OpenUCode

Các bản vá cho OpenCode Core, Terminal và Desktop.

Repo chỉ chứa script và tệp `.patch`, không chứa mã nguồn OpenCode. CI tự clone OpenCode, áp patch rồi build từng phần. Đây là bản fork không chính thức, không liên kết với OpenCode.

## Cấu trúc

- `base-tag`: tag OpenCode gốc (hiện tại `v2.5.1`).
- `patches/core/`, `patches/terminal/`, `patches/desktop/`: tệp `.patch` xuất bằng `git format-patch`.
- `scripts/clone-upstream.sh`: clone OpenCode đúng tag vào `.upstream/opencode`.
- `scripts/apply-patches.sh`: áp toàn bộ patch theo thứ tự core, terminal, desktop.
- `.github/workflows/ci.yml`: CI clone OpenCode, áp patch, build Core, Terminal, Desktop.

## Chạy trên máy

```bash
bash scripts/clone-upstream.sh
bash scripts/apply-patches.sh
```

Áp patch lên bản OpenCode có sẵn ở đường dẫn khác:

```bash
bash scripts/apply-patches.sh /duong-dan/toi/opencode
```

## Tạo patch mới

1. Sửa mã trong bản OpenCode ở đúng `base-tag` và commit từng việc.
2. Xuất patch vào thư mục theo phần:

```bash
git format-patch "$(cat OpenUCode/base-tag)"..HEAD -o OpenUCode/patches/core
```

3. Kiểm tra lại trên bản sạch:

```bash
bash scripts/clone-upstream.sh
bash scripts/apply-patches.sh
```

## Giấy phép

OpenCode dùng giấy phép MIT. Giữ nguyên thông báo bản quyền trong `LICENSE`.
