# Codespaces render test (8-core)

Benchmark render animasi Roblox 10 detik (1080x1920, 30fps) yang sama dengan tes
di VM Lapis (1,5 CPU berbagi): render murni 36 menit 21 detik.

- `.devcontainer/devcontainer.json` meminta mesin minimal 8 CPU / 32 GB / 64 GB,
  jadi Codespaces hanya menawarkan mesin 8-core ke atas.
- `setup.sh` jalan otomatis saat codespace dibuat (ffmpeg, clone
  artemnovitckii/claude-animation-skills, setup kit + HyperFrames).
- Render: `bash render.sh` — mencetak `RENDER_SECONDS=...` di akhir.
- Hasil: `scene/roblox-codespaces-test.mp4`.

Setelah tes selesai: stop/delete codespace supaya kuota storage nggak jalan terus.
Kuota gratis akun personal: 120 core-hours/bulan = 15 jam di mesin 8-core.
