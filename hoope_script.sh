#!/bin/bash
#SBATCH --job-name=leo_w_b0
#SBATCH --nodes=1
#SBATCH --ntasks=40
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

# OpenMPI settings
export OMPI_MCA_plm_rsh_agent="ssh -o StrictHostKeyChecking=no"
export OMPI_MCA_orte_tmpdir_base=/tmp
export OMPI_MCA_btl_vader_single_copy_mechanism=none
export OMPI_MCA_orte_keep_fqdn_hostnames=1

echo "Host: $(hostname)"
echo "mpirun: $(which mpirun)"
echo "blastFoam: $(which blastFoam)"

mpirun -np $SLURM_NTASKS blastFoam -parallel > output.txt 2>&1