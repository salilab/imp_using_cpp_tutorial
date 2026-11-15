#!/bin/bash -e

# Set up an environment to run tests under Travis CI or GitHub Actions
# (see .github/workflows/build.yml)

if [ $# -ne 1 ]; then
  echo "Usage: $0 imp_branch"
  exit 1
fi

cur_dir=$(pwd)
imp_branch=$1
temp_dir=$(mktemp -d)

if [ ${imp_branch} = "develop" ]; then
  IMP_CONDA="imp-nightly"
else
  IMP_CONDA="imp"
fi

cd ${temp_dir}

eval "$(conda shell.bash hook)"
conda activate test
conda install --yes -q ${IMP_CONDA} libboost-devel gxx_linux-64 eigen cereal cmake

cd ${cur_dir}

rm -rf ${temp_dir}
