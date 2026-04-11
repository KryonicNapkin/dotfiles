#!/bin/bash

# Debugging
# set -xe

# Imports
. ~/.local/share/univ/vars

# Variables

# Start of Code
ls $shared/applications | cut -f1 -d"." | $dmdpy "Run: "

# End of Code
