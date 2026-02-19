#!/usr/bin/bash

#PBS -lselect=1:ncpus=4:mem=32gb
#PBS -lwalltime=72:00:00

cd /rds/general/project/igfbio/live/seth/spatial_test/pilch_mouse_brain/qc_vingette_automated

bash script_submission.bash /rds/general/project/igfbio/live/seth/spatial_test/pilch_mouse_brain/data out 1000 Mm_Neuro https://raw.githubusercontent.com/Nanostring-Biostats/CosMx-Cell-Profiles/main/Mouse/Brain/MouseBrain.profiles.csv
