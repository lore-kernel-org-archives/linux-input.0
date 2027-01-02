Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798860839;
	b=h62HcwFGSEVHB+g3X69JfKyQ82G8cPb5uV15zLuI/HG+sSgLDELNBMAV4VXdzjZYLrdY
	 0OgEDSULiB5BdTDaLQhEyXnypUQasLUcwSPqdJCqe9qGaXAZJ2uXMywS9S1xK/wy62rsG
	 bc06pzSeh+5QIyPYtWkh+qPFiFb0pgQbS819HNfTkWAFbL01TCtIQYDkqqj68gQfJClly
	 NEKJP7rrZ6vqVl6Ijk9RUBZUg1J72k8rKI7PnIFsg1THl9C3B5jO05alKIHTBomzl37/R
	 LoEXIiQute6iKxjEiURLv3vwyDqR7xIbGzN9hjk8qzSy2II1aYGkTJ3yOXf1n9Ic9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798860839;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=i9C39T/53UF70RzdmU/SzNB2YiNmZtuDQ4lfZeHmIdY=;
	b=kzAi4ATlf3lEqpLpS3PU4LXo1mc24Pg9nvffCmoAZnNIkO1jRtT8r6qcEr6992SwM8L4
	 TrwPYhF2XU5bdR3nzls+yBbxqfS94DIwii43DXGOPCdu0JLGmK74UkcLBGmR/t+WPY5A3
	 5+iMx0lPtK1wggIT7W1qf1zBtX4MRPs+AL7Np7vjNe9/r5TdkvQ8Z5eRwVGgHYXIaEQnR
	 PAB0zXuRthSg1JyK9ydyiVYNMAgJfzrEBD4rWdlJJtPadUdt/jefLycU9o1hMfx2rXUJR
	 PpRniFBbYMOVYZ+1qM57VuiudO/lCjhD9ednSJWToU1MlJj7LpQjDJ+7vYPwz9yA+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RzuhsUAW;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D366606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 03:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D366606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RzuhsUAW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798860839; x=1830396839;
  h=date:from:to:cc:subject:message-id;
  bh=i9C39T/53UF70RzdmU/SzNB2YiNmZtuDQ4lfZeHmIdY=;
  b=RzuhsUAWjqV6ktTk/jX/1t2OX052Whh1rG5PgXE4R/6jpq9AbE1eI90o
   rf4fwJr1bCi3WH5WYIXub6B4InMXKiFKAkGMFdc1D7unvzbhNVJ9J0NN0
   bHA37FhedMxvXGcwDfaq+NztxWM5UE0RBHstB2hC0iPFtaZbrZiZ12oJO
   MbayuEj9VGYGlIyqAt1MmusGw4uJ7ot44QEq8BgzKYKgsjztxZDNwBf8S
   ihqyJsp8lzwmF/m6UErVsrN79mB9dNpnuZ1pd7p9GbzXnZE1qU17PL4aK
   7vTLmJn4xRH2qAsLmjBmbRx39icIe+TyT+934T6a9caszCWtYDTkI7MKZ
   A==;
X-CSE-ConnectionGUID: TfvMzKx7QaeRZBJLA/c3vg==
X-CSE-MsgGUID: qNHRZ7vIT9WjPjVp5eHefg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7613317"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7613317"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 19:33:58 -0800
X-CSE-ConnectionGUID: cpDJo3HMQBCt02GPF/V2Ng==
X-CSE-MsgGUID: jaVpFXoIRc6ax7wgF8UR+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="20904696"
Received: from lkp-server01.sh.intel.com (HELO 037ba506300c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 01 Jan 2027 19:33:55 -0800
Received: from kbuild by 037ba506300c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjpsP-000000004J9-2JQp;
	Sat, 02 Jan 2027 03:33:53 +0000
Date: Sat, 02 Jan 2027 11:32:59 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:for-linus] BUILD SUCCESS
 3930200861bae381e1435e18515fd43e7cf2d803
