Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253711;
	b=1m7yVfTv3aWg7I2jITHTTm+0ADLEwP3DYGfEExIzM4YYuTRlF0Lpv++YINFbJJ00d9Xs
	 7D39u5Ee15yRn4EhyMqvs3jz/f5cxHqw2UoWFba+7Bvyoc3bQmr+sgs7olTfETfJWU59b
	 /o34fDXe8R4rnxWR31t3IYVyZJimcJ1QWg2OxdXeTiC+BD9pAmZH1tFe+R9nldxfXDI4K
	 2ypAR+H84Q3BN6o0ml0qXXOf9ibY1oY/GrO6IQhvUcYeupvRKXgr9k4H8YTOSilYj02q9
	 R4XIE700JT/Os0E6oyaepTaZY4qh2Tz4ghc1xQJgaFKWaMd8nhstDKWU0m1BefoMaow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253711;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=o/22QxTsTiZns7CzdC/DTP0EyUESnl9xaIlFZfaikpU=;
	b=oppLefUJxV8SPW4nl484I6IEFY93WXXi8iifql69ExRZYacpurJYn3f+K6C2hcgDQyY/
	 0YRrQHgnlgx+toJzgcsancrxajujL+Em2G0TB4sFYIQySI4DQoTZ7m7wxaBRMrqlx9wyn
	 NoUHYLJghv/q6HeF8wG9626EGlxyC+DF33pocsV7pxj+1Pt1WcjykNWCdVq/HhcX1oYTA
	 QGjnMGZuRe3nc/lkbYT9VDDVqqzwwzcS6VB7TFmtsVRKm0qM8yo2N75z8GFgstZjJYcnh
	 Hu1s7pc0BWb+BiY6EDNeca5pROGgv0qbx8iFAH3waKL2xysN4xHMy8aQsEirDjqIilg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="iyQkZ/rX";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD3A606A32C
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 13:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD3A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iyQkZ/rX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253710; x=1828789710;
  h=date:from:to:cc:subject:message-id;
  bh=o/22QxTsTiZns7CzdC/DTP0EyUESnl9xaIlFZfaikpU=;
  b=iyQkZ/rXvN/n5nxg5Oa/ohnU69bYgJ8oS3WKMUHvtpsncFUsoQfbcefj
   s0T6tzgja3jzjy4hXs4ko/YrxpB7lZ+bYLyMO22LSu6yqvAcflHNaWQiC
   XV8MnDprWMLvzv0ivme7Qwcb+kFerd7unC5oCL8K2CSlJv3g6poNdetkd
   hXUHiqIqKzp0ghMUDzBTMUoadMUFPBVBLeh8EeY1pfqwWX4eTyGs1LA8v
   P2kDPyiih6o4OAOC0i+Ve1fWTDREg1F+vIfGOKHulqGt9QChdrTX3idyX
   x0o8MmS+lEqTnhuMruPwlkPuWWRV6gJO0mc6TI+EJpE45piAWxMTbHk5Z
   w==;
X-CSE-ConnectionGUID: j7H9cvKSQMa17eS1Ejk1Xw==
X-CSE-MsgGUID: v39A20jAR4e6nDnB5UqxUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6254473"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6254473"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:08:28 -0800
X-CSE-ConnectionGUID: A7y6UVBRTw2MuxpWv/pBfQ==
X-CSE-MsgGUID: gkSim7+sSHK/Yuv21AD7Qw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16422050"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 05:08:26 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd5mx-00000000GnH-3J2O;
	Mon, 14 Dec 2026 13:08:23 +0000
Date: Mon, 14 Dec 2026 21:07:49 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:for-linus] BUILD SUCCESS
 8d10f234c04e86a30d75ce3d965a6c339cb88dd4
Message-ID: <20261214210749.gFIcHvfV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git for-linus
branch HEAD: 8d10f234c04e86a30d75ce3d965a6c339cb88dd4  Input: xpad - add 8BitDo Ultimate 3-mode PID 201b

elapsed time: 1695m

