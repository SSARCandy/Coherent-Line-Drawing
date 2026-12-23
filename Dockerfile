FROM ubuntu:24.04

RUN apt-get update \
    && apt-get install -y --no-install-recommends g++ make cmake libopencv-dev libboost-program-options-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY CMakeLists.txt ./
COPY include include
COPY src src
RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build --target cld

WORKDIR /data
ENTRYPOINT ["/app/build/cld"]
