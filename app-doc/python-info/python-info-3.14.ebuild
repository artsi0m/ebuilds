# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# UNFINISHED
EAPI=8

DECRIPTION="Texinfo documentation for Python {PV}"
HOMEPAGE="https://docs.python.org/3"
SRC_URI="https://docs.python.org/3/archives/python-${PV}-docs-texinfo.tar.bz2"
S="${WORKDIR}/python-${PV}-docs-texinfo"

SLOT="0"
KEYWORDS="~alpha amd64 arm arm64 ~hppa ~m68k ~mips ppc ppc64 ~s390 ~sparc x86"
IUSE="html plaintext"

RDEPEND="sys-apps/texinfo"

BDEPEND="${RDEPEND}"

src_compile() {
	emake info $(usev html 'html') $(usev plaintext 'plaintext')
}

src_install() {
	if use html ; then
		DOCS+= (python.html)
	fi

	if use plaintext ; then
		DOCS+= (python.txt)
	fi

	# TODO also install pdf, html and txt files
	emake infodir="${ED}/usr/share/info" install-info

}
