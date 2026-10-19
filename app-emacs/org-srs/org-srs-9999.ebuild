# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

inherit elisp git-r3

DESCRIPTION="A feature-rich and flexible spaced repetition system inside Org-mode"
HOMEPAGE="https://github.com/bohonghuang/org-srs"
EGIT_REPO_URI="https://github.com/bohonghuang/org-srs.git"
EGIT_BRANCH="master"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~alpha ~amd64 ~arm ~arm64 ~hppa ~m68k ~mips ~ppc ~ppc64 ~s390 ~sparc ~x86"

RDEPEND="app-emacs/org-mode
	app-emacs/fsrs"
