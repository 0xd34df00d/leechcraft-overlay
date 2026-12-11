# Copyright 1999-2020 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit leechcraft

DESCRIPTION="Poshuku, the full-featured web browser plugin for LeechCraft"

SLOT="0"
KEYWORDS=""
IUSE="+autosearch debug +cleanweb +fatape +filescheme +fua +keywords +onlinebookmarks
qrd +speeddial +webengine"

DEPEND="~app-leechcraft/lc-core-${PV}
	dev-qt/qtbase:6[network,sql,widgets,xml]
	cleanweb? ( dev-qt/qtbase:6[concurrent] )
	qrd? ( media-gfx/qrencode:= )
	webengine? ( dev-qt/qtwebengine:6[widgets] )
"
RDEPEND="${DEPEND}
	dev-qt/qtbase:6[sqlite]
	virtual/leechcraft-downloader-http
"

src_configure() {
	local mycmakeargs=(
		-DENABLE_POSHUKU_AUTOSEARCH=$(usex autosearch)
		-DENABLE_POSHUKU_CLEANWEB=$(usex cleanweb)
		-DENABLE_POSHUKU_FATAPE=$(usex fatape)
		-DENABLE_POSHUKU_FILESCHEME=$(usex filescheme)
		-DENABLE_POSHUKU_FUA=$(usex fua)
		-DENABLE_POSHUKU_KEYWORDS=$(usex keywords)
		-DENABLE_POSHUKU_ONLINEBOOKMARKS=$(usex onlinebookmarks)
		-DENABLE_POSHUKU_QRD=$(usex qrd)
		-DENABLE_POSHUKU_SPEEDDIAL=$(usex speeddial)
		-DENABLE_POSHUKU_WEBENGINEVIEW=$(usex webengine)
	)

	cmake_src_configure
}
