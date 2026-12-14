TERMUX_PKG_HOMEPAGE=https://v6.yarnpkg.com/lang/en/
TERMUX_PKG_DESCRIPTION="Fast, reliable, and secure dependency management"
TERMUX_PKG_LICENSE="GPL-3.0-only"
TERMUX_PKG_MAINTAINER="@termux"
TERMUX_PKG_VERSION="6.0.0-rc.24"
TERMUX_PKG_SRCURL="https://github.com/yarnpkg/zpm/archive/refs/tags/v${TERMUX_PKG_VERSION}.tar.gz"
TERMUX_PKG_SHA256=9782ca0f6db035006edec054a226c004f97599cbe6780969e7b72999e5134fb8
TERMUX_PKG_DEPENDS="nodejs | nodejs-lts, yarn-v6"
TERMUX_PKG_BUILD_DEPENDS="rust"
TERMUX_PKG_ANTI_DEPENDS="yarn"
TERMUX_PKG_ANTI_BUILD_DEPENDS="nodejs, nodejs-lts"
TERMUX_PKG_BUILD_IN_SRC=true
TERMUX_PKG_AUTO_UPDATE=true

termux_step_pre_configure() {
	termux_setup_rust
	TERMUX_PKG_SRCDIR+="/packages/zpm-switch"
	TERMUX_PKG_BUILDDIR="$TERMUX_PKG_SRCDIR"
}

# Termux will not package yarn-berry
# https://github.com/termux/termux-packages/issues/19407
# https://github.com/yarnpkg/berry/discussions/5629#discussioncomment-6593555
