# docker images are nothing but a blueprint and docker containers are the executors of same
# for each command docker image creates a layer...and layers are cached as the builds are faster

#this is to pull base python image from Docker Hub -> it means that pull a machine that already has python installed
#why slim ->> smaller size less memory
#Start building my image using a pre-built image that already has Python 3.10-slim installed.
FROM python:3.10-slim
# after this command execution we have linux os, python and pip installed....

# this sets the working directory inside the container as /app, if it doesnt exists docker creates it
WORKDIR /app

# this copies the ./requirement.txt of local to contaier /app/requirement.txt .==/app
COPY requirements.txt .

# here --no-cahce-dir meaning it doesnt cache the downlaoded pip files
# however during re run instead if the requirement file doesnt change it will skip this step...
# also in docker each instruction creates a layer, so when RUN pip install is completed, it creates a layer, that is cached, now the above steps are applicable
RUN pip install --no-cache-dir -r requirements.txt

# copies entire project in to container....
# why after pip install, 
# this is like cp -r . /app
# it copies everything, if any .env file is there then include .dockerignore and include .env file in it
COPY . .

# the docker container listens on port 8000
EXPOSE 8000

# HERE if 127.0.0.1 is given it only listens inside the docker container, if we give 0.0.0.0 it's open on all networks
#We use 0.0.0.0 in Docker so the app listens on all network interfaces, allowing external access via port mapping—unlike 127.0.0.1, which restricts access to inside the container only.
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]

