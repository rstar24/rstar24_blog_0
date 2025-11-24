# --- Base image ---
FROM fedora-minimal:latest

# --- Install Python and needed tools ---
RUN microdnf install -y \
        python3 \
        python3-pip \
        python3-setuptools \
        python3-wheel \
        gcc \
        make \
        && microdnf clean all

# --- Set working directory ---
WORKDIR /app

# --- Copy project dependencies file ---
COPY requirements.txt .

# --- Install Python dependencies ---
RUN pip3 install --no-cache-di er -r requirements.txt

# --- Copy the application code ---
COPY . .

# --- Environment variables ---
ENV FLASK_APP=app.py
ENV FLASK_RUN_HOST=0.0.0.0

# --- Expose port ---
EXPOSE 5000

# --- Command to run Flask ---
CMD ["flask", "run"]
