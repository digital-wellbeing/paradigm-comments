# Run `make` for these targets
all: renv data materials render

# Download data
data:
	mkdir -p data
	wget --content-disposition -P data "https://api.figshare.com/v2/file/download/24028271"

# Download original analyses
materials:
	wget -O materials.zip "https://files.de-1.osf.io/v1/resources/bvfuw/providers/osfstorage/5df9effa64e19d000d0f51da/?zip="
	unzip -o materials.zip -d materials
	rm materials.zip

# Restore R dependencies as specifed in renv.lock
renv:
	Rscript -e "renv::restore()"

# Render Quarto source documents
render: index.qmd
	quarto render $<

# Clean test outputs
clean:
	rm -rf  index_cache/ index_files/ ms.pdf

# These targets don't have dependencies (always run)
.PHONY: clean renv
