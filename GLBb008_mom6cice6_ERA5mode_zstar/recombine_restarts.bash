#!/bin/bash -l
#
#SBATCH --mail-user=Raphael.Dussin@noaa.gov
#SBATCH --mail-type=END,FAIL
# -- Request that this job run on orion
#SBATCH --partition=orion
#
#SBATCH --ntasks=1
#
# -- Specify a maximum wallclock of 8 hours
#SBATCH --time=8:00:00
#
# -- Specify under which account a job should run
#SBATCH --account=marine-cpu
#
# -- Set the name of the job, or Slurm will default to the name of the script
#SBATCH --job-name=recombine_restart
#
# -- Tell the batch system to set the working directory to the current working directory
#SBATCH --chdir=.

ulimit -s unlimited

# this should run inside restarts_raw

PATH_NCTOOLS=~/tools/FRE-NCtools/bin
PATH_COMBINED_RESTARTS=$(pwd)/RESTART/restarts_by_year

mkdir -p $PATH_COMBINED_RESTARTS

for restart in $( ls RESTART | grep ocean_restarts ) ; do
  ftmp=$( basename RESTART/$restart/*MOM.res.nc.0000 )
  restart_year="${ftmp:0:4}"
  restart_month="${ftmp:4:2}"
  if [ $restart_month == "01" ] ; then
    echo $restart_year $restart_month
    pushd RESTART/$restart
    for file in $( ls ${year}*.nc.0000 ) ; do
      f="${file:0:-5}"
      echo running $PATH_NCTOOLS/mppnccombine $f
      $PATH_NCTOOLS/mppnccombine -n4 $f
    done
    echo building tar file restart_${restart_year}.tar
    tar -cvf restart_${restart_year}.tar *.nc
    echo moving file to $PATH_COMBINED_RESTARTS
    mv restart_${restart_year}.tar $PATH_COMBINED_RESTARTS/.
  popd

  fi
done
