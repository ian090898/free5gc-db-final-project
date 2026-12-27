GO_BIN_PATH = bin
GO_SRC_PATH = NFs
C_BUILD_PATH = build
ROOT_PATH = $(shell pwd)

NF = $(GO_NF)
GO_NF = amf ausf bsf nrf nssf pcf smf udm udr n3iwf upf chf tngf nef scp

WEBCONSOLE = webconsole

NF_GO_FILES = $(shell find $(GO_SRC_PATH)/$(%) -name "*.go" ! -name "*_test.go")
WEBCONSOLE_GO_FILES = $(shell find $(WEBCONSOLE) -name "*.go" ! -name "*_test.go")
WEBCONSOLE_JS_FILES = $(shell find $(WEBCONSOLE)/frontend -name '*.tsx' ! -path "*/node_modules/*")
WEBCONSOLE_FRONTEND = $(WEBCONSOLE)/public

# Submission snapshot: original source provenance is recorded before flattening.
SOURCE_VERSIONS = $(ROOT_PATH)/VERSIONS.tsv
VERSION = $(shell awk '$$1 == "." {print substr($$2,1,8)}' "$(SOURCE_VERSIONS)")
BUILD_TIME = $(shell date -u +"%Y-%m-%dT%H:%M:%SZ")
COMMIT_HASH = $(shell awk '$$1 == "$(GO_SRC_PATH)/$(@F)" {print substr($$2,1,8)}' "$(SOURCE_VERSIONS)")
COMMIT_TIME = $(shell awk '$$1 == "$(GO_SRC_PATH)/$(@F)" {print $$3}' "$(SOURCE_VERSIONS)")
LDFLAGS = -X github.com/free5gc/util/version.VERSION=$(VERSION) \
          -X github.com/free5gc/util/version.BUILD_TIME=$(BUILD_TIME) \
          -X github.com/free5gc/util/version.COMMIT_HASH=$(COMMIT_HASH) \
          -X github.com/free5gc/util/version.COMMIT_TIME=$(COMMIT_TIME)

WEBCONSOLE_COMMIT_HASH = $(shell awk '$$1 == "$(WEBCONSOLE)" {print substr($$2,1,8)}' "$(SOURCE_VERSIONS)")
WEBCONSOLE_COMMIT_TIME = $(shell awk '$$1 == "$(WEBCONSOLE)" {print $$3}' "$(SOURCE_VERSIONS)")
WEBCONSOLE_LDFLAGS = -X github.com/free5gc/util/version.VERSION=$(VERSION) \
                     -X github.com/free5gc/util/version.BUILD_TIME=$(BUILD_TIME) \
                     -X github.com/free5gc/util/version.COMMIT_HASH=$(WEBCONSOLE_COMMIT_HASH) \
                     -X github.com/free5gc/util/version.COMMIT_TIME=$(WEBCONSOLE_COMMIT_TIME)

.PHONY: $(NF) $(WEBCONSOLE) clean

.DEFAULT_GOAL: nfs

nfs: $(NF)

all: $(NF) $(WEBCONSOLE)

debug: GCFLAGS += -N -l
debug: all

$(GO_NF): % : $(GO_BIN_PATH)/%

$(GO_BIN_PATH)/%: $(NF_GO_FILES)
# $(@F): The file-within-directory part of the file name of the target.
	@echo "Start building $(@F)...."
	cd $(GO_SRC_PATH)/$(@F)/cmd && \
	CGO_ENABLED=0 go build -gcflags "$(GCFLAGS)" -ldflags "$(LDFLAGS)" -o $(ROOT_PATH)/$@ main.go

vpath %.go $(addprefix $(GO_SRC_PATH)/, $(GO_NF))

$(C_NF): % :
	@echo "Start building $@...."
	cd $(GO_SRC_PATH)/$@ && \
	rm -rf $(C_BUILD_PATH) && \
	mkdir -p $(C_BUILD_PATH) && \
	cd ./$(C_BUILD_PATH) && \
	cmake .. && \
	make -j$(nproc)

$(WEBCONSOLE): $(WEBCONSOLE)/$(GO_BIN_PATH)/$(WEBCONSOLE) $(WEBCONSOLE_FRONTEND)

$(WEBCONSOLE)/$(GO_BIN_PATH)/$(WEBCONSOLE): $(WEBCONSOLE)/server.go $(WEBCONSOLE_GO_FILES)
	@echo "Start building $(@F)...."
	cd $(WEBCONSOLE) && \
	CGO_ENABLED=0 go build -ldflags "$(WEBCONSOLE_LDFLAGS)" -o $(ROOT_PATH)/$@ ./server.go

$(WEBCONSOLE_FRONTEND): $(WEBCONSOLE_JS_FILES)
	@echo "Start building $(@F) frontend...."
	cd $(WEBCONSOLE)/frontend && \
	sudo corepack enable && \
	yarn install && \
	yarn build && \
	rm -rf ../public && \
	cp -R build ../public

clean:
	rm -rf $(addprefix $(GO_BIN_PATH)/, $(GO_NF))
	rm -rf $(addprefix $(GO_SRC_PATH)/, $(addsuffix /$(C_BUILD_PATH), $(C_NF)))
	rm -rf $(WEBCONSOLE)/$(GO_BIN_PATH)/$(WEBCONSOLE)
