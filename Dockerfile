FROM python:3.8
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
WORKDIR /code
COPY entrypoint.sh /etc/entrypoint.sh
COPY requirements.txt /code/
RUN apt-get update && apt -y install postgresql-client dos2unix
RUN pip install -r requirements.txt
COPY . /code/
RUN [ "chmod", "+x", "/etc/entrypoint.sh" ]
RUN ["dos2unix", "/etc/entrypoint.sh"]
ENTRYPOINT [ "/etc/entrypoint.sh" ]