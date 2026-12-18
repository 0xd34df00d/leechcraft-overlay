# Copyright 1999-2020 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit leechcraft

DESCRIPTION="CPU load graph quark"

SLOT="0"
KEYWORDS=""
IUSE="debug"

DEPEND="
	~app-leechcraft/lc-core-${PV}[qwt]
	dev-qt/qtdeclarative:6
"
RDEPEND="${DEPEND}
	virtual/leechcraft-quark-sideprovider
"
