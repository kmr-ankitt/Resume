IMAGE := resume
UID := $(shell id -u)
GID := $(shell id -g)

.PHONY: all build run open clean

all: build run open

build:
	docker build -t $(IMAGE) .

run:
	mkdir -p out
	docker run --rm \
		--user $(UID):$(GID) \
		-v "$(PWD)/src:/resume/src:ro" \
		-v "$(PWD)/out:/resume/out" \
		$(IMAGE)

open: 
	xdg-open ./out/webresume.pdf

clean:
	rm -f out/*.aux out/*.log out/*.out
