#!/bin/bash

time ./generate_EasiestHeart.sh
## it takes a lot of time
time ./generate_VoxelHeart.sh
## this after because it needs gen/VoxelHeart_VoxelHeart1_hull.3mf
time ./generate_heartJewel.sh
