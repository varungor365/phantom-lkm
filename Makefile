obj-m += phantom.o

all:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) modules

clean:
	make -C /lib/modules/$(shell uname -r)/build M=$(PWD) clean

install:
	sudo insmod phantom.ko

uninstall:
	sudo rmmod phantom

.PHONY: all clean install uninstall
