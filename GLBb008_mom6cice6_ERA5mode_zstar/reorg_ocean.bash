#!/bin/bash

njobs=$(tail -1 jobscompleted)
njobs=24
echo cleaning up all $njobs

cd $(pwd)/history

mkdir -p ocean_daily
mkdir -p ocean_daily_snap
mkdir -p ocean_month
mkdir -p ocean_scalar_month
mkdir -p grid

cp ocean.1/ocean_static.nc grid/.

for job in $( seq 1 $njobs ) ; do
  mv ocean.${job}/ocean_daily_snap_*.nc ./ocean_daily_snap/.
  mv ocean.${job}/ocean_daily_*.nc ./ocean_daily/.
  mv ocean.${job}/ocean_month_*.nc ./ocean_month/.
  mv ocean.${job}/ocean_scalar_month_*.nc ./ocean_scalar_month/.
done
