FROM golang:1.27 AS phat
WORKDIR /src
COPY go.mod ./
COPY *.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/app .
 
FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=phat /out/app /app
USER nonroot:nonroot
EXPOSE 8080
ENTRYPOINT ["/app"]
