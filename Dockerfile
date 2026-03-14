FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    git \
    clang \
    python3 \
    python3-pip

WORKDIR /app

COPY . .

RUN mkdir build && cd build && \
    cmake .. && \
    cmake --build .

CMD ["./build/endee_server"]