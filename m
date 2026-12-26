Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261346;
	b=Uf2lJWF8fYu2QO5IhBcXWTwcqvbc61AB6erABX53hMGQokCRj3krAqcuMM25wWWuDO0v
	 TVGquH5Zs2pvkXBAXf2s2QCG7IisErZj6e3okIx1K2XRLyGnMJVfwQMs6EHb9LbqywLiF
	 EsAbir9tJXMEJOIHk995A7aDQIR+SehMQbo5kQzT/oPfMTl6AMTBVrAr7W2SD6ZN6g/1P
	 FhURlVvaaGga5znb8t0Xr98A/Z/0dp8ykKkIvMzclgfurBXYvNGz7pCS1NR5irZel3gfC
	 mso8lFP4QAIM9s+6HMjLaqrqJ0QbaZmeAFKikn1Ehrp0aIX0psrQEUIqcNcftTcJGVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261346;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=H6vPkV9pUJceDbnvqT4wsIO2NXlSJUK6CQhw1GCenqQ=;
	b=Qu40zOCGiMHBbQnpTZO8TMDdpqo1carmKfxNVcyvNVLqXtfrsGsA3MLXXbih09PUuPFx
	 Ba+VPo8+EQIyLdTrLLL9kNsJoUimQtz61NXDEEof2gfK1a5lNW1smutC6dF7cFviv4aCr
	 XAwfuI4dKv3NDdDK70WCxdjrrgtICbAPf6kotA9/R3BP14gL/3sYlvozP1EsmF3fQGqIS
	 tUtvcid+ybgIvdgyqPJxamPu0hy5uqs6EyeO03dBBne5RILBdVjKuikVZcaIWIRCKSfyM
	 KNYc2XUVB45pItJ2ZpKjd+RPFptPppz3IgvpwK5uDvYkcdbK7jNaoxE1DyAveM9mgyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPyopKlx;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BD2606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 05:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPyopKlx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798261346; x=1829797346;
  h=date:from:to:cc:subject:message-id;
  bh=H6vPkV9pUJceDbnvqT4wsIO2NXlSJUK6CQhw1GCenqQ=;
  b=RPyopKlxpsioXUW30wtWMupm3ASCMmEbcow4dNRIs3rGXNw16XW2b2Ga
   cGA4ksWp1aGs+ixXl/t7MNManpqv1Tu+MW3fVkMJjw1+IpCLKwzMEekX0
   Lqw2VfGMePtk/nXRgKbr4pfPER/L7nt2r6cFwTh1kdhVtl36XpKXvC7l6
   b+ESStWy9Co/xnkEejtEQ0UIzR//gjFtnTJb8XcMI5D8xeJhilsKSsszw
   iLQ5gp3Mcf8m5DdXvwWJuGlXIE9MK0/toLTsQKq3/mFbSKJsVQBss4NFt
   IBFAP9DfmlkpouXNamT/kD5hE2dvpZ2OJ0FlUMydDiVG5zHnhCsLQ+rQc
   Q==;
X-CSE-ConnectionGUID: E7bY7hLeRQmi88a7KN2c6Q==
X-CSE-MsgGUID: QAEeGgHBS02XDpr/xB9JXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7239497"
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="7239497"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 21:02:25 -0800
X-CSE-ConnectionGUID: dtA8DO+0Qc+Y89k3r9Edew==
X-CSE-MsgGUID: jglpbJFdSLq0U5iVmGM5og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,127,1794902400"; 
   d="scan'208";a="16467301"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 25 Dec 2026 21:02:24 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhJvB-00000000BFG-3FlH;
	Sat, 26 Dec 2026 05:02:21 +0000
Date: Sat, 26 Dec 2026 13:01:36 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:master] BUILD SUCCESS
 3bfda387372dbf0fb6aca8d59d1dc16eab36c874
Message-ID: <20261226130136.kGO2wVSh-lkp@intel.com>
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
branch HEAD: 3bfda387372dbf0fb6aca8d59d1dc16eab36c874  Input: synaptics-rmi4 - keep supplies on in suspend if wakeup is enabled

