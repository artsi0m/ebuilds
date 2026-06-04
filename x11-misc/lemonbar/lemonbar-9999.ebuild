# Copyright 2021-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3

DESCRIPTION="A featherweight, lemon-scented, bar based on xcb, xft fork"
HOMEPAGE="https://gitlab.com/protesilaos/lemonbar-xft"
EGIT_REPO_URI="https://gitlab.com/protesilaos/lemonbar-xft.git"
EGIT_BRANCH="xft-port"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="doc"

DEPEND="x11-libs/libxcb
		x11-libs/libXft"
RDEPEND="${DEPEND}"
BDEPEND="doc? ( dev-lang/perl )
		 x11-libs/libXft"

src_compile() {
	emake all $(usev doc)
}

src_install() {
	dobin "${PN}"

	use doc && doman "${PN}.1"
}
