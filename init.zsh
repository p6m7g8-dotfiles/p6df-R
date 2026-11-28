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
    viking/Renv
    viking/R-build
  )
}

######################################################################
#<
#
# Function: p6df::modules::R::langmgr::init()
#
#  Environment:	 P6_DFZ_SRC_DIR
#>
######################################################################
p6df::modules::R::langmgr::init() {

  p6df::core::lang::mgr::init "$P6_DFZ_SRC_DIR/viking/Renv" "R"

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::R::home::symlinks()
#
#  Environment:	 P6_DFZ_SRC_DIR
#>
######################################################################
p6df::modules::R::home::symlinks() {

  p6_dir_mk "$P6_DFZ_SRC_DIR/viking/Renv/plugins"
  p6_file_symlink "$P6_DFZ_SRC_DIR/viking/Renv/plugins/R-build" "$P6_DFZ_SRC_DIR/viking/R-build"

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::R::external::brews()
#
#>
######################################################################
p6df::modules::R::external::brews() {

  p6df::core::homebrew::cli::brew::install openblas

  # R build deps
  p6df::core::homebrew::cli::brew::install bzip2
  p6df::core::homebrew::cli::brew::install curl
  p6df::core::homebrew::cli::brew::install gcc
  p6df::core::homebrew::cli::brew::install libdeflate
  p6df::core::homebrew::cli::brew::install pcre2
  p6df::core::homebrew::cli::brew::install readline
  p6df::core::homebrew::cli::brew::install xz
  p6df::core::homebrew::cli::brew::install zlib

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

  # get the shiny one
  local latest=$(p6df::modules::R::Renv::latest)
  # nuke the old one
  local previous=$(p6df::modules::R::Renv::latest::installed)
  if [[ -n "$previous" && "$previous" != "$latest" ]]; then
    Renv uninstall -f "$previous"
  fi
  local configure_opts="\
	--without-x \
	--with-aqua \
	--enable-R-shlib \
	--without-blas \
	--disable-java"
  # R-build does not search the Homebrew prefix for liblzma, bzip2, zlib, pcre2 headers/libs; curl is keg-only
  local curl_prefix="$HOMEBREW_PREFIX/opt/curl"
  PATH="$curl_prefix/bin:$PATH" CPPFLAGS="-I$HOMEBREW_PREFIX/include -I$curl_prefix/include" LDFLAGS="-L$HOMEBREW_PREFIX/lib -L$curl_prefix/lib" CONFIGURE_OPTS="$configure_opts" Renv install "$latest"

  Renv global "$latest"
  Renv rehash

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
    "Renv version-name 2>/dev/null" \
    "R --version | p6_filter_row_select ' version ' | p6_filter_column_pluck 3")

  p6_return_str "$str"
}

######################################################################
#<
#
# Function: words R = p6df::modules::R::prompt::env()
#
#  Returns:
#	words - R
#
#  Environment:	 RENV_ROOT
#>
######################################################################
p6df::modules::R::prompt::env() {

  p6_return_words 'R' '$RENV_ROOT'
}
