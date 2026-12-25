Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186689;
	b=1dKCO3J8vY57uarok15VPhNMuJKUlaPm6gt4RyGhaFjiuXjpaPCMCkoRalpno+NCGvIL
	 P6zxIbj+0/RQfUHS17YybcgsMexlzOZZ8YGEsBxMgUtN5oHVGGbkJUK4Qp4kyuMcS5zIg
	 9YW4ciG/k7GORkthnAaZ9sN2y5dI7MNUgeYWJ4IwFhyuKRn0l4Xk81WAvHQHHMQ6Jt1Z6
	 gY9T3irCw6SF3TrDZY/MBK0SxpUNxY+1aLJfjtGxcbbWvtJFupmw2+SGXKWQ46T+BjDfE
	 sAg7dULDTxjx1e4gZBQWmsM7Tl8G6UZpEYd+hAYmQxCBN+QqKVvM4HKwPt/mP1uybGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8VQHcz9eBUIKkuPHlNrRSmfAjcythjdbFmTZNjq5Vxo=;
	b=tJ5ARkSef5tjNG2qOZ2O9LnEFzu4b4ZxYd6cHmV9+Db9M4o9Itah37aM5B9H+VVqZofU
	 TUXT8dqJjxaZ61DXdrBDI4CHvIRjqVEvtMNsf2s7/Py1Ag3jilXjiYCc+jNREoZMP4aE3
	 rQOZs5tCRYdCVYPTXLbgiu1pOSbU/RI98lqNTaBfHhjwWQm9oIa9wAnBhx/O/Nxi2q6bS
	 v1bw8KL8sGGiLvdXd52jXJCIFACbMjdu6x+gfoA3sYo77qhtT19Nq1Y5NPLGo03GZbFoG
	 2Z9s9QkKeoTnv3M+JHsVgtNLqblwOaaXODCmpN7nGhmN8t0IQjkYFgTR7wucJJvuysA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0PbA2cV;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D3C606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 08:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f0PbA2cV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798186688; x=1829722688;
  h=date:from:to:cc:subject:message-id;
  bh=8VQHcz9eBUIKkuPHlNrRSmfAjcythjdbFmTZNjq5Vxo=;
  b=f0PbA2cV4czfiOtWhHREQeXnuDAR4HgXSaC0TFoORjEHrETtoV6g21oV
   2TyR0VJeZGbbAtrwxqXp5TdVORTda3Asp9XiqTmIEeQbTSl9mCbRxEFSn
   VD9ayS5oU3hYZIyOOCY+SBukBxFUye7DiRpUQ8FMRhzZsF2aVsWCMqyI1
   1e0acalLQcs7nvfFK2wmoDtoSDDfjt1ZFH0YTgHnDeJmPEtMxZ/GctfIa
   9w+VYVTjAs2SYiNHblTwOgTzUyRvNjFupHvwHOfJOy8qhHkkotzlt0h0P
   9MSj2YT6VW+Ks9NzA7ExLQGGkTQkQcjMbRIU3H3Vw3U5SdG+Sx4qUtMae
   A==;
X-CSE-ConnectionGUID: T44f44BLS12baXjW5bTI9Q==
X-CSE-MsgGUID: qDYRTrMyQI21Hj8LYZjuZA==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7244181"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7244181"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 00:18:08 -0800
X-CSE-ConnectionGUID: 9yhLRX/sRYS+Tei57ApIGw==
X-CSE-MsgGUID: Gi0ix3LjSWOaPuWDN6UJAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="11272978"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 25 Dec 2026 00:18:07 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh0V2-000000009jg-1XvY;
	Fri, 25 Dec 2026 08:18:04 +0000
Date: Fri, 25 Dec 2026 16:18:03 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:for-linus] BUILD SUCCESS
 5dc4958ddcfbc9aab02dc9852bd36cda4d149514
Message-ID: <20261225161803.VUbcq9xH-lkp@intel.com>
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
branch HEAD: 5dc4958ddcfbc9aab02dc9852bd36cda4d149514  Merge branch 'next' into for-linus

