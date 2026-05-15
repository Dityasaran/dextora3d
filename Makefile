.PHONY: dev build stop clean logs

IMAGE_NAME = dextora3d-dev
CONTAINER_NAME = claw3dcont-dev

dev:
	docker build --target development -t $(IMAGE_NAME) .
	-docker stop $(CONTAINER_NAME) 2>/dev/null || true
	-docker rm $(CONTAINER_NAME) 2>/dev/null || true
	docker run -d \
		--name $(CONTAINER_NAME) \
		-p 3000:5000 \
		-v "$(shell pwd):/app" \
		-v /app/node_modules \
		-v /app/.next \
		--env-file .env \
		$(IMAGE_NAME)
	@echo "App is starting... Use 'make logs' to see output."

logs:
	docker logs -f $(CONTAINER_NAME)

stop:
	-docker stop $(CONTAINER_NAME)
	-docker rm $(CONTAINER_NAME)

clean: stop
	-docker rmi $(IMAGE_NAME)
