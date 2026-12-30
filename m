Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615745;
	b=Tj2IDA8GH5wlaj2+vXhr7GlvAOH6ehFBiyKu/F4YoMXSCm4mBrBdWsyZ0GkO8dZZ7HTE
	 biJqvSbPbdu/iRR9cuGThzpTZbfzTfayV4XtVOPfV71l+EWW59CWatyeNUokv2RJNGGnk
	 XjMYLFFUULfWoXl/e1WU7Qb2rKxVeS85Hg5JoxW1OOK1CQUhlTRx5HueperKz+N5Nbr+8
	 beOkTB5f+I7pJcjuEOLHLiHDvjLn8zPu7qM4ZD0evZysmKlULncu/I6zFWJsaUns1snox
	 Nf4moFwjx/vod91nTsWw2JmdrpplmsWKtnR8anK1iZoaH3J/FMNZQ5dc/VvWyN8x7cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615745;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sZ7Cv/fvT1RqYW20YaUz1G8Tt9d7TKipqbvCiNWGb9w=;
	b=uNc1J8SHMppLyeFX/mpJwgOU53eyVzpphkgiKa1dbMNmYdnNQSInscsT71Q+mqUUcCEt
	 tuktjQnZ5LiUn4sWAVf6zAQBAzu2R2oH+uLq52E7E5KTxCEquf02no3WGwSEwIEzb8Xlq
	 Bl94Wh6rc57DEgsvLFgYRXgh5M0z4Mwuxe/XCfVNufgsLLl/6nyOfXAWtqZDoxevDPAFn
	 +tvtCqos5CUOyMg+dYWIQ05ioFDdS9h/ashMQxZ/QGia17bzukSVFM3khaUtiyV2rfW/D
	 H2EhBJIlrXe+3BI/qyWgYmohQMe74QIrTVif8PRBBgPCc+kq0UWzRGQmIbHhdIBSzZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EsDTT2QJ;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E57A606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 07:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E57A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EsDTT2QJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798615742; x=1830151742;
  h=date:from:to:cc:subject:message-id;
  bh=sZ7Cv/fvT1RqYW20YaUz1G8Tt9d7TKipqbvCiNWGb9w=;
  b=EsDTT2QJrLHrojyCD7L4wxhaCOzvvuJBfe67YOkblkD8A0rJxIl+rkU9
   zK3wLo74kRvSrVO5d6aEFtDsZiMq5sq8ewhBHezPtv8diu+RgN0oNcNt4
   TA9B91e/yKRhHwEDKZFAIZ9YYJbIoUq6gQrvkHlGoJqzUruHHpTnOu4kY
   DY0elhuZCK8CEGhLuVC29BWWzkkxxvJXqsQcV8SXnBdjfBd+t7S9Od4uU
   UUkfYapJoNqob6VD3eBLLycol0dPJzcTkwGGIfSTh8XCmKDRCBW5qtFK5
   3hglHH2p9LFDKuRNmjYr2emLnNFHHqyH2rLiVaVlJE1IOJd80NGvMk9qj
   g==;
X-CSE-ConnectionGUID: NNpA3cJaR/KrXhUVXMmjWQ==
X-CSE-MsgGUID: lB+CyyYdSO+maDCAFaeqPg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7448327"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7448327"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 23:29:02 -0800
X-CSE-ConnectionGUID: 5N23tCGyRkigXqVActcXHw==
X-CSE-MsgGUID: sYX7xwTGQyiztodZU30IYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="17808212"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 29 Dec 2026 23:29:00 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xio7F-00000000JTo-1y0o;
	Wed, 30 Dec 2026 07:28:57 +0000
Date: Wed, 30 Dec 2026 15:28:54 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:for-linus] BUILD SUCCESS
 66636b9305904d97a0bb8ef9bbee2a8619f80947
Message-ID: <20261230152850.lqcDllEH-lkp@intel.com>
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
branch HEAD: 66636b9305904d97a0bb8ef9bbee2a8619f80947  Input: adc-joystick - invert using axis code, not channel index

elapsed time: 1462m