Message-ID: <20270102113259.y7rT25S7-lkp@intel.com>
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
branch HEAD: 3930200861bae381e1435e18515fd43e7cf2d803  Input: xpad - add support for SCUF Valor Wired Controller

elapsed time: 1236m

configs tested: 512
configs skipped: 9

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20270101    gcc-16.2.0
alpha        randconfig-2001-20270101    gcc-14.4.0
alpha        randconfig-2200-20270101    gcc-14.4.0 smatch
alpha        randconfig-2200-20270102    gcc-8.5.0  smatch
alpha       randconfig-r2101-20270101    gcc-12.5.0 cocci
alpha       randconfig-r2106-20270101    gcc-12.5.0 cocci
alpha       randconfig-r2106-20270101    gcc-14.4.0 cocci
alpha       randconfig-r2107-20270101    gcc-16.2.0 cocci
alpha       randconfig-r2305-20270101    gcc-16.2.0 sparse
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc             haps_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2000-20270101    gcc-12.5.0
arc          randconfig-2000-20270102    gcc-13.5.0
arc          randconfig-2001-20270101    gcc-8.5.0
arc          randconfig-2001-20270102    gcc-13.5.0
arc          randconfig-2002-20270101    gcc-8.5.0
arc          randconfig-2002-20270102    gcc-13.5.0
arc          randconfig-2003-20270101    gcc-8.5.0
arc          randconfig-2003-20270102    gcc-13.5.0
arc          randconfig-2004-20270101    gcc-12.5.0
arc          randconfig-2004-20270102    gcc-13.5.0
arc          randconfig-2005-20270101    gcc-8.5.0
arc          randconfig-2005-20270102    gcc-13.5.0
arc          randconfig-2006-20270101    clang-17
arc          randconfig-2006-20270102    clang-20
arc          randconfig-2007-20270101    clang-17
arc          randconfig-2007-20270102    clang-20
arc          randconfig-2200-20270101    gcc-8.5.0  smatch
arc          randconfig-2200-20270102    gcc-8.5.0  smatch
arc         randconfig-r2102-20270101    gcc-11.5.0 cocci
arc         randconfig-r2109-20270101    gcc-14.4.0 cocci
arc         randconfig-r2110-20270101    gcc-16.2.0 cocci
arc         randconfig-r2300-20270101    gcc-12.5.0 sparse
arc         randconfig-r2303-20270101    gcc-8.5.0  sparse
arc         randconfig-r2304-20270101    gcc-8.5.0  sparse
arc         randconfig-r2305-20270101    gcc-12.5.0 sparse
arc         randconfig-r2306-20270101    gcc-11.5.0 sparse
arc         randconfig-r2310-20270101    gcc-9.5.0  sparse
arc         randconfig-r2311-20270101    gcc-9.5.0  sparse
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                         defconfig    clang-20
arm                  ep93xx_defconfig    gcc-16.2.0
arm               imx_v4_v5_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    gcc-16.2.0
arm                mvebu_v7_defconfig    gcc-16.2.0
arm                  pxa3xx_defconfig    gcc-16.2.0
arm                  pxa910_defconfig    gcc-16.2.0
arm                    qcom_defconfig    gcc-16.2.0
arm          randconfig-2000-20270101    gcc-14.4.0
arm          randconfig-2000-20270101    gcc-15.3.0
arm          randconfig-2001-20270101    gcc-15.3.0
arm          randconfig-2001-20270101    gcc-8.5.0
arm          randconfig-2002-20270101    gcc-15.3.0
arm          randconfig-2003-20270101    clang-17
arm          randconfig-2003-20270102    clang-20
arm          randconfig-2004-20270101    clang-17
arm          randconfig-2004-20270102    clang-20
arm          randconfig-2005-20270101    clang-17
arm          randconfig-2005-20270102    clang-20
arm          randconfig-2006-20270101    clang-17
arm          randconfig-2006-20270102    clang-20
arm          randconfig-2200-20270101    clang-19   smatch
arm         randconfig-r2100-20270101    gcc-12.5.0 cocci
arm         randconfig-r2106-20270101    clang-17   cocci
arm         randconfig-r2300-20270102    gcc-8.5.0  sparse
arm         randconfig-r2301-20270102    gcc-8.5.0  sparse
arm         randconfig-r2302-20270101    clang-17   sparse
arm         randconfig-r2302-20270101    gcc-8.5.0  sparse
arm         randconfig-r2309-20270101    gcc-9.5.0  sparse
arm                 s3c6400_defconfig    gcc-16.2.0
arm                   u8500_defconfig    gcc-16.2.0
arm               versatile_defconfig    gcc-16.2.0
arm64                    alldefconfig    gcc-16.2.0
arm64                    allmodconfig    clang-24
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20270101    gcc-15.3.0
arm64        randconfig-2001-20270101    gcc-15.3.0
arm64        randconfig-2002-20270101    gcc-15.3.0
arm64        randconfig-2003-20270101    gcc-8.5.0
arm64        randconfig-2004-20270101    clang-24
arm64        randconfig-2005-20270101    clang-20
arm64        randconfig-2006-20270101    gcc-11.5.0
arm64        randconfig-2200-20270101    gcc-13.5.0 smatch
arm64        randconfig-2200-20270102    gcc-8.5.0  smatch
arm64       randconfig-r2102-20270101    clang-24   cocci
arm64       randconfig-r2303-20270101    gcc-8.5.0  sparse
arm64       randconfig-r2305-20270101    gcc-8.5.0  sparse
arm64       randconfig-r2306-20270101    gcc-8.5.0  sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20270101    gcc-12.5.0
csky         randconfig-2001-20270101    gcc-14.4.0
csky         randconfig-2002-20270101    gcc-16.2.0
csky         randconfig-2003-20270101    gcc-16.2.0
csky         randconfig-2200-20270101    gcc-16.2.0 smatch
csky         randconfig-2200-20270102    gcc-9.5.0  smatch
csky        randconfig-r2101-20270101    clang-24   cocci
csky        randconfig-r2103-20270101    gcc-11.5.0 cocci
csky        randconfig-r2103-20270101    gcc-8.5.0  cocci
csky        randconfig-r2104-20270101    clang-24   cocci
csky        randconfig-r2108-20270101    gcc-16.2.0 cocci
csky        randconfig-r2111-20270102    clang-17   cocci
csky        randconfig-r2302-20270101    gcc-8.5.0  sparse
csky        randconfig-r2303-20270101    clang-17   sparse
csky        randconfig-r2304-20270101    gcc-8.5.0  sparse
csky        randconfig-r2306-20270101    gcc-8.5.0  sparse
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20270101    clang-24
hexagon      randconfig-2001-20270101    clang-24
hexagon      randconfig-2002-20270101    clang-17
hexagon      randconfig-2003-20270101    clang-22
hexagon      randconfig-2200-20270101    clang-22   smatch
hexagon      randconfig-2200-20270102    clang-23   smatch
hexagon     randconfig-r2103-20270101    gcc-12.5.0 cocci
hexagon     randconfig-r2104-20270101    gcc-10.5.0 cocci
hexagon     randconfig-r2107-20270102    clang-17   cocci
hexagon     randconfig-r2108-20270101    clang-17   cocci
hexagon     randconfig-r2111-20270101    gcc-14.4.0 cocci
hexagon     randconfig-r2305-20270101    clang-17   sparse
hexagon     randconfig-r2305-20270102    gcc-8.5.0  sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-1000-20270101    clang-23
i386         randconfig-1001-20270101    clang-23
i386         randconfig-1002-20270101    clang-23
i386         randconfig-1003-20270101    clang-23
i386         randconfig-2000-20270101    gcc-14
i386         randconfig-2001-20270101    gcc-14
i386         randconfig-2002-20270101    gcc-14
i386         randconfig-2003-20270101    clang-23
i386         randconfig-2004-20270101    gcc-14
i386         randconfig-2005-20270101    gcc-14
i386         randconfig-2006-20270101    gcc-14
i386         randconfig-2007-20270101    clang-23
i386         randconfig-2008-20270101    clang-23
i386         randconfig-2009-20270101    clang-23
i386         randconfig-2010-20270101    gcc-14
i386         randconfig-2011-20270101    clang-23
i386         randconfig-2012-20270101    gcc-14
i386         randconfig-2100-20270101    gcc-14     cocci
i386         randconfig-2101-20270101    clang-23   cocci
i386         randconfig-2102-20270101    clang-23   cocci
i386         randconfig-2103-20270101    gcc-14     cocci
i386         randconfig-2104-20270101    clang-23   cocci
i386         randconfig-2105-20270101    clang-23   cocci
i386         randconfig-2200-20270101    gcc-14     smatch
i386         randconfig-2200-20270102    clang-23   smatch
i386         randconfig-2300-20270101    clang-23   sparse
i386         randconfig-2301-20270101    clang-23   sparse
i386         randconfig-2302-20270101    clang-23   sparse
i386        randconfig-r2104-20270101    gcc-8.5.0  cocci
i386        randconfig-r2107-20270101    clang-17   cocci
i386        randconfig-r2108-20270101    gcc-14.4.0 cocci
i386        randconfig-r2110-20270102    clang-17   cocci
i386        randconfig-r2301-20270101    gcc-8.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch        loongson32_defconfig    clang-24
loongarch    randconfig-2000-20270101    gcc-16.2.0
loongarch    randconfig-2000-20270102    gcc-8.5.0
loongarch    randconfig-2001-20270101    clang-18
loongarch    randconfig-2001-20270102    gcc-8.5.0
loongarch    randconfig-2002-20270101    clang-18
loongarch    randconfig-2003-20270101    clang-24
loongarch    randconfig-2200-20270101    gcc-16.2.0 smatch
loongarch    randconfig-2200-20270102    clang-21   smatch
loongarch   randconfig-r2108-20270101    clang-18   cocci
loongarch   randconfig-r2111-20270101    gcc-16.2.0 cocci
loongarch   randconfig-r2300-20270101    clang-17   sparse
loongarch   randconfig-r2308-20270101    gcc-15.3.0 sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k                  amiga_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k                 nettel_defconfig    gcc-16.2.0
m68k         randconfig-2000-20270101    gcc-8.5.0
m68k         randconfig-2001-20270101    gcc-15.3.0
m68k         randconfig-2200-20270101    gcc-8.5.0  smatch
m68k         randconfig-2200-20270102    gcc-16.2.0 smatch
m68k        randconfig-r2301-20270101    gcc-8.5.0  sparse
m68k        randconfig-r2302-20270101    gcc-12.5.0 sparse
m68k        randconfig-r2310-20270101    gcc-8.5.0  sparse
m68k                   virt_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20270101    gcc-16.2.0
microblaze   randconfig-2001-20270101    gcc-14.4.0
microblaze   randconfig-2200-20270101    gcc-14.4.0 smatch
microblaze   randconfig-2200-20270102    gcc-8.5.0  smatch
microblaze  randconfig-r2103-20270101    gcc-10.5.0 cocci
microblaze  randconfig-r2110-20270101    clang-17   cocci
microblaze  randconfig-r2303-20270101    gcc-12.5.0 sparse
microblaze  randconfig-r2303-20270102    gcc-8.5.0  sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips         decstation_r4k_defconfig    gcc-16.2.0
mips                   ip32_defconfig    gcc-16.2.0
mips               lemote2f_defconfig    gcc-16.2.0
mips         randconfig-2000-20270101    clang-24
mips         randconfig-2001-20270101    clang-24
mips         randconfig-2002-20270101    clang-24
mips         randconfig-2200-20270101    clang-24   smatch
mips         randconfig-2200-20270102    gcc-15.3.0 smatch
mips        randconfig-r2102-20270101    gcc-10.5.0 cocci
mips        randconfig-r2106-20270101    gcc-16.2.0 cocci
mips        randconfig-r2111-20270101    clang-17   cocci
mips        randconfig-r2300-20270101    gcc-9.5.0  sparse
mips        randconfig-r2304-20270101    clang-17   sparse
mips        randconfig-r2310-20270101    gcc-13.5.0 sparse
mips                  rb532_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20270101    gcc-11.5.0
nios2        randconfig-2000-20270102    gcc-8.5.0
nios2        randconfig-2001-20270101    gcc-8.5.0
nios2        randconfig-2001-20270102    gcc-8.5.0
nios2        randconfig-2002-20270101    gcc-11.5.0
nios2        randconfig-2003-20270101    gcc-8.5.0
nios2        randconfig-2200-20270101    gcc-10.5.0 smatch
nios2        randconfig-2200-20270102    gcc-11.5.0 smatch
nios2       randconfig-r2107-20270101    gcc-11.5.0 cocci
nios2       randconfig-r2107-20270101    gcc-16.2.0 cocci
nios2       randconfig-r2301-20270101    gcc-8.5.0  sparse
nios2       randconfig-r2305-20270101    gcc-8.5.0  sparse
nios2       randconfig-r2309-20270101    gcc-11.5.0 sparse
nios2       randconfig-r2309-20270101    gcc-8.5.0  sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20270101    gcc-12.5.0
openrisc     randconfig-2001-20270101    gcc-14.4.0
openrisc     randconfig-2002-20270101    gcc-12.5.0
openrisc     randconfig-2200-20270101    gcc-14.4.0 smatch
openrisc     randconfig-2200-20270102    gcc-13.5.0 smatch
openrisc    randconfig-r2100-20270101    clang-24   cocci
openrisc    randconfig-r2104-20270101    gcc-12.5.0 cocci
openrisc    randconfig-r2105-20270101    gcc-10.5.0 cocci
openrisc    randconfig-r2106-20270101    gcc-16.2.0 cocci
openrisc    randconfig-r2108-20270101    gcc-16.2.0 cocci
openrisc    randconfig-r2109-20270101    gcc-16.2.0 cocci
openrisc    randconfig-r2308-20270101    gcc-13.5.0 sparse
openrisc    randconfig-r2311-20270101    gcc-13.5.0 sparse
openrisc    randconfig-r2311-20270101    gcc-8.5.0  sparse
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20270101    gcc-14.4.0
parisc       randconfig-2000-20270102    gcc-8.5.0
parisc       randconfig-2001-20270101    gcc-16.2.0
parisc       randconfig-2001-20270102    gcc-8.5.0
parisc       randconfig-2002-20270101    gcc-8.5.0
parisc       randconfig-2003-20270101    gcc-16.2.0
parisc       randconfig-2200-20270101    gcc-12.5.0 smatch
parisc       randconfig-2200-20270102    gcc-15.3.0 smatch
parisc      randconfig-r2103-20270101    clang-24   cocci
parisc64                    defconfig    gcc-16.2.0
powerpc            adder875_defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc             ksi8560_defconfig    gcc-16.2.0
powerpc           lite5200b_defconfig    clang-17
powerpc           lite5200b_defconfig    gcc-16.2.0
powerpc             mpc512x_defconfig    gcc-16.2.0
powerpc         mpc836x_rdk_defconfig    gcc-16.2.0
powerpc             ppa8548_defconfig    gcc-16.2.0
powerpc               ppc64_defconfig    clang-23
powerpc              ppc64e_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20270101    clang-24
powerpc      randconfig-2001-20270101    gcc-15.3.0
powerpc      randconfig-2002-20270101    gcc-8.5.0
powerpc      randconfig-2003-20270101    gcc-15.3.0
powerpc      randconfig-2004-20270101    clang-20
powerpc      randconfig-2200-20270101    clang-17   smatch
powerpc      randconfig-2200-20270102    clang-24   smatch
powerpc     randconfig-r2100-20270101    clang-17   cocci
powerpc     randconfig-r2109-20270101    clang-17   cocci
powerpc     randconfig-r2304-20270101    gcc-12.5.0 sparse
powerpc     randconfig-r2304-20270102    gcc-8.5.0  sparse
powerpc     randconfig-r2308-20270101    gcc-11.5.0 sparse
powerpc     randconfig-r2310-20270101    gcc-11.5.0 sparse
powerpc             tqm8548_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20270101    gcc-15.3.0
powerpc64    randconfig-2001-20270101    gcc-13.5.0
powerpc64    randconfig-2002-20270101    clang-24
powerpc64    randconfig-2003-20270101    gcc-8.5.0
powerpc64    randconfig-2004-20270101    clang-17
powerpc64    randconfig-2200-20270101    clang-24   smatch
powerpc64    randconfig-2200-20270102    clang-17   smatch
powerpc64   randconfig-r2103-20270101    gcc-11.5.0 cocci
powerpc64   randconfig-r2111-20270101    gcc-16.2.0 cocci
powerpc64   randconfig-r2302-20270102    gcc-8.5.0  sparse
powerpc64   randconfig-r2307-20270101    gcc-13.5.0 sparse
powerpc64   randconfig-r2307-20270101    gcc-8.5.0  sparse
powerpc64   randconfig-r2309-20270101    gcc-11.5.0 sparse
powerpc64   randconfig-r2309-20270101    gcc-13.5.0 sparse
riscv                    allmodconfig    clang-24
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv            nommu_virt_defconfig    gcc-16.2.0
riscv        randconfig-2000-20270101    clang-20
riscv        randconfig-2001-20270101    gcc-8.5.0
riscv        randconfig-2002-20270101    gcc-9.5.0
riscv        randconfig-2003-20270101    gcc-8.5.0
riscv        randconfig-2004-20270101    gcc-13.5.0
riscv        randconfig-2005-20270101    gcc-15.3.0
riscv        randconfig-2006-20270101    clang-17
riscv        randconfig-2006-20270102    gcc-13.5.0
riscv        randconfig-2007-20270101    clang-24
riscv        randconfig-2007-20270102    gcc-13.5.0
riscv        randconfig-2200-20270101    gcc-11.5.0 smatch
riscv        randconfig-2200-20270102    clang-17   smatch
riscv       randconfig-r2101-20270101    gcc-9.5.0  cocci
riscv       randconfig-r2108-20270102    clang-17   cocci
riscv       randconfig-r2109-20270102    clang-17   cocci
riscv       randconfig-r2110-20270101    gcc-16.2.0 cocci
riscv       randconfig-r2311-20270101    clang-24   sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20270101    gcc-8.5.0
s390         randconfig-2000-20270102    gcc-12.5.0
s390         randconfig-2001-20270101    gcc-15.3.0
s390         randconfig-2001-20270102    gcc-12.5.0
s390         randconfig-2002-20270101    gcc-9.5.0
s390         randconfig-2002-20270102    gcc-12.5.0
s390         randconfig-2003-20270101    gcc-15.3.0
s390         randconfig-2003-20270102    gcc-12.5.0
s390         randconfig-2004-20270101    gcc-8.5.0
s390         randconfig-2004-20270102    gcc-12.5.0
s390         randconfig-2005-20270101    clang-18
s390         randconfig-2005-20270102    gcc-12.5.0
s390         randconfig-2006-20270101    clang-17
s390         randconfig-2006-20270102    gcc-13.5.0
s390         randconfig-2007-20270101    gcc-15.3.0
s390         randconfig-2007-20270102    gcc-13.5.0
s390         randconfig-2200-20270101    gcc-11.5.0 smatch
s390         randconfig-2200-20270102    clang-17   smatch
s390        randconfig-r2105-20270101    clang-24   cocci
s390        randconfig-r2105-20270101    gcc-8.5.0  cocci
s390        randconfig-r2110-20270101    gcc-14.4.0 cocci
s390        randconfig-r2110-20270101    gcc-16.2.0 cocci
s390        randconfig-r2300-20270101    gcc-8.5.0  sparse
s390        randconfig-r2308-20270101    gcc-8.5.0  sparse
s390        randconfig-r2311-20270101    gcc-11.5.0 sparse
sh                       alldefconfig    gcc-16.2.0
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                 apsh4a3a_defconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                edosk7705_defconfig    gcc-16.2.0
sh                  lboxre2_defconfig    gcc-16.2.0
sh           randconfig-2000-20270101    gcc-12.5.0
sh           randconfig-2000-20270102    gcc-9.5.0
sh           randconfig-2001-20270101    gcc-10.5.0
sh           randconfig-2001-20270102    gcc-9.5.0
sh           randconfig-2002-20270101    gcc-12.5.0
sh           randconfig-2002-20270102    gcc-9.5.0
sh           randconfig-2003-20270101    gcc-10.5.0
sh           randconfig-2003-20270102    gcc-9.5.0
sh           randconfig-2004-20270101    gcc-12.5.0
sh           randconfig-2004-20270102    gcc-9.5.0
sh           randconfig-2005-20270101    gcc-10.5.0
sh           randconfig-2005-20270102    gcc-9.5.0
sh           randconfig-2006-20270101    gcc-12.5.0
sh           randconfig-2006-20270102    gcc-13.5.0
sh           randconfig-2007-20270101    gcc-10.5.0
sh           randconfig-2007-20270102    gcc-13.5.0
sh           randconfig-2200-20270101    gcc-14.4.0 smatch
sh           randconfig-2200-20270102    gcc-13.5.0 smatch
sh          randconfig-r2100-20270101    gcc-10.5.0 cocci
sh          randconfig-r2101-20270101    gcc-10.5.0 cocci
sh          randconfig-r2105-20270101    gcc-12.5.0 cocci
sh          randconfig-r2109-20270101    gcc-16.2.0 cocci
sh          randconfig-r2111-20270101    gcc-16.2.0 cocci
sh          randconfig-r2302-20270101    gcc-16.2.0 sparse
sh          randconfig-r2304-20270101    gcc-10.5.0 sparse
sh          randconfig-r2307-20270101    gcc-9.5.0  sparse
sh          randconfig-r2308-20270101    gcc-9.5.0  sparse
sh                     sh03_defconfig    gcc-16.2.0
sh           sh7770_generic_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20270101    gcc-16.2.0
sparc        randconfig-2000-20270102    clang-24
sparc        randconfig-2001-20270101    gcc-8.5.0
sparc        randconfig-2001-20270102    clang-24
sparc        randconfig-2002-20270101    gcc-12.5.0
sparc        randconfig-2003-20270101    gcc-16.2.0
sparc        randconfig-2200-20270101    gcc-16.2.0 smatch
sparc        randconfig-2200-20270102    gcc-16.2.0 smatch
sparc       randconfig-r2100-20270101    gcc-8.5.0  cocci
sparc       randconfig-r2102-20270101    gcc-12.5.0 cocci
sparc       randconfig-r2107-20270101    gcc-14.4.0 cocci
sparc       randconfig-r2303-20270101    gcc-12.5.0 sparse
sparc       randconfig-r2310-20270101    gcc-8.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20270101    gcc-13.5.0
sparc64      randconfig-2000-20270102    clang-24
sparc64      randconfig-2001-20270101    clang-24
sparc64      randconfig-2001-20270102    clang-24
sparc64      randconfig-2002-20270101    clang-24
sparc64      randconfig-2003-20270101    gcc-11.5.0
sparc64      randconfig-2200-20270101    gcc-15.3.0 smatch
sparc64      randconfig-2200-20270102    clang-24   smatch
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20270101    gcc-13
um           randconfig-2000-20270102    clang-24
um           randconfig-2001-20270101    gcc-14
um           randconfig-2001-20270102    clang-24
um           randconfig-2002-20270101    clang-21
um           randconfig-2003-20270101    gcc-13
um           randconfig-2200-20270101    gcc-14     smatch
um           randconfig-2200-20270102    gcc-14     smatch
um          randconfig-r2105-20270101    clang-24   cocci
um          randconfig-r2109-20270101    clang-24   cocci
um          randconfig-r2301-20270101    clang-17   sparse
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20270101    clang-23
x86_64       randconfig-2000-20270102    clang-23
x86_64       randconfig-2001-20270101    gcc-14
x86_64       randconfig-2001-20270102    clang-23
x86_64       randconfig-2002-20270101    clang-23
x86_64       randconfig-2002-20270102    clang-23
x86_64       randconfig-2003-20270101    gcc-14
x86_64       randconfig-2003-20270102    clang-23
x86_64       randconfig-2004-20270101    gcc-14
x86_64       randconfig-2004-20270102    clang-23
x86_64       randconfig-2005-20270101    gcc-14
x86_64       randconfig-2005-20270102    clang-23
x86_64       randconfig-2006-20270101    clang-23
x86_64       randconfig-2006-20270101    gcc-14
x86_64       randconfig-2007-20270101    clang-23
x86_64       randconfig-2007-20270101    gcc-14
x86_64       randconfig-2008-20270101    clang-23
x86_64       randconfig-2008-20270101    gcc-14
x86_64       randconfig-2009-20270101    gcc-14
x86_64       randconfig-2010-20270101    clang-23
x86_64       randconfig-2010-20270101    gcc-14
x86_64       randconfig-2011-20270101    gcc-14
x86_64       randconfig-2100-20270101    clang-23   cocci
x86_64       randconfig-2101-20270101    gcc-14     cocci
x86_64       randconfig-2102-20270101    clang-23   cocci
x86_64       randconfig-2103-20270101    clang-23   cocci
x86_64       randconfig-2104-20270101    clang-23   cocci
x86_64       randconfig-2105-20270101    gcc-14     cocci
x86_64       randconfig-2200-20270101    gcc-12     smatch
x86_64       randconfig-2200-20270102    gcc-13     smatch
x86_64       randconfig-2300-20270101    clang-23   sparse
x86_64       randconfig-2301-20270101    clang-23   sparse
x86_64       randconfig-2302-20270101    clang-23   sparse
x86_64      randconfig-r2101-20270101    gcc-8.5.0  cocci
x86_64      randconfig-r2102-20270101    gcc-8.5.0  cocci
x86_64      randconfig-r2106-20270102    clang-17   cocci
x86_64      randconfig-r2301-20270101    gcc-12.5.0 sparse
x86_64      randconfig-r2306-20270101    gcc-13.5.0 sparse
x86_64                      rhel-10.3    gcc-14
x86_64                  rhel-10.3-bpf    clang-23
x86_64                 rhel-10.3-func    gcc-14
x86_64           rhel-10.3-kselftests    gcc-14
x86_64                rhel-10.3-kunit    clang-23
x86_64                  rhel-10.3-ltp    clang-23
x86_64                 rhel-10.3-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20270101    gcc-8.5.0
xtensa       randconfig-2001-20270101    gcc-8.5.0
xtensa       randconfig-2002-20270101    gcc-8.5.0
xtensa       randconfig-2003-20270101    gcc-16.2.0
xtensa       randconfig-2200-20270102    gcc-15.3.0 smatch
xtensa      randconfig-r2104-20270101    gcc-8.5.0  cocci
xtensa      randconfig-r2306-20270101    gcc-9.5.0  sparse
xtensa      randconfig-r2307-20270101    gcc-11.5.0 sparse
xtensa            smp_lx200_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
