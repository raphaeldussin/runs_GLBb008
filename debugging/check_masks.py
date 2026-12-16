import xarray as xr
import numpy as np

matt = xr.open_dataset("/work/noaa/marine/rdussin/datasets/ICs/seaice_SIS2_Matt_Jan2020_restart/ice_model_fast.res.nc")
me = xr.open_dataset("/work/noaa/marine/rdussin/runs_mom6/GLBb008_mom6sis_nomask/20200101.ocean_static.nc")

mask_matt = xr.where(matt["T_skin"] == 0, 0, 1)

assert np.allclose(mask_matt[230:-1,:], me["wet"])
