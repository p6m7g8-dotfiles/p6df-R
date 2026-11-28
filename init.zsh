# shellcheck shell=bash
######################################################################
#<
#
# Function: p6df::modules::R::deps()
#
#>
######################################################################
p6df::modules::R::deps() {
  ModuleDeps=(
    p6m7g8-dotfiles/p6df-python
  )
}

######################################################################
#<
#
# Function: p6df::modules::R::external::brews()
#
#>
######################################################################
p6df::modules::R::external::brews() {

  p6df::core::homebrew::cli::brew::install r

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::R::langs()
#
#>
######################################################################
p6df::modules::R::langs() {

  # XXX: install packages - languageserver, linter, httpgd

  # cli tools
  uv tool install radian

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::R::vscodes()
#
#>
######################################################################
p6df::modules::R::vscodes() {

  p6df::modules::vscode::extension::install REditorSupport.r
  p6df::modules::vscode::extension::install RDebugger.r-debugger

  p6_return_void
}

######################################################################
#<
#
# Function: str str = p6df::modules::R::prompt::lang()
#
#  Returns:
#	str - str
#
#>
#/ Synopsis
#/  $XDG_CONFIG_HOME/radian/profile or $HOME/.config/radian/profile (Unix)
######################################################################
p6df::modules::R::prompt::lang() {

  local str
  str=$(p6df::core::lang::prompt::lang \
    "R" \
    "" \
    "R --version | p6_filter_row_select ' version ' | p6_filter_column_pluck 3")

  p6_return_str "$str"
}

