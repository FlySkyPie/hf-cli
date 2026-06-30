FROM docker.io/library/python:3-slim-bookworm

RUN pip config set global.index-url "http://pypi.mirrors.solid.arachne/root/pypi/+simple"
RUN pip config set global.trusted-host pypi.mirrors.solid.arachne

RUN pip install huggingface_hub==1.20.1

ENTRYPOINT ["hf"]