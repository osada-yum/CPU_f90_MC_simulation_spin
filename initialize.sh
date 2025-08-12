#!/bin/bash

set -e

random_dir=random_number_generator
mkdir -p ${random_dir}
cd ${random_dir}
mkdir -p src

bash ../scripts/download_requirements.sh

bash ../scripts/split_and_modify_boz.sh


cat <<EOF > fpm.toml
name = "random_number_generator"
version = "0.1.0"
license = "?"
[build]
auto-executables = false
auto-tests = true
auto-examples = true
module-naming = false
[install]
library = false
[fortran]
implicit-typing = false
implicit-external = false
source-form = "free"
EOF
