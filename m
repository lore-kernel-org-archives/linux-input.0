Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840496;
	b=0817M8T7rCw28VItK8fmOb1OEPUhpgNA+1PeK+6Kuk+K9kdr3VHPTIqIS4W49P28hj0W
	 jl33PMMNHme9vPsV1IGhFGgXK/cNy5XzJW+K3PFW0HBomjzE8FqX0sbA1+CwdnVzeyx/g
	 5pdRGnz55rwJLsL0kl3XXgRL1YxqjzpGCrVzJmn20FA16PrfaXR8IID1agWmeIucsAdZv
	 YF+FyXZtNYGlK722wFynFHI4wdAcb1E0aLgdc2O66zVboCNDT8kjA9brkPdRVmEYhQiw/
	 TT5sfSbBBxljhMm5kfJl6PcbEvtPLgdZ5nCAnJwjQ9BP1Yl+utQZE0DMfbwBhWjZm8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840496;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wgXTOXmmENL9lY1xkyD8Cr8YyVW8k0IvdOOm8XkBHGc=;
	b=B9ip4Hi26+Xir7MbTSm92FsQxijbWNdLzs1s3BevY4BFyfroSP7ChfIbz4ZMe7uPkn1z
	 ycsA3+HEyD6Gl/ktR39anJ7VKKecMDsM9ysRhI0Ckz8q/iuGfOO2rgDEw00YsEYUDOAL4
	 DGlalhSVQ8Sc17OB34OYNvjCzNzMmS1wBBH3RZPQoGevBnw4WGr2fQP//47yulaxRtkHh
	 4SvUwTuYWLS9sqWvVsGIUBEQFLpn+s2I7PT6fNbpndo94N9NPAyGeRPImxcdXiGamLogC
	 97nbRQfJbv1yfnr63QOsvmX3Q72344Cg0Yvad8Wn2LoLlGi9FSSX4QPkTspuow5wf/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsOZvu7k;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B41606A335
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 08:08:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07B41606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsOZvu7k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797840496; x=1829376496;
  h=date:from:to:cc:subject:message-id;
  bh=wgXTOXmmENL9lY1xkyD8Cr8YyVW8k0IvdOOm8XkBHGc=;
  b=WsOZvu7knKQgXA9LEqT8a9aTX3CEcAWomQZ+lA+WpWW0a5lACHZfV/jv
   XkNN0GOqi6AljEdUFt5vKdcRGQjY5oyHvLSRxx2c5EEJzM27MRv5v6P02
   1O1WCvOYg503oy6jPISXoJbYQRpQ5z3QPJYSzJd4CJ34q7VTtP3tJw+hR
   FuZ+YyvrMqVwdWDaHhQT+pfZDbarUY1nQfwID/sqliypfxAwmcjFU+5TW
   jXmJrtQa0GCSbmhkBzA66t7VJYJ8rT5VLHMe7lq/9kYxwAJQQaNI9MJJJ
   YQ7LpAhLoCEgjIp0HOWR6khWXtiw8colwuQ8Z9eBh8viKoS52aaH4sENm
   w==;
X-CSE-ConnectionGUID: BE+pOjPgTU+GwXbXN5ZDGg==
X-CSE-MsgGUID: QptSTlBVR+6gjsBJ6dfprA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6929049"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6929049"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:08:14 -0800
X-CSE-ConnectionGUID: kPSpi7siShW+GI4Y6G2BOg==
X-CSE-MsgGUID: sPIvT+C/QLqCrqbdgC9v4Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18445795"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 00:08:12 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfYRG-000000001i5-1BxJ;
	Mon, 21 Dec 2026 08:08:10 +0000
Date: Mon, 21 Dec 2026 16:07:35 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:master] BUILD SUCCESS
 d8988f220cfd6574aeb34153ddaf561434866e4b
Message-ID: <20261221160735.EtauR6WU-lkp@intel.com>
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
branch HEAD: d8988f220cfd6574aeb34153ddaf561434866e4b  Input: silead - read the whole touch report

elapsed time: 1538m

