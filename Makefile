CC = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
CFLAGS = -mcpu=cortex-m4 -mthumb -O0 -g -c
LDFLAGS = -T linker.ld -nostdlib

all: build/firmware.bin

build/startup.o: src/startup.c
	mkdir -p build
	$(CC) $(CFLAGS) src/startup.c -o build/startup.o

build/main.o: src/main.c
	mkdir -p build
	$(CC) $(CFLAGS) src/main.c -o build/main.o

build/firmware.elf: build/startup.o build/main.o
	$(CC) build/startup.o build/main.o $(LDFLAGS) -o build/firmware.elf

build/firmware.bin: build/firmware.elf
	$(OBJCOPY) -O binary build/firmware.elf build/firmware.bin

clean:
	rm -rf build
