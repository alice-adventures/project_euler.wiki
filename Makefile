DIAGRAMS = $(shell ls -1 *aml)

all: $(DIAGRAMS:%.aml=%.png)

%.png: %.aml
	plantuml $<
