EAPI=8

inherit git-r3

DESCRIPTION="Simple painting program for creating icons, pixel-based artwork, and manipulating digital photos"
HOMEPAGE="https://mtpaint.sourceforge.net/"
EGIT_COMMIT="40bde4557c254188b2924c90f4a35eef784b0a12"
EGIT_REPO_URI="https://github.com/wjaguar/mtPaint"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~alpha ~amd64 ~arm ~ia64 ~ppc ~ppc64 ~sparc ~x86"

IUSE="nls"

DEPEND="
  >media-libs/libpng-1.2.24:0
  media-libs/libjpeg-turbo:0=
  x11-libs/gtk+:3
  nls? ( sys-devel/gettext )
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
  default

  sed -i \
	-e 's|/usr/local|/usr|g' \
	-e 's|CFLAGS =|CFLAGS +=|g' \
	Makefile || die

  #eapply "${FILESDIR}/mtpaint-3.50-fix-objlist.patch"
}

src_configure() {
  # Let the project's own script set up _conf.txt
  ./configure gtk3 || die "configure script failed"
}

src_compile() {
  local gtk3_cflags=$(pkg-config --cflags gtk+-3.0)
  local gtk3_libs=$(pkg-config --libs gtk+-3.0)

  emake -C src clean

  emake -C src \
	CFLAGS="${CFLAGS} ${gtk3_cflags} -DMT_VERSION=\\\"${PV}\\\" -fcommon -DU_FPICK_MTPAINT -DU_CPICK_MTPAINT" \
	LDFLAGS="${LDFLAGS} ${gtk3_libs} -lX11 -lm -lpng -lz" \
	PREFIX=/usr
}

src_install() {
  dobin src/mtpaint
  dodoc README NEWS
  doicon src/pixmaps/icon48.png
  make_desktop_entry mtpaint "mtPaint" /usr/share/icons/hicolor/48x48/apps/mtpaint.png
}