configs tested: 619
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                       alldefconfig    gcc-16.2.0
alpha                        allnoconfig    gcc-16.2.0
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261220    gcc-16.2.0
alpha           randconfig-2000-20261221    gcc-11.5.0
alpha           randconfig-2001-20261220    gcc-14.4.0
alpha           randconfig-2001-20261221    gcc-11.5.0
alpha           randconfig-2200-20261220    gcc-8.5.0  smatch
alpha           randconfig-2200-20261221    gcc-11.5.0 smatch
alpha          randconfig-r2101-20261220    gcc-13.5.0 cocci
alpha          randconfig-r2106-20261220    gcc-8.5.0  cocci
alpha          randconfig-r2111-20261221    clang-23   cocci
alpha          randconfig-r2304-20261220    gcc-11.5.0 sparse
alpha          randconfig-r2311-20261220    gcc-8.5.0  sparse
arc                         allmodconfig    clang-24
arc                          allnoconfig    gcc-16.2.0
arc                     axs103_defconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc             randconfig-2000-20261220    gcc-16.2.0
arc             randconfig-2000-20261221    gcc-8.5.0
arc             randconfig-2001-20261220    gcc-10.5.0
arc             randconfig-2001-20261221    gcc-8.5.0
arc             randconfig-2002-20261220    gcc-16.2.0
arc             randconfig-2002-20261221    gcc-8.5.0
arc             randconfig-2003-20261220    gcc-14.4.0
arc             randconfig-2003-20261221    gcc-8.5.0
arc             randconfig-2004-20261220    gcc-12.5.0
arc             randconfig-2004-20261221    gcc-8.5.0
arc             randconfig-2005-20261220    gcc-10.5.0
arc             randconfig-2005-20261221    gcc-8.5.0
arc             randconfig-2006-20261220    gcc-12.5.0
arc             randconfig-2006-20261221    gcc-8.5.0
arc             randconfig-2007-20261220    gcc-8.5.0
arc             randconfig-2007-20261221    gcc-8.5.0
arc             randconfig-2200-20261220    gcc-8.5.0  smatch
arc             randconfig-2200-20261221    gcc-11.5.0 smatch
arc            randconfig-r2100-20261220    gcc-15.3.0 cocci
arc            randconfig-r2102-20261220    gcc-8.5.0  cocci
arc            randconfig-r2104-20261220    gcc-11.5.0 cocci
arc            randconfig-r2106-20261220    clang-24   cocci
arc            randconfig-r2305-20261221    gcc-16.2.0 sparse
arm                          allnoconfig    gcc-16.2.0
arm                         allyesconfig    clang-24
arm                am200epdkit_defconfig    gcc-16.2.0
arm                   clps711x_defconfig    clang-17
arm                davinci_all_defconfig    clang-24
arm                            defconfig    clang-20
arm                 footbridge_defconfig    gcc-16.2.0
arm                     ixp4xx_defconfig    gcc-16.2.0
arm                     moxart_defconfig    gcc-16.2.0
arm                  omap2plus_defconfig    gcc-16.2.0
arm                    orion5x_defconfig    gcc-16.2.0
arm             randconfig-2000-20261220    clang-24
arm             randconfig-2000-20261221    clang-24
arm             randconfig-2001-20261220    gcc-12.5.0
arm             randconfig-2001-20261221    clang-24
arm             randconfig-2002-20261220    clang-24
arm             randconfig-2002-20261221    clang-24
arm             randconfig-2003-20261220    clang-19
arm             randconfig-2003-20261221    gcc-8.5.0
arm             randconfig-2004-20261220    clang-24
arm             randconfig-2004-20261221    gcc-8.5.0
arm             randconfig-2005-20261220    clang-23
arm             randconfig-2005-20261221    gcc-8.5.0
arm             randconfig-2006-20261220    gcc-10.5.0
arm             randconfig-2006-20261221    gcc-8.5.0
arm             randconfig-2200-20261220    gcc-16.2.0 smatch
arm             randconfig-2200-20261221    clang-24   smatch
arm            randconfig-r2105-20261220    gcc-8.5.0  cocci
arm            randconfig-r2108-20261220    gcc-15.3.0 cocci
arm            randconfig-r2108-20261221    clang-23   cocci
arm            randconfig-r2110-20261221    clang-23   cocci
arm            randconfig-r2111-20261221    gcc-11.5.0 cocci
arm            randconfig-r2300-20261221    gcc-16.2.0 sparse
arm            randconfig-r2301-20261220    gcc-15.3.0 sparse
arm            randconfig-r2301-20261221    gcc-16.2.0 sparse
arm            randconfig-r2303-20261220    gcc-8.5.0  sparse
arm            randconfig-r2303-20261221    gcc-16.2.0 sparse
arm            randconfig-r2310-20261220    gcc-15.3.0 sparse
arm                   spear6xx_defconfig    gcc-16.2.0
arm64                        allnoconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261220    gcc-15.3.0
arm64           randconfig-2000-20261221    clang-24
arm64           randconfig-2001-20261220    gcc-13.5.0
arm64           randconfig-2001-20261221    clang-24
arm64           randconfig-2002-20261220    gcc-11.5.0
arm64           randconfig-2002-20261221    clang-24
arm64           randconfig-2003-20261220    gcc-13.5.0
arm64           randconfig-2003-20261221    gcc-15.3.0
arm64           randconfig-2004-20261220    gcc-8.5.0
arm64           randconfig-2004-20261221    gcc-15.3.0
arm64           randconfig-2005-20261220    gcc-13.5.0
arm64           randconfig-2005-20261221    gcc-15.3.0
arm64           randconfig-2006-20261220    gcc-8.5.0
arm64           randconfig-2006-20261221    gcc-15.3.0
arm64           randconfig-2200-20261220    gcc-9.5.0  smatch
arm64           randconfig-2200-20261221    gcc-12.5.0 smatch
arm64          randconfig-r2108-20261220    gcc-15.3.0 cocci
arm64          randconfig-r2109-20261220    gcc-15.3.0 cocci
arm64          randconfig-r2302-20261220    clang-24   sparse
arm64          randconfig-r2302-20261221    gcc-16.2.0 sparse
arm64          randconfig-r2305-20261221    gcc-16.2.0 sparse
arm64          randconfig-r2307-20261220    clang-24   sparse
arm64          randconfig-r2308-20261220    gcc-12.5.0 sparse
arm64          randconfig-r2308-20261220    gcc-15.3.0 sparse
arm64          randconfig-r2308-20261221    gcc-13.5.0 sparse
csky                        allmodconfig    gcc-16.2.0
csky                         allnoconfig    gcc-16.2.0
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261220    gcc-12.5.0
csky            randconfig-2000-20261221    gcc-8.5.0
csky            randconfig-2001-20261220    gcc-16.2.0
csky            randconfig-2001-20261221    gcc-8.5.0
csky            randconfig-2002-20261220    gcc-12.5.0
csky            randconfig-2002-20261221    gcc-15.3.0
csky            randconfig-2003-20261220    gcc-10.5.0
csky            randconfig-2003-20261221    gcc-15.3.0
csky            randconfig-2200-20261220    gcc-10.5.0 smatch
csky            randconfig-2200-20261221    gcc-11.5.0 smatch
csky           randconfig-r2104-20261220    gcc-9.5.0  cocci
csky           randconfig-r2104-20261221    gcc-10.5.0 cocci
csky           randconfig-r2111-20261220    gcc-16.2.0 cocci
csky           randconfig-r2306-20261221    gcc-13.5.0 sparse
hexagon                      allnoconfig    gcc-16.2.0
hexagon                        defconfig    clang-22
hexagon         randconfig-2000-20261220    clang-24
hexagon         randconfig-2000-20261221    gcc-8.5.0
hexagon         randconfig-2001-20261220    clang-24
hexagon         randconfig-2001-20261221    gcc-8.5.0
hexagon         randconfig-2002-20261220    clang-17
hexagon         randconfig-2002-20261221    gcc-11.5.0
hexagon         randconfig-2003-20261220    clang-24
hexagon         randconfig-2003-20261221    gcc-11.5.0
hexagon         randconfig-2200-20261220    clang-24   smatch
hexagon         randconfig-2200-20261221    clang-24   smatch
hexagon        randconfig-r2102-20261220    gcc-13.5.0 cocci
hexagon        randconfig-r2103-20261220    clang-22   cocci
hexagon        randconfig-r2103-20261220    gcc-14     cocci
hexagon        randconfig-r2110-20261220    clang-24   cocci
hexagon        randconfig-r2301-20261221    gcc-14     sparse
hexagon        randconfig-r2309-20261220    clang-24   sparse
hexagon        randconfig-r2310-20261220    gcc-12.5.0 sparse
hexagon        randconfig-r2310-20261221    gcc-13.5.0 sparse
i386                        allmodconfig    gcc-14
i386                         allnoconfig    gcc-16.2.0
i386                           defconfig    clang-23
i386            randconfig-1000-20261221    clang-23
i386            randconfig-1001-20261221    clang-23
i386            randconfig-1002-20261221    clang-23
i386            randconfig-1003-20261221    clang-23
i386            randconfig-2000-20261220    gcc-12
i386            randconfig-2000-20261221    gcc-14
i386            randconfig-2001-20261220    clang-23
i386            randconfig-2001-20261221    gcc-14
i386            randconfig-2002-20261220    gcc-12
i386            randconfig-2002-20261221    gcc-14
i386            randconfig-2003-20261220    clang-23
i386            randconfig-2003-20261221    gcc-14
i386            randconfig-2004-20261220    clang-23
i386            randconfig-2004-20261221    gcc-14
i386            randconfig-2005-20261220    gcc-14
i386            randconfig-2005-20261221    gcc-14
i386            randconfig-2006-20261220    clang-23
i386            randconfig-2006-20261221    gcc-14
i386            randconfig-2007-20261220    gcc-14
i386            randconfig-2007-20261221    gcc-14
i386            randconfig-2008-20261220    clang-23
i386            randconfig-2008-20261221    gcc-14
i386            randconfig-2009-20261220    gcc-12
i386            randconfig-2009-20261221    gcc-14
i386            randconfig-2010-20261220    clang-23
i386            randconfig-2010-20261221    gcc-14
i386            randconfig-2011-20261220    gcc-14
i386            randconfig-2011-20261221    gcc-14
i386            randconfig-2012-20261220    clang-23
i386            randconfig-2012-20261221    gcc-14
i386            randconfig-2100-20261220    gcc-13     cocci
i386            randconfig-2100-20261221    gcc-14     cocci
i386            randconfig-2101-20261220    clang-23   cocci
i386            randconfig-2101-20261221    gcc-14     cocci
i386            randconfig-2102-20261220    clang-23   cocci
i386            randconfig-2102-20261221    gcc-14     cocci
i386            randconfig-2103-20261220    clang-23   cocci
i386            randconfig-2103-20261221    gcc-14     cocci
i386            randconfig-2104-20261220    clang-23   cocci
i386            randconfig-2104-20261221    gcc-14     cocci
i386            randconfig-2105-20261220    gcc-14     cocci
i386            randconfig-2105-20261221    gcc-14     cocci
i386            randconfig-2200-20261220    gcc-14     smatch
i386            randconfig-2200-20261221    clang-23   smatch
i386            randconfig-2300-20261220    clang-23   sparse
i386            randconfig-2300-20261221    clang-23   sparse
i386            randconfig-2301-20261220    clang-23   sparse
i386            randconfig-2301-20261221    clang-23   sparse
i386            randconfig-2302-20261220    gcc-14     sparse
i386            randconfig-2302-20261221    clang-23   sparse
i386           randconfig-r2102-20261220    gcc-14     cocci
i386           randconfig-r2305-20261221    gcc-14     sparse
i386           randconfig-r2307-20261220    gcc-15.3.0 sparse
loongarch                   alldefconfig    gcc-16.2.0
loongarch                    allnoconfig    gcc-16.2.0
loongarch                      defconfig    clang-22
loongarch       randconfig-2000-20261220    gcc-16.2.0
loongarch       randconfig-2000-20261221    gcc-8.5.0
loongarch       randconfig-2001-20261220    clang-18
loongarch       randconfig-2001-20261221    gcc-8.5.0
loongarch       randconfig-2002-20261220    clang-24
loongarch       randconfig-2002-20261221    gcc-11.5.0
loongarch       randconfig-2003-20261220    clang-20
loongarch       randconfig-2003-20261221    gcc-11.5.0
loongarch       randconfig-2200-20261220    clang-24   smatch
loongarch       randconfig-2200-20261221    clang-24   smatch
loongarch      randconfig-r2100-20261221    gcc-10.5.0 cocci
loongarch      randconfig-r2106-20261221    gcc-11.5.0 cocci
loongarch      randconfig-r2107-20261221    gcc-11.5.0 cocci
loongarch      randconfig-r2109-20261220    gcc-16.2.0 cocci
loongarch      randconfig-r2300-20261220    clang-24   sparse
loongarch      randconfig-r2301-20261220    gcc-14     sparse
loongarch      randconfig-r2305-20261220    gcc-11.5.0 sparse
m68k                        allmodconfig    gcc-16.2.0
m68k                         allnoconfig    gcc-16.2.0
m68k                        allyesconfig    clang-24
m68k                  bvme6000_defconfig    gcc-16.2.0
m68k                           defconfig    gcc-16.2.0
m68k                   m5407c3_defconfig    gcc-16.2.0
m68k                  m5475evb_defconfig    gcc-16.2.0
m68k                     multi_defconfig    gcc-16.2.0
m68k            randconfig-2000-20261220    gcc-9.5.0
m68k            randconfig-2000-20261221    gcc-11.5.0
m68k            randconfig-2001-20261220    gcc-8.5.0
m68k            randconfig-2001-20261221    gcc-11.5.0
m68k            randconfig-2200-20261220    gcc-15.3.0 smatch
m68k            randconfig-2200-20261221    gcc-10.5.0 smatch
m68k           randconfig-r2103-20261221    gcc-10.5.0 cocci
m68k           randconfig-r2105-20261220    gcc-14     cocci
m68k           randconfig-r2108-20261221    gcc-11.5.0 cocci
m68k           randconfig-r2109-20261220    clang-24   cocci
m68k           randconfig-r2110-20261221    gcc-15.3.0 cocci
m68k           randconfig-r2305-20261220    gcc-14     sparse
microblaze                   allnoconfig    gcc-16.2.0
microblaze                  allyesconfig    gcc-16.2.0
microblaze                     defconfig    gcc-16.2.0
microblaze                 mmu_defconfig    gcc-16.2.0
microblaze      randconfig-2000-20261220    gcc-8.5.0
microblaze      randconfig-2000-20261221    gcc-11.5.0
microblaze      randconfig-2001-20261220    gcc-10.5.0
microblaze      randconfig-2001-20261221    gcc-11.5.0
microblaze      randconfig-2200-20261220    gcc-14.4.0 smatch
microblaze      randconfig-2200-20261221    gcc-15.3.0 smatch
microblaze     randconfig-r2103-20261220    gcc-10.5.0 cocci
microblaze     randconfig-r2105-20261221    gcc-10.5.0 cocci
microblaze     randconfig-r2107-20261221    clang-23   cocci
microblaze     randconfig-r2300-20261221    gcc-16.2.0 sparse
microblaze     randconfig-r2311-20261221    gcc-13.5.0 sparse
mips                        allmodconfig    gcc-16.2.0
mips                         allnoconfig    gcc-16.2.0
mips                        allyesconfig    gcc-16.2.0
mips                     ath25_defconfig    clang-24
mips                  bmips_be_defconfig    gcc-16.2.0
mips             decstation_64_defconfig    gcc-16.2.0
mips                      ip22_defconfig    gcc-16.2.0
mips                 maltasmvp_defconfig    gcc-16.2.0
mips            randconfig-2000-20261220    gcc-12.5.0
mips            randconfig-2000-20261221    gcc-13.5.0
mips            randconfig-2001-20261220    gcc-12.5.0
mips            randconfig-2001-20261221    gcc-13.5.0
mips            randconfig-2002-20261220    gcc-12.5.0
mips            randconfig-2002-20261221    gcc-13.5.0
mips            randconfig-2200-20261220    clang-24   smatch
mips            randconfig-2200-20261221    gcc-9.5.0  smatch
mips           randconfig-r2110-20261220    clang-24   cocci
mips           randconfig-r2110-20261220    gcc-16.2.0 cocci
mips           randconfig-r2301-20261220    gcc-11.5.0 sparse
mips           randconfig-r2306-20261220    gcc-15.3.0 sparse
mips                      rs90_defconfig    gcc-16.2.0
mips                      xway_defconfig    gcc-16.2.0
nios2                    10m50_defconfig    gcc-16.2.0
nios2                       allmodconfig    gcc-16.2.0
nios2                        allnoconfig    gcc-16.2.0
nios2                          defconfig    gcc-11.5.0
nios2           randconfig-2000-20261220    gcc-8.5.0
nios2           randconfig-2000-20261221    gcc-8.5.0
nios2           randconfig-2001-20261220    gcc-8.5.0
nios2           randconfig-2001-20261221    gcc-8.5.0
nios2           randconfig-2002-20261220    gcc-11.5.0
nios2           randconfig-2002-20261221    gcc-11.5.0
nios2           randconfig-2003-20261220    gcc-8.5.0
nios2           randconfig-2003-20261221    gcc-11.5.0
nios2           randconfig-2200-20261220    gcc-11.5.0 smatch
nios2           randconfig-2200-20261221    gcc-8.5.0  smatch
nios2          randconfig-r2101-20261221    gcc-10.5.0 cocci
nios2          randconfig-r2302-20261220    gcc-14     sparse
openrisc                    allmodconfig    gcc-16.2.0
openrisc                     allnoconfig    gcc-16.2.0
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261220    gcc-12.5.0
openrisc        randconfig-2000-20261221    gcc-13.5.0
openrisc        randconfig-2001-20261220    gcc-12.5.0
openrisc        randconfig-2001-20261221    gcc-13.5.0
openrisc        randconfig-2002-20261220    gcc-12.5.0
openrisc        randconfig-2002-20261221    gcc-13.5.0
openrisc        randconfig-2200-20261220    gcc-10.5.0 smatch
openrisc        randconfig-2200-20261221    gcc-15.3.0 smatch
openrisc       randconfig-r2102-20261221    gcc-10.5.0 cocci
openrisc       randconfig-r2110-20261221    gcc-16.2.0 cocci
openrisc            simple_smp_defconfig    gcc-16.2.0
parisc                      allmodconfig    gcc-16.2.0
parisc                       allnoconfig    gcc-16.2.0
parisc                      allyesconfig    clang-24
parisc                         defconfig    gcc-16.2.0
parisc          randconfig-2000-20261220    gcc-14.4.0
parisc          randconfig-2000-20261221    gcc-8.5.0
parisc          randconfig-2001-20261220    gcc-8.5.0
parisc          randconfig-2001-20261221    gcc-8.5.0
parisc          randconfig-2002-20261220    gcc-8.5.0
parisc          randconfig-2002-20261221    clang-24
parisc          randconfig-2003-20261220    gcc-12.5.0
parisc          randconfig-2003-20261221    clang-24
parisc          randconfig-2200-20261220    gcc-16.2.0 smatch
parisc          randconfig-2200-20261221    gcc-9.5.0  smatch
parisc         randconfig-r2101-20261220    gcc-15.3.0 cocci
parisc         randconfig-r2106-20261221    gcc-16.2.0 cocci
parisc         randconfig-r2109-20261221    gcc-11.5.0 cocci
parisc         randconfig-r2109-20261221    gcc-15.3.0 cocci
parisc         randconfig-r2110-20261221    gcc-11.5.0 cocci
parisc         randconfig-r2111-20261220    gcc-8.5.0  cocci
parisc         randconfig-r2301-20261221    gcc-16.2.0 sparse
parisc64                       defconfig    gcc-16.2.0
powerpc                     allmodconfig    gcc-16.2.0
powerpc                      allnoconfig    gcc-16.2.0
powerpc                 bamboo_defconfig    gcc-16.2.0
powerpc                 ep88xc_defconfig    gcc-16.2.0
powerpc                 katmai_defconfig    clang-17
powerpc                 mgcoge_defconfig    gcc-16.2.0
powerpc              microwatt_defconfig    gcc-16.2.0
powerpc            mpc8313_rdb_defconfig    gcc-16.2.0
powerpc            mpc834x_itx_defconfig    clang-24
powerpc            mpc836x_rdk_defconfig    clang-24
powerpc             mpc885_ads_defconfig    gcc-16.2.0
powerpc               mvme5100_defconfig    gcc-16.2.0
powerpc                 pasemi_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261220    clang-24
powerpc         randconfig-2000-20261221    gcc-8.5.0
powerpc         randconfig-2001-20261220    clang-24
powerpc         randconfig-2001-20261221    gcc-8.5.0
powerpc         randconfig-2002-20261220    gcc-8.5.0
powerpc         randconfig-2002-20261221    gcc-8.5.0
powerpc         randconfig-2003-20261220    gcc-15.3.0
powerpc         randconfig-2003-20261221    clang-24
powerpc         randconfig-2004-20261220    clang-24
powerpc         randconfig-2004-20261221    clang-24
powerpc         randconfig-2200-20261220    gcc-11.5.0 smatch
powerpc         randconfig-2200-20261221    clang-17   smatch
powerpc        randconfig-r2107-20261220    gcc-8.5.0  cocci
powerpc        randconfig-r2110-20261220    gcc-15.3.0 cocci
powerpc        randconfig-r2111-20261221    gcc-16.2.0 cocci
powerpc        randconfig-r2302-20261221    gcc-16.2.0 sparse
powerpc        randconfig-r2306-20261220    gcc-13.5.0 sparse
powerpc        randconfig-r2311-20261220    gcc-16.2.0 sparse
powerpc                tqm8540_defconfig    gcc-16.2.0
powerpc64       randconfig-2000-20261220    gcc-11.5.0
powerpc64       randconfig-2000-20261221    gcc-8.5.0
powerpc64       randconfig-2001-20261220    clang-17
powerpc64       randconfig-2001-20261221    gcc-8.5.0
powerpc64       randconfig-2002-20261220    clang-24
powerpc64       randconfig-2002-20261221    gcc-8.5.0
powerpc64       randconfig-2003-20261220    clang-20
powerpc64       randconfig-2003-20261221    clang-24
powerpc64       randconfig-2004-20261220    gcc-15.3.0
powerpc64       randconfig-2004-20261221    clang-24
powerpc64       randconfig-2200-20261220    gcc-10.5.0 smatch
powerpc64       randconfig-2200-20261221    gcc-16.2.0 smatch
powerpc64      randconfig-r2107-20261221    gcc-16.2.0 cocci
powerpc64      randconfig-r2109-20261221    clang-23   cocci
powerpc64      randconfig-r2309-20261220    gcc-15.3.0 sparse
riscv                        allnoconfig    gcc-16.2.0
riscv                       allyesconfig    clang-24
riscv                          defconfig    clang-19
riscv               nommu_k210_defconfig    gcc-16.2.0
riscv           randconfig-2000-20261220    gcc-13.5.0
riscv           randconfig-2000-20261221    clang-17
riscv           randconfig-2001-20261220    clang-18
riscv           randconfig-2001-20261221    clang-17
riscv           randconfig-2002-20261220    gcc-9.5.0
riscv           randconfig-2002-20261221    clang-17
riscv           randconfig-2003-20261220    clang-17
riscv           randconfig-2003-20261221    clang-17
riscv           randconfig-2004-20261220    gcc-13.5.0
riscv           randconfig-2004-20261221    clang-17
riscv           randconfig-2005-20261220    gcc-8.5.0
riscv           randconfig-2005-20261221    clang-17
riscv           randconfig-2006-20261220    gcc-9.5.0
riscv           randconfig-2006-20261221    gcc-16.2.0
riscv           randconfig-2007-20261220    clang-17
riscv           randconfig-2007-20261221    gcc-16.2.0
riscv           randconfig-2200-20261220    clang-22   smatch
riscv           randconfig-2200-20261221    gcc-8.5.0  smatch
riscv          randconfig-r2100-20261220    gcc-13.5.0 cocci
riscv          randconfig-r2104-20261220    gcc-13.5.0 cocci
riscv          randconfig-r2107-20261220    clang-24   cocci
riscv          randconfig-r2108-20261221    gcc-16.2.0 cocci
riscv          randconfig-r2304-20261221    gcc-16.2.0 sparse
s390                        allmodconfig    clang-24
s390                         allnoconfig    gcc-16.2.0
s390                        allyesconfig    gcc-16.2.0
s390                           defconfig    clang-23
s390            randconfig-2000-20261220    clang-24
s390            randconfig-2000-20261221    clang-17
s390            randconfig-2001-20261220    gcc-8.5.0
s390            randconfig-2001-20261221    clang-17
s390            randconfig-2002-20261220    gcc-9.5.0
s390            randconfig-2002-20261221    clang-17
s390            randconfig-2003-20261220    clang-22
s390            randconfig-2003-20261221    clang-17
s390            randconfig-2004-20261220    gcc-13.5.0
s390            randconfig-2004-20261221    clang-17
s390            randconfig-2005-20261220    gcc-15.3.0
s390            randconfig-2005-20261221    clang-17
s390            randconfig-2006-20261220    gcc-9.5.0
s390            randconfig-2006-20261221    gcc-16.2.0
s390            randconfig-2007-20261220    clang-24
s390            randconfig-2007-20261221    gcc-16.2.0
s390            randconfig-2200-20261220    gcc-8.5.0  smatch
s390            randconfig-2200-20261221    clang-17   smatch
s390           randconfig-r2100-20261220    clang-24   cocci
s390           randconfig-r2100-20261220    gcc-14     cocci
s390           randconfig-r2102-20261220    gcc-14     cocci
s390           randconfig-r2103-20261220    gcc-13.5.0 cocci
s390           randconfig-r2106-20261221    gcc-15.3.0 cocci
s390           randconfig-r2108-20261220    clang-24   cocci
s390           randconfig-r2108-20261221    gcc-15.3.0 cocci
s390           randconfig-r2111-20261220    gcc-15.3.0 cocci
s390           randconfig-r2303-20261220    gcc-11.5.0 sparse
s390           randconfig-r2304-20261221    gcc-16.2.0 sparse
s390           randconfig-r2307-20261221    gcc-13.5.0 sparse
s390           randconfig-r2308-20261220    gcc-11.5.0 sparse
sh                           allnoconfig    gcc-16.2.0
sh                          allyesconfig    clang-24
sh                             defconfig    clang-24
sh                   edosk7705_defconfig    gcc-16.2.0
sh                     landisk_defconfig    gcc-16.2.0
sh                     lboxre2_defconfig    gcc-16.2.0
sh              randconfig-2000-20261220    gcc-16.2.0
sh              randconfig-2000-20261221    gcc-16.2.0
sh              randconfig-2001-20261220    gcc-14.4.0
sh              randconfig-2001-20261221    gcc-16.2.0
sh              randconfig-2002-20261220    gcc-16.2.0
sh              randconfig-2002-20261221    gcc-16.2.0
sh              randconfig-2003-20261220    gcc-16.2.0
sh              randconfig-2003-20261221    gcc-16.2.0
sh              randconfig-2004-20261220    gcc-12.5.0
sh              randconfig-2004-20261221    gcc-16.2.0
sh              randconfig-2005-20261220    gcc-10.5.0
sh              randconfig-2005-20261221    gcc-16.2.0
sh              randconfig-2006-20261220    gcc-16.2.0
sh              randconfig-2006-20261221    gcc-16.2.0
sh              randconfig-2007-20261220    gcc-10.5.0
sh              randconfig-2007-20261221    gcc-16.2.0
sh              randconfig-2200-20261220    gcc-14.4.0 smatch
sh              randconfig-2200-20261221    gcc-16.2.0 smatch
sh             randconfig-r2104-20261220    gcc-14     cocci
sh             randconfig-r2105-20261220    gcc-16.2.0 cocci
sh             randconfig-r2303-20261220    gcc-14     sparse
sh             randconfig-r2303-20261221    gcc-14     sparse
sh             randconfig-r2304-20261221    gcc-14     sparse
sh             randconfig-r2306-20261220    gcc-12.5.0 sparse
sh             randconfig-r2307-20261220    gcc-12.5.0 sparse
sh             randconfig-r2311-20261220    gcc-15.3.0 sparse
sh                     rsk7201_defconfig    gcc-16.2.0
sh                     rsk7269_defconfig    gcc-16.2.0
sh                     sdk7780_defconfig    gcc-16.2.0
sh                     sdk7786_defconfig    gcc-16.2.0
sh                      se7705_defconfig    gcc-16.2.0
sh                        shx3_defconfig    gcc-16.2.0
sh                         ul2_defconfig    gcc-16.2.0
sparc                        allnoconfig    gcc-16.2.0
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261220    gcc-16.2.0
sparc           randconfig-2000-20261221    gcc-14
sparc           randconfig-2001-20261220    gcc-8.5.0
sparc           randconfig-2001-20261221    gcc-14
sparc           randconfig-2002-20261220    gcc-8.5.0
sparc           randconfig-2002-20261221    gcc-8.5.0
sparc           randconfig-2003-20261220    gcc-8.5.0
sparc           randconfig-2003-20261221    gcc-8.5.0
sparc           randconfig-2200-20261220    gcc-14.4.0 smatch
sparc           randconfig-2200-20261221    gcc-11.5.0 smatch
sparc          randconfig-r2107-20261221    gcc-15.3.0 cocci
sparc          randconfig-r2111-20261220    clang-24   cocci
sparc          randconfig-r2303-20261221    gcc-16.2.0 sparse
sparc          randconfig-r2305-20261220    gcc-16.2.0 sparse
sparc          randconfig-r2308-20261220    gcc-8.5.0  sparse
sparc          randconfig-r2309-20261220    gcc-12.5.0 sparse
sparc          randconfig-r2309-20261221    gcc-13.5.0 sparse
sparc64                     alldefconfig    gcc-16.2.0
sparc64                     allmodconfig    gcc-16.2.0
sparc64                        defconfig    clang-24
sparc64         randconfig-2000-20261220    clang-20
sparc64         randconfig-2000-20261221    gcc-14
sparc64         randconfig-2001-20261220    gcc-15.3.0
sparc64         randconfig-2001-20261221    gcc-14
sparc64         randconfig-2002-20261220    clang-24
sparc64         randconfig-2002-20261221    gcc-8.5.0
sparc64         randconfig-2003-20261220    clang-24
sparc64         randconfig-2003-20261221    gcc-8.5.0
sparc64         randconfig-2200-20261220    gcc-8.5.0  smatch
sparc64         randconfig-2200-20261221    clang-21   smatch
sparc64        randconfig-r2106-20261220    gcc-9.5.0  cocci
sparc64        randconfig-r2106-20261221    clang-23   cocci
sparc64        randconfig-r2107-20261220    gcc-8.5.0  cocci
sparc64        randconfig-r2108-20261220    clang-24   cocci
sparc64        randconfig-r2302-20261220    gcc-11.5.0 sparse
sparc64        randconfig-r2310-20261220    clang-24   sparse
um                          alldefconfig    gcc-16.2.0
um                           allnoconfig    gcc-16.2.0
um                             defconfig    clang-24
um                        i386_defconfig    clang-24
um              randconfig-2000-20261220    gcc-13
um              randconfig-2000-20261221    gcc-14
um              randconfig-2001-20261220    clang-23
um              randconfig-2001-20261221    gcc-14
um              randconfig-2002-20261220    gcc-14
um              randconfig-2002-20261221    gcc-8.5.0
um              randconfig-2003-20261220    clang-24
um              randconfig-2003-20261221    gcc-8.5.0
um              randconfig-2200-20261220    clang-24   smatch
um              randconfig-2200-20261221    clang-24   smatch
um             randconfig-r2101-20261220    gcc-14     cocci
um             randconfig-r2109-20261220    clang-24   cocci
um             randconfig-r2300-20261220    gcc-14     sparse
um             randconfig-r2300-20261221    gcc-14     sparse
um             randconfig-r2302-20261221    gcc-14     sparse
um             randconfig-r2310-20261220    gcc-14     sparse
um                      x86_64_defconfig    clang-24
x86_64                       allnoconfig    gcc-16.2.0
x86_64                         defconfig    clang-24
x86_64                             kexec    gcc-14
x86_64          randconfig-2000-20261220    gcc-14
x86_64          randconfig-2000-20261221    clang-23
x86_64          randconfig-2001-20261220    gcc-14
x86_64          randconfig-2001-20261221    clang-23
x86_64          randconfig-2002-20261220    gcc-14
x86_64          randconfig-2002-20261221    clang-23
x86_64          randconfig-2003-20261220    gcc-14
x86_64          randconfig-2003-20261221    clang-23
x86_64          randconfig-2004-20261220    gcc-14
x86_64          randconfig-2004-20261221    clang-23
x86_64          randconfig-2005-20261220    gcc-14
x86_64          randconfig-2005-20261221    clang-23
x86_64          randconfig-2006-20261220    clang-23
x86_64          randconfig-2006-20261220    gcc-14
x86_64          randconfig-2006-20261221    clang-23
x86_64          randconfig-2007-20261220    clang-23
x86_64          randconfig-2007-20261220    gcc-14
x86_64          randconfig-2007-20261221    clang-23
x86_64          randconfig-2008-20261220    clang-23
x86_64          randconfig-2008-20261221    clang-23
x86_64          randconfig-2009-20261220    clang-23
x86_64          randconfig-2009-20261221    clang-23
x86_64          randconfig-2010-20261220    clang-23
x86_64          randconfig-2010-20261221    clang-23
x86_64          randconfig-2011-20261220    clang-23
x86_64          randconfig-2011-20261221    clang-23
x86_64          randconfig-2100-20261220    gcc-14     cocci
x86_64          randconfig-2100-20261221    gcc-12     cocci
x86_64          randconfig-2101-20261220    gcc-14     cocci
x86_64          randconfig-2101-20261221    gcc-12     cocci
x86_64          randconfig-2102-20261220    gcc-14     cocci
x86_64          randconfig-2102-20261221    gcc-12     cocci
x86_64          randconfig-2103-20261220    gcc-14     cocci
x86_64          randconfig-2103-20261221    gcc-12     cocci
x86_64          randconfig-2104-20261220    clang-23   cocci
x86_64          randconfig-2104-20261221    gcc-12     cocci
x86_64          randconfig-2105-20261220    clang-23   cocci
x86_64          randconfig-2105-20261221    gcc-12     cocci
x86_64          randconfig-2200-20261220    gcc-14     smatch
x86_64          randconfig-2200-20261221    clang-23   smatch
x86_64          randconfig-2300-20261220    gcc-14     sparse
x86_64          randconfig-2300-20261221    clang-23   sparse
x86_64          randconfig-2301-20261220    clang-23   sparse
x86_64          randconfig-2301-20261221    clang-23   sparse
x86_64          randconfig-2302-20261220    clang-23   sparse
x86_64          randconfig-2302-20261221    clang-23   sparse
x86_64         randconfig-r2107-20261220    gcc-15.3.0 cocci
x86_64         randconfig-r2111-20261221    gcc-15.3.0 cocci
x86_64         randconfig-r2300-20261220    gcc-11.5.0 sparse
x86_64         randconfig-r2304-20261220    gcc-12     sparse
x86_64         randconfig-r2304-20261220    gcc-14     sparse
x86_64         randconfig-r2311-20261220    gcc-12.5.0 sparse
x86_64                          rhel-9.4    gcc-14
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    gcc-14
x86_64               rhel-9.4-kselftests    gcc-14
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa                      alldefconfig    gcc-16.2.0
xtensa                       allnoconfig    gcc-16.2.0
xtensa                      allyesconfig    gcc-16.2.0
xtensa           generic_kc705_defconfig    gcc-16.2.0
xtensa                     iss_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261220    gcc-8.5.0
xtensa          randconfig-2000-20261221    gcc-8.5.0
xtensa          randconfig-2001-20261220    gcc-16.2.0
xtensa          randconfig-2001-20261221    gcc-8.5.0
xtensa          randconfig-2002-20261220    gcc-8.5.0
xtensa          randconfig-2002-20261221    gcc-8.5.0
xtensa          randconfig-2003-20261220    gcc-16.2.0
xtensa          randconfig-2003-20261221    gcc-8.5.0
xtensa          randconfig-2200-20261220    gcc-16.2.0 smatch
xtensa          randconfig-2200-20261221    gcc-13.5.0 smatch
xtensa         randconfig-r2105-20261220    gcc-13.5.0 cocci
xtensa         randconfig-r2106-20261220    gcc-15.3.0 cocci
xtensa         randconfig-r2109-20261221    gcc-16.2.0 cocci
xtensa         randconfig-r2306-20261220    gcc-8.5.0  sparse
xtensa         randconfig-r2307-20261220    gcc-15.3.0 sparse
xtensa               xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
