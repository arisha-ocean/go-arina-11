FROM golang:1.22 AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -o my_app .

FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/my_app .
COPY tracker.db .

CMD ["./my_app"]