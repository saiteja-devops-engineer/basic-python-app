# ===================
# Start of Dockerfile
# ===================

# Select image
FROM ubuntu:noble

# Set working directory in the image
WORKDIR /img_base_dir

# Copy files from host file system to image file system
COPY app.py /img_base_dir/

# Install the necessary packages
RUN apt update && apt install -y python3 python3-pip

# Run the commands to start the application
CMD ["python3", "app.py"]

# =================
# End of Dockerfile
# =================