configs tested: 662
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     alldefconfig    gcc-16.2.0
alpha                        defconfig    gcc-16.2.0
alpha         randconfig-2000-20261213    gcc-13.5.0
alpha         randconfig-2000-20261213    gcc-15.3.0
alpha         randconfig-2001-20261213    gcc-15.3.0
alpha         randconfig-2200-20261213    gcc-15.3.0 smatch
alpha         randconfig-2200-20261214    gcc-12.5.0 smatch
alpha        randconfig-r2100-20261213    gcc-14.4.0 cocci
alpha        randconfig-r2103-20261213    gcc-8.5.0  cocci
alpha        randconfig-r2109-20261213    gcc-8.5.0  cocci
alpha        randconfig-r2301-20261213    gcc-9.5.0  sparse
alpha        randconfig-r2305-20261213    gcc-16.2.0 sparse
alpha        randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha        randconfig-r2308-20261213    gcc-8.5.0  sparse
alpha        randconfig-r2308-20261214    gcc-16.2.0 sparse
alpha        randconfig-r2310-20261213    gcc-9.5.0  sparse
alpha        randconfig-r2311-20261214    gcc-16.2.0 sparse
arc                          defconfig    gcc-16.2.0
arc           randconfig-2000-20261213    gcc-11.5.0
arc           randconfig-2000-20261213    gcc-8.5.0
arc           randconfig-2000-20261214    gcc-8.5.0
arc           randconfig-2001-20261213    gcc-11.5.0
arc           randconfig-2001-20261213    gcc-15.3.0
arc           randconfig-2001-20261214    gcc-8.5.0
arc           randconfig-2002-20261213    gcc-11.5.0
arc           randconfig-2002-20261213    gcc-13.5.0
arc           randconfig-2002-20261214    gcc-8.5.0
arc           randconfig-2003-20261213    gcc-11.5.0
arc           randconfig-2003-20261213    gcc-8.5.0
arc           randconfig-2003-20261214    gcc-8.5.0
arc           randconfig-2004-20261213    gcc-11.5.0
arc           randconfig-2004-20261213    gcc-13.5.0
arc           randconfig-2004-20261214    gcc-8.5.0
arc           randconfig-2005-20261213    gcc-11.5.0
arc           randconfig-2005-20261214    gcc-8.5.0
arc           randconfig-2006-20261213    clang-24
arc           randconfig-2006-20261213    gcc-9.5.0
arc           randconfig-2006-20261214    gcc-8.5.0
arc           randconfig-2007-20261213    clang-24
arc           randconfig-2007-20261213    gcc-15.3.0
arc           randconfig-2007-20261214    gcc-8.5.0
arc           randconfig-2200-20261213    gcc-15.3.0 smatch
arc           randconfig-2200-20261214    gcc-16.2.0 smatch
arc          randconfig-r2100-20261213    gcc-14.4.0 cocci
arc          randconfig-r2102-20261213    gcc-14.4.0 cocci
arc          randconfig-r2104-20261213    gcc-14.4.0 cocci
arc          randconfig-r2104-20261214    gcc-9.5.0  cocci
arc          randconfig-r2105-20261213    gcc-14.4.0 cocci
arc          randconfig-r2304-20261213    gcc-16.2.0 sparse
arc          randconfig-r2308-20261213    gcc-9.5.0  sparse
arc             vdk_hs38_smp_defconfig    gcc-16.2.0
arm                          defconfig    gcc-16.2.0
arm                imx_v6_v7_defconfig    gcc-16.2.0
arm                  lpc18xx_defconfig    gcc-16.2.0
arm                 multi_v5_defconfig    gcc-16.2.0
arm                 multi_v7_defconfig    gcc-16.2.0
arm                  mv78xx0_defconfig    gcc-16.2.0
arm                   pxa910_defconfig    gcc-16.2.0
arm           randconfig-2000-20261213    gcc-12.5.0
arm           randconfig-2000-20261213    gcc-15.3.0
arm           randconfig-2001-20261213    clang-24
arm           randconfig-2001-20261213    gcc-12.5.0
arm           randconfig-2002-20261213    gcc-11.5.0
arm           randconfig-2002-20261213    gcc-12.5.0
arm           randconfig-2003-20261213    clang-24
arm           randconfig-2003-20261214    gcc-8.5.0
arm           randconfig-2004-20261213    clang-24
arm           randconfig-2004-20261214    gcc-8.5.0
arm           randconfig-2005-20261213    clang-24
arm           randconfig-2005-20261213    gcc-10.5.0
arm           randconfig-2005-20261214    gcc-8.5.0
arm           randconfig-2006-20261213    clang-24
arm           randconfig-2006-20261214    gcc-8.5.0
arm           randconfig-2200-20261213    gcc-13.5.0 smatch
arm          randconfig-r2106-20261214    gcc-9.5.0  cocci
arm          randconfig-r2107-20261213    gcc-11.5.0 cocci
arm          randconfig-r2309-20261213    gcc-12     sparse
arm          randconfig-r2310-20261213    gcc-13.5.0 sparse
arm          randconfig-r2311-20261213    gcc-13.5.0 sparse
arm                  socfpga_defconfig    gcc-16.2.0
arm64                        defconfig    gcc-16.2.0
arm64         randconfig-2000-20261213    clang-17
arm64         randconfig-2000-20261213    gcc-12.5.0
arm64         randconfig-2001-20261213    gcc-12.5.0
arm64         randconfig-2002-20261213    clang-24
arm64         randconfig-2002-20261213    gcc-12.5.0
arm64         randconfig-2003-20261213    clang-24
arm64         randconfig-2003-20261213    gcc-11.5.0
arm64         randconfig-2003-20261214    gcc-16.2.0
arm64         randconfig-2004-20261213    clang-24
arm64         randconfig-2004-20261213    gcc-11.5.0
arm64         randconfig-2004-20261214    gcc-16.2.0
arm64         randconfig-2005-20261213    gcc-11.5.0
arm64         randconfig-2005-20261213    gcc-12.5.0
arm64         randconfig-2005-20261214    gcc-16.2.0
arm64         randconfig-2006-20261213    gcc-11.5.0
arm64         randconfig-2006-20261213    gcc-14.4.0
arm64         randconfig-2006-20261214    gcc-16.2.0
arm64         randconfig-2200-20261213    gcc-16.2.0 smatch
arm64        randconfig-r2106-20261213    clang-17   cocci
arm64        randconfig-r2107-20261213    clang-24   cocci
arm64        randconfig-r2108-20261213    gcc-8.5.0  cocci
arm64        randconfig-r2108-20261214    gcc-9.5.0  cocci
arm64        randconfig-r2111-20261213    gcc-8.5.0  cocci
arm64        randconfig-r2311-20261213    gcc-8.5.0  sparse
csky                         defconfig    gcc-16.2.0
csky          randconfig-2000-20261213    gcc-13.5.0
csky          randconfig-2000-20261214    gcc-14.4.0
csky          randconfig-2001-20261213    gcc-11.5.0
csky          randconfig-2001-20261213    gcc-13.5.0
csky          randconfig-2001-20261214    gcc-14.4.0
csky          randconfig-2002-20261213    gcc-11.5.0
csky          randconfig-2002-20261213    gcc-16.2.0
csky          randconfig-2002-20261214    gcc-16.2.0
csky          randconfig-2003-20261213    gcc-11.5.0
csky          randconfig-2003-20261214    gcc-16.2.0
csky          randconfig-2200-20261213    gcc-16.2.0 smatch
csky         randconfig-r2101-20261213    clang-21   cocci
csky         randconfig-r2102-20261213    gcc-16.2.0 cocci
csky         randconfig-r2105-20261213    clang-17   cocci
csky         randconfig-r2107-20261213    gcc-14     cocci
csky         randconfig-r2109-20261213    gcc-11.5.0 cocci
csky         randconfig-r2110-20261213    clang-19   cocci
csky         randconfig-r2110-20261213    gcc-10.5.0 cocci
csky         randconfig-r2111-20261213    gcc-10.5.0 cocci
csky         randconfig-r2111-20261214    gcc-9.5.0  cocci
csky         randconfig-r2302-20261213    gcc-14.4.0 sparse
csky         randconfig-r2303-20261213    clang-24   sparse
csky         randconfig-r2303-20261213    gcc-16.2.0 sparse
csky         randconfig-r2306-20261214    gcc-16.2.0 sparse
csky         randconfig-r2309-20261213    gcc-8.5.0  sparse
csky         randconfig-r2311-20261213    gcc-12     sparse
hexagon                      defconfig    gcc-16.2.0
hexagon       randconfig-2000-20261213    clang-24
hexagon       randconfig-2000-20261213    gcc-13.5.0
hexagon       randconfig-2000-20261214    gcc-14.4.0
hexagon       randconfig-2001-20261213    clang-24
hexagon       randconfig-2001-20261213    gcc-13.5.0
hexagon       randconfig-2001-20261214    gcc-14.4.0
hexagon       randconfig-2002-20261213    clang-17
hexagon       randconfig-2002-20261214    clang-18
hexagon       randconfig-2003-20261213    clang-17
hexagon       randconfig-2003-20261213    clang-24
hexagon       randconfig-2003-20261214    clang-18
hexagon       randconfig-2200-20261213    clang-24   smatch
hexagon       randconfig-2200-20261214    clang-24   smatch
hexagon      randconfig-r2101-20261213    clang-17   cocci
hexagon      randconfig-r2106-20261213    clang-24   cocci
hexagon      randconfig-r2106-20261213    gcc-11.5.0 cocci
hexagon      randconfig-r2108-20261213    gcc-14     cocci
hexagon      randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon      randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon      randconfig-r2110-20261214    gcc-9.5.0  cocci
hexagon      randconfig-r2306-20261213    gcc-9.5.0  sparse
hexagon      randconfig-r2311-20261213    clang-18   sparse
i386                         defconfig    gcc-16.2.0
i386          randconfig-2000-20261213    clang-23
i386          randconfig-2000-20261213    gcc-14
i386          randconfig-2001-20261213    clang-23
i386          randconfig-2001-20261213    gcc-14
i386          randconfig-2002-20261213    gcc-14
i386          randconfig-2003-20261213    clang-23
i386          randconfig-2003-20261213    gcc-14
i386          randconfig-2004-20261213    clang-23
i386          randconfig-2004-20261213    gcc-14
i386          randconfig-2005-20261213    gcc-14
i386          randconfig-2006-20261213    clang-23
i386          randconfig-2007-20261213    clang-23
i386          randconfig-2008-20261213    clang-23
i386          randconfig-2009-20261213    clang-23
i386          randconfig-2010-20261213    clang-23
i386          randconfig-2011-20261213    clang-23
i386          randconfig-2012-20261213    clang-23
i386          randconfig-2100-20261213    clang-23   cocci
i386          randconfig-2100-20261214    clang-23   cocci
i386          randconfig-2101-20261213    clang-23   cocci
i386          randconfig-2101-20261214    clang-23   cocci
i386          randconfig-2102-20261213    clang-23   cocci
i386          randconfig-2102-20261214    clang-23   cocci
i386          randconfig-2103-20261213    clang-23   cocci
i386          randconfig-2103-20261214    clang-23   cocci
i386          randconfig-2104-20261213    clang-23   cocci
i386          randconfig-2104-20261214    clang-23   cocci
i386          randconfig-2105-20261213    clang-23   cocci
i386          randconfig-2105-20261214    clang-23   cocci
i386          randconfig-2200-20261213    gcc-13     smatch
i386          randconfig-2300-20261213    clang-23   sparse
i386          randconfig-2300-20261214    clang-23   sparse
i386          randconfig-2301-20261213    clang-23   sparse
i386          randconfig-2301-20261214    clang-23   sparse
i386          randconfig-2302-20261213    clang-23   sparse
i386          randconfig-2302-20261214    clang-23   sparse
i386         randconfig-r2101-20261213    clang-24   cocci
i386         randconfig-r2102-20261213    clang-17   cocci
i386         randconfig-r2103-20261213    clang-21   cocci
i386         randconfig-r2107-20261213    clang-17   cocci
i386         randconfig-r2108-20261213    gcc-11.5.0 cocci
i386         randconfig-r2303-20261213    gcc-8.5.0  sparse
i386         randconfig-r2307-20261213    gcc-8.5.0  sparse
i386         randconfig-r2309-20261213    clang-22   sparse
i386         randconfig-r2310-20261214    gcc-16.2.0 sparse
i386         randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                    defconfig    clang-22
loongarch     randconfig-2000-20261213    gcc-11.5.0
loongarch     randconfig-2000-20261213    gcc-16.2.0
loongarch     randconfig-2000-20261214    gcc-8.5.0
loongarch     randconfig-2001-20261213    clang-24
loongarch     randconfig-2001-20261213    gcc-11.5.0
loongarch     randconfig-2001-20261214    gcc-8.5.0
loongarch     randconfig-2002-20261213    clang-17
loongarch     randconfig-2002-20261213    gcc-16.2.0
loongarch     randconfig-2002-20261214    clang-18
loongarch     randconfig-2003-20261213    clang-17
loongarch     randconfig-2003-20261213    clang-19
loongarch     randconfig-2003-20261214    clang-18
loongarch     randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch     randconfig-2200-20261214    clang-18   smatch
loongarch    randconfig-r2101-20261213    gcc-8.5.0  cocci
loongarch    randconfig-r2101-20261214    gcc-9.5.0  cocci
loongarch    randconfig-r2107-20261213    gcc-11.5.0 cocci
loongarch    randconfig-r2109-20261214    gcc-9.5.0  cocci
loongarch    randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch    randconfig-r2305-20261213    clang-24   sparse
loongarch    randconfig-r2306-20261213    clang-18   sparse
loongarch    randconfig-r2306-20261214    gcc-16.2.0 sparse
loongarch    randconfig-r2309-20261214    gcc-16.2.0 sparse
m68k                         defconfig    gcc-16.2.0
m68k                m5235evb_defconfig    gcc-16.2.0
m68k                m5249evb_defconfig    gcc-16.2.0
m68k                m5329evb_defconfig    gcc-16.2.0
m68k                m5475evb_defconfig    gcc-16.2.0
m68k                 mvme16x_defconfig    gcc-16.2.0
m68k          randconfig-2000-20261213    gcc-15.3.0
m68k          randconfig-2000-20261213    gcc-8.5.0
m68k          randconfig-2001-20261213    gcc-14.4.0
m68k          randconfig-2001-20261213    gcc-15.3.0
m68k          randconfig-2200-20261213    gcc-8.5.0  smatch
m68k         randconfig-r2105-20261213    gcc-8.5.0  cocci
m68k         randconfig-r2109-20261213    gcc-10.5.0 cocci
m68k         randconfig-r2302-20261213    gcc-14.4.0 sparse
m68k         randconfig-r2303-20261213    gcc-15.3.0 sparse
m68k         randconfig-r2304-20261213    gcc-11.5.0 sparse
m68k         randconfig-r2310-20261213    gcc-14     sparse
m68k                    sun3_defconfig    gcc-16.2.0
m68k                   sun3x_defconfig    gcc-16.2.0
microblaze                   defconfig    gcc-16.2.0
microblaze    randconfig-2000-20261213    gcc-15.3.0
microblaze    randconfig-2000-20261213    gcc-8.5.0
microblaze    randconfig-2001-20261213    gcc-15.3.0
microblaze    randconfig-2200-20261213    gcc-11.5.0 smatch
microblaze    randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze   randconfig-r2100-20261213    gcc-8.5.0  cocci
microblaze   randconfig-r2102-20261213    gcc-8.5.0  cocci
microblaze   randconfig-r2107-20261213    gcc-10.5.0 cocci
microblaze   randconfig-r2108-20261213    clang-17   cocci
microblaze   randconfig-r2108-20261213    gcc-11.5.0 cocci
microblaze   randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze   randconfig-r2300-20261213    gcc-16.2.0 sparse
microblaze   randconfig-r2302-20261213    gcc-8.5.0  sparse
microblaze   randconfig-r2307-20261213    clang-18   sparse
microblaze   randconfig-r2307-20261213    gcc-12     sparse
microblaze   randconfig-r2307-20261213    gcc-13.5.0 sparse
microblaze   randconfig-r2309-20261213    gcc-13.5.0 sparse
microblaze   randconfig-r2310-20261214    gcc-16.2.0 sparse
mips                    ci20_defconfig    gcc-16.2.0
mips                    ip28_defconfig    gcc-16.2.0
mips                    jazz_defconfig    gcc-16.2.0
mips                   malta_defconfig    gcc-16.2.0
mips         malta_qemu_32r6_defconfig    gcc-16.2.0
mips          randconfig-2000-20261213    clang-24
mips          randconfig-2000-20261213    gcc-8.5.0
mips          randconfig-2000-20261214    clang-17
mips          randconfig-2001-20261213    clang-24
mips          randconfig-2001-20261214    clang-17
mips          randconfig-2002-20261213    clang-24
mips          randconfig-2002-20261214    clang-17
mips          randconfig-2200-20261213    gcc-9.5.0  smatch
mips          randconfig-2200-20261214    clang-24   smatch
mips         randconfig-r2103-20261213    clang-17   cocci
mips         randconfig-r2105-20261213    clang-24   cocci
mips         randconfig-r2109-20261213    clang-17   cocci
mips         randconfig-r2110-20261213    gcc-14     cocci
mips         randconfig-r2111-20261213    gcc-11.5.0 cocci
mips         randconfig-r2302-20261213    clang-23   sparse
mips         randconfig-r2308-20261213    gcc-12     sparse
mips         randconfig-r2311-20261213    gcc-9.5.0  sparse
mips            sb1250_swarm_defconfig    gcc-16.2.0
nios2                        defconfig    gcc-11.5.0
nios2         randconfig-2000-20261213    gcc-11.5.0
nios2         randconfig-2000-20261214    gcc-8.5.0
nios2         randconfig-2001-20261213    gcc-11.5.0
nios2         randconfig-2001-20261214    gcc-8.5.0
nios2         randconfig-2002-20261213    clang-17
nios2         randconfig-2002-20261213    gcc-11.5.0
nios2         randconfig-2002-20261214    clang-18
nios2         randconfig-2003-20261213    clang-17
nios2         randconfig-2003-20261213    gcc-8.5.0
nios2         randconfig-2003-20261214    clang-18
nios2         randconfig-2200-20261213    gcc-11.5.0 smatch
nios2         randconfig-2200-20261214    gcc-8.5.0  smatch
nios2        randconfig-r2104-20261213    gcc-14.4.0 cocci
nios2        randconfig-r2106-20261213    gcc-14     cocci
nios2        randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2        randconfig-r2301-20261213    gcc-15.3.0 sparse
nios2        randconfig-r2304-20261213    gcc-8.5.0  sparse
nios2        randconfig-r2305-20261213    gcc-8.5.0  sparse
openrisc                     defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261213    clang-24
openrisc      randconfig-2000-20261213    gcc-16.2.0
openrisc      randconfig-2000-20261214    clang-17
openrisc      randconfig-2001-20261213    clang-24
openrisc      randconfig-2001-20261213    gcc-16.2.0
openrisc      randconfig-2001-20261214    clang-17
openrisc      randconfig-2002-20261213    clang-24
openrisc      randconfig-2002-20261213    gcc-13.5.0
openrisc      randconfig-2002-20261214    clang-17
openrisc      randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc      randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc     randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc     randconfig-r2108-20261213    clang-19   cocci
openrisc     randconfig-r2110-20261213    gcc-8.5.0  cocci
openrisc     randconfig-r2303-20261213    clang-23   sparse
openrisc     randconfig-r2305-20261213    clang-23   sparse
openrisc     randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc     randconfig-r2305-20261213    gcc-8.5.0  sparse
openrisc     randconfig-r2306-20261213    clang-22   sparse
openrisc     randconfig-r2306-20261213    gcc-12     sparse
openrisc     randconfig-r2306-20261213    gcc-8.5.0  sparse
openrisc     randconfig-r2307-20261214    gcc-16.2.0 sparse
parisc                       defconfig    gcc-16.2.0
parisc         generic-32bit_defconfig    gcc-16.2.0
parisc        randconfig-2000-20261213    gcc-11.5.0
parisc        randconfig-2000-20261214    gcc-8.5.0
parisc        randconfig-2001-20261213    gcc-11.5.0
parisc        randconfig-2001-20261213    gcc-8.5.0
parisc        randconfig-2001-20261214    gcc-8.5.0
parisc        randconfig-2002-20261213    gcc-16.2.0
parisc        randconfig-2002-20261213    gcc-8.5.0
parisc        randconfig-2002-20261214    gcc-8.5.0
parisc        randconfig-2003-20261213    gcc-16.2.0
parisc        randconfig-2003-20261213    gcc-9.5.0
parisc        randconfig-2003-20261214    gcc-8.5.0
parisc        randconfig-2200-20261213    gcc-13.5.0 smatch
parisc       randconfig-r2103-20261213    gcc-14.4.0 cocci
parisc       randconfig-r2104-20261213    clang-24   cocci
parisc       randconfig-r2106-20261213    clang-19   cocci
parisc       randconfig-r2107-20261214    gcc-9.5.0  cocci
parisc       randconfig-r2109-20261213    gcc-8.5.0  cocci
parisc       randconfig-r2110-20261213    gcc-11.5.0 cocci
parisc       randconfig-r2300-20261213    gcc-8.5.0  sparse
parisc       randconfig-r2301-20261213    gcc-8.5.0  sparse
parisc       randconfig-r2310-20261213    gcc-8.5.0  sparse
parisc64                     defconfig    gcc-16.2.0
powerpc              akebono_defconfig    gcc-16.2.0
powerpc              ep8248e_defconfig    gcc-16.2.0
powerpc                holly_defconfig    clang-24
powerpc            lite5200b_defconfig    clang-17
powerpc            motionpro_defconfig    gcc-16.2.0
powerpc                ppc64_defconfig    gcc-16.2.0
powerpc       randconfig-2000-20261213    clang-21
powerpc       randconfig-2000-20261214    gcc-8.5.0
powerpc       randconfig-2001-20261213    clang-21
powerpc       randconfig-2001-20261214    gcc-8.5.0
powerpc       randconfig-2002-20261213    clang-21
powerpc       randconfig-2002-20261214    gcc-8.5.0
powerpc       randconfig-2003-20261213    clang-24
powerpc       randconfig-2003-20261213    gcc-16.2.0
powerpc       randconfig-2003-20261214    gcc-8.5.0
powerpc       randconfig-2004-20261213    clang-24
powerpc       randconfig-2004-20261213    gcc-16.2.0
powerpc       randconfig-2004-20261214    gcc-8.5.0
powerpc       randconfig-2200-20261213    clang-24   smatch
powerpc      randconfig-r2100-20261213    clang-21   cocci
powerpc      randconfig-r2110-20261213    gcc-11.5.0 cocci
powerpc      randconfig-r2304-20261213    gcc-15.3.0 sparse
powerpc      randconfig-r2309-20261213    gcc-9.5.0  sparse
powerpc              redwood_defconfig    gcc-16.2.0
powerpc              taishan_defconfig    gcc-16.2.0
powerpc              tqm8541_defconfig    gcc-16.2.0
powerpc64                 alldefconfig    gcc-16.2.0
powerpc64     randconfig-2000-20261213    clang-21
powerpc64     randconfig-2000-20261214    gcc-8.5.0
powerpc64     randconfig-2001-20261213    clang-21
powerpc64     randconfig-2001-20261214    gcc-8.5.0
powerpc64     randconfig-2002-20261213    clang-21
powerpc64     randconfig-2002-20261214    gcc-8.5.0
powerpc64     randconfig-2003-20261213    gcc-16.2.0
powerpc64     randconfig-2003-20261214    gcc-8.5.0
powerpc64     randconfig-2004-20261213    clang-17
powerpc64     randconfig-2004-20261213    gcc-16.2.0
powerpc64     randconfig-2004-20261214    gcc-8.5.0
powerpc64     randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64    randconfig-r2100-20261213    clang-17   cocci
powerpc64    randconfig-r2100-20261214    gcc-9.5.0  cocci
powerpc64    randconfig-r2103-20261213    gcc-14.4.0 cocci
powerpc64    randconfig-r2104-20261213    gcc-16.2.0 cocci
powerpc64    randconfig-r2301-20261213    gcc-14.4.0 sparse
powerpc64    randconfig-r2301-20261213    gcc-16.2.0 sparse
powerpc64    randconfig-r2302-20261213    gcc-16.2.0 sparse
powerpc64    randconfig-r2304-20261213    clang-24   sparse
powerpc64    randconfig-r2308-20261213    clang-18   sparse
riscv                        defconfig    gcc-16.2.0
riscv         randconfig-2000-20261213    gcc-8.5.0
riscv         randconfig-2000-20261214    clang-20
riscv         randconfig-2001-20261213    gcc-8.5.0
riscv         randconfig-2001-20261214    clang-20
riscv         randconfig-2002-20261213    gcc-8.5.0
riscv         randconfig-2002-20261214    clang-20
riscv         randconfig-2003-20261213    gcc-8.5.0
riscv         randconfig-2003-20261214    clang-20
riscv         randconfig-2004-20261213    gcc-8.5.0
riscv         randconfig-2004-20261214    clang-20
riscv         randconfig-2005-20261213    gcc-8.5.0
riscv         randconfig-2005-20261214    clang-20
riscv         randconfig-2006-20261213    clang-23
riscv         randconfig-2006-20261213    clang-24
riscv         randconfig-2006-20261214    gcc-13.5.0
riscv         randconfig-2007-20261213    clang-24
riscv         randconfig-2007-20261214    gcc-13.5.0
riscv         randconfig-2200-20261213    clang-24   smatch
riscv         randconfig-2200-20261214    gcc-8.5.0  smatch
riscv        randconfig-r2104-20261213    clang-17   cocci
riscv        randconfig-r2107-20261213    clang-19   cocci
riscv        randconfig-r2111-20261213    clang-17   cocci
riscv        randconfig-r2303-20261213    clang-24   sparse
riscv        randconfig-r2306-20261213    gcc-13.5.0 sparse
riscv        randconfig-r2307-20261213    clang-22   sparse
riscv        randconfig-r2309-20261214    gcc-16.2.0 sparse
riscv        randconfig-r2311-20261213    gcc-14     sparse
s390                         defconfig    gcc-16.2.0
s390          randconfig-2000-20261213    clang-17
s390          randconfig-2000-20261213    gcc-8.5.0
s390          randconfig-2000-20261214    clang-24
s390          randconfig-2001-20261213    clang-17
s390          randconfig-2001-20261213    clang-24
s390          randconfig-2001-20261214    clang-24
s390          randconfig-2002-20261213    clang-17
s390          randconfig-2002-20261214    clang-24
s390          randconfig-2003-20261213    clang-17
s390          randconfig-2003-20261213    gcc-8.5.0
s390          randconfig-2003-20261214    clang-24
s390          randconfig-2004-20261213    clang-17
s390          randconfig-2004-20261213    gcc-16.2.0
s390          randconfig-2004-20261214    clang-24
s390          randconfig-2005-20261213    clang-17
s390          randconfig-2005-20261213    clang-21
s390          randconfig-2005-20261214    clang-24
s390          randconfig-2006-20261213    clang-24
s390          randconfig-2006-20261213    gcc-16.2.0
s390          randconfig-2006-20261214    gcc-13.5.0
s390          randconfig-2007-20261213    clang-24
s390          randconfig-2007-20261214    gcc-13.5.0
s390          randconfig-2200-20261213    clang-24   smatch
s390          randconfig-2200-20261214    gcc-13.5.0 smatch
s390         randconfig-r2102-20261213    clang-24   cocci
s390         randconfig-r2103-20261213    gcc-16.2.0 cocci
s390         randconfig-r2104-20261213    clang-17   cocci
s390         randconfig-r2106-20261213    gcc-8.5.0  cocci
s390         randconfig-r2109-20261213    gcc-11.5.0 cocci
s390         randconfig-r2111-20261213    gcc-11.5.0 cocci
s390         randconfig-r2307-20261213    gcc-14     sparse
s390         randconfig-r2309-20261213    clang-18   sparse
s390         randconfig-r2311-20261213    clang-22   sparse
sh                           defconfig    gcc-16.2.0
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh                   landisk_defconfig    gcc-16.2.0
sh            randconfig-2000-20261213    gcc-13.5.0
sh            randconfig-2001-20261213    gcc-13.5.0
sh            randconfig-2001-20261213    gcc-16.2.0
sh            randconfig-2002-20261213    gcc-13.5.0
sh            randconfig-2002-20261213    gcc-16.2.0
sh            randconfig-2003-20261213    gcc-13.5.0
sh            randconfig-2003-20261213    gcc-16.2.0
sh            randconfig-2004-20261213    gcc-13.5.0
sh            randconfig-2005-20261213    gcc-13.5.0
sh            randconfig-2005-20261213    gcc-16.2.0
sh            randconfig-2006-20261213    clang-24
sh            randconfig-2006-20261213    gcc-16.2.0
sh            randconfig-2006-20261214    gcc-13.5.0
sh            randconfig-2007-20261213    clang-24
sh            randconfig-2007-20261213    gcc-11.5.0
sh            randconfig-2007-20261214    gcc-13.5.0
sh            randconfig-2200-20261213    gcc-16.2.0 smatch
sh           randconfig-r2101-20261213    gcc-16.2.0 cocci
sh           randconfig-r2104-20261213    clang-21   cocci
sh           randconfig-r2105-20261214    gcc-9.5.0  cocci
sh           randconfig-r2107-20261213    gcc-11.5.0 cocci
sh           randconfig-r2300-20261213    gcc-11.5.0 sparse
sh           randconfig-r2301-20261213    gcc-16.2.0 sparse
sh           randconfig-r2302-20261213    gcc-15.3.0 sparse
sh           randconfig-r2307-20261213    gcc-9.5.0  sparse
sh           randconfig-r2308-20261213    gcc-14     sparse
sh           randconfig-r2310-20261213    clang-18   sparse
sh           randconfig-r2310-20261213    clang-22   sparse
sh                   rsk7264_defconfig    gcc-16.2.0
sh                    se7343_defconfig    gcc-16.2.0
sh                    se7619_defconfig    gcc-16.2.0
sh                    se7721_defconfig    gcc-16.2.0
sh            secureedge5410_defconfig    gcc-16.2.0
sh                      sh03_defconfig    gcc-16.2.0
sh            sh7770_generic_defconfig    gcc-16.2.0
sh                     titan_defconfig    gcc-16.2.0
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-2000-20261213    clang-20
sparc         randconfig-2000-20261213    gcc-8.5.0
sparc         randconfig-2000-20261214    clang-20
sparc         randconfig-2001-20261213    clang-20
sparc         randconfig-2001-20261213    gcc-11.5.0
sparc         randconfig-2001-20261214    clang-20
sparc         randconfig-2002-20261213    gcc-14
sparc         randconfig-2002-20261213    gcc-8.5.0
sparc         randconfig-2003-20261213    gcc-14
sparc         randconfig-2003-20261213    gcc-15.3.0
sparc         randconfig-2200-20261213    gcc-15.3.0 smatch
sparc         randconfig-2200-20261214    gcc-12.5.0 smatch
sparc        randconfig-r2100-20261213    clang-24   cocci
sparc        randconfig-r2102-20261213    clang-17   cocci
sparc        randconfig-r2103-20261213    clang-24   cocci
sparc        randconfig-r2108-20261213    gcc-16.2.0 cocci
sparc        randconfig-r2109-20261213    gcc-14     cocci
sparc        randconfig-r2300-20261213    clang-23   sparse
sparc        randconfig-r2301-20261213    gcc-14.4.0 sparse
sparc        randconfig-r2305-20261213    gcc-15.3.0 sparse
sparc        randconfig-r2308-20261213    gcc-13.5.0 sparse
sparc64                      defconfig    clang-24
sparc64       randconfig-2000-20261213    clang-20
sparc64       randconfig-2000-20261214    clang-20
sparc64       randconfig-2001-20261213    clang-20
sparc64       randconfig-2001-20261213    clang-24
sparc64       randconfig-2001-20261214    clang-20
sparc64       randconfig-2002-20261213    clang-24
sparc64       randconfig-2002-20261213    gcc-14
sparc64       randconfig-2003-20261213    clang-21
sparc64       randconfig-2003-20261213    gcc-14
sparc64       randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64       randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64      randconfig-r2101-20261213    gcc-14.4.0 cocci
sparc64      randconfig-r2105-20261213    gcc-16.2.0 cocci
sparc64      randconfig-r2301-20261213    clang-24   sparse
sparc64      randconfig-r2302-20261213    clang-24   sparse
sparc64      randconfig-r2302-20261213    gcc-14.4.0 sparse
sparc64      randconfig-r2304-20261213    gcc-14.4.0 sparse
um                           defconfig    clang-24
um                      i386_defconfig    gcc-14
um            randconfig-2000-20261213    clang-20
um            randconfig-2000-20261213    gcc-12
um            randconfig-2000-20261214    clang-20
um            randconfig-2001-20261213    clang-20
um            randconfig-2001-20261213    clang-24
um            randconfig-2001-20261214    clang-20
um            randconfig-2002-20261213    clang-18
um            randconfig-2002-20261213    gcc-14
um            randconfig-2003-20261213    gcc-14
um            randconfig-2200-20261213    clang-20   smatch
um           randconfig-r2100-20261213    clang-17   cocci
um           randconfig-r2103-20261213    clang-17   cocci
um           randconfig-r2105-20261213    clang-21   cocci
um           randconfig-r2105-20261213    gcc-14.4.0 cocci
um           randconfig-r2107-20261213    gcc-13     cocci
um           randconfig-r2108-20261213    gcc-10.5.0 cocci
um           randconfig-r2109-20261213    clang-19   cocci
um           randconfig-r2300-20261213    gcc-15.3.0 sparse
um           randconfig-r2304-20261213    gcc-14.4.0 sparse
um           randconfig-r2306-20261213    gcc-14     sparse
um           randconfig-r2308-20261214    gcc-16.2.0 sparse
um           randconfig-r2309-20261213    gcc-14     sparse
um           randconfig-r2310-20261213    gcc-12     sparse
um                    x86_64_defconfig    clang-24
x86_64                       defconfig    gcc-14
x86_64                           kexec    clang-23
x86_64        randconfig-2000-20261213    clang-23
x86_64        randconfig-2000-20261214    gcc-14
x86_64        randconfig-2001-20261213    clang-23
x86_64        randconfig-2001-20261214    gcc-14
x86_64        randconfig-2002-20261213    clang-23
x86_64        randconfig-2002-20261214    gcc-14
x86_64        randconfig-2003-20261213    clang-23
x86_64        randconfig-2003-20261214    gcc-14
x86_64        randconfig-2004-20261213    clang-23
x86_64        randconfig-2004-20261214    gcc-14
x86_64        randconfig-2005-20261213    clang-23
x86_64        randconfig-2005-20261214    gcc-14
x86_64        randconfig-2006-20261213    clang-23
x86_64        randconfig-2006-20261213    gcc-14
x86_64        randconfig-2006-20261214    gcc-14
x86_64        randconfig-2007-20261213    gcc-14
x86_64        randconfig-2007-20261214    gcc-14
x86_64        randconfig-2008-20261213    gcc-14
x86_64        randconfig-2008-20261214    gcc-14
x86_64        randconfig-2009-20261213    clang-23
x86_64        randconfig-2009-20261213    gcc-14
x86_64        randconfig-2009-20261214    gcc-14
x86_64        randconfig-2010-20261213    clang-23
x86_64        randconfig-2010-20261213    gcc-14
x86_64        randconfig-2010-20261214    gcc-14
x86_64        randconfig-2011-20261213    gcc-14
x86_64        randconfig-2011-20261214    gcc-14
x86_64        randconfig-2100-20261213    clang-23   cocci
x86_64        randconfig-2100-20261213    gcc-14     cocci
x86_64        randconfig-2100-20261214    clang-23   cocci
x86_64        randconfig-2101-20261213    clang-23   cocci
x86_64        randconfig-2101-20261214    clang-23   cocci
x86_64        randconfig-2102-20261213    clang-23   cocci
x86_64        randconfig-2102-20261213    gcc-14     cocci
x86_64        randconfig-2102-20261214    clang-23   cocci
x86_64        randconfig-2103-20261213    clang-23   cocci
x86_64        randconfig-2103-20261214    clang-23   cocci
x86_64        randconfig-2104-20261213    clang-23   cocci
x86_64        randconfig-2104-20261214    clang-23   cocci
x86_64        randconfig-2105-20261213    clang-23   cocci
x86_64        randconfig-2105-20261213    gcc-14     cocci
x86_64        randconfig-2105-20261214    clang-23   cocci
x86_64        randconfig-2200-20261213    gcc-14     smatch
x86_64        randconfig-2200-20261214    gcc-14     smatch
x86_64        randconfig-2300-20261213    clang-23   sparse
x86_64        randconfig-2300-20261214    clang-23   sparse
x86_64        randconfig-2301-20261213    clang-23   sparse
x86_64        randconfig-2301-20261214    clang-23   sparse
x86_64        randconfig-2302-20261213    clang-23   sparse
x86_64        randconfig-2302-20261214    clang-23   sparse
x86_64       randconfig-r2101-20261213    clang-17   cocci
x86_64       randconfig-r2102-20261213    clang-21   cocci
x86_64       randconfig-r2105-20261213    clang-17   cocci
x86_64       randconfig-r2106-20261213    gcc-11.5.0 cocci
x86_64       randconfig-r2107-20261213    gcc-8.5.0  cocci
x86_64       randconfig-r2110-20261213    clang-17   cocci
x86_64       randconfig-r2111-20261213    clang-19   cocci
x86_64       randconfig-r2111-20261213    gcc-14     cocci
x86_64       randconfig-r2300-20261213    clang-24   sparse
x86_64       randconfig-r2300-20261213    gcc-14.4.0 sparse
x86_64       randconfig-r2301-20261213    clang-23   sparse
x86_64       randconfig-r2303-20261213    gcc-14.4.0 sparse
x86_64       randconfig-r2304-20261213    clang-23   sparse
x86_64                        rhel-9.4    clang-23
x86_64                    rhel-9.4-bpf    clang-23
x86_64                   rhel-9.4-func    clang-23
x86_64             rhel-9.4-kselftests    clang-23
x86_64                  rhel-9.4-kunit    clang-23
x86_64                    rhel-9.4-ltp    clang-23
x86_64                   rhel-9.4-rust    clang-23
xtensa           cadence_csp_defconfig    gcc-16.2.0
xtensa                common_defconfig    gcc-16.2.0
xtensa        randconfig-2000-20261213    gcc-13.5.0
xtensa        randconfig-2000-20261213    gcc-8.5.0
xtensa        randconfig-2000-20261214    gcc-14.4.0
xtensa        randconfig-2001-20261213    gcc-13.5.0
xtensa        randconfig-2001-20261214    gcc-14.4.0
xtensa        randconfig-2002-20261213    gcc-14
xtensa        randconfig-2002-20261213    gcc-15.3.0
xtensa        randconfig-2003-20261213    gcc-14
xtensa        randconfig-2003-20261213    gcc-9.5.0
xtensa        randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa       randconfig-r2100-20261213    gcc-16.2.0 cocci
xtensa       randconfig-r2101-20261213    gcc-14.4.0 cocci
xtensa       randconfig-r2102-20261213    gcc-14.4.0 cocci
xtensa       randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa       randconfig-r2103-20261214    gcc-9.5.0  cocci
xtensa       randconfig-r2104-20261213    gcc-8.5.0  cocci
xtensa       randconfig-r2106-20261213    gcc-10.5.0 cocci
xtensa       randconfig-r2110-20261213    gcc-13.5.0 cocci
xtensa       randconfig-r2111-20261213    gcc-11.5.0 cocci
xtensa       randconfig-r2308-20261213    clang-22   sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
