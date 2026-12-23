Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012476;
	b=jHAdxYCeztGCryP7V2ArVgvNQFE0hzrIaYz4tTiQhfUhJQO8ZCQvcPqn8wZh8OmkIg2+
	 VqSBa8BfesYl4kHIiGfj0ULkuKZnzdpp21hfbcR2XdFVULmGdVd3kpKJZ+dkiqIgygphB
	 3vX8ceP+ipKMzfwlEmUZUELkI+r804m+2d7IDG4QHDL/ShcOwsxZi4nsnOM3XkAKB6Irn
	 92ZtKIO3TzozDDb/aCq5eiYopQe/VyJJ0DkCRHQ47eKrGFlkUu/4nzzfogALMA2O2R9Mh
	 Q1EvkqF1+H4fa9VpwqPeeI471MXS/H8o5hQbfOHj+bPDPsGYqaqby+8UKocRGHfBVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012476;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jGRNyUDJ/zy29cWDBeeRBB8Vk+D02fSvpabTX6eSCSw=;
	b=aRXn7ZRpSYYSOP5btT8kKTO9xF98Fe3UCiSPM0RFyRdysxDzoSgUtB8rzytwwZcElTxU
	 ShBhYcBxz2SIMqfVc3Csw7APsVPJinuf3RfUWo51gf4J2osqwtavCIo83To6Tf2pD9nW2
	 FQdc9hgoD6pbojKZr/Q3dk17MiHsEyX71aO+YTKo44fw8KOIY63Rjeg91Gjf/Yva4vFyV
	 vDGXRdx5yGiWPk7FsRgEw6r3CZc0jZpAbpxDqQi49rzmv3glakt+vSyvXHgjNomYr7o/S
	 tfXoUgeWTNC4hp9hhsk9Bg8Bv1DopBK2B3iN0rojCkZrdl9Vb/iB9HuidPZLGQAY6oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kHPW5WUd;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD4E606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 07:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kHPW5WUd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798012476; x=1829548476;
  h=date:from:to:cc:subject:message-id;
  bh=jGRNyUDJ/zy29cWDBeeRBB8Vk+D02fSvpabTX6eSCSw=;
  b=kHPW5WUdoZMQtpEis45mk8L2gPa+DhFlbW/hF8b4YhJLUuNeK29tJaDW
   DMAlxaqJI6Tr3cDOB3P1Z6tbcWJce7ADUkz7DK3rehvwKndPUewlUy+nI
   5JD+43LSJpt2sLyy9LW5MRhfREs2s9hEuSZeh3nTZx9qCj4K3lfPkmdB8
   JfA5Kq9e3ptFUg3CespK9jAXLe85FZa4qdddIH+I2I5LnQiwkNgTX3Vcw
   Uwrlw+F5AkCy+29cUHSE2+EqzYzxUz4FIZMbvA3/wK99Qa5LKvxXjHQX5
   F2ZnvEelyQBEoCqF4bbF3jAfd5gDielT0GR/+HnUOX5HTXboFzVy/btIQ
   Q==;
X-CSE-ConnectionGUID: fWkBwSOXSSOFgqPSClS2ug==
X-CSE-MsgGUID: qmICITQRQQyzNUdwvRKD7A==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7052949"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7052949"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 23:54:35 -0800
X-CSE-ConnectionGUID: 4pZObUYYTmK9FOeWShHJlw==
X-CSE-MsgGUID: pjlrhBgMTiyGu7MQR8Yuuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19785515"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 22 Dec 2026 23:54:34 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgHB9-000000005mD-3DqW;
	Wed, 23 Dec 2026 07:54:31 +0000
Date: Wed, 23 Dec 2026 15:54:30 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:master] BUILD SUCCESS
 d23ce7cdbec182e4f6f4c80847b7e386c9caf587
Message-ID: <20261223155430.WFoDZGES-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git master
branch HEAD: d23ce7cdbec182e4f6f4c80847b7e386c9caf587  Input: adi - clean up formatting

elapsed time: 1510m

