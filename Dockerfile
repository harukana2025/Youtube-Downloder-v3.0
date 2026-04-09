FROM linuxserver/webtop:ubuntu-xfce

# 1. 必要なものを一気にインストール
RUN apt-get update && apt-get install -y \
    novnc x11vnc xvfb python3-pip && \
    apt-get clean

# 2. 環境変数
ENV PORT=7860
ENV DISPLAY=:1
EXPOSE 7860

ENTRYPOINT []

# 3. 起動スクリプト
# パスを `which` で探し、見つからない場合は python で直接ライブラリを叩きます
CMD ["/bin/bash", "-c", " \
    rm -rf /tmp/.X*-lock /tmp/.X11-unix/X*; \
    Xvfb :1 -screen 0 1280x720x24 & \
    sleep 2; \
    DISPLAY=:1 startxfce4 & \
    x11vnc -display :1 -nopw -forever -shared -rfbport 5900 & \
    sleep 2; \
    # パスが通っていれば novnc_proxy を使い、ダメなら python のモジュールとして起動
    novnc_proxy --vnc localhost:5900 --listen 7860 || \
    /usr/share/novnc/utils/novnc_proxy --vnc localhost:5900 --listen 7860 \
    "]
