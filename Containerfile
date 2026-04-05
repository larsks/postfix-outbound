FROM docker.io/alpine:latest

RUN apk add postfix mailx make vim
RUN postconf maillog_file=/dev/stdout
CMD ["postfix", "start-fg"]
