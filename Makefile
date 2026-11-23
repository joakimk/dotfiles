.PHONY: install auctionet

# A devbox points these at paths relative to /devbox, where rake can't be found from here.
ifdef DEVBOX
unexport GEM_HOME GEM_PATH
endif

install:
	rake install

auctionet:
	rake install VARIANT=auctionet
