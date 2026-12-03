FROM noelmni/cuda:10.0-cudnn7-devel-ubuntu18.04

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y \
    python3.7 \
    python3.7-dev \
    python3-pip \
    git \
    imagemagick \
    ffmpeg \
    build-essential \
    wget \
    unzip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN python3.7 -m pip install --upgrade \
    "pip<24" "setuptools<60"

# Make python 3.7 default python (adds python 3.6 and 3.7 as default alternatives for the python3 but python3.7 is higher priority and should be default)
RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.6 1 \
&& update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.7 2

RUN python3.7 -m pip install \
    tensorflow==1.15.0 \
    numpy \
    matplotlib \
    imageio \
    imageio-ffmpeg \
    configargparse

#lower protobuf version is needed for tensorflow compatability
RUN pip install protobuf==3.20.3  

WORKDIR /workspace/nerf

CMD ["/bin/bash"]