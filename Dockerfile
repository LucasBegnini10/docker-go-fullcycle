# Use a multi-stage build to create a small image
FROM golang:1.22 AS builder

WORKDIR /app

COPY main.go .

RUN go mod init github.com/LucasBegnini10/docker-go-fullcycle
RUN go build -o full-cycle main.go

FROM scratch

WORKDIR /root/

COPY --from=builder /app/full-cycle .

CMD ["./full-cycle"]