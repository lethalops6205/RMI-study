#!/bin/bash
#PBS -o logfile.log
#PBS -e errorfile.err
#PBS -l walltime=1:00:00
#PBS -l select=1:ncpus=1
cd $PBS_O_WORKDIR
ulimit -s unlimited

export WM_MPLIB=INTELMPI
export MPI_ROOT='/lfs/sware/intel2020/compilers_and_libraries_2020.0.166/linux/mpi/intel64/'
#alias of9='. /lfs/usrhome/ms/ae25s018/OpenFoam/OpenFOAM-9/etc/bashrc'
module load gcc640
# User specific aliases and functions
. /lfs/usrhome/ms/ae25s018/OpenFoam/OpenFOAM-9/etc/bashrc
. /lfs/usrhome/ms/ae25s018/OpenFoam/blastfoam/etc/bashrc


reconstructPar  > output.txt
