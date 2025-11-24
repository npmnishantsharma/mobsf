# ---- Base Image ----
FROM python:3.10-slim

# ---- Environment ----
ENV DEBIAN_FRONTEND=noninteractive
ENV PORT=8000

# ---- System Dependencies ----
RUN apt-get update && apt-get install -y --no-install-recommends \
    wget git unzip curl build-essential libmagic1 libssl-dev libffi-dev default-jdk \
    && rm -rf /var/lib/apt/lists/*

# ---- Install MobSF ----
WORKDIR /opt
RUN git clone https://github.com/MobSF/Mobile-Security-Framework-MobSF.git mobsf
WORKDIR /opt/mobsf

# ---- Install Python Dependencies ----
RUN pip install --no-cache-dir -r requirements.txt

# ---- Set Permissions ----
RUN chmod +x run.sh \
    && mkdir -p /root/.MobSF \
    && chmod -R 777 /root/.MobSF

# ---- Expose Dynamic Render Port ----
EXPOSE ${PORT}

# ---- Start MobSF ----
CMD ["bash", "-c", "./run.sh 0.0.0.0:$PORT"]
