#!/bin/bash
#SBATCH --job-name=decomp
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --time=01:00:00
#SBATCH --partition=LocalQ
#SBATCH --output=logfile.log
#SBATCH --error=errorfile.err

cd $SLURM_SUBMIT_DIR
ulimit -s unlimited

module load openmpi-5.0.6

. /data/leo/OpenFOAM/openfoam9/etc/bashrc
. /data/leo/OpenFOAM/blastfoam/etc/bashrc

decomposePar -force > output.txt 2>&1