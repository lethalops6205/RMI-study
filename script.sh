#!/bin/bash
#PBS -o logfile.log
#PBS -e errorfile.err
#PBS -l walltime=24:00:00
#PBS -l select=1:ncpus=40

cd $PBS_O_WORKDIR
ulimit -s unlimited

# Load module system
source /etc/profile.d/modules.sh

# Load compiler + Intel MPI
module load intel/2020
module load intelmpi/2020

# Set OpenFOAM to use Intel MPI
export WM_MPLIB=INTELMPI

# Load OpenFOAM
. /lfs/usrhome/ms/ae25s018/OpenFoam/OpenFOAM-9/etc/bashrc
. /lfs/usrhome/ms/ae25s018/OpenFoam/blastfoam/etc/bashrc

mpirun -np 40 blastFoam -parallel > output.txt
