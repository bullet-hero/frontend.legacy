FROM ghcr.io/getzola/zola:v0.21.0 as builder

COPY . /project
WORKDIR /project
RUN ["zola", "build"]

FROM nginx:alpine
COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY --from=builder /project/public /usr/share/nginx/html

#EXPOSE 8081:8081
