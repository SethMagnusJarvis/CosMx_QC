#!/usr/bin/bash

#PBS -lselect=1:ncpus=4:mem=32gb
#PBS -lwalltime=72:00:00

source ~/.bash_profile
source ~/conda_init
conda activate r_spatial_4

echo $CONDA_DEFAULT_ENV
which R
which Rscript  

SCRIPT_PATH="$0"
SCRIPT_DIR=$(dirname "$SCRIPT_PATH")
cd "$SCRIPT_DIR" || {
  echo "Error: Failed to change directory to $SCRIPT_DIR" >&2
  exit 1
}
 
data=$1
out=$2
plex=$3
bcmap=$4

echo $data
echo $out
echo $plex
echo $bcmap   

Rscript -e "rmarkdown::render('0_loading_flat_files.Rmd', param=list(dir='$data', out='$out'))"

Rscript -e "rmarkdown::render('1_finessing_tissues_spatial_arrangement.Rmd', param=list(dir='$data', out='$out'))"

Rscript -e "rmarkdown::render('2_QC_and_normalization.Rmd', param=list(dir='$data', out='$out', plex=$plex, bcmap='Hs_6k'))"

Rscript -e "rmarkdown::render('3_dimension_reduction_ggplot.Rmd', param=list(dir='$data', out='$out'))"

if [[ -z $5 ]];
then 
    echo "No Cell Typing performed."
else
    echo "Performing Cell Typing"
    refurl=$5
    Rscript -e "rmarkdown::render('4_automated_initial_cell_typing.Rmd', param=list(dir='$data', out='$out', refurl = '$refurl'))"
fi
