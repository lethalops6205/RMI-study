#!/bin/bash
#SBATCH --job-name=reconst
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --partition=LocalQ
#SBATCH --output=logfile.log
#SBATCH --error=errorfile.err

cd $SLURM_SUBMIT_DIR
ulimit -s unlimited

# Load OpenMPI
module load openmpi-5.0.6

# Load OpenFOAM-9 and blastFoam
. /data/leo/OpenFOAM/openfoam9/etc/bashrc
. /data/leo/OpenFOAM/blastfoam/etc/bashrc

reconstructPar > output.txt 2>&1