configs tested: 333
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                       defconfig    clang-22
alpha        randconfig-2000-20261222    gcc-16.2.0
alpha        randconfig-2001-20261222    gcc-16.2.0
alpha        randconfig-2200-20261222    gcc-12.5.0 smatch
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc                         defconfig    clang-22
arc          randconfig-2000-20261222    gcc-8.5.0
arc          randconfig-2001-20261222    gcc-8.5.0
arc          randconfig-2002-20261222    gcc-8.5.0
arc          randconfig-2003-20261222    gcc-8.5.0
arc          randconfig-2004-20261222    gcc-8.5.0
arc          randconfig-2005-20261222    gcc-8.5.0
arc          randconfig-2006-20261222    clang-24
arc          randconfig-2007-20261222    clang-24
arc          randconfig-2200-20261222    gcc-16.2.0 smatch
arc         randconfig-r2102-20261222    gcc-8.5.0  cocci
arc         randconfig-r2104-20261222    gcc-13.5.0 cocci
arc         randconfig-r2304-20261222    gcc-8.5.0  sparse
arc                   tb10x_defconfig    clang-17
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-22
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                     pxa_defconfig    clang-17
arm          randconfig-2000-20261222    gcc-13.5.0
arm          randconfig-2001-20261222    gcc-13.5.0
arm          randconfig-2002-20261222    gcc-13.5.0
arm          randconfig-2003-20261222    clang-24
arm          randconfig-2004-20261222    clang-24
arm          randconfig-2005-20261222    clang-24
arm          randconfig-2006-20261222    clang-24
arm          randconfig-2200-20261222    gcc-10.5.0 smatch
arm         randconfig-r2110-20261222    gcc-8.5.0  cocci
arm         randconfig-r2110-20261222    gcc-9.5.0  cocci
arm         randconfig-r2303-20261222    gcc-12.5.0 sparse
arm         randconfig-r2308-20261222    clang-24   sparse
arm         randconfig-r2310-20261222    clang-24   sparse
arm                 wpcm450_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    clang-22
arm64        randconfig-2000-20261222    gcc-13.5.0
arm64        randconfig-2001-20261222    gcc-13.5.0
arm64        randconfig-2002-20261222    gcc-13.5.0
arm64        randconfig-2003-20261222    gcc-12.5.0
arm64        randconfig-2004-20261222    gcc-12.5.0
arm64        randconfig-2005-20261222    gcc-12.5.0
arm64        randconfig-2006-20261222    gcc-12.5.0
arm64        randconfig-2200-20261222    gcc-8.5.0  smatch
arm64       randconfig-r2100-20261222    gcc-13.5.0 cocci
arm64       randconfig-r2102-20261222    gcc-13.5.0 cocci
arm64       randconfig-r2110-20261222    gcc-14.4.0 cocci
arm64       randconfig-r2308-20261222    clang-24   sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    clang-22
csky         randconfig-2000-20261222    gcc-8.5.0
csky         randconfig-2001-20261222    gcc-8.5.0
csky         randconfig-2002-20261222    gcc-12.5.0
csky         randconfig-2003-20261222    gcc-12.5.0
csky         randconfig-2200-20261222    gcc-12.5.0 smatch
csky        randconfig-r2103-20261222    gcc-8.5.0  cocci
csky        randconfig-r2111-20261222    gcc-14.4.0 cocci
csky        randconfig-r2302-20261222    gcc-8.5.0  sparse
csky        randconfig-r2307-20261222    clang-24   sparse
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261222    gcc-8.5.0
hexagon      randconfig-2001-20261222    gcc-8.5.0
hexagon      randconfig-2002-20261222    gcc-8.5.0
hexagon      randconfig-2003-20261222    gcc-8.5.0
hexagon      randconfig-2200-20261222    clang-17   smatch
hexagon     randconfig-r2100-20261222    gcc-8.5.0  cocci
hexagon     randconfig-r2107-20261222    gcc-14.4.0 cocci
i386                      allnoconfig    gcc-16.2.0
i386                        defconfig    clang-22
i386         randconfig-2000-20261222    gcc-14
i386         randconfig-2001-20261222    gcc-14
i386         randconfig-2002-20261222    gcc-14
i386         randconfig-2003-20261222    gcc-14
i386         randconfig-2004-20261222    gcc-14
i386         randconfig-2005-20261222    gcc-14
i386         randconfig-2006-20261222    clang-23
i386         randconfig-2007-20261222    clang-23
i386         randconfig-2008-20261222    clang-23
i386         randconfig-2009-20261222    clang-23
i386         randconfig-2010-20261222    clang-23
i386         randconfig-2011-20261222    clang-23
i386         randconfig-2012-20261222    clang-23
i386         randconfig-2100-20261222    clang-23   cocci
i386         randconfig-2101-20261222    clang-23   cocci
i386         randconfig-2102-20261222    clang-23   cocci
i386         randconfig-2103-20261222    clang-23   cocci
i386         randconfig-2104-20261222    clang-23   cocci
i386         randconfig-2105-20261222    clang-23   cocci
i386         randconfig-2200-20261222    clang-23   smatch
i386         randconfig-2300-20261222    clang-23   sparse
i386         randconfig-2301-20261222    clang-23   sparse
i386         randconfig-2302-20261222    clang-23   sparse
i386        randconfig-r2301-20261222    gcc-8.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    gcc-16.2.0
loongarch    randconfig-2000-20261222    gcc-8.5.0
loongarch    randconfig-2001-20261222    gcc-8.5.0
loongarch    randconfig-2002-20261222    gcc-8.5.0
loongarch    randconfig-2003-20261222    gcc-8.5.0
loongarch    randconfig-2200-20261222    gcc-16.2.0 smatch
loongarch   randconfig-r2101-20261222    gcc-8.5.0  cocci
loongarch   randconfig-r2104-20261222    gcc-8.5.0  cocci
loongarch   randconfig-r2105-20261222    gcc-8.5.0  cocci
loongarch   randconfig-r2107-20261222    gcc-9.5.0  cocci
loongarch   randconfig-r2109-20261222    gcc-14.4.0 cocci
loongarch   randconfig-r2109-20261222    gcc-9.5.0  cocci
loongarch   randconfig-r2300-20261222    gcc-12.5.0 sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                        defconfig    gcc-16.2.0
m68k               m5249evb_defconfig    gcc-16.2.0
m68k                    mac_defconfig    clang-17
m68k         randconfig-2000-20261222    gcc-16.2.0
m68k         randconfig-2001-20261222    gcc-16.2.0
m68k         randconfig-2200-20261222    gcc-13.5.0 smatch
m68k        randconfig-r2310-20261222    clang-24   sparse
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261222    gcc-16.2.0
microblaze   randconfig-2001-20261222    gcc-16.2.0
microblaze   randconfig-2200-20261222    gcc-16.2.0 smatch
microblaze  randconfig-r2111-20261222    gcc-9.5.0  cocci
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips             loongson2k_defconfig    gcc-16.2.0
mips              pic32mzda_defconfig    clang-17
mips         randconfig-2000-20261222    gcc-10.5.0
mips         randconfig-2001-20261222    gcc-10.5.0
mips         randconfig-2002-20261222    gcc-10.5.0
mips         randconfig-2200-20261222    clang-17   smatch
mips        randconfig-r2108-20261222    gcc-8.5.0  cocci
mips                   xway_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-16.2.0
nios2        randconfig-2000-20261222    gcc-8.5.0
nios2        randconfig-2001-20261222    gcc-8.5.0
nios2        randconfig-2002-20261222    gcc-8.5.0
nios2        randconfig-2003-20261222    gcc-8.5.0
nios2        randconfig-2200-20261222    gcc-11.5.0 smatch
nios2       randconfig-r2101-20261222    gcc-13.5.0 cocci
nios2       randconfig-r2306-20261222    clang-24   sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc          or1klitex_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261222    gcc-10.5.0
openrisc     randconfig-2001-20261222    gcc-10.5.0
openrisc     randconfig-2002-20261222    gcc-10.5.0
openrisc     randconfig-2200-20261222    gcc-12.5.0 smatch
openrisc    randconfig-r2100-20261222    gcc-8.5.0  cocci
openrisc    randconfig-r2104-20261222    gcc-8.5.0  cocci
openrisc    randconfig-r2302-20261222    gcc-12.5.0 sparse
openrisc    randconfig-r2305-20261222    gcc-12.5.0 sparse
openrisc    randconfig-r2309-20261222    clang-24   sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261222    gcc-8.5.0
parisc       randconfig-2001-20261222    gcc-8.5.0
parisc       randconfig-2002-20261222    gcc-10.5.0
parisc       randconfig-2003-20261222    gcc-10.5.0
parisc       randconfig-2200-20261222    gcc-10.5.0 smatch
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc            ge_imp3a_defconfig    gcc-16.2.0
powerpc           lite5200b_defconfig    gcc-16.2.0
powerpc             ppa8548_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261222    gcc-10.5.0
powerpc      randconfig-2001-20261222    gcc-10.5.0
powerpc      randconfig-2002-20261222    gcc-10.5.0
powerpc      randconfig-2003-20261222    gcc-10.5.0
powerpc      randconfig-2004-20261222    gcc-10.5.0
powerpc      randconfig-2200-20261222    clang-17   smatch
powerpc     randconfig-r2106-20261222    gcc-9.5.0  cocci
powerpc          storcenter_defconfig    gcc-16.2.0
powerpc             tqm8548_defconfig    clang-17
powerpc             tqm8548_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261222    gcc-10.5.0
powerpc64    randconfig-2001-20261222    gcc-10.5.0
powerpc64    randconfig-2002-20261222    gcc-10.5.0
powerpc64    randconfig-2003-20261222    gcc-10.5.0
powerpc64    randconfig-2004-20261222    gcc-10.5.0
powerpc64    randconfig-2200-20261222    clang-24   smatch
powerpc64   randconfig-r2103-20261222    gcc-13.5.0 cocci
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261222    clang-24
riscv        randconfig-2001-20261222    clang-24
riscv        randconfig-2002-20261222    clang-24
riscv        randconfig-2003-20261222    clang-24
riscv        randconfig-2004-20261222    clang-24
riscv        randconfig-2005-20261222    clang-24
riscv        randconfig-2006-20261222    gcc-12.5.0
riscv        randconfig-2007-20261222    gcc-12.5.0
riscv        randconfig-2200-20261222    gcc-13.5.0 smatch
riscv       randconfig-r2300-20261222    gcc-8.5.0  sparse
riscv       randconfig-r2311-20261222    clang-24   sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261222    gcc-13.5.0
s390         randconfig-2001-20261222    gcc-13.5.0
s390         randconfig-2002-20261222    gcc-13.5.0
s390         randconfig-2003-20261222    gcc-13.5.0
s390         randconfig-2004-20261222    gcc-13.5.0
s390         randconfig-2005-20261222    gcc-13.5.0
s390         randconfig-2006-20261222    gcc-12.5.0
s390         randconfig-2007-20261222    gcc-12.5.0
s390         randconfig-2200-20261222    clang-24   smatch
s390        randconfig-r2103-20261222    gcc-8.5.0  cocci
s390        randconfig-r2105-20261222    gcc-13.5.0 cocci
s390        randconfig-r2108-20261222    gcc-14.4.0 cocci
s390               zfcpdump_defconfig    gcc-16.2.0
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    clang-24
sh                edosk7760_defconfig    clang-17
sh                edosk7760_defconfig    gcc-16.2.0
sh                  r7780mp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261222    gcc-16.2.0
sh           randconfig-2001-20261222    gcc-16.2.0
sh           randconfig-2002-20261222    gcc-16.2.0
sh           randconfig-2003-20261222    gcc-16.2.0
sh           randconfig-2004-20261222    gcc-16.2.0
sh           randconfig-2005-20261222    gcc-16.2.0
sh           randconfig-2006-20261222    gcc-12.5.0
sh           randconfig-2007-20261222    gcc-12.5.0
sh           randconfig-2200-20261222    gcc-16.2.0 smatch
sh          randconfig-r2106-20261222    gcc-14.4.0 cocci
sh          randconfig-r2106-20261222    gcc-8.5.0  cocci
sh          randconfig-r2303-20261222    gcc-8.5.0  sparse
sh                   se7780_defconfig    clang-17
sparc                    alldefconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261222    gcc-14
sparc        randconfig-2001-20261222    gcc-14
sparc        randconfig-2200-20261222    gcc-12.5.0 smatch
sparc       randconfig-r2105-20261222    gcc-8.5.0  cocci
sparc       randconfig-r2111-20261222    gcc-8.5.0  cocci
sparc       randconfig-r2301-20261222    gcc-12.5.0 sparse
sparc       randconfig-r2304-20261222    gcc-12.5.0 sparse
sparc       randconfig-r2305-20261222    gcc-8.5.0  sparse
sparc       randconfig-r2307-20261222    clang-24   sparse
sparc       randconfig-r2311-20261222    clang-24   sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261222    gcc-14
sparc64      randconfig-2001-20261222    gcc-14
sparc64      randconfig-2200-20261222    clang-20   smatch
um                       alldefconfig    clang-17
um                        allnoconfig    gcc-16.2.0
um                          defconfig    clang-24
um                     i386_defconfig    clang-24
um           randconfig-2000-20261222    gcc-14
um           randconfig-2001-20261222    gcc-14
um           randconfig-2200-20261222    gcc-14     smatch
um          randconfig-r2306-20261222    clang-24   sparse
um          randconfig-r2309-20261222    clang-24   sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    clang-24
x86_64                          kexec    gcc-14
x86_64       randconfig-1000-20261223    gcc-14
x86_64       randconfig-1001-20261223    gcc-14
x86_64       randconfig-1002-20261223    gcc-14
x86_64       randconfig-1003-20261223    gcc-14
x86_64       randconfig-2000-20261222    gcc-14
x86_64       randconfig-2001-20261222    gcc-14
x86_64       randconfig-2002-20261222    gcc-14
x86_64       randconfig-2003-20261222    gcc-14
x86_64       randconfig-2004-20261222    gcc-14
x86_64       randconfig-2005-20261222    gcc-14
x86_64       randconfig-2006-20261222    gcc-14
x86_64       randconfig-2007-20261222    gcc-14
x86_64       randconfig-2008-20261222    gcc-14
x86_64       randconfig-2009-20261222    gcc-14
x86_64       randconfig-2010-20261222    gcc-14
x86_64       randconfig-2011-20261222    gcc-14
x86_64       randconfig-2100-20261222    clang-23   cocci
x86_64       randconfig-2101-20261222    clang-23   cocci
x86_64       randconfig-2102-20261222    clang-23   cocci
x86_64       randconfig-2103-20261222    clang-23   cocci
x86_64       randconfig-2104-20261222    clang-23   cocci
x86_64       randconfig-2105-20261222    clang-23   cocci
x86_64       randconfig-2200-20261222    gcc-12     smatch
x86_64       randconfig-2300-20261222    clang-23   sparse
x86_64       randconfig-2301-20261222    clang-23   sparse
x86_64       randconfig-2302-20261222    clang-23   sparse
x86_64      randconfig-r2101-20261222    gcc-8.5.0  cocci
x86_64      randconfig-r2107-20261222    gcc-8.5.0  cocci
x86_64      randconfig-r2108-20261222    gcc-9.5.0  cocci
x86_64      randconfig-r2109-20261222    gcc-8.5.0  cocci
x86_64                       rhel-9.4    gcc-14
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    gcc-14
x86_64            rhel-9.4-kselftests    gcc-14
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261222    gcc-8.5.0
xtensa       randconfig-2001-20261222    gcc-8.5.0
xtensa       randconfig-2200-20261222    gcc-14.4.0 smatch
xtensa      randconfig-r2102-20261222    gcc-8.5.0  cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