elapsed time: 1491m

configs tested: 454
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allyesconfig    gcc-14
alpha                        defconfig    clang-22
alpha         randconfig-2000-20261224    gcc-10.5.0
alpha         randconfig-2000-20261225    gcc-15.3.0
alpha         randconfig-2001-20261224    gcc-10.5.0
alpha         randconfig-2001-20261225    gcc-15.3.0
alpha         randconfig-2200-20261224    gcc-10.5.0 smatch
alpha         randconfig-2200-20261225    gcc-11.5.0 smatch
alpha        randconfig-r2107-20261224    gcc-8.5.0  cocci
alpha        randconfig-r2305-20261224    gcc-14.4.0 sparse
alpha        randconfig-r2310-20261225    gcc-14     sparse
arc                       allmodconfig    clang-24
arc                       allyesconfig    clang-24
arc                          defconfig    clang-22
arc           randconfig-2000-20261224    gcc-8.5.0
arc           randconfig-2000-20261225    gcc-8.5.0
arc           randconfig-2001-20261224    gcc-8.5.0
arc           randconfig-2001-20261225    gcc-8.5.0
arc           randconfig-2002-20261224    gcc-8.5.0
arc           randconfig-2002-20261225    gcc-8.5.0
arc           randconfig-2003-20261224    gcc-8.5.0
arc           randconfig-2003-20261225    gcc-8.5.0
arc           randconfig-2004-20261224    gcc-8.5.0
arc           randconfig-2004-20261225    gcc-8.5.0
arc           randconfig-2005-20261224    gcc-8.5.0
arc           randconfig-2005-20261225    gcc-8.5.0
arc           randconfig-2006-20261224    gcc-12.5.0
arc           randconfig-2006-20261225    clang-17
arc           randconfig-2007-20261224    gcc-8.5.0
arc           randconfig-2007-20261225    clang-17
arc           randconfig-2200-20261224    gcc-14.4.0 smatch
arc           randconfig-2200-20261225    gcc-15.3.0 smatch
arc          randconfig-r2103-20261225    gcc-11.5.0 cocci
arc                    tb10x_defconfig    gcc-16.2.0
arm                       allyesconfig    clang-24
arm                aspeed_g4_defconfig    gcc-16.2.0
arm                          defconfig    clang-22
arm                   ep93xx_defconfig    clang-24
arm                   ep93xx_defconfig    gcc-16.2.0
arm                multi_v4t_defconfig    gcc-16.2.0
arm                 mvebu_v5_defconfig    gcc-16.2.0
arm           randconfig-2000-20261224    gcc-8.5.0
arm           randconfig-2000-20261225    gcc-14.4.0
arm           randconfig-2001-20261224    gcc-8.5.0
arm           randconfig-2001-20261225    gcc-14.4.0
arm           randconfig-2002-20261224    gcc-8.5.0
arm           randconfig-2002-20261225    gcc-14.4.0
arm           randconfig-2003-20261224    gcc-8.5.0
arm           randconfig-2003-20261225    clang-17
arm           randconfig-2004-20261224    gcc-8.5.0
arm           randconfig-2004-20261225    clang-17
arm           randconfig-2005-20261224    clang-24
arm           randconfig-2005-20261225    clang-17
arm           randconfig-2006-20261224    clang-17
arm           randconfig-2006-20261225    clang-17
arm           randconfig-2200-20261224    clang-17   smatch
arm           randconfig-2200-20261225    gcc-10.5.0 smatch
arm          randconfig-r2100-20261225    gcc-11.5.0 cocci
arm          randconfig-r2102-20261225    gcc-11.5.0 cocci
arm          randconfig-r2110-20261225    gcc-15.3.0 cocci
arm                 realview_defconfig    gcc-16.2.0
arm64                        defconfig    clang-22
arm64         randconfig-2000-20261224    gcc-8.5.0
arm64         randconfig-2000-20261225    gcc-14.4.0
arm64         randconfig-2001-20261224    gcc-8.5.0
arm64         randconfig-2001-20261225    gcc-14.4.0
arm64         randconfig-2002-20261224    gcc-8.5.0
arm64         randconfig-2002-20261225    gcc-14.4.0
arm64         randconfig-2003-20261224    gcc-14.4.0
arm64         randconfig-2003-20261225    gcc-15.3.0
arm64         randconfig-2004-20261224    gcc-14.4.0
arm64         randconfig-2004-20261225    gcc-15.3.0
arm64         randconfig-2005-20261224    gcc-14.4.0
arm64         randconfig-2005-20261225    gcc-15.3.0
arm64         randconfig-2006-20261224    gcc-14.4.0
arm64         randconfig-2006-20261225    gcc-15.3.0
arm64         randconfig-2200-20261224    gcc-8.5.0  smatch
arm64         randconfig-2200-20261225    clang-24   smatch
csky                         defconfig    clang-22
csky                         defconfig    gcc-16.2.0
csky          randconfig-2000-20261224    gcc-12.5.0
csky          randconfig-2000-20261225    gcc-8.5.0
csky          randconfig-2001-20261224    gcc-12.5.0
csky          randconfig-2001-20261225    gcc-8.5.0
csky          randconfig-2002-20261224    gcc-14.4.0
csky          randconfig-2002-20261225    gcc-15.3.0
csky          randconfig-2003-20261224    gcc-14.4.0
csky          randconfig-2003-20261225    gcc-15.3.0
csky          randconfig-2200-20261224    gcc-14.4.0 smatch
csky          randconfig-2200-20261225    gcc-11.5.0 smatch
csky         randconfig-r2104-20261225    gcc-11.5.0 cocci
csky         randconfig-r2310-20261224    gcc-14     sparse
hexagon                   allmodconfig    gcc-14
hexagon                      defconfig    clang-22
hexagon       randconfig-2000-20261224    gcc-12.5.0
hexagon       randconfig-2000-20261225    gcc-8.5.0
hexagon       randconfig-2001-20261224    gcc-12.5.0
hexagon       randconfig-2001-20261225    gcc-8.5.0
hexagon       randconfig-2002-20261224    gcc-11.5.0
hexagon       randconfig-2002-20261225    gcc-8.5.0
hexagon       randconfig-2003-20261224    gcc-11.5.0
hexagon       randconfig-2003-20261225    gcc-8.5.0
hexagon       randconfig-2200-20261224    clang-24   smatch
hexagon       randconfig-2200-20261225    clang-21   smatch
hexagon      randconfig-r2104-20261225    clang-24   cocci
hexagon      randconfig-r2108-20261225    gcc-14     cocci
i386                      allmodconfig    gcc-14
i386                      allyesconfig    gcc-14
i386                         defconfig    clang-22
i386          randconfig-2000-20261224    gcc-14
i386          randconfig-2000-20261225    gcc-14
i386          randconfig-2001-20261224    gcc-14
i386          randconfig-2001-20261225    gcc-14
i386          randconfig-2002-20261224    gcc-14
i386          randconfig-2002-20261225    gcc-14
i386          randconfig-2003-20261224    gcc-14
i386          randconfig-2003-20261225    gcc-14
i386          randconfig-2004-20261224    gcc-14
i386          randconfig-2004-20261225    gcc-14
i386          randconfig-2005-20261224    gcc-14
i386          randconfig-2005-20261225    gcc-14
i386          randconfig-2006-20261224    clang-23
i386          randconfig-2006-20261225    gcc-14
i386          randconfig-2007-20261224    clang-23
i386          randconfig-2007-20261225    gcc-14
i386          randconfig-2008-20261224    clang-23
i386          randconfig-2008-20261225    gcc-14
i386          randconfig-2009-20261224    clang-23
i386          randconfig-2009-20261225    gcc-14
i386          randconfig-2010-20261224    clang-23
i386          randconfig-2010-20261225    gcc-14
i386          randconfig-2011-20261224    clang-23
i386          randconfig-2011-20261225    gcc-14
i386          randconfig-2012-20261224    clang-23
i386          randconfig-2012-20261225    gcc-14
i386          randconfig-2100-20261224    clang-23   cocci
i386          randconfig-2101-20261224    clang-23   cocci
i386          randconfig-2102-20261224    clang-23   cocci
i386          randconfig-2103-20261224    clang-23   cocci
i386          randconfig-2104-20261224    clang-23   cocci
i386          randconfig-2105-20261224    clang-23   cocci
i386          randconfig-2200-20261224    gcc-14     smatch
i386          randconfig-2200-20261225    gcc-13     smatch
i386          randconfig-2300-20261224    clang-23   sparse
i386          randconfig-2300-20261225    gcc-14     sparse
i386          randconfig-2301-20261224    clang-23   sparse
i386          randconfig-2301-20261225    gcc-14     sparse
i386          randconfig-2302-20261224    clang-23   sparse
i386          randconfig-2302-20261225    gcc-14     sparse
i386         randconfig-r2307-20261225    gcc-14     sparse
loongarch                 alldefconfig    gcc-16.2.0
loongarch                 allmodconfig    clang-24
loongarch                    defconfig    gcc-16.2.0
loongarch     randconfig-2000-20261224    gcc-12.5.0
loongarch     randconfig-2001-20261224    gcc-12.5.0
loongarch     randconfig-2002-20261224    gcc-11.5.0
loongarch     randconfig-2002-20261225    gcc-8.5.0
loongarch     randconfig-2003-20261224    gcc-11.5.0
loongarch     randconfig-2003-20261225    gcc-8.5.0
loongarch     randconfig-2200-20261224    clang-24   smatch
loongarch     randconfig-2200-20261225    gcc-16.2.0 smatch
loongarch    randconfig-r2107-20261225    gcc-14     cocci
loongarch    randconfig-r2111-20261224    clang-24   cocci
loongarch    randconfig-r2111-20261225    gcc-14     cocci
loongarch    randconfig-r2306-20261225    gcc-14     sparse
m68k                      allyesconfig    clang-24
m68k                         defconfig    gcc-16.2.0
m68k                   hp300_defconfig    gcc-16.2.0
m68k                 m5407c3_defconfig    gcc-16.2.0
m68k          randconfig-2000-20261224    gcc-10.5.0
m68k          randconfig-2000-20261225    gcc-15.3.0
m68k          randconfig-2001-20261224    gcc-10.5.0
m68k          randconfig-2001-20261225    gcc-15.3.0
m68k          randconfig-2200-20261224    gcc-15.3.0 smatch
m68k          randconfig-2200-20261225    gcc-8.5.0  smatch
m68k         randconfig-r2109-20261225    gcc-14     cocci
m68k         randconfig-r2110-20261225    gcc-14     cocci
m68k                    virt_defconfig    gcc-16.2.0
microblaze                   defconfig    gcc-16.2.0
microblaze    randconfig-2000-20261224    gcc-10.5.0
microblaze    randconfig-2000-20261225    gcc-15.3.0
microblaze    randconfig-2001-20261224    gcc-10.5.0
microblaze    randconfig-2001-20261225    gcc-15.3.0
microblaze    randconfig-2200-20261224    gcc-14.4.0 smatch
microblaze    randconfig-2200-20261225    gcc-8.5.0  smatch
microblaze   randconfig-r2100-20261224    gcc-13.5.0 cocci
microblaze   randconfig-r2102-20261225    clang-24   cocci
microblaze   randconfig-r2107-20261225    gcc-15.3.0 cocci
microblaze   randconfig-r2311-20261224    gcc-14     sparse
mips                    ci20_defconfig    clang-23
mips               maltaaprp_defconfig    gcc-16.2.0
mips                    mtx1_defconfig    gcc-16.2.0
mips          randconfig-2000-20261225    gcc-16.2.0
mips          randconfig-2001-20261225    gcc-16.2.0
mips          randconfig-2002-20261225    gcc-16.2.0
mips          randconfig-2200-20261224    gcc-12.5.0 smatch
mips          randconfig-2200-20261225    gcc-13.5.0 smatch
mips         randconfig-r2101-20261225    clang-24   cocci
mips                   rm200_defconfig    gcc-16.2.0
nios2                     allmodconfig    gcc-16.2.0
nios2                      allnoconfig    gcc-16.2.0
nios2                        defconfig    gcc-16.2.0
nios2         randconfig-2000-20261224    gcc-12.5.0
nios2         randconfig-2001-20261224    gcc-12.5.0
nios2         randconfig-2002-20261224    gcc-11.5.0
nios2         randconfig-2002-20261225    gcc-8.5.0
nios2         randconfig-2003-20261224    gcc-11.5.0
nios2         randconfig-2003-20261225    gcc-8.5.0
nios2         randconfig-2200-20261224    gcc-10.5.0 smatch
nios2         randconfig-2200-20261225    gcc-11.5.0 smatch
nios2        randconfig-r2103-20261224    gcc-13.5.0 cocci
nios2        randconfig-r2106-20261225    gcc-15.3.0 cocci
nios2        randconfig-r2109-20261225    clang-20   cocci
nios2        randconfig-r2303-20261224    gcc-14.4.0 sparse
openrisc                  allmodconfig    gcc-16.2.0
openrisc                   allnoconfig    gcc-16.2.0
openrisc                     defconfig    gcc-16.2.0
openrisc      randconfig-2000-20261225    gcc-16.2.0
openrisc      randconfig-2001-20261225    gcc-16.2.0
openrisc      randconfig-2002-20261225    gcc-16.2.0
openrisc      randconfig-2200-20261224    gcc-14.4.0 smatch
openrisc      randconfig-2200-20261225    gcc-15.3.0 smatch
openrisc     randconfig-r2106-20261224    gcc-11.5.0 cocci
openrisc     randconfig-r2108-20261225    gcc-15.3.0 cocci
openrisc     randconfig-r2308-20261224    gcc-14     sparse
parisc                     allnoconfig    gcc-16.2.0
parisc                       defconfig    gcc-16.2.0
parisc         generic-32bit_defconfig    gcc-16.2.0
parisc        randconfig-2000-20261224    gcc-12.5.0
parisc        randconfig-2001-20261224    gcc-12.5.0
parisc        randconfig-2002-20261225    gcc-10.5.0
parisc        randconfig-2003-20261225    gcc-10.5.0
parisc        randconfig-2200-20261224    gcc-12.5.0 smatch
parisc        randconfig-2200-20261225    gcc-8.5.0  smatch
parisc       randconfig-r2101-20261225    gcc-11.5.0 cocci
parisc       randconfig-r2109-20261225    gcc-15.3.0 cocci
parisc64                     defconfig    gcc-16.2.0
powerpc                    allnoconfig    gcc-16.2.0
powerpc               bamboo_defconfig    gcc-16.2.0
powerpc                   g5_defconfig    gcc-16.2.0
powerpc               katmai_defconfig    gcc-16.2.0
powerpc              kmeter1_defconfig    gcc-16.2.0
powerpc          mpc832x_rdb_defconfig    gcc-16.2.0
powerpc               ppc6xx_defconfig    gcc-16.2.0
powerpc       randconfig-2000-20261225    clang-24
powerpc       randconfig-2001-20261225    clang-24
powerpc       randconfig-2002-20261225    clang-24
powerpc       randconfig-2003-20261225    gcc-10.5.0
powerpc       randconfig-2004-20261225    gcc-10.5.0
powerpc       randconfig-2200-20261224    gcc-15.3.0 smatch
powerpc       randconfig-2200-20261225    gcc-8.5.0  smatch
powerpc      randconfig-r2108-20261224    clang-24   cocci
powerpc      randconfig-r2108-20261225    clang-20   cocci
powerpc      randconfig-r2110-20261224    clang-23   cocci
powerpc      randconfig-r2111-20261225    gcc-15.3.0 cocci
powerpc64     randconfig-2000-20261225    clang-24
powerpc64     randconfig-2001-20261225    clang-24
powerpc64     randconfig-2002-20261225    clang-24
powerpc64     randconfig-2003-20261225    gcc-10.5.0
powerpc64     randconfig-2004-20261225    gcc-10.5.0
powerpc64     randconfig-2200-20261224    clang-24   smatch
powerpc64     randconfig-2200-20261225    gcc-16.2.0 smatch
riscv                     allmodconfig    clang-24
riscv                      allnoconfig    gcc-16.2.0
riscv                     allyesconfig    clang-24
riscv                        defconfig    clang-19
riscv                        defconfig    clang-19
riscv             nommu_virt_defconfig    gcc-16.2.0
riscv         randconfig-2000-20261224    gcc-8.5.0
riscv         randconfig-2000-20261225    clang-17
riscv         randconfig-2001-20261224    gcc-8.5.0
riscv         randconfig-2001-20261225    clang-17
riscv         randconfig-2002-20261224    gcc-8.5.0
riscv         randconfig-2002-20261225    clang-17
riscv         randconfig-2003-20261224    gcc-8.5.0
riscv         randconfig-2003-20261225    clang-17
riscv         randconfig-2004-20261224    gcc-8.5.0
riscv         randconfig-2004-20261225    clang-17
riscv         randconfig-2005-20261224    gcc-8.5.0
riscv         randconfig-2005-20261225    clang-17
riscv         randconfig-2006-20261224    gcc-10.5.0
riscv         randconfig-2006-20261225    gcc-16.2.0
riscv         randconfig-2007-20261224    gcc-10.5.0
riscv         randconfig-2007-20261225    gcc-16.2.0
riscv         randconfig-2200-20261224    gcc-8.5.0  smatch
riscv         randconfig-2200-20261225    clang-17   smatch
riscv        randconfig-r2106-20261225    clang-20   cocci
riscv        randconfig-r2109-20261224    gcc-13.5.0 cocci
riscv        randconfig-r2301-20261224    gcc-14.4.0 sparse
riscv        randconfig-r2302-20261224    gcc-14.4.0 sparse
riscv        randconfig-r2309-20261224    gcc-14     sparse
s390                       allnoconfig    gcc-16.2.0
s390                         defconfig    clang-23
s390          randconfig-2000-20261224    gcc-13.5.0
s390          randconfig-2000-20261225    gcc-10.5.0
s390          randconfig-2001-20261224    gcc-11.5.0
s390          randconfig-2001-20261225    gcc-10.5.0
s390          randconfig-2002-20261224    gcc-9.5.0
s390          randconfig-2002-20261225    gcc-10.5.0
s390          randconfig-2003-20261224    clang-24
s390          randconfig-2003-20261225    gcc-10.5.0
s390          randconfig-2004-20261224    clang-24
s390          randconfig-2004-20261225    gcc-10.5.0
s390          randconfig-2005-20261224    gcc-8.5.0
s390          randconfig-2005-20261225    gcc-10.5.0
s390          randconfig-2006-20261224    gcc-10.5.0
s390          randconfig-2006-20261225    gcc-16.2.0
s390          randconfig-2007-20261224    gcc-10.5.0
s390          randconfig-2007-20261225    gcc-16.2.0
s390          randconfig-2200-20261224    gcc-11.5.0 smatch
s390          randconfig-2200-20261225    clang-21   smatch
s390         randconfig-r2100-20261225    clang-24   cocci
s390         randconfig-r2110-20261225    clang-20   cocci
s390         randconfig-r2308-20261225    gcc-14     sparse
sh                        allmodconfig    gcc-14
sh                         allnoconfig    gcc-16.2.0
sh                           defconfig    clang-24
sh          kfr2r09-romimage_defconfig    gcc-16.2.0
sh              magicpanelr2_defconfig    gcc-16.2.0
sh                     migor_defconfig    gcc-16.2.0
sh                   polaris_defconfig    gcc-16.2.0
sh            randconfig-2000-20261224    gcc-10.5.0
sh            randconfig-2000-20261225    gcc-11.5.0
sh            randconfig-2001-20261224    gcc-10.5.0
sh            randconfig-2001-20261225    gcc-11.5.0
sh            randconfig-2002-20261224    gcc-10.5.0
sh            randconfig-2002-20261225    gcc-11.5.0
sh            randconfig-2003-20261224    gcc-10.5.0
sh            randconfig-2003-20261225    gcc-11.5.0
sh            randconfig-2004-20261224    gcc-10.5.0
sh            randconfig-2004-20261225    gcc-11.5.0
sh            randconfig-2005-20261224    gcc-10.5.0
sh            randconfig-2005-20261225    gcc-11.5.0
sh            randconfig-2006-20261224    gcc-10.5.0
sh            randconfig-2006-20261225    gcc-16.2.0
sh            randconfig-2007-20261224    gcc-10.5.0
sh            randconfig-2007-20261225    gcc-16.2.0
sh            randconfig-2200-20261224    gcc-16.2.0 smatch
sh            randconfig-2200-20261225    gcc-16.2.0 smatch
sh           randconfig-r2105-20261224    gcc-13.5.0 cocci
sh           randconfig-r2300-20261224    gcc-14.4.0 sparse
sh               rts7751r2d1_defconfig    gcc-16.2.0
sh                    se7750_defconfig    gcc-16.2.0
sh                    sh2007_defconfig    gcc-16.2.0
sh                 sh7757lcr_defconfig    gcc-16.2.0
sparc                      allnoconfig    gcc-16.2.0
sparc                        defconfig    gcc-16.2.0
sparc         randconfig-2000-20261224    clang-19
sparc         randconfig-2000-20261225    gcc-14
sparc         randconfig-2001-20261224    clang-19
sparc         randconfig-2001-20261225    gcc-14
sparc         randconfig-2002-20261224    gcc-16.2.0
sparc         randconfig-2002-20261225    gcc-9.5.0
sparc         randconfig-2003-20261224    gcc-16.2.0
sparc         randconfig-2003-20261225    gcc-9.5.0
sparc         randconfig-2200-20261224    gcc-8.5.0  smatch
sparc         randconfig-2200-20261225    gcc-15.3.0 smatch
sparc        randconfig-r2104-20261224    gcc-13.5.0 cocci
sparc        randconfig-r2105-20261225    gcc-11.5.0 cocci
sparc        randconfig-r2111-20261225    clang-20   cocci
sparc        randconfig-r2304-20261224    gcc-14.4.0 sparse
sparc        randconfig-r2307-20261224    gcc-14     sparse
sparc64                   allmodconfig    gcc-16.2.0
sparc64                      defconfig    clang-24
sparc64       randconfig-2000-20261224    clang-19
sparc64       randconfig-2000-20261225    gcc-14
sparc64       randconfig-2001-20261224    clang-19
sparc64       randconfig-2001-20261225    gcc-14
sparc64       randconfig-2002-20261224    gcc-16.2.0
sparc64       randconfig-2002-20261225    gcc-9.5.0
sparc64       randconfig-2003-20261224    gcc-16.2.0
sparc64       randconfig-2003-20261225    gcc-9.5.0
sparc64       randconfig-2200-20261224    gcc-8.5.0  smatch
sparc64       randconfig-2200-20261225    clang-24   smatch
sparc64      randconfig-r2103-20261225    clang-24   cocci
sparc64      randconfig-r2107-20261225    clang-20   cocci
um                         allnoconfig    gcc-16.2.0
um                        allyesconfig    gcc-14
um                           defconfig    clang-24
um                      i386_defconfig    clang-24
um            randconfig-2000-20261224    clang-19
um            randconfig-2000-20261225    gcc-14
um            randconfig-2001-20261224    clang-19
um            randconfig-2001-20261225    gcc-14
um            randconfig-2002-20261224    gcc-16.2.0
um            randconfig-2002-20261225    gcc-9.5.0
um            randconfig-2003-20261224    gcc-16.2.0
um            randconfig-2003-20261225    gcc-9.5.0
um            randconfig-2200-20261224    clang-23   smatch
um            randconfig-2200-20261225    clang-24   smatch
um           randconfig-r2105-20261225    clang-24   cocci
um           randconfig-r2106-20261225    gcc-14     cocci
um           randconfig-r2306-20261224    gcc-14     sparse
um           randconfig-r2311-20261225    gcc-14     sparse
um                    x86_64_defconfig    clang-24
x86_64                     allnoconfig    gcc-16.2.0
x86_64                       defconfig    clang-24
x86_64                           kexec    gcc-14
x86_64        randconfig-2000-20261225    clang-23
x86_64        randconfig-2001-20261225    clang-23
x86_64        randconfig-2002-20261225    clang-23
x86_64        randconfig-2003-20261225    clang-23
x86_64        randconfig-2004-20261225    clang-23
x86_64        randconfig-2005-20261225    clang-23
x86_64        randconfig-2006-20261224    clang-23
x86_64        randconfig-2007-20261224    clang-23
x86_64        randconfig-2008-20261224    clang-23
x86_64        randconfig-2009-20261224    clang-23
x86_64        randconfig-2010-20261224    clang-23
x86_64        randconfig-2011-20261224    clang-23
x86_64        randconfig-2100-20261224    gcc-14     cocci
x86_64        randconfig-2100-20261225    clang-23   cocci
x86_64        randconfig-2101-20261224    gcc-14     cocci
x86_64        randconfig-2101-20261225    clang-23   cocci
x86_64        randconfig-2102-20261224    gcc-14     cocci
x86_64        randconfig-2102-20261225    clang-23   cocci
x86_64        randconfig-2103-20261224    gcc-14     cocci
x86_64        randconfig-2103-20261225    clang-23   cocci
x86_64        randconfig-2104-20261224    gcc-14     cocci
x86_64        randconfig-2104-20261225    clang-23   cocci
x86_64        randconfig-2105-20261224    gcc-14     cocci
x86_64        randconfig-2105-20261225    clang-23   cocci
x86_64        randconfig-2200-20261224    gcc-12     smatch
x86_64        randconfig-2200-20261225    clang-23   smatch
x86_64        randconfig-2300-20261224    clang-23   sparse
x86_64        randconfig-2300-20261225    gcc-14     sparse
x86_64        randconfig-2301-20261224    clang-23   sparse
x86_64        randconfig-2301-20261225    gcc-14     sparse
x86_64        randconfig-2302-20261224    clang-23   sparse
x86_64        randconfig-2302-20261225    gcc-14     sparse
x86_64       randconfig-r2102-20261224    gcc-13.5.0 cocci
x86_64       randconfig-r2309-20261225    gcc-14     sparse
x86_64                        rhel-9.9    gcc-14
x86_64                    rhel-9.9-bpf    clang-23
x86_64                   rhel-9.9-func    gcc-14
x86_64             rhel-9.9-kselftests    gcc-14
x86_64                  rhel-9.9-kunit    clang-23
x86_64                    rhel-9.9-ltp    clang-23
x86_64                   rhel-9.9-rust    clang-23
xtensa                     allnoconfig    gcc-16.2.0
xtensa                    allyesconfig    gcc-16.2.0
xtensa           audio_kc705_defconfig    gcc-16.2.0
xtensa         generic_kc705_defconfig    gcc-16.2.0
xtensa        randconfig-2000-20261224    gcc-12.5.0
xtensa        randconfig-2000-20261225    gcc-8.5.0
xtensa        randconfig-2001-20261224    gcc-12.5.0
xtensa        randconfig-2001-20261225    gcc-8.5.0
xtensa        randconfig-2002-20261224    gcc-16.2.0
xtensa        randconfig-2002-20261225    gcc-9.5.0
xtensa        randconfig-2003-20261224    gcc-16.2.0
xtensa        randconfig-2003-20261225    gcc-9.5.0
xtensa        randconfig-2200-20261224    gcc-16.2.0 smatch
xtensa        randconfig-2200-20261225    gcc-8.5.0  smatch
xtensa       randconfig-r2101-20261224    gcc-13.5.0 cocci

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
