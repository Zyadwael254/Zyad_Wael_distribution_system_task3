FROM golang:1.22-alpine


WORKDIR /app

# نسخ الملفات من المشروع
COPY . .

# تهيئة المشروع (لو مفيش go.mod، بيتعمل هنا)
RUN go mod init myapi && go mod tidy

# بناء التطبيق
RUN go build -o main .

# فتح المنفذ اللي السيرفر هيشتغل عليه
EXPOSE 8080

# تشغيل التطبيق
CMD ["./main"]
