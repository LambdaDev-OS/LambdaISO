prepare:
	mkdir -p build/

clean:
	rm -rf build

iso_tool:	
	gcc -std=c11 -Wall -Wextra -O2 \
		src/main.c \
		src/iso9660.c \
		src/mbr.c \
		src/eltorito.c \
		src/partition.c \
		src/stage2.c \
		src/format.c \
		-o build/lambdaiso

install:
	sudo cp build/lambdaiso /bin

update:
	git push -u origin main