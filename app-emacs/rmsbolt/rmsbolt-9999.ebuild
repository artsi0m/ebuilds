# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit elisp git-r3

DESCRIPTION="A supercharged implementation of the godbolt compiler-explorer for Emacs"
HOMEPAGE="https://gitlab.com/jgkamat/rmsbolt"
EGIT_REPO_URI="https://gitlab.com/jgkamat/rmsbolt.git"
EGIT_BRANCH="master"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~alpha ~amd64 ~arm ~arm64 ~hppa ~m68k ~mips ~ppc ~ppc64 ~s390 ~sparc ~x86"

RDEPEND="sys-devel/binutils"
