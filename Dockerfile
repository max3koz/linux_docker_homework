#Use Alpine image with latest version
FROM alpine:latest

#Install netcat
RUN apk update && apk add --no-cache netcat-openbsd

#Working directory in the container
WORKDIR /scripts

#Open standart shell by default
CMD ["sh"]