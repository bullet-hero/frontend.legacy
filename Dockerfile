FROM ghcr.io/getzola/zola:v0.21.0 as builder

COPY . /project
WORKDIR /project
RUN ["zola", "build", "--port", "2222"]

FROM nginx:alpine
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY --from=builder /project/public /usr/share/nginx/html

#EXPOSE 8080:8080