configs tested: 418
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261229    gcc-8.5.0
alpha        randconfig-2000-20261230    gcc-11.5.0
alpha        randconfig-2001-20261229    gcc-11.5.0
alpha        randconfig-2001-20261230    gcc-11.5.0
alpha        randconfig-2200-20261229    gcc-11.5.0 smatch
arc                      alldefconfig    gcc-16.2.0
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc         nsimosci_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2000-20261229    gcc-9.5.0
arc          randconfig-2000-20261230    gcc-15.3.0
arc          randconfig-2001-20261229    gcc-11.5.0
arc          randconfig-2001-20261230    gcc-15.3.0
arc          randconfig-2002-20261229    gcc-8.5.0
arc          randconfig-2002-20261230    gcc-15.3.0
arc          randconfig-2003-20261229    gcc-8.5.0
arc          randconfig-2003-20261230    gcc-15.3.0
arc          randconfig-2004-20261229    gcc-8.5.0
arc          randconfig-2004-20261230    gcc-15.3.0
arc          randconfig-2005-20261229    gcc-11.5.0
arc          randconfig-2005-20261230    gcc-15.3.0
arc          randconfig-2006-20261229    gcc-8.5.0
arc          randconfig-2006-20261230    gcc-11.5.0
arc          randconfig-2007-20261229    gcc-8.5.0
arc          randconfig-2007-20261230    gcc-11.5.0
arc          randconfig-2200-20261229    gcc-11.5.0 smatch
arc          randconfig-2200-20261230    gcc-11.5.0 smatch
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                 bcm2835_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    gcc-16.2.0
arm                  pxa910_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261229    gcc-11.5.0
arm          randconfig-2000-20261230    gcc-10.5.0
arm          randconfig-2001-20261229    gcc-10.5.0
arm          randconfig-2001-20261230    gcc-10.5.0
arm          randconfig-2002-20261229    clang-24
arm          randconfig-2002-20261230    gcc-10.5.0
arm          randconfig-2003-20261229    clang-24
arm          randconfig-2003-20261230    gcc-11.5.0
arm          randconfig-2004-20261229    clang-17
arm          randconfig-2004-20261230    gcc-11.5.0
arm          randconfig-2005-20261229    gcc-13.5.0
arm          randconfig-2005-20261230    gcc-11.5.0
arm          randconfig-2006-20261229    gcc-8.5.0
arm          randconfig-2006-20261230    gcc-11.5.0
arm          randconfig-2200-20261229    gcc-8.5.0  smatch
arm          randconfig-2200-20261230    clang-24   smatch
arm         randconfig-r2103-20261229    clang-24   cocci
arm               spear13xx_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261229    clang-21
arm64        randconfig-2000-20261230    gcc-10.5.0
arm64        randconfig-2001-20261229    clang-19
arm64        randconfig-2001-20261230    gcc-10.5.0
arm64        randconfig-2002-20261229    clang-17
arm64        randconfig-2002-20261230    gcc-10.5.0
arm64        randconfig-2003-20261229    gcc-16.2.0
arm64        randconfig-2004-20261229    gcc-8.5.0
arm64        randconfig-2005-20261229    clang-24
arm64        randconfig-2006-20261229    clang-24
arm64        randconfig-2200-20261229    clang-23   smatch
arm64        randconfig-2200-20261230    gcc-12.5.0 smatch
arm64       randconfig-r2304-20261229    clang-24   sparse
arm64       randconfig-r2305-20261229    gcc-10.5.0 sparse
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261229    gcc-9.5.0
csky         randconfig-2000-20261230    gcc-13.5.0
csky         randconfig-2001-20261229    gcc-11.5.0
csky         randconfig-2001-20261230    gcc-13.5.0
csky         randconfig-2002-20261229    gcc-9.5.0
csky         randconfig-2003-20261229    gcc-15.3.0
csky         randconfig-2200-20261229    gcc-15.3.0 smatch
csky         randconfig-2200-20261230    gcc-15.3.0 smatch
csky        randconfig-r2101-20261229    gcc-14.4.0 cocci
csky        randconfig-r2106-20261230    gcc-8.5.0  cocci
csky        randconfig-r2109-20261230    gcc-8.5.0  cocci
csky        randconfig-r2311-20261229    gcc-15.3.0 sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261229    clang-24
hexagon      randconfig-2000-20261230    gcc-13.5.0
hexagon      randconfig-2001-20261229    clang-21
hexagon      randconfig-2001-20261230    gcc-13.5.0
hexagon      randconfig-2002-20261229    clang-24
hexagon      randconfig-2002-20261230    gcc-8.5.0
hexagon      randconfig-2003-20261229    clang-17
hexagon      randconfig-2003-20261230    gcc-8.5.0
hexagon      randconfig-2200-20261229    clang-17   smatch
hexagon      randconfig-2200-20261230    clang-24   smatch
hexagon     randconfig-r2102-20261229    clang-24   cocci
hexagon     randconfig-r2104-20261229    clang-24   cocci
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-23
i386         randconfig-2000-20261229    clang-23
i386         randconfig-2001-20261229    clang-23
i386         randconfig-2002-20261229    clang-23
i386         randconfig-2003-20261229    gcc-14
i386         randconfig-2004-20261229    clang-23
i386         randconfig-2005-20261229    clang-23
i386         randconfig-2006-20261229    gcc-13
i386         randconfig-2007-20261229    clang-23
i386         randconfig-2008-20261229    clang-23
i386         randconfig-2009-20261229    clang-23
i386         randconfig-2010-20261229    gcc-14
i386         randconfig-2011-20261229    clang-23
i386         randconfig-2012-20261229    clang-23
i386         randconfig-2100-20261229    clang-23   cocci
i386         randconfig-2100-20261230    gcc-14     cocci
i386         randconfig-2101-20261229    gcc-14     cocci
i386         randconfig-2101-20261230    gcc-14     cocci
i386         randconfig-2102-20261229    gcc-14     cocci
i386         randconfig-2102-20261230    gcc-14     cocci
i386         randconfig-2103-20261229    gcc-14     cocci
i386         randconfig-2103-20261230    gcc-14     cocci
i386         randconfig-2104-20261229    gcc-14     cocci
i386         randconfig-2104-20261230    gcc-14     cocci
i386         randconfig-2105-20261229    clang-23   cocci
i386         randconfig-2105-20261230    gcc-14     cocci
i386         randconfig-2200-20261229    clang-23   smatch
i386         randconfig-2200-20261230    clang-23   smatch
i386         randconfig-2300-20261229    gcc-14     sparse
i386         randconfig-2301-20261229    clang-23   sparse
i386         randconfig-2302-20261229    gcc-12     sparse
i386        randconfig-r2108-20261229    gcc-14     cocci
i386        randconfig-r2301-20261229    clang-23   sparse
i386        randconfig-r2303-20261229    clang-23   sparse
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261229    clang-18
loongarch    randconfig-2000-20261230    gcc-8.5.0
loongarch    randconfig-2001-20261229    clang-23
loongarch    randconfig-2001-20261230    gcc-8.5.0
loongarch    randconfig-2002-20261229    gcc-16.2.0
loongarch    randconfig-2002-20261230    gcc-8.5.0
loongarch    randconfig-2003-20261229    clang-19
loongarch    randconfig-2003-20261230    gcc-8.5.0
loongarch    randconfig-2200-20261229    clang-19   smatch
loongarch    randconfig-2200-20261230    clang-19   smatch
loongarch   randconfig-r2109-20261229    clang-24   cocci
loongarch   randconfig-r2306-20261229    gcc-14.4.0 sparse
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k                  hp300_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261229    gcc-16.2.0
m68k         randconfig-2000-20261230    gcc-11.5.0
m68k         randconfig-2001-20261229    gcc-10.5.0
m68k         randconfig-2001-20261230    gcc-11.5.0
m68k         randconfig-2200-20261229    gcc-14.4.0 smatch
m68k         randconfig-2200-20261230    gcc-8.5.0  smatch
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261229    gcc-13.5.0
microblaze   randconfig-2000-20261230    gcc-11.5.0
microblaze   randconfig-2001-20261229    gcc-11.5.0
microblaze   randconfig-2001-20261230    gcc-11.5.0
microblaze   randconfig-2200-20261229    gcc-15.3.0 smatch
microblaze   randconfig-2200-20261230    gcc-8.5.0  smatch
microblaze  randconfig-r2309-20261229    gcc-9.5.0  sparse
mips                      allnoconfig    gcc-16.2.0
mips         randconfig-2000-20261229    clang-24
mips         randconfig-2001-20261229    clang-24
mips         randconfig-2002-20261229    gcc-15.3.0
mips         randconfig-2200-20261229    gcc-9.5.0  smatch
mips         randconfig-2200-20261230    gcc-8.5.0  smatch
mips        randconfig-r2307-20261229    gcc-14.4.0 sparse
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261229    gcc-8.5.0
nios2        randconfig-2000-20261230    gcc-8.5.0
nios2        randconfig-2001-20261229    gcc-11.5.0
nios2        randconfig-2001-20261230    gcc-8.5.0
nios2        randconfig-2002-20261229    gcc-9.5.0
nios2        randconfig-2002-20261230    gcc-8.5.0
nios2        randconfig-2003-20261229    gcc-11.5.0
nios2        randconfig-2003-20261230    gcc-8.5.0
nios2        randconfig-2200-20261229    gcc-11.5.0 smatch
nios2        randconfig-2200-20261230    gcc-11.5.0 smatch
nios2       randconfig-r2106-20261229    gcc-11.5.0 cocci
nios2       randconfig-r2110-20261229    gcc-8.5.0  cocci
nios2       randconfig-r2308-20261229    gcc-11.5.0 sparse
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261229    gcc-13.5.0
openrisc     randconfig-2001-20261229    gcc-11.5.0
openrisc     randconfig-2002-20261229    gcc-13.5.0
openrisc     randconfig-2200-20261229    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261230    gcc-15.3.0 smatch
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261229    gcc-15.3.0
parisc       randconfig-2000-20261230    gcc-8.5.0
parisc       randconfig-2001-20261229    gcc-8.5.0
parisc       randconfig-2001-20261230    gcc-8.5.0
parisc       randconfig-2002-20261229    gcc-11.5.0
parisc       randconfig-2002-20261230    clang-24
parisc       randconfig-2003-20261229    gcc-8.5.0
parisc       randconfig-2003-20261230    clang-24
parisc       randconfig-2200-20261229    gcc-9.5.0  smatch
parisc       randconfig-2200-20261230    gcc-13.5.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc               eiger_defconfig    clang-17
powerpc         linkstation_defconfig    clang-17
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc              ppc64e_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261229    clang-19
powerpc      randconfig-2000-20261230    clang-17
powerpc      randconfig-2001-20261229    clang-21
powerpc      randconfig-2001-20261230    clang-17
powerpc      randconfig-2002-20261229    clang-23
powerpc      randconfig-2002-20261230    clang-17
powerpc      randconfig-2003-20261229    gcc-10.5.0
powerpc      randconfig-2003-20261230    clang-24
powerpc      randconfig-2004-20261229    clang-24
powerpc      randconfig-2004-20261230    clang-24
powerpc      randconfig-2200-20261229    clang-24   smatch
powerpc      randconfig-2200-20261230    clang-24   smatch
powerpc     randconfig-r2307-20261230    gcc-10.5.0 sparse
powerpc             tqm8541_defconfig    clang-24
powerpc                 wii_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261229    gcc-8.5.0
powerpc64    randconfig-2000-20261230    clang-17
powerpc64    randconfig-2001-20261229    clang-17
powerpc64    randconfig-2001-20261230    clang-17
powerpc64    randconfig-2002-20261229    gcc-8.5.0
powerpc64    randconfig-2002-20261230    clang-17
powerpc64    randconfig-2003-20261229    gcc-12.5.0
powerpc64    randconfig-2003-20261230    clang-24
powerpc64    randconfig-2004-20261229    clang-17
powerpc64    randconfig-2004-20261230    clang-24
powerpc64    randconfig-2200-20261229    clang-24   smatch
powerpc64    randconfig-2200-20261230    gcc-8.5.0  smatch
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261229    clang-24
riscv        randconfig-2000-20261230    gcc-8.5.0
riscv        randconfig-2001-20261229    gcc-10.5.0
riscv        randconfig-2001-20261230    gcc-8.5.0
riscv        randconfig-2002-20261229    gcc-16.2.0
riscv        randconfig-2002-20261230    gcc-8.5.0
riscv        randconfig-2003-20261229    gcc-8.5.0
riscv        randconfig-2003-20261230    gcc-8.5.0
riscv        randconfig-2004-20261229    gcc-16.2.0
riscv        randconfig-2004-20261230    gcc-8.5.0
riscv        randconfig-2005-20261229    gcc-10.5.0
riscv        randconfig-2005-20261230    gcc-8.5.0
riscv        randconfig-2006-20261229    clang-24
riscv        randconfig-2006-20261230    gcc-11.5.0
riscv        randconfig-2007-20261229    clang-17
riscv        randconfig-2007-20261230    gcc-11.5.0
riscv        randconfig-2200-20261229    clang-24   smatch
riscv        randconfig-2200-20261230    clang-24   smatch
riscv       randconfig-r2111-20261229    gcc-15.3.0 cocci
s390                     alldefconfig    gcc-16.2.0
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20261229    gcc-8.5.0
s390         randconfig-2000-20261230    clang-24
s390         randconfig-2001-20261229    gcc-14.4.0
s390         randconfig-2001-20261230    clang-24
s390         randconfig-2002-20261229    gcc-8.5.0
s390         randconfig-2002-20261230    clang-24
s390         randconfig-2003-20261229    gcc-14.4.0
s390         randconfig-2003-20261230    clang-24
s390         randconfig-2004-20261229    clang-24
s390         randconfig-2004-20261230    clang-24
s390         randconfig-2005-20261229    gcc-10.5.0
s390         randconfig-2005-20261230    clang-24
s390         randconfig-2006-20261229    clang-17
s390         randconfig-2006-20261230    gcc-11.5.0
s390         randconfig-2007-20261229    clang-24
s390         randconfig-2007-20261230    gcc-11.5.0
s390         randconfig-2200-20261229    gcc-8.5.0  smatch
s390         randconfig-2200-20261230    gcc-8.5.0  smatch
s390        randconfig-r2300-20261229    gcc-8.5.0  sparse
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                 ap325rxa_defconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                edosk7705_defconfig    gcc-16.2.0
sh           randconfig-2000-20261229    gcc-16.2.0
sh           randconfig-2000-20261230    gcc-11.5.0
sh           randconfig-2001-20261229    gcc-15.3.0
sh           randconfig-2001-20261230    gcc-11.5.0
sh           randconfig-2002-20261229    gcc-16.2.0
sh           randconfig-2002-20261230    gcc-11.5.0
sh           randconfig-2003-20261229    gcc-15.3.0
sh           randconfig-2003-20261230    gcc-11.5.0
sh           randconfig-2004-20261229    gcc-13.5.0
sh           randconfig-2004-20261230    gcc-11.5.0
sh           randconfig-2005-20261229    gcc-15.3.0
sh           randconfig-2005-20261230    gcc-11.5.0
sh           randconfig-2006-20261229    gcc-16.2.0
sh           randconfig-2006-20261230    gcc-11.5.0
sh           randconfig-2007-20261229    gcc-11.5.0
sh           randconfig-2007-20261230    gcc-11.5.0
sh           randconfig-2200-20261229    gcc-11.5.0 smatch
sh           randconfig-2200-20261230    gcc-16.2.0 smatch
sh          randconfig-r2108-20261230    gcc-8.5.0  cocci
sh          randconfig-r2302-20261229    gcc-16.2.0 sparse
sh          randconfig-r2306-20261230    gcc-10.5.0 sparse
sh             sh7710voipgw_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261229    gcc-13.5.0
sparc        randconfig-2000-20261230    gcc-14
sparc        randconfig-2001-20261229    gcc-15.3.0
sparc        randconfig-2001-20261230    gcc-14
sparc        randconfig-2002-20261229    gcc-16.2.0
sparc        randconfig-2003-20261229    gcc-11.5.0
sparc        randconfig-2200-20261229    gcc-11.5.0 smatch
sparc        randconfig-2200-20261230    gcc-8.5.0  smatch
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261229    clang-20
sparc64      randconfig-2000-20261230    gcc-14
sparc64      randconfig-2001-20261229    clang-20
sparc64      randconfig-2001-20261230    gcc-14
sparc64      randconfig-2002-20261229    clang-24
sparc64      randconfig-2003-20261229    clang-20
sparc64      randconfig-2200-20261229    gcc-14.4.0 smatch
sparc64      randconfig-2200-20261230    gcc-14.4.0 smatch
sparc64     randconfig-r2100-20261229    clang-24   cocci
sparc64     randconfig-r2107-20261230    gcc-8.5.0  cocci
sparc64     randconfig-r2310-20261229    gcc-8.5.0  sparse
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261229    gcc-14
um           randconfig-2000-20261230    gcc-14
um           randconfig-2001-20261229    clang-17
um           randconfig-2001-20261230    gcc-14
um           randconfig-2002-20261229    gcc-14
um           randconfig-2003-20261229    clang-24
um           randconfig-2200-20261229    gcc-14     smatch
um           randconfig-2200-20261230    clang-20   smatch
um          randconfig-r2107-20261229    clang-24   cocci
um          randconfig-r2110-20261230    gcc-8.5.0  cocci
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261230    gcc-14
x86_64       randconfig-1001-20261230    gcc-14
x86_64       randconfig-1002-20261230    gcc-14
x86_64       randconfig-1003-20261230    gcc-14
x86_64       randconfig-2000-20261229    gcc-13
x86_64       randconfig-2000-20261230    gcc-13
x86_64       randconfig-2001-20261229    gcc-14
x86_64       randconfig-2001-20261230    gcc-13
x86_64       randconfig-2002-20261229    clang-23
x86_64       randconfig-2002-20261230    gcc-13
x86_64       randconfig-2003-20261229    clang-23
x86_64       randconfig-2003-20261230    gcc-13
x86_64       randconfig-2004-20261229    clang-23
x86_64       randconfig-2004-20261230    gcc-13
x86_64       randconfig-2005-20261229    clang-23
x86_64       randconfig-2005-20261230    gcc-13
x86_64       randconfig-2006-20261229    clang-23
x86_64       randconfig-2006-20261230    clang-23
x86_64       randconfig-2007-20261229    clang-23
x86_64       randconfig-2007-20261230    clang-23
x86_64       randconfig-2008-20261229    clang-23
x86_64       randconfig-2008-20261230    clang-23
x86_64       randconfig-2009-20261229    clang-23
x86_64       randconfig-2009-20261230    clang-23
x86_64       randconfig-2010-20261229    clang-23
x86_64       randconfig-2010-20261230    clang-23
x86_64       randconfig-2011-20261229    gcc-14
x86_64       randconfig-2011-20261230    clang-23
x86_64       randconfig-2100-20261229    gcc-14     cocci
x86_64       randconfig-2101-20261229    gcc-12     cocci
x86_64       randconfig-2102-20261229    clang-23   cocci
x86_64       randconfig-2103-20261229    gcc-14     cocci
x86_64       randconfig-2104-20261229    gcc-14     cocci
x86_64       randconfig-2105-20261229    gcc-14     cocci
x86_64       randconfig-2200-20261229    gcc-14     smatch
x86_64       randconfig-2200-20261230    clang-23   smatch
x86_64       randconfig-2300-20261229    clang-23   sparse
x86_64       randconfig-2301-20261229    clang-23   sparse
x86_64       randconfig-2302-20261229    gcc-14     sparse
x86_64      randconfig-r2105-20261229    clang-23   cocci
x86_64      randconfig-r2308-20261230    gcc-10.5.0 sparse
x86_64      randconfig-r2310-20261230    gcc-10.5.0 sparse
x86_64      randconfig-r2311-20261230    gcc-10.5.0 sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261229    gcc-11.5.0
xtensa       randconfig-2000-20261230    gcc-13.5.0
xtensa       randconfig-2001-20261229    gcc-9.5.0
xtensa       randconfig-2001-20261230    gcc-13.5.0
xtensa       randconfig-2002-20261229    gcc-8.5.0
xtensa       randconfig-2003-20261229    gcc-8.5.0
xtensa       randconfig-2200-20261229    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261230    gcc-13.5.0 smatch
xtensa      randconfig-r2111-20261230    gcc-8.5.0  cocci
xtensa      randconfig-r2309-20261230    gcc-10.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
