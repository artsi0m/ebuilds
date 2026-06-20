# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit elisp

DESCRIPTION="YAML linter with yamllint"
HOMEPAGE="https://codeberg.org/shaohme/flymake-yamllint"

SRC_URI="https://codeberg.org/shaohme/${PN}/archive/v${PV}.tar.gz"
KEYWORDS="~alpha amd64 arm arm64 ~hppa ~m68k ~mips ppc ppc64 ~s390 ~sparc x86"
S=${WORKDIR}/${PN}
LICENSE="GPL-3+"
SLOT="0"

RDEPEND="dev-util/yamllint
		app-emacs/yaml-mode"

DOCS=( README.md )
SITEFILE="50${PN}-gentoo.el"

src_compile() {
	elisp_src_compile
	elisp-make-autoload-file
	elisp-make-site-file "${SITEFILE}"
}
