Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421381;
	b=b8Lox7OHL/qAEmIRkeR1zvorOmvwmJaSrW1LsI1C5AeczkaRQ16GV0ueM8nzAXGD1x1a
	 XkYfmngjFi11cETjm4qgFcx1URNYd815ZRnCrqLrg8cT2Ics5nuk+GPxYpTgF7YuOZXXZ
	 4NPMwGexglbFG9pprXlXOl65PHynZBi1Th+MP65hgOVQnSAo8FjoGDrNis7nmP7UQv3Vi
	 QQuNnVGKabN9L4rKriAmgKqjPd2IbnALkPWshfNPgmlqgYj2BrM/eUP8Dv+uBzhIN8ym6
	 vNAQrxNCdfLv9oX8jWPITX4nbN9VQOwIODhzu9PEVqjl/mNgK4bnUypZcebYivVFJPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tr2YKnuvdo2QudrNDKeIqtFpkK3+eM+aggTdQtJjjmM=;
	b=Tlid/DiFDPIeiHDTfZyELdInPWit18qbM7/MzryOvsY5b3Jwm85IUoJVUQL6q/KsgT45
	 H4FZNZDdjvBmgHrp60IgMTSvxrlVi237RhFJuDGmdM13DMS9gqyR9wEiRq5fMd8Z7gHyw
	 dgCt4/Mas2/99iFtYhdwQL1AjRsHVTD/eg/tXP+L+3ccIQ7BlN7ilwdMlnbg2hpLUogxU
	 6zF3s+s1MCmAnGEip5hJAzftSNg0+yQTDrs6qvZkkxQThbfDDNYVCmg7EBv56wgjYRkwg
	 lFH83Cv83cr0ntqj64uP31poaG8aiF2r8U4HaFQePhgjN1+lveRC4xYAKseANKa0l7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FuriRgF3;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F0C606A32C
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 01:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F0C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FuriRgF3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798421382; x=1829957382;
  h=date:from:to:cc:subject:message-id;
  bh=tr2YKnuvdo2QudrNDKeIqtFpkK3+eM+aggTdQtJjjmM=;
  b=FuriRgF3CfTDoQo3/P+1nNDXzF78nNt2W0dWoP50q2Rn5vVA1g8rM6k+
   TSfsZyIgBywpZj1Ov5Rlv8+knm46/C5L3WpmsZ1vwgmQmfPQp+9Vw3GGY
   vFXz98ySDl+XwW5p+G62IJ+92hCz44fFdzkfP454hZrzB/wRajX3twDIJ
   bLZfn7Ib0sJUXjfgctLOg14BF64y8c0jFzrtzosT/AjR9mVCaBm8BG8RE
   8NPDnkJQFSOPoi5BQIPxJ6yWuynMTqs7T7TUOD+GnL3od01+2l/8KQNTB
   5DC6c4J9qXMDOHj2Essa/BHnNw/xwzrUXNfxmLCAg892NBeKoYiaM6mjO
   Q==;
X-CSE-ConnectionGUID: ojwL4R+IQPiINcy2Y8EQIg==
X-CSE-MsgGUID: y6gY8eYhSqqaO/P/+PJneA==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7228846"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7228846"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 17:29:40 -0800
X-CSE-ConnectionGUID: +1koawdFSeaUhKbzk59Srw==
X-CSE-MsgGUID: SsXVfKlCRNeepiG+TC3eqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="21847343"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 27 Dec 2026 17:29:39 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhzYN-00000000E82-3feO;
	Mon, 28 Dec 2026 01:29:35 +0000
Date: Mon, 28 Dec 2026 09:29:28 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:master] BUILD SUCCESS
 26438f9d325ab6c71b192a52414b60a8127e0c85
Message-ID: <20261228092928.ivVT8AY7-lkp@intel.com>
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
branch HEAD: 26438f9d325ab6c71b192a52414b60a8127e0c85  Input: joystick - use scnprintf() for device physical paths

elapsed time: 1477m

