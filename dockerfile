FROM libreofficedocker/libreoffice-unoserver:3.18

USER root

RUN apk add --no-cache \
    python3 \
    py3-pip \
    font-noto \
    ttf-dejavu \
    wget

RUN mkdir -p /usr/share/fonts/custom

COPY fonts/ /usr/share/fonts/custom/

RUN fc-cache -fv

RUN libreoffice --headless --version



WORKDIR /app

COPY requirements.txt .

RUN pip3 install  \
    --break-system-packages \
    --no-cache-dir \
    -r requirements.txt

COPY main.py .

EXPOSE 8080

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]
