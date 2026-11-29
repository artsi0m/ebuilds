# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

inherit toolchain-funcs

DESCRIPTION="mini agent for polkit authentication"
HOMEPAGE="https://github.com/amr-engineer/mini-polkit"

if [[ ${PV} == *9999* ]]; then
	inherit git-r3
	# EGIT_REPO_URI="https://github.com/amr-engineer/mini-polkit.git"
	EGIT_REPO_URI="https://github.com/artsi0m/mini-polkit.git"
	EGIT_BRANCH="artsi0m-cppflags"
	KEYWORDS="~amd64 ~arm ~arm64 ~riscv ~x86"
else
	SRC_URI="https://github.com/amr-engineer/mini-polkit/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
fi

LICENSE="MIT"
SLOT="0"

DEPEND="
	dev-libs/glib
	sys-auth/polkit
"

RDEPEND="${DEPEND}"

BDEPEND="
	virtual/pkgconfig
"

src_compile() {
	emake CFLAGS="${CFLAGS}"
}
