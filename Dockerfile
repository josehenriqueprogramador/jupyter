FROM continuumio/anaconda3

# Cria diretório de trabalho
RUN mkdir -p /workspace
WORKDIR /workspace

# Instala XFCE, VNC, noVNC, Firefox, JupyterLab e utilitários
RUN apt-get update && apt-get install -y \
    xfce4 xfce4-goodies \
    x11vnc xvfb \
    websockify \
    supervisor \
    wget curl net-tools \
    dbus-x11 x11-utils \
    firefox-esr \
    && rm -rf /var/lib/apt/lists/*

# Instala JupyterLab via conda
RUN conda install -y jupyterlab

# Baixa noVNC e websockify
RUN mkdir -p /opt/novnc /opt/websockify \
    && wget -qO- https://github.com/novnc/noVNC/archive/refs/heads/master.tar.gz | tar xz --strip 1 -C /opt/novnc \
    && wget -qO- https://github.com/novnc/websockify/archive/refs/heads/master.tar.gz | tar xz --strip 1 -C /opt/websockify \
    && ln -s /opt/novnc/app/ui.html /opt/novnc/index.html

# Copia arquivo de configuração do supervisor
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

# Exposição da porta noVNC
EXPOSE 8080
# Exposição da porta Jupyter
EXPOSE 8888

# Comando padrão
CMD ["/usr/bin/supervisord", "-n"]
