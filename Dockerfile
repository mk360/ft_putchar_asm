FROM alpine
RUN apk add --no-cache make gcc nasm binutils musl-dev
WORKDIR /app/
COPY ft_putchar.asm main.c Makefile /app/
RUN make
CMD ./test