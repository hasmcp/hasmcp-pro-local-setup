# Define the version/tag for your Docker image
HASMCP_VERSION ?= latest

# Define the full image name
IMAGE_NAME = hasmcp/hasmcp

# Combine them for the full reference
DOCKER_IMAGE = $(IMAGE_NAME):$(HASMCP_VERSION)

stats:
	sudo docker stats hasmcp

logs:
	sudo docker logs -f hasmcp

setup:
	mkdir -p ./_certs ./_license ./_storage
	# copy your license.key file under ./_license folder

update:
	ulimit -n 65535; \
	sudo docker stop hasmcp || true; \
	sudo docker rm hasmcp || true; \
	sudo docker image prune -f; \
	sudo docker pull $(DOCKER_IMAGE); \
	sudo docker run --cpus="0.8" --env-file .env -p 80:80 -p 443:443 --name hasmcp -v ./_mocks:/_mocks -v ./_certs:/_certs -v ./_license:/_license -v ./_storage:/_storage -d --restart always $(DOCKER_IMAGE)

restart:
	ulimit -n 65535; \
	sudo docker stop hasmcp; \
	sudo docker rm hasmcp; \
	sudo docker run --cpus="0.8" --env-file .env -p 80:80 -p 443:443 --name hasmcp -v ./_mocks:/_mocks -v ./_certs:/_certs -v ./_license:/_license -v ./_storage:/_storage -d --restart always $(DOCKER_IMAGE)

up:
	sudo docker start hasmcp;

down:
	sudo docker stop hasmcp;
