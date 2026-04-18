# Dockerfile
FROM python:3.11-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    libpq-dev \
    libssl-dev \
    libpcap-dev \
    libusb-1.0-0-dev \
    libbluetooth-dev \
    tcpdump \
    net-tools \
    iputils-ping \
    nmap \
    wireshark-common \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application
COPY . /app
WORKDIR /app

# Run
CMD ["python", "main.py"]