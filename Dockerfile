FROM alpine

WORKDIR /tmp
ADD . .

RUN apk add build-base make && make && mv ./php_mt_seed /bin/

CMD ["./php_mt_seed"]
