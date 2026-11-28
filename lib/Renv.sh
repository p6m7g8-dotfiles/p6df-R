# shellcheck shell=bash
######################################################################
#<
#
# Function: p6df::modules::R::Renv::latest::installed()
#
#>
######################################################################
p6df::modules::R::Renv::latest::installed() {

  Renv versions --bare | p6_filter_row_select "^[0-9]" | sort -V | p6_filter_row_last "1"
}

######################################################################
#<
#
# Function: p6df::modules::R::Renv::latest()
#
#>
######################################################################
p6df::modules::R::Renv::latest() {

  Renv install -l | p6_filter_row_select "[0-9]" | p6_filter_row_last "1" | p6_filter_strip_spaces
}