elapsed time: 1471m

configs tested: 380
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    allyesconfig    gcc-14
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261225    gcc-8.5.0
alpha        randconfig-2001-20261225    gcc-11.5.0
alpha        randconfig-2200-20261225    gcc-11.5.0 smatch
alpha       randconfig-r2100-20261225    gcc-9.5.0  cocci
alpha       randconfig-r2101-20261225    gcc-8.5.0  cocci
alpha       randconfig-r2102-20261225    gcc-9.5.0  cocci
alpha       randconfig-r2104-20261225    clang-24   cocci
alpha       randconfig-r2106-20261225    clang-20   cocci
alpha       randconfig-r2108-20261225    clang-21   cocci
alpha       randconfig-r2110-20261225    gcc-14.4.0 cocci
alpha       randconfig-r2309-20261225    gcc-9.5.0  sparse
arc                      allmodconfig    clang-24
arc                      allyesconfig    clang-24
arc                  axs103_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc                nsimosci_defconfig    gcc-16.2.0
arc          randconfig-2000-20261225    gcc-8.5.0
arc          randconfig-2001-20261225    gcc-11.5.0
arc          randconfig-2002-20261225    gcc-9.5.0
arc          randconfig-2003-20261225    gcc-15.3.0
arc          randconfig-2004-20261225    gcc-9.5.0
arc          randconfig-2005-20261225    gcc-8.5.0
arc          randconfig-2006-20261225    gcc-9.5.0
arc          randconfig-2007-20261225    gcc-11.5.0
arc          randconfig-2200-20261225    gcc-15.3.0 smatch
arc         randconfig-r2100-20261225    clang-24   cocci
arc         randconfig-r2102-20261225    gcc-13     cocci
arc         randconfig-r2105-20261225    gcc-8.5.0  cocci
arc         randconfig-r2307-20261225    gcc-10.5.0 sparse
arc         randconfig-r2308-20261225    gcc-16.2.0 sparse
arc         randconfig-r2311-20261225    gcc-9.5.0  sparse
arm                      alldefconfig    clang-24
arm                      allyesconfig    clang-24
arm             am200epdkit_defconfig    gcc-16.2.0
arm                 axm55xx_defconfig    clang-24
arm                         defconfig    clang-20
arm               multi_v4t_defconfig    clang-24
arm                mvebu_v7_defconfig    clang-24
arm                 orion5x_defconfig    gcc-16.2.0
arm                  pxa168_defconfig    gcc-16.2.0
arm                  pxa3xx_defconfig    clang-17
arm          randconfig-2000-20261225    gcc-11.5.0
arm          randconfig-2001-20261225    gcc-8.5.0
arm          randconfig-2002-20261225    gcc-11.5.0
arm          randconfig-2003-20261225    clang-24
arm          randconfig-2004-20261225    gcc-11.5.0
arm          randconfig-2005-20261225    gcc-13.5.0
arm          randconfig-2006-20261225    clang-17
arm          randconfig-2200-20261225    gcc-10.5.0 smatch
arm               spear13xx_defconfig    gcc-16.2.0
arm            vt8500_v6_v7_defconfig    gcc-16.2.0
arm64                    allmodconfig    clang-24
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261225    gcc-14.4.0
arm64        randconfig-2001-20261225    clang-24
arm64        randconfig-2002-20261225    gcc-14.4.0
arm64        randconfig-2003-20261225    clang-24
arm64        randconfig-2004-20261225    clang-24
arm64        randconfig-2005-20261225    gcc-8.5.0
arm64        randconfig-2006-20261225    gcc-14.4.0
arm64        randconfig-2200-20261225    clang-24   smatch
arm64       randconfig-r2103-20261225    gcc-8.5.0  cocci
arm64       randconfig-r2105-20261225    gcc-8.5.0  cocci
arm64       randconfig-r2109-20261225    clang-24   cocci
arm64       randconfig-r2111-20261225    gcc-8.5.0  cocci
arm64       randconfig-r2301-20261225    clang-23   sparse
arm64       randconfig-r2308-20261225    gcc-9.5.0  sparse
arm64       randconfig-r2310-20261225    gcc-11.5.0 sparse
arm64       randconfig-r2311-20261225    gcc-16.2.0 sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261225    gcc-16.2.0
csky         randconfig-2001-20261225    gcc-11.5.0
csky         randconfig-2002-20261225    gcc-9.5.0
csky         randconfig-2003-20261225    gcc-15.3.0
csky         randconfig-2200-20261225    gcc-11.5.0 smatch
csky        randconfig-r2104-20261225    gcc-8.5.0  cocci
csky        randconfig-r2105-20261225    gcc-16.2.0 cocci
csky        randconfig-r2109-20261225    clang-21   cocci
csky        randconfig-r2300-20261225    gcc-10.5.0 sparse
csky        randconfig-r2304-20261225    gcc-10.5.0 sparse
csky        randconfig-r2305-20261225    gcc-12.5.0 sparse
csky        randconfig-r2307-20261225    gcc-16.2.0 sparse
hexagon                  allmodconfig    gcc-14
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261225    clang-17
hexagon      randconfig-2001-20261225    clang-24
hexagon      randconfig-2002-20261225    clang-24
hexagon      randconfig-2003-20261225    clang-21
hexagon      randconfig-2200-20261225    clang-21   smatch
hexagon     randconfig-r2102-20261225    clang-19   cocci
hexagon     randconfig-r2108-20261225    clang-23   cocci
hexagon     randconfig-r2306-20261225    clang-24   sparse
hexagon     randconfig-r2308-20261225    clang-21   sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261225    gcc-14
i386         randconfig-2001-20261225    clang-23
i386         randconfig-2002-20261225    clang-23
i386         randconfig-2003-20261225    gcc-14
i386         randconfig-2004-20261225    gcc-14
i386         randconfig-2005-20261225    gcc-14
i386         randconfig-2006-20261225    clang-23
i386         randconfig-2007-20261225    clang-23
i386         randconfig-2008-20261225    clang-23
i386         randconfig-2009-20261225    gcc-13
i386         randconfig-2010-20261225    gcc-14
i386         randconfig-2011-20261225    gcc-14
i386         randconfig-2012-20261225    gcc-14
i386         randconfig-2100-20261225    gcc-14     cocci
i386         randconfig-2101-20261225    clang-23   cocci
i386         randconfig-2102-20261225    gcc-14     cocci
i386         randconfig-2103-20261225    gcc-14     cocci
i386         randconfig-2104-20261225    gcc-14     cocci
i386         randconfig-2105-20261225    gcc-14     cocci
i386         randconfig-2200-20261225    gcc-13     smatch
i386         randconfig-2300-20261225    clang-23   sparse
i386         randconfig-2301-20261225    clang-23   sparse
i386         randconfig-2302-20261225    gcc-14     sparse
i386        randconfig-r2105-20261225    gcc-13     cocci
i386        randconfig-r2106-20261225    gcc-14     cocci
i386        randconfig-r2110-20261225    gcc-14     cocci
i386        randconfig-r2303-20261225    clang-23   sparse
i386        randconfig-r2305-20261225    clang-23   sparse
i386        randconfig-r2310-20261225    gcc-9.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261225    clang-24
loongarch    randconfig-2001-20261225    gcc-16.2.0
loongarch    randconfig-2002-20261225    gcc-16.2.0
loongarch    randconfig-2003-20261225    clang-24
loongarch    randconfig-2200-20261225    gcc-16.2.0 smatch
loongarch   randconfig-r2102-20261225    clang-24   cocci
loongarch   randconfig-r2106-20261225    clang-23   cocci
m68k                     allyesconfig    clang-24
m68k                 apollo_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k         randconfig-2000-20261225    gcc-12.5.0
m68k         randconfig-2001-20261225    gcc-10.5.0
m68k         randconfig-2200-20261225    gcc-8.5.0  smatch
m68k        randconfig-r2103-20261225    clang-24   cocci
m68k        randconfig-r2103-20261225    gcc-15.3.0 cocci
m68k        randconfig-r2300-20261225    clang-23   sparse
m68k        randconfig-r2301-20261225    gcc-8.5.0  sparse
m68k        randconfig-r2306-20261225    gcc-16.2.0 sparse
microblaze               alldefconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261225    gcc-8.5.0
microblaze   randconfig-2001-20261225    gcc-15.3.0
microblaze   randconfig-2200-20261225    gcc-8.5.0  smatch
microblaze  randconfig-r2103-20261225    gcc-11.5.0 cocci
microblaze  randconfig-r2103-20261225    gcc-13     cocci
microblaze  randconfig-r2309-20261225    gcc-9.5.0  sparse
mips                     allmodconfig    gcc-16.2.0
mips                bcm47xx_defconfig    gcc-16.2.0
mips        econet_en751221_defconfig    gcc-16.2.0
mips                  eyeq6_defconfig    clang-24
mips                   mtx1_defconfig    clang-24
mips                omega2p_defconfig    clang-24
mips         randconfig-2000-20261225    gcc-8.5.0
mips         randconfig-2001-20261225    clang-20
mips         randconfig-2002-20261225    gcc-8.5.0
mips         randconfig-2200-20261225    gcc-13.5.0 smatch
mips        randconfig-r2300-20261225    gcc-16.2.0 sparse
mips        randconfig-r2311-20261225    clang-24   sparse
mips                   rs90_defconfig    gcc-16.2.0
nios2                 3c120_defconfig    clang-24
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261225    gcc-11.5.0
nios2        randconfig-2001-20261225    gcc-11.5.0
nios2        randconfig-2002-20261225    gcc-9.5.0
nios2        randconfig-2003-20261225    gcc-8.5.0
nios2        randconfig-2200-20261225    gcc-11.5.0 smatch
nios2       randconfig-r2305-20261225    gcc-8.5.0  sparse
nios2       randconfig-r2309-20261225    gcc-11.5.0 sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261225    gcc-9.5.0
openrisc     randconfig-2001-20261225    gcc-11.5.0
openrisc     randconfig-2002-20261225    gcc-16.2.0
openrisc     randconfig-2200-20261225    gcc-15.3.0 smatch
openrisc    randconfig-r2104-20261225    gcc-16.2.0 cocci
openrisc    randconfig-r2109-20261225    gcc-16.2.0 cocci
openrisc    randconfig-r2309-20261225    gcc-16.2.0 sparse
openrisc    randconfig-r2310-20261225    gcc-16.2.0 sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261225    gcc-8.5.0
parisc       randconfig-2001-20261225    gcc-13.5.0
parisc       randconfig-2002-20261225    gcc-8.5.0
parisc       randconfig-2003-20261225    gcc-8.5.0
parisc       randconfig-2200-20261225    gcc-8.5.0  smatch
parisc      randconfig-r2100-20261225    gcc-13     cocci
parisc      randconfig-r2101-20261225    gcc-8.5.0  cocci
parisc      randconfig-r2111-20261225    clang-20   cocci
parisc      randconfig-r2303-20261225    clang-24   sparse
parisc      randconfig-r2306-20261225    gcc-8.5.0  sparse
parisc      randconfig-r2309-20261225    gcc-16.2.0 sparse
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc         canyonlands_defconfig    clang-24
powerpc           currituck_defconfig    gcc-16.2.0
powerpc            gamecube_defconfig    clang-20
powerpc           lite5200b_defconfig    clang-17
powerpc           lite5200b_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-24
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261225    clang-17
powerpc      randconfig-2001-20261225    clang-24
powerpc      randconfig-2002-20261225    clang-19
powerpc      randconfig-2003-20261225    gcc-8.5.0
powerpc      randconfig-2004-20261225    clang-24
powerpc      randconfig-2200-20261225    gcc-8.5.0  smatch
powerpc     randconfig-r2102-20261225    gcc-8.5.0  cocci
powerpc     randconfig-r2301-20261225    gcc-8.5.0  sparse
powerpc     randconfig-r2304-20261225    clang-23   sparse
powerpc             tqm8560_defconfig    gcc-16.2.0
powerpc                warp_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261225    clang-24
powerpc64    randconfig-2001-20261225    gcc-8.5.0
powerpc64    randconfig-2002-20261225    clang-24
powerpc64    randconfig-2003-20261225    clang-17
powerpc64    randconfig-2004-20261225    gcc-10.5.0
powerpc64    randconfig-2200-20261225    gcc-16.2.0 smatch
powerpc64   randconfig-r2101-20261225    gcc-10.5.0 cocci
powerpc64   randconfig-r2300-20261225    clang-24   sparse
powerpc64   randconfig-r2302-20261225    clang-23   sparse
powerpc64   randconfig-r2306-20261225    gcc-16.2.0 sparse
powerpc64   randconfig-r2306-20261225    gcc-9.5.0  sparse
powerpc64   randconfig-r2307-20261225    gcc-9.5.0  sparse
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv            nommu_k210_defconfig    clang-19
riscv        randconfig-2000-20261225    clang-24
riscv        randconfig-2001-20261225    gcc-14.4.0
riscv        randconfig-2002-20261225    gcc-12.5.0
riscv        randconfig-2003-20261225    clang-17
riscv        randconfig-2004-20261225    gcc-12.5.0
riscv        randconfig-2005-20261225    clang-17
riscv        randconfig-2006-20261225    gcc-8.5.0
riscv        randconfig-2007-20261225    clang-24
riscv        randconfig-2200-20261225    clang-17   smatch
riscv       randconfig-r2104-20261225    gcc-13     cocci
riscv       randconfig-r2111-20261225    clang-21   cocci
s390                     alldefconfig    gcc-16.2.0
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20261225    clang-23
s390         randconfig-2001-20261225    clang-24
s390         randconfig-2002-20261225    gcc-12.5.0
s390         randconfig-2003-20261225    clang-24
s390         randconfig-2004-20261225    clang-23
s390         randconfig-2005-20261225    gcc-10.5.0
s390         randconfig-2006-20261225    clang-24
s390         randconfig-2007-20261225    gcc-8.5.0
s390         randconfig-2200-20261225    clang-21   smatch
s390        randconfig-r2109-20261225    clang-20   cocci
s390        randconfig-r2302-20261225    gcc-8.5.0  sparse
s390        randconfig-r2303-20261225    clang-19   sparse
s390        randconfig-r2304-20261225    clang-23   sparse
s390        randconfig-r2307-20261225    gcc-16.2.0 sparse
s390        randconfig-r2308-20261225    gcc-16.2.0 sparse
sh                       alldefconfig    gcc-16.2.0
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                          defconfig    gcc-16.2.0
sh                edosk7705_defconfig    gcc-16.2.0
sh           randconfig-2000-20261225    gcc-13.5.0
sh           randconfig-2001-20261225    gcc-15.3.0
sh           randconfig-2002-20261225    gcc-13.5.0
sh           randconfig-2003-20261225    gcc-11.5.0
sh           randconfig-2004-20261225    gcc-9.5.0
sh           randconfig-2005-20261225    gcc-11.5.0
sh           randconfig-2006-20261225    gcc-16.2.0
sh           randconfig-2007-20261225    gcc-16.2.0
sh           randconfig-2200-20261225    gcc-16.2.0 smatch
sh          randconfig-r2107-20261225    gcc-16.2.0 cocci
sh          randconfig-r2108-20261225    clang-20   cocci
sh          randconfig-r2110-20261225    clang-20   cocci
sh          randconfig-r2305-20261225    clang-24   sparse
sh          randconfig-r2310-20261225    gcc-16.2.0 sparse
sh                  rsk7203_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261225    gcc-16.2.0
sparc        randconfig-2001-20261225    gcc-15.3.0
sparc        randconfig-2002-20261225    gcc-13.5.0
sparc        randconfig-2003-20261225    gcc-8.5.0
sparc        randconfig-2200-20261225    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261225    gcc-8.5.0  cocci
sparc       randconfig-r2111-20261225    gcc-8.5.0  cocci
sparc       randconfig-r2311-20261225    gcc-16.2.0 sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261225    gcc-16.2.0
sparc64      randconfig-2001-20261225    clang-21
sparc64      randconfig-2002-20261225    clang-20
sparc64      randconfig-2003-20261225    clang-20
sparc64      randconfig-2200-20261225    clang-24   smatch
sparc64     randconfig-r2101-20261225    clang-24   cocci
sparc64     randconfig-r2107-20261225    clang-20   cocci
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261225    clang-24
um           randconfig-2001-20261225    gcc-14
um           randconfig-2002-20261225    gcc-14
um           randconfig-2003-20261225    gcc-14
um           randconfig-2200-20261225    clang-24   smatch
um          randconfig-r2101-20261225    gcc-13     cocci
um          randconfig-r2105-20261225    clang-24   cocci
um          randconfig-r2106-20261225    clang-21   cocci
um          randconfig-r2107-20261225    clang-21   cocci
um          randconfig-r2301-20261225    clang-24   sparse
um          randconfig-r2303-20261225    clang-23   sparse
um                   x86_64_defconfig    clang-24
x86_64                    allnoconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261225    gcc-14
x86_64       randconfig-2001-20261225    clang-23
x86_64       randconfig-2002-20261225    clang-23
x86_64       randconfig-2003-20261225    gcc-13
x86_64       randconfig-2004-20261225    clang-23
x86_64       randconfig-2005-20261225    clang-23
x86_64       randconfig-2006-20261225    gcc-14
x86_64       randconfig-2007-20261225    gcc-14
x86_64       randconfig-2008-20261225    gcc-13
x86_64       randconfig-2009-20261225    clang-23
x86_64       randconfig-2010-20261225    clang-23
x86_64       randconfig-2011-20261225    clang-23
x86_64       randconfig-2100-20261225    clang-23   cocci
x86_64       randconfig-2101-20261225    clang-23   cocci
x86_64       randconfig-2102-20261225    gcc-14     cocci
x86_64       randconfig-2103-20261225    clang-23   cocci
x86_64       randconfig-2104-20261225    clang-23   cocci
x86_64       randconfig-2105-20261225    clang-23   cocci
x86_64       randconfig-2200-20261225    clang-23   smatch
x86_64       randconfig-2300-20261225    clang-23   sparse
x86_64       randconfig-2301-20261225    gcc-14     sparse
x86_64       randconfig-2302-20261225    gcc-14     sparse
x86_64      randconfig-r2110-20261225    clang-21   cocci
x86_64      randconfig-r2302-20261225    clang-23   sparse
x86_64      randconfig-r2302-20261225    clang-24   sparse
x86_64      randconfig-r2304-20261225    clang-24   sparse
x86_64      randconfig-r2307-20261225    clang-23   sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                   alldefconfig    gcc-16.2.0
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa       randconfig-2000-20261225    gcc-15.3.0
xtensa       randconfig-2001-20261225    gcc-8.5.0
xtensa       randconfig-2002-20261225    gcc-8.5.0
xtensa       randconfig-2003-20261225    gcc-9.5.0
xtensa       randconfig-2200-20261225    gcc-8.5.0  smatch
xtensa      randconfig-r2104-20261225    gcc-14.4.0 cocci
xtensa      randconfig-r2108-20261225    gcc-14.4.0 cocci
xtensa      randconfig-r2308-20261225    gcc-8.5.0  sparse
xtensa      randconfig-r2311-20261225    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
