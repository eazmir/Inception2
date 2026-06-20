FROM debian:latest

RUN apt update && apt -y install nginx

EXPOSE 80

COPY default /etc/nginx/sites-available/default

CMD ["nginx", "-g", "daemon off;"]
