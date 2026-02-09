# n8n

自動保持最新版的 n8n 映像檔，並額外包含 ffmpeg 和 yt-dlp，方便在 Execute Command Node 中處理影音任務。

## 包含的工具

- **n8n** - 官方穩定版（自動更新）
- **ffmpeg** - 影音處理
- **yt-dlp** - 影音下載

## 使用方式

### Docker

```bash
docker run -d -p 5678:5678 \
  -e N8N_RUNNERS_ENABLED=true \
  -v n8n_data:/home/node/.n8n \
  garyellow/n8n:latest
```

### Docker Compose

```yaml
services:
  n8n:
    image: garyellow/n8n:latest
    ports:
      - "5678:5678"
    environment:
      - N8N_RUNNERS_ENABLED=true
      - GENERIC_TIMEZONE=Asia/Taipei
    volumes:
      - n8n_data:/home/node/.n8n
      - ./local_files:/files
    restart: unless-stopped

volumes:
  n8n_data:
```

## 使用範例

在 n8n 的 Execute Command Node 中：

```bash
# 影片轉音訊
ffmpeg -i /files/input.mp4 -vn -acodec libmp3lame /files/output.mp3

# 下載影片為 MP3
yt-dlp -x --audio-format mp3 -o "/files/%(title)s.%(ext)s" "VIDEO_URL"
```

## 自動化

GitHub Actions 會在以下時機自動建構並推送映像：
- Push 到 main 分支
- 手動觸發
- 每天 UTC 00:00

映像會同時推送到 GitHub Container Registry (`ghcr.io`) 和 Docker Hub。

### 設定

前往 GitHub Repository Settings > Secrets and variables > Actions：

**Variables**（在 Variables 頁籤）：
- `DOCKERHUB_USERNAME`: Docker Hub 使用者名稱

**Secrets**（在 Secrets 頁籤）：
- `DOCKERHUB_TOKEN`: Docker Hub 的 Access Token
