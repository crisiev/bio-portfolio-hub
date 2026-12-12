FROM mambaorg/micromamba:1.5.10
RUN micromamba install -y -n base -c conda-forge -c bioconda \
        fastqc=0.12.1 multiqc=1.25 procps-ng \
    && micromamba clean -a -y
ENV PATH=/opt/conda/bin:$PATH
