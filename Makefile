DIAGRAMS_PUML = $(shell ls -1 *puml)
DIAGRAMS_PNG  = $(DIAGRAMS_PUML:%.puml=%.png)

all: $(DIAGRAMS_PNG) width

%.png: %.puml
	plantuml $<

width:
	@MAX_WIDTH=0; \
	for d in $(DIAGRAMS_PNG); do \
		WIDTH=$$(file $$d | cut -d' ' -f 5); \
		if [ $$MAX_WIDTH -lt $$WIDTH ]; then \
			MAX_WIDTH=$$WIDTH; \
		fi; \
	done; \
	for d in $(DIAGRAMS_PNG); do \
		WIDTH=$$(file $$d | cut -d' ' -f 5); \
		printf "<img src=\"%s\" width=\"%4.2f%%\"/>\n" \
			$$d $$(echo $$WIDTH/$$MAX_WIDTH*90 | bc -l); \
	done;
