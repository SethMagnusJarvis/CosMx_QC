
#!/usr/bin/bash

#PBS -lselect=1:ncpus=24:mem=128gb
#PBS -lwalltime=72:00:00

# Assume $HOME is:
# /rds/general/user/smj/home


source ~/.bash_profile
source ~/conda_init
WORKDIR=/rds/general/project/igf-msc/live/hannah_spatial/Neuropathy/

conda activate r_spatial_4

cd $WORKDIR

pwd

Rscript qc_vingette/QC.R