configs tested: 426
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                      alldefconfig    gcc-16.2.0
alpha                       allnoconfig    gcc-16.2.0
alpha                      allyesconfig    gcc-14
alpha                         defconfig    gcc-16.2.0
alpha          randconfig-2000-20261227    gcc-15.3.0
alpha          randconfig-2001-20261227    gcc-9.5.0
alpha          randconfig-2200-20261227    gcc-13.5.0 smatch
alpha          randconfig-2200-20261228    gcc-8.5.0  smatch
alpha         randconfig-r2100-20261227    clang-20   cocci
alpha         randconfig-r2102-20261227    clang-20   cocci
alpha         randconfig-r2103-20261227    clang-24   cocci
alpha         randconfig-r2109-20261227    gcc-8.5.0  cocci
alpha         randconfig-r2301-20261227    clang-17   sparse
alpha         randconfig-r2305-20261227    clang-17   sparse
alpha         randconfig-r2305-20261227    gcc-8.5.0  sparse
alpha         randconfig-r2307-20261227    gcc-8.5.0  sparse
alpha         randconfig-r2307-20261227    gcc-9.5.0  sparse
arc                        allmodconfig    clang-24
arc                         allnoconfig    gcc-16.2.0
arc                        allyesconfig    clang-24
arc                           defconfig    gcc-16.2.0
arc            randconfig-2000-20261227    gcc-8.5.0
arc            randconfig-2001-20261227    gcc-13.5.0
arc            randconfig-2002-20261227    gcc-8.5.0
arc            randconfig-2003-20261227    gcc-8.5.0
arc            randconfig-2004-20261227    gcc-15.3.0
arc            randconfig-2005-20261227    gcc-8.5.0
arc            randconfig-2006-20261227    gcc-15.3.0
arc            randconfig-2007-20261227    gcc-13.5.0
arc            randconfig-2200-20261227    gcc-8.5.0  smatch
arc           randconfig-r2104-20261227    clang-20   cocci
arc           randconfig-r2302-20261227    gcc-13     sparse
arc           randconfig-r2309-20261227    gcc-8.5.0  sparse
arm                         allnoconfig    gcc-16.2.0
arm                        allyesconfig    clang-24
arm                           defconfig    clang-20
arm                     h3600_defconfig    gcc-16.2.0
arm                 imx_v6_v7_defconfig    clang-24
arm                     omap1_defconfig    gcc-16.2.0
arm                    pxa3xx_defconfig    clang-17
arm            randconfig-2000-20261227    gcc-13.5.0
arm            randconfig-2001-20261227    gcc-15.3.0
arm            randconfig-2002-20261227    gcc-13.5.0
arm            randconfig-2003-20261227    gcc-11.5.0
arm            randconfig-2004-20261227    clang-24
arm            randconfig-2005-20261227    gcc-11.5.0
arm            randconfig-2006-20261227    clang-17
arm            randconfig-2200-20261227    gcc-8.5.0  smatch
arm            randconfig-2200-20261228    gcc-12.5.0 smatch
arm           randconfig-r2101-20261227    clang-24   cocci
arm           randconfig-r2107-20261227    gcc-8.5.0  cocci
arm           randconfig-r2110-20261227    gcc-16.2.0 cocci
arm           randconfig-r2300-20261227    clang-17   sparse
arm           randconfig-r2301-20261227    gcc-13     sparse
arm           randconfig-r2304-20261227    gcc-13     sparse
arm           randconfig-r2306-20261227    clang-24   sparse
arm           randconfig-r2306-20261227    gcc-8.5.0  sparse
arm           randconfig-r2307-20261227    gcc-8.5.0  sparse
arm                  realview_defconfig    gcc-16.2.0
arm                     sama5_defconfig    gcc-16.2.0
arm64                      allmodconfig    clang-24
arm64                       allnoconfig    gcc-16.2.0
arm64                         defconfig    gcc-16.2.0
arm64          randconfig-2000-20261227    gcc-12.5.0
arm64          randconfig-2001-20261227    clang-24
arm64          randconfig-2002-20261227    gcc-16.2.0
arm64          randconfig-2003-20261227    clang-21
arm64          randconfig-2004-20261227    clang-17
arm64          randconfig-2005-20261227    gcc-10.5.0
arm64          randconfig-2006-20261227    gcc-8.5.0
arm64          randconfig-2200-20261227    clang-21   smatch
arm64         randconfig-r2102-20261227    clang-24   cocci
arm64         randconfig-r2107-20261227    clang-24   cocci
arm64         randconfig-r2111-20261227    gcc-16.2.0 cocci
arm64         randconfig-r2300-20261227    clang-17   sparse
csky                       allmodconfig    gcc-16.2.0
csky                        allnoconfig    gcc-16.2.0
csky                          defconfig    gcc-16.2.0
csky           randconfig-2000-20261227    gcc-11.5.0
csky           randconfig-2001-20261227    gcc-16.2.0
csky           randconfig-2002-20261227    gcc-15.3.0
csky           randconfig-2003-20261227    gcc-9.5.0
csky           randconfig-2200-20261227    gcc-13.5.0 smatch
csky          randconfig-r2100-20261227    clang-23   cocci
csky          randconfig-r2104-20261227    clang-23   cocci
csky          randconfig-r2108-20261227    gcc-16.2.0 cocci
csky          randconfig-r2110-20261227    gcc-14.4.0 cocci
csky          randconfig-r2111-20261227    gcc-14.4.0 cocci
csky          randconfig-r2300-20261227    gcc-16.2.0 sparse
csky          randconfig-r2302-20261227    gcc-16.2.0 sparse
csky          randconfig-r2305-20261227    gcc-16.2.0 sparse
csky          randconfig-r2309-20261227    gcc-14.4.0 sparse
hexagon                    allmodconfig    gcc-14
hexagon                     allnoconfig    gcc-16.2.0
hexagon                       defconfig    clang-22
hexagon        randconfig-2000-20261227    clang-24
hexagon        randconfig-2001-20261227    clang-17
hexagon        randconfig-2002-20261227    clang-21
hexagon        randconfig-2003-20261227    clang-19
hexagon        randconfig-2200-20261227    clang-24   smatch
hexagon       randconfig-r2106-20261227    clang-17   cocci
hexagon       randconfig-r2107-20261227    gcc-14.4.0 cocci
hexagon       randconfig-r2311-20261227    gcc-8.5.0  sparse
i386                       allmodconfig    gcc-14
i386                        allnoconfig    gcc-16.2.0
i386                       allyesconfig    gcc-14
i386                          defconfig    clang-23
i386           randconfig-1000-20261227    gcc-14
i386           randconfig-1001-20261227    gcc-14
i386           randconfig-1002-20261227    gcc-14
i386           randconfig-1003-20261227    gcc-14
i386           randconfig-2000-20261227    clang-23
i386           randconfig-2001-20261227    clang-23
i386           randconfig-2002-20261227    clang-23
i386           randconfig-2003-20261227    clang-23
i386           randconfig-2004-20261227    gcc-14
i386           randconfig-2005-20261227    clang-23
i386           randconfig-2006-20261227    clang-23
i386           randconfig-2007-20261227    gcc-13
i386           randconfig-2008-20261227    clang-23
i386           randconfig-2009-20261227    clang-23
i386           randconfig-2010-20261227    clang-23
i386           randconfig-2011-20261227    clang-23
i386           randconfig-2012-20261227    gcc-14
i386           randconfig-2100-20261227    gcc-14     cocci
i386           randconfig-2101-20261227    gcc-14     cocci
i386           randconfig-2102-20261227    clang-23   cocci
i386           randconfig-2103-20261227    clang-23   cocci
i386           randconfig-2104-20261227    gcc-14     cocci
i386           randconfig-2105-20261227    clang-23   cocci
i386           randconfig-2200-20261227    gcc-14     smatch
i386           randconfig-2200-20261228    gcc-14     smatch
i386           randconfig-2300-20261227    gcc-14     sparse
i386           randconfig-2301-20261227    gcc-14     sparse
i386           randconfig-2302-20261227    gcc-14     sparse
i386          randconfig-r2101-20261227    clang-23   cocci
i386          randconfig-r2106-20261227    gcc-16.2.0 cocci
i386          randconfig-r2108-20261227    gcc-14.4.0 cocci
i386          randconfig-r2304-20261227    gcc-16.2.0 sparse
i386          randconfig-r2310-20261227    gcc-8.5.0  sparse
loongarch                  allmodconfig    clang-24
loongarch                   allnoconfig    gcc-16.2.0
loongarch                     defconfig    clang-22
loongarch      randconfig-2000-20261227    gcc-12.5.0
loongarch      randconfig-2001-20261227    clang-18
loongarch      randconfig-2002-20261227    gcc-16.2.0
loongarch      randconfig-2003-20261227    gcc-16.2.0
loongarch      randconfig-2200-20261227    clang-24   smatch
loongarch     randconfig-r2100-20261227    clang-24   cocci
loongarch     randconfig-r2101-20261227    clang-24   cocci
loongarch     randconfig-r2102-20261227    clang-18   cocci
loongarch     randconfig-r2102-20261227    clang-24   cocci
loongarch     randconfig-r2109-20261227    gcc-14.4.0 cocci
loongarch     randconfig-r2304-20261227    clang-18   sparse
loongarch     randconfig-r2311-20261227    gcc-9.5.0  sparse
m68k                       alldefconfig    clang-19
m68k                       allmodconfig    gcc-16.2.0
m68k                        allnoconfig    gcc-16.2.0
m68k                       allyesconfig    clang-24
m68k                    amiga_defconfig    gcc-16.2.0
m68k                          defconfig    gcc-16.2.0
m68k                m54418evb_defconfig    gcc-16.2.0
m68k           randconfig-2000-20261227    gcc-14.4.0
m68k           randconfig-2001-20261227    gcc-16.2.0
m68k           randconfig-2200-20261227    gcc-8.5.0  smatch
m68k          randconfig-r2303-20261227    gcc-13     sparse
m68k          randconfig-r2306-20261227    gcc-9.5.0  sparse
m68k          randconfig-r2307-20261227    gcc-8.5.0  sparse
m68k          randconfig-r2308-20261227    gcc-8.5.0  sparse
m68k          randconfig-r2311-20261227    gcc-8.5.0  sparse
microblaze                  allnoconfig    gcc-16.2.0
microblaze                 allyesconfig    gcc-16.2.0
microblaze                    defconfig    gcc-16.2.0
microblaze     randconfig-2000-20261227    gcc-15.3.0
microblaze     randconfig-2001-20261227    gcc-13.5.0
microblaze     randconfig-2200-20261227    gcc-9.5.0  smatch
microblaze     randconfig-2200-20261228    gcc-10.5.0 smatch
microblaze    randconfig-r2103-20261227    clang-20   cocci
microblaze    randconfig-r2103-20261227    clang-23   cocci
microblaze    randconfig-r2109-20261227    gcc-8.5.0  cocci
microblaze    randconfig-r2308-20261227    gcc-8.5.0  sparse
microblaze    randconfig-r2311-20261227    gcc-12.5.0 sparse
mips                       allmodconfig    gcc-16.2.0
mips                        allnoconfig    gcc-16.2.0
mips                       allyesconfig    gcc-16.2.0
mips                  bcm47xx_defconfig    clang-19
mips                bmips_stb_defconfig    clang-19
mips           decstation_r4k_defconfig    gcc-16.2.0
mips                    eyeq6_defconfig    clang-17
mips               eyeq6lplus_defconfig    gcc-16.2.0
mips                      gpr_defconfig    clang-21
mips                     ip30_defconfig    gcc-16.2.0
mips           randconfig-2000-20261227    clang-24
mips           randconfig-2001-20261227    gcc-8.5.0
mips           randconfig-2002-20261227    gcc-8.5.0
mips           randconfig-2200-20261227    clang-24   smatch
mips           randconfig-2200-20261228    clang-19   smatch
mips          randconfig-r2301-20261227    clang-24   sparse
mips          randconfig-r2310-20261227    gcc-8.5.0  sparse
nios2                      alldefconfig    gcc-11.5.0
nios2                      allmodconfig    gcc-16.2.0
nios2                       allnoconfig    gcc-16.2.0
nios2                         defconfig    gcc-11.5.0
nios2          randconfig-2000-20261227    gcc-8.5.0
nios2          randconfig-2001-20261227    gcc-8.5.0
nios2          randconfig-2002-20261227    gcc-11.5.0
nios2          randconfig-2003-20261227    gcc-8.5.0
nios2          randconfig-2200-20261227    gcc-8.5.0  smatch
nios2         randconfig-r2105-20261227    gcc-11.5.0 cocci
nios2         randconfig-r2107-20261227    gcc-8.5.0  cocci
nios2         randconfig-r2302-20261227    gcc-8.5.0  sparse
nios2         randconfig-r2308-20261227    gcc-11.5.0 sparse
openrisc                   allmodconfig    gcc-16.2.0
openrisc                    allnoconfig    gcc-16.2.0
openrisc                      defconfig    gcc-16.2.0
openrisc       randconfig-2000-20261227    gcc-11.5.0
openrisc       randconfig-2001-20261227    gcc-9.5.0
openrisc       randconfig-2002-20261227    gcc-16.2.0
openrisc       randconfig-2200-20261227    gcc-13.5.0 smatch
openrisc       randconfig-2200-20261228    gcc-16.2.0 smatch
openrisc      randconfig-r2102-20261227    clang-23   cocci
openrisc      randconfig-r2107-20261227    gcc-16.2.0 cocci
openrisc      randconfig-r2108-20261227    gcc-8.5.0  cocci
openrisc      randconfig-r2306-20261227    gcc-16.2.0 sparse
openrisc           simple_smp_defconfig    gcc-16.2.0
parisc                     allmodconfig    gcc-16.2.0
parisc                      allnoconfig    gcc-16.2.0
parisc                     allyesconfig    clang-24
parisc                        defconfig    gcc-16.2.0
parisc         randconfig-2000-20261227    gcc-9.5.0
parisc         randconfig-2001-20261227    gcc-8.5.0
parisc         randconfig-2002-20261227    gcc-9.5.0
parisc         randconfig-2003-20261227    gcc-11.5.0
parisc         randconfig-2200-20261227    gcc-8.5.0  smatch
parisc         randconfig-2200-20261228    gcc-8.5.0  smatch
parisc        randconfig-r2106-20261227    gcc-14.4.0 cocci
parisc        randconfig-r2109-20261227    gcc-16.2.0 cocci
parisc        randconfig-r2111-20261227    gcc-11.5.0 cocci
parisc        randconfig-r2306-20261227    gcc-8.5.0  sparse
parisc        randconfig-r2307-20261227    gcc-14.4.0 sparse
parisc        randconfig-r2310-20261227    gcc-15.3.0 sparse
parisc64                      defconfig    gcc-16.2.0
powerpc                    allmodconfig    gcc-16.2.0
powerpc                     allnoconfig    gcc-16.2.0
powerpc            iss476-smp_defconfig    gcc-16.2.0
powerpc           mpc8315_rdb_defconfig    clang-19
powerpc                pasemi_defconfig    clang-19
powerpc                ppc44x_defconfig    clang-19
powerpc        randconfig-2000-20261227    gcc-10.5.0
powerpc        randconfig-2001-20261227    gcc-12.5.0
powerpc        randconfig-2002-20261227    gcc-8.5.0
powerpc        randconfig-2003-20261227    clang-19
powerpc        randconfig-2004-20261227    clang-24
powerpc        randconfig-2200-20261227    clang-24   smatch
powerpc       randconfig-r2104-20261227    clang-24   cocci
powerpc       randconfig-r2105-20261227    clang-17   cocci
powerpc       randconfig-r2110-20261227    gcc-8.5.0  cocci
powerpc       randconfig-r2304-20261227    clang-17   sparse
powerpc       randconfig-r2308-20261227    gcc-9.5.0  sparse
powerpc              sam440ep_defconfig    gcc-16.2.0
powerpc               tqm8548_defconfig    clang-19
powerpc64      randconfig-2000-20261227    gcc-8.5.0
powerpc64      randconfig-2001-20261227    gcc-10.5.0
powerpc64      randconfig-2002-20261227    clang-17
powerpc64      randconfig-2003-20261227    clang-24
powerpc64      randconfig-2004-20261227    gcc-8.5.0
powerpc64      randconfig-2200-20261227    clang-24   smatch
powerpc64     randconfig-r2108-20261227    gcc-8.5.0  cocci
powerpc64     randconfig-r2304-20261227    clang-24   sparse
powerpc64     randconfig-r2309-20261227    clang-17   sparse
riscv                      allmodconfig    clang-24
riscv                       allnoconfig    gcc-16.2.0
riscv                      allyesconfig    clang-24
riscv                         defconfig    clang-19
riscv                         defconfig    clang-19
riscv              nommu_k210_defconfig    clang-19
riscv          randconfig-2000-20261227    clang-24
riscv          randconfig-2001-20261227    gcc-16.2.0
riscv          randconfig-2002-20261227    gcc-8.5.0
riscv          randconfig-2003-20261227    clang-19
riscv          randconfig-2004-20261227    clang-24
riscv          randconfig-2005-20261227    clang-23
riscv          randconfig-2006-20261227    clang-24
riscv          randconfig-2007-20261227    gcc-12.5.0
riscv          randconfig-2200-20261227    clang-19   smatch
riscv         randconfig-r2106-20261227    gcc-8.5.0  cocci
riscv         randconfig-r2110-20261227    gcc-11.5.0 cocci
riscv                  rzfive_defconfig    gcc-16.2.0
s390                       allmodconfig    clang-24
s390                        allnoconfig    gcc-16.2.0
s390                       allyesconfig    gcc-16.2.0
s390                          defconfig    clang-23
s390           randconfig-2000-20261227    gcc-10.5.0
s390           randconfig-2001-20261227    clang-24
s390           randconfig-2002-20261227    clang-24
s390           randconfig-2003-20261227    clang-19
s390           randconfig-2004-20261227    clang-17
s390           randconfig-2005-20261227    gcc-8.5.0
s390           randconfig-2006-20261227    clang-21
s390           randconfig-2007-20261227    gcc-16.2.0
s390           randconfig-2200-20261227    clang-24   smatch
s390           randconfig-2200-20261228    clang-24   smatch
s390          randconfig-r2111-20261227    gcc-8.5.0  cocci
s390          randconfig-r2303-20261227    clang-17   sparse
s390          randconfig-r2305-20261227    clang-17   sparse
sh                         allmodconfig    gcc-14
sh                          allnoconfig    gcc-16.2.0
sh                         allyesconfig    clang-24
sh                   ap325rxa_defconfig    gcc-16.2.0
sh                            defconfig    gcc-16.2.0
sh          ecovec24-romimage_defconfig    gcc-16.2.0
sh                  edosk7760_defconfig    gcc-16.2.0
sh             randconfig-2000-20261227    gcc-16.2.0
sh             randconfig-2001-20261227    gcc-16.2.0
sh             randconfig-2002-20261227    gcc-11.5.0
sh             randconfig-2003-20261227    gcc-9.5.0
sh             randconfig-2004-20261227    gcc-15.3.0
sh             randconfig-2005-20261227    gcc-16.2.0
sh             randconfig-2006-20261227    gcc-15.3.0
sh             randconfig-2007-20261227    gcc-9.5.0
sh             randconfig-2200-20261227    gcc-9.5.0  smatch
sh            randconfig-r2104-20261227    clang-24   cocci
sh            randconfig-r2109-20261227    gcc-9.5.0  cocci
sh            randconfig-r2308-20261227    gcc-16.2.0 sparse
sh                     se7206_defconfig    gcc-16.2.0
sh             secureedge5410_defconfig    gcc-16.2.0
sh                       sh03_defconfig    gcc-16.2.0
sh                     sh2007_defconfig    gcc-16.2.0
sh                      titan_defconfig    gcc-16.2.0
sparc                       allnoconfig    gcc-16.2.0
sparc                         defconfig    gcc-16.2.0
sparc          randconfig-2000-20261227    gcc-15.3.0
sparc          randconfig-2001-20261227    gcc-16.2.0
sparc          randconfig-2002-20261227    gcc-15.3.0
sparc          randconfig-2003-20261227    gcc-16.2.0
sparc          randconfig-2200-20261227    gcc-16.2.0 smatch
sparc          randconfig-2200-20261228    gcc-16.2.0 smatch
sparc         randconfig-r2101-20261227    clang-23   cocci
sparc         randconfig-r2103-20261227    gcc-8.5.0  cocci
sparc         randconfig-r2105-20261227    clang-24   cocci
sparc         randconfig-r2300-20261227    gcc-13     sparse
sparc         randconfig-r2300-20261227    gcc-8.5.0  sparse
sparc64                    allmodconfig    gcc-16.2.0
sparc64                       defconfig    clang-24
sparc64        randconfig-2000-20261227    clang-21
sparc64        randconfig-2001-20261227    clang-20
sparc64        randconfig-2002-20261227    clang-20
sparc64        randconfig-2003-20261227    gcc-12.5.0
sparc64        randconfig-2200-20261227    clang-20   smatch
sparc64       randconfig-r2100-20261227    clang-24   cocci
sparc64       randconfig-r2101-20261227    clang-20   cocci
sparc64       randconfig-r2104-20261227    clang-24   cocci
sparc64       randconfig-r2309-20261227    gcc-8.5.0  sparse
um                         allmodconfig    clang-24
um                          allnoconfig    gcc-16.2.0
um                         allyesconfig    gcc-14
um                            defconfig    clang-24
um                       i386_defconfig    gcc-14
um             randconfig-2000-20261227    gcc-14
um             randconfig-2001-20261227    gcc-14
um             randconfig-2002-20261227    gcc-14
um             randconfig-2003-20261227    gcc-12
um             randconfig-2200-20261227    clang-22   smatch
um            randconfig-r2100-20261227    gcc-14     cocci
um            randconfig-r2105-20261227    clang-23   cocci
um            randconfig-r2303-20261227    clang-17   sparse
um            randconfig-r2303-20261227    gcc-16.2.0 sparse
um            randconfig-r2305-20261227    gcc-13     sparse
um            randconfig-r2310-20261227    gcc-14     sparse
um                     x86_64_defconfig    clang-24
x86_64                     allmodconfig    gcc-14
x86_64                      allnoconfig    gcc-16.2.0
x86_64                     allyesconfig    gcc-14
x86_64                        defconfig    gcc-14
x86_64                            kexec    gcc-14
x86_64         randconfig-1000-20261227    gcc-14
x86_64         randconfig-1001-20261227    gcc-14
x86_64         randconfig-1002-20261227    gcc-14
x86_64         randconfig-1003-20261227    gcc-14
x86_64         randconfig-2000-20261227    clang-23
x86_64         randconfig-2001-20261227    clang-23
x86_64         randconfig-2002-20261227    clang-23
x86_64         randconfig-2003-20261227    clang-23
x86_64         randconfig-2004-20261227    gcc-14
x86_64         randconfig-2005-20261227    clang-23
x86_64         randconfig-2006-20261227    clang-23
x86_64         randconfig-2007-20261227    gcc-14
x86_64         randconfig-2008-20261227    gcc-14
x86_64         randconfig-2009-20261227    clang-23
x86_64         randconfig-2010-20261227    gcc-14
x86_64         randconfig-2011-20261227    gcc-14
x86_64         randconfig-2100-20261227    clang-23   cocci
x86_64         randconfig-2101-20261227    gcc-14     cocci
x86_64         randconfig-2102-20261227    gcc-14     cocci
x86_64         randconfig-2103-20261227    gcc-14     cocci
x86_64         randconfig-2104-20261227    clang-23   cocci
x86_64         randconfig-2105-20261227    gcc-14     cocci
x86_64         randconfig-2200-20261227    clang-23   smatch
x86_64         randconfig-2300-20261227    clang-23   sparse
x86_64         randconfig-2301-20261227    gcc-14     sparse
x86_64         randconfig-2302-20261227    gcc-14     sparse
x86_64        randconfig-r2105-20261227    clang-20   cocci
x86_64        randconfig-r2106-20261227    gcc-14     cocci
x86_64        randconfig-r2302-20261227    clang-17   sparse
x86_64        randconfig-r2302-20261227    clang-23   sparse
x86_64                         rhel-9.9    gcc-14
x86_64                     rhel-9.9-bpf    clang-23
x86_64                    rhel-9.9-func    gcc-14
x86_64              rhel-9.9-kselftests    gcc-14
x86_64                   rhel-9.9-kunit    clang-23
x86_64                     rhel-9.9-ltp    clang-23
x86_64                    rhel-9.9-rust    clang-23
xtensa                      allnoconfig    gcc-16.2.0
xtensa                     allyesconfig    gcc-16.2.0
xtensa         randconfig-2000-20261227    gcc-13.5.0
xtensa         randconfig-2001-20261227    gcc-15.3.0
xtensa         randconfig-2002-20261227    gcc-9.5.0
xtensa         randconfig-2003-20261227    gcc-8.5.0
xtensa         randconfig-2200-20261227    gcc-11.5.0 smatch
xtensa        randconfig-r2103-20261227    gcc-10.5.0 cocci
xtensa        randconfig-r2108-20261227    gcc-8.5.0  cocci
xtensa        randconfig-r2111-20261227    gcc-9.5.0  cocci
xtensa        randconfig-r2301-20261227    gcc-16.2.0 sparse
xtensa        randconfig-r2303-20261227    gcc-12.5.0 sparse
xtensa        randconfig-r2309-20261227    gcc-9.5.0  sparse
xtensa        randconfig-r2310-20261227    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
