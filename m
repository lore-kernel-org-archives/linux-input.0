Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083138;
	b=vVGVBTLwZ/hBU6L5aPklGH37cTrkiBEI9VyUIvnrv/xZ/xnv41bDFHPrz1Upr/nHaEUJ
	 /fALEmjVbdgVQWTBjAP0JrIp+gzTjJrNqsJLceSimgU4cjHnP+1mk4ri5vgUwBEBE62zY
	 caUY7T0ejtQTDf/XUVpgYrRL8MJD+RCoLPYVSfsdlAt8Z9OpIsRs3hJ5+fZMxX1M2ilH4
	 OCS28/J6V+kXyd7LYbKz8Q6kj1K2ZNu7cq7h2O3KADrdNp/7Rnlav0vwyN2pnhJoeIAps
	 ezZ1fU3tesroblsiEE2jRb/zDX/CJ6lybM8F6kaKGxr8C1VuUkI8/DX/JTKcgS12X1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083138;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WWm8U/b4q0ltsce8j5jphzFSuveBRURyaNWefEq/E30=;
	b=PS4eCW2Nh+jei+h++IgyBHSq27xY9eGVNaUPFuwQ5AAmv2bPbOO8tXqczL/Szh2bVCiC
	 Tq563pKgBUh2ILIy2ALmdN6M50lSniUPS3ki/2VwSBOjAab3LEQ+bNS2LF4CzZQoGRLXe
	 kKuzTEvgbb3I9Q3/mQlVhs2I/JS9FxDGtwnoLje80j3ecg7EfDAmgCGy0JZiFzKMWaT3u
	 jQjRmkQqZI0yakk8gwSNr5zR2ZgHMT7Ps71x+/+6FY+q4poWrmd2kOPrST8fJqGix/ycN
	 NmbLGLpXPUPUjdfW9jMB77cmyKMD5sxyd/aIxG1/Nl6Y11yixv8diK7lcUtfNfDQrsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jY3tCYJr;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6159D606A31A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 23:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6159D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jY3tCYJr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796083137; x=1827619137;
  h=date:from:to:cc:subject:message-id;
  bh=WWm8U/b4q0ltsce8j5jphzFSuveBRURyaNWefEq/E30=;
  b=jY3tCYJrd5kkzwSG+oPPFBdxCO6u7kGtpvV/9klQ3gvuZJxFkplcyW6M
   wvGiKd2r3xnhLQs2k73iJ7NSbG+vllgJI+xS8fh2TB3t6WA5ClwM/BtNq
   ddV8vYZ1ivh6As85NTQv/6H7EI/lirB0XGZ1pRxGNj7ahflDjwoD9qe8a
   xcLUHo8smIpKQBCglpWBknBR0fCqRlXsdmMc0+N/CG8k8u0cYplHPoBIZ
   36dPdsd6Ln2siYwMOBYkvUzBIsJaoll8lt8wE1EXq0Pjzjk1akyuonlqM
   4HHXtTak3hD364TDjXSp2rAnAgoCQ6HD64AzLOK9hsBIFGSnTP2uxh5e3
   Q==;
X-CSE-ConnectionGUID: RK+6dr2bTB+nOFlATa2TSg==
X-CSE-MsgGUID: 7pDCYQ9OTdSnAeWDS0BjFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4842114"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4842114"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:58:57 -0800
X-CSE-ConnectionGUID: WCYNq9uiT4S5JaaKMSGi0w==
X-CSE-MsgGUID: wGeVGyYSTWKUdrvTD9lv6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13046667"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 30 Nov 2026 15:58:54 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYBGm-00000001blh-1KJg;
	Mon, 30 Nov 2026 23:58:52 +0000
Date: Tue, 01 Dec 2026 07:58:36 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:for-linus] BUILD SUCCESS
 19ac3e9cc71193de1036320cb2f6daaeb2feb905
Message-ID: <20261201075836.eqEhvowG-lkp@intel.com>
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
branch HEAD: 19ac3e9cc71193de1036320cb2f6daaeb2feb905  Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing

elapsed time: 782m

configs tested: 588
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261130    gcc-8.5.0
alpha                 randconfig-2001-20261130    gcc-8.5.0
alpha                 randconfig-2200-20261130    gcc-14.4.0 smatch
alpha                randconfig-r2102-20261130    gcc-13.5.0 cocci
alpha                randconfig-r2104-20261130    gcc-8.5.0  cocci
alpha                randconfig-r2105-20261130    clang-24   cocci
alpha                randconfig-r2107-20261130    clang-22   cocci
alpha                randconfig-r2306-20261130    clang-24   sparse
alpha                randconfig-r2306-20261130    gcc-10.5.0 sparse
alpha                randconfig-r2309-20261130    gcc-12.5.0 sparse
alpha                randconfig-r2310-20261130    clang-24   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs103_defconfig    clang-17
arc                                  defconfig    gcc-16.2.0
arc                          haps_hs_defconfig    clang-17
arc                         nsimosci_defconfig    clang-24
arc                   randconfig-1000-20261130    gcc-8.5.0
arc                   randconfig-1000-20261201    clang-24
arc                   randconfig-1001-20261130    gcc-8.5.0
arc                   randconfig-1001-20261201    clang-24
arc                   randconfig-2000-20261130    gcc-8.5.0
arc                   randconfig-2001-20261130    gcc-8.5.0
arc                   randconfig-2002-20261130    gcc-8.5.0
arc                   randconfig-2003-20261130    gcc-8.5.0
arc                   randconfig-2004-20261130    gcc-8.5.0
arc                   randconfig-2005-20261130    gcc-8.5.0
arc                   randconfig-2200-20261130    gcc-14.4.0 smatch
arc                  randconfig-r2103-20261130    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261130    gcc-11.5.0 cocci
arc                  randconfig-r2104-20261130    gcc-16.2.0 cocci
arc                  randconfig-r2105-20261130    gcc-11.5.0 cocci
arc                  randconfig-r2106-20261130    clang-17   cocci
arc                  randconfig-r2107-20261130    clang-17   cocci
arc                  randconfig-r2110-20261130    gcc-14     cocci
arc                  randconfig-r2111-20261130    gcc-14.4.0 cocci
arc                  randconfig-r2111-20261130    gcc-15.3.0 cocci
arc                  randconfig-r2305-20261130    gcc-8.5.0  sparse
arc                  randconfig-r2306-20261130    gcc-13.5.0 sparse
arc                  randconfig-r2307-20261130    clang-24   sparse
arc                  randconfig-r2307-20261130    gcc-15.3.0 sparse
arc                  randconfig-r2308-20261130    gcc-12.5.0 sparse
arc                  randconfig-r2310-20261130    gcc-15.3.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                         clps711x_defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                              mxs_defconfig    clang-17
arm                   randconfig-1000-20261130    gcc-8.5.0
arm                   randconfig-1000-20261201    clang-24
arm                   randconfig-1001-20261130    gcc-8.5.0
arm                   randconfig-1001-20261201    clang-24
arm                   randconfig-1002-20261130    gcc-8.5.0
arm                   randconfig-1002-20261201    clang-24
arm                   randconfig-1003-20261130    gcc-8.5.0
arm                   randconfig-1003-20261201    clang-24
arm                   randconfig-2000-20261130    gcc-8.5.0
arm                   randconfig-2001-20261130    gcc-8.5.0
arm                   randconfig-2002-20261130    gcc-8.5.0
arm                   randconfig-2200-20261130    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261130    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261130    clang-24   cocci
arm                  randconfig-r2104-20261130    gcc-8.5.0  cocci
arm                  randconfig-r2111-20261130    clang-22   cocci
arm                  randconfig-r2301-20261130    gcc-8.5.0  sparse
arm                  randconfig-r2305-20261130    gcc-13.5.0 sparse
arm                  randconfig-r2306-20261130    gcc-11.5.0 sparse
arm                  randconfig-r2311-20261130    gcc-12.5.0 sparse
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261130    gcc-16.2.0
arm64                 randconfig-1000-20261201    gcc-16.2.0
arm64                 randconfig-1001-20261130    gcc-16.2.0
arm64                 randconfig-1001-20261201    gcc-16.2.0
arm64                 randconfig-1002-20261130    gcc-16.2.0
arm64                 randconfig-1002-20261201    gcc-16.2.0
arm64                 randconfig-1003-20261130    gcc-16.2.0
arm64                 randconfig-1003-20261201    gcc-16.2.0
arm64                 randconfig-2000-20261130    gcc-8.5.0
arm64                 randconfig-2001-20261130    gcc-8.5.0
arm64                 randconfig-2002-20261130    gcc-8.5.0
arm64                 randconfig-2200-20261130    gcc-13.5.0 smatch
arm64                randconfig-r2110-20261130    gcc-14.4.0 cocci
arm64                randconfig-r2304-20261130    gcc-15.3.0 sparse
arm64                randconfig-r2304-20261130    gcc-8.5.0  sparse
arm64                randconfig-r2305-20261130    gcc-15.3.0 sparse
arm64                randconfig-r2307-20261130    gcc-13.5.0 sparse
arm64                randconfig-r2310-20261130    clang-24   sparse
arm64                randconfig-r2310-20261130    gcc-11.5.0 sparse
arm64                randconfig-r2310-20261130    gcc-13.5.0 sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261130    gcc-16.2.0
csky                  randconfig-1000-20261201    gcc-16.2.0
csky                  randconfig-1001-20261130    gcc-16.2.0
csky                  randconfig-1001-20261201    gcc-16.2.0
csky                  randconfig-2000-20261130    gcc-8.5.0
csky                  randconfig-2001-20261130    gcc-8.5.0
csky                  randconfig-2200-20261130    gcc-16.2.0 smatch
csky                 randconfig-r2101-20261130    gcc-13.5.0 cocci
csky                 randconfig-r2103-20261130    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261130    gcc-14     cocci
csky                 randconfig-r2108-20261130    gcc-14.4.0 cocci
csky                 randconfig-r2108-20261130    gcc-15.3.0 cocci
csky                 randconfig-r2109-20261130    gcc-8.5.0  cocci
csky                 randconfig-r2110-20261130    clang-22   cocci
csky                 randconfig-r2300-20261130    gcc-8.5.0  sparse
csky                 randconfig-r2304-20261130    gcc-13.5.0 sparse
csky                 randconfig-r2310-20261130    gcc-12.5.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261201    gcc-9.5.0
hexagon               randconfig-1001-20261201    gcc-9.5.0
hexagon               randconfig-2000-20261130    gcc-8.5.0
hexagon               randconfig-2001-20261130    gcc-8.5.0
hexagon               randconfig-2200-20261130    clang-19   smatch
hexagon              randconfig-r2102-20261130    gcc-16.2.0 cocci
hexagon              randconfig-r2102-20261130    gcc-8.5.0  cocci
hexagon              randconfig-r2103-20261130    clang-24   cocci
hexagon              randconfig-r2104-20261130    clang-24   cocci
hexagon              randconfig-r2106-20261130    gcc-16.2.0 cocci
hexagon              randconfig-r2109-20261130    clang-17   cocci
hexagon              randconfig-r2109-20261130    gcc-14     cocci
hexagon              randconfig-r2308-20261130    gcc-14     sparse
hexagon              randconfig-r2309-20261130    gcc-10.5.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1000-20261201    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1001-20261201    clang-22
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1002-20261201    clang-22
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1003-20261201    clang-22
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1004-20261201    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386        buildonly-randconfig-1005-20261201    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261130    gcc-13
i386                  randconfig-1000-20261201    clang-22
i386                  randconfig-1001-20261130    gcc-13
i386                  randconfig-1001-20261201    clang-22
i386                  randconfig-1002-20261130    gcc-13
i386                  randconfig-1002-20261201    clang-22
i386                  randconfig-1003-20261130    gcc-13
i386                  randconfig-1003-20261201    clang-22
i386                  randconfig-1004-20261130    gcc-13
i386                  randconfig-1004-20261201    clang-22
i386                  randconfig-1005-20261130    gcc-13
i386                  randconfig-1005-20261201    clang-22
i386                  randconfig-1006-20261130    gcc-13
i386                  randconfig-1006-20261201    clang-22
i386                  randconfig-2000-20261130    gcc-14
i386                  randconfig-2001-20261130    gcc-14
i386                  randconfig-2002-20261130    gcc-14
i386                  randconfig-2003-20261130    gcc-14
i386                  randconfig-2004-20261130    gcc-14
i386                  randconfig-2005-20261130    gcc-14
i386                  randconfig-2100-20261130    clang-22   cocci
i386                  randconfig-2101-20261130    clang-22   cocci
i386                  randconfig-2102-20261130    clang-22   cocci
i386                  randconfig-2103-20261130    clang-22   cocci
i386                  randconfig-2104-20261130    clang-22   cocci
i386                  randconfig-2105-20261130    clang-22   cocci
i386                  randconfig-2200-20261130    gcc-14     smatch
i386                  randconfig-2300-20261130    clang-22   sparse
i386                  randconfig-2301-20261130    clang-22   sparse
i386                  randconfig-2302-20261130    clang-22   sparse
i386                 randconfig-r2101-20261130    gcc-14     cocci
i386                 randconfig-r2107-20261130    gcc-15.3.0 cocci
i386                 randconfig-r2110-20261130    clang-22   cocci
i386                 randconfig-r2111-20261130    clang-22   cocci
i386                 randconfig-r2303-20261130    gcc-13.5.0 sparse
i386                 randconfig-r2311-20261130    gcc-12.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261201    gcc-9.5.0
loongarch             randconfig-1001-20261201    gcc-9.5.0
loongarch             randconfig-2000-20261130    gcc-10.5.0
loongarch             randconfig-2001-20261130    gcc-10.5.0
loongarch             randconfig-2200-20261130    gcc-16.2.0 smatch
loongarch            randconfig-r2101-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2103-20261130    clang-24   cocci
loongarch            randconfig-r2106-20261130    gcc-14.4.0 cocci
loongarch            randconfig-r2106-20261130    gcc-8.5.0  cocci
loongarch            randconfig-r2109-20261130    gcc-15.3.0 cocci
loongarch            randconfig-r2308-20261130    clang-24   sparse
loongarch            randconfig-r2310-20261130    gcc-12.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                           amiga_defconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                             mac_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261130    gcc-8.5.0
m68k                  randconfig-2001-20261130    gcc-8.5.0
m68k                  randconfig-2200-20261130    gcc-11.5.0 smatch
m68k                 randconfig-r2100-20261130    gcc-13.5.0 cocci
m68k                 randconfig-r2101-20261130    gcc-9.5.0  cocci
m68k                 randconfig-r2102-20261130    clang-24   cocci
m68k                 randconfig-r2102-20261130    gcc-16.2.0 cocci
m68k                 randconfig-r2102-20261130    gcc-8.5.0  cocci
m68k                 randconfig-r2105-20261130    clang-24   cocci
m68k                 randconfig-r2105-20261130    gcc-16.2.0 cocci
m68k                 randconfig-r2108-20261130    clang-17   cocci
m68k                 randconfig-r2109-20261130    gcc-14.4.0 cocci
m68k                 randconfig-r2110-20261130    clang-17   cocci
m68k                 randconfig-r2302-20261130    gcc-13.5.0 sparse
m68k                 randconfig-r2306-20261130    clang-24   sparse
m68k                            virt_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261130    gcc-8.5.0
microblaze            randconfig-2001-20261130    gcc-8.5.0
microblaze            randconfig-2200-20261130    gcc-14.4.0 smatch
microblaze           randconfig-r2102-20261130    gcc-11.5.0 cocci
microblaze           randconfig-r2102-20261130    gcc-9.5.0  cocci
microblaze           randconfig-r2103-20261130    clang-24   cocci
microblaze           randconfig-r2104-20261130    gcc-11.5.0 cocci
microblaze           randconfig-r2106-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2107-20261130    gcc-8.5.0  cocci
microblaze           randconfig-r2111-20261130    gcc-14     cocci
microblaze           randconfig-r2308-20261130    gcc-15.3.0 sparse
microblaze           randconfig-r2311-20261130    clang-24   sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    clang-24
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                            gcw0_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261130    gcc-16.2.0
mips                  randconfig-2001-20261130    gcc-16.2.0
mips                  randconfig-2002-20261130    gcc-16.2.0
mips                  randconfig-2200-20261130    clang-20   smatch
mips                 randconfig-r2100-20261130    gcc-11.5.0 cocci
mips                 randconfig-r2101-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2103-20261130    gcc-11.5.0 cocci
mips                 randconfig-r2103-20261130    gcc-16.2.0 cocci
mips                 randconfig-r2103-20261130    gcc-9.5.0  cocci
mips                 randconfig-r2105-20261130    gcc-13.5.0 cocci
mips                 randconfig-r2105-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2106-20261130    gcc-15.3.0 cocci
mips                 randconfig-r2110-20261130    gcc-8.5.0  cocci
mips                 randconfig-r2111-20261130    clang-24   cocci
mips                 randconfig-r2111-20261130    gcc-16.2.0 cocci
mips                 randconfig-r2302-20261130    gcc-8.5.0  sparse
mips                 randconfig-r2305-20261130    gcc-13.5.0 sparse
mips                 randconfig-r2308-20261130    gcc-11.5.0 sparse
mips                 randconfig-r2309-20261130    gcc-13.5.0 sparse
mips                    sb1250_swarm_defconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261201    gcc-9.5.0
nios2                 randconfig-1001-20261201    gcc-9.5.0
nios2                 randconfig-2000-20261130    gcc-10.5.0
nios2                 randconfig-2001-20261130    gcc-10.5.0
nios2                 randconfig-2200-20261130    gcc-11.5.0 smatch
nios2                randconfig-r2100-20261130    clang-24   cocci
nios2                randconfig-r2101-20261130    clang-24   cocci
nios2                randconfig-r2106-20261130    clang-22   cocci
nios2                randconfig-r2108-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2111-20261130    gcc-8.5.0  cocci
nios2                randconfig-r2300-20261130    gcc-13.5.0 sparse
nios2                randconfig-r2300-20261130    gcc-14     sparse
nios2                randconfig-r2306-20261130    gcc-16.2.0 sparse
nios2                randconfig-r2307-20261130    gcc-10.5.0 sparse
nios2                randconfig-r2309-20261130    gcc-16.2.0 sparse
nios2                randconfig-r2310-20261130    gcc-10.5.0 sparse
nios2                randconfig-r2311-20261130    gcc-15.3.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                   or1klitex_defconfig    clang-17
openrisc                   or1klitex_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261130    gcc-16.2.0
openrisc              randconfig-2001-20261130    gcc-16.2.0
openrisc              randconfig-2002-20261130    gcc-16.2.0
openrisc              randconfig-2200-20261130    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261130    gcc-16.2.0 cocci
openrisc             randconfig-r2104-20261130    gcc-14     cocci
openrisc             randconfig-r2106-20261130    clang-17   cocci
openrisc             randconfig-r2106-20261130    clang-22   cocci
openrisc             randconfig-r2107-20261130    clang-22   cocci
openrisc             randconfig-r2108-20261130    gcc-15.3.0 cocci
openrisc             randconfig-r2110-20261130    gcc-15.3.0 cocci
openrisc             randconfig-r2301-20261130    gcc-15.3.0 sparse
openrisc             randconfig-r2305-20261130    clang-24   sparse
openrisc             randconfig-r2305-20261130    gcc-14     sparse
openrisc             randconfig-r2306-20261130    gcc-14     sparse
openrisc             randconfig-r2311-20261130    gcc-16.2.0 sparse
openrisc                        virt_defconfig    gcc-16.2.0
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261201    gcc-12.5.0
parisc                randconfig-1001-20261201    gcc-12.5.0
parisc                randconfig-2000-20261130    gcc-10.5.0
parisc                randconfig-2001-20261130    gcc-10.5.0
parisc               randconfig-r2100-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261130    gcc-11.5.0 cocci
parisc               randconfig-r2102-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2103-20261130    gcc-8.5.0  cocci
parisc               randconfig-r2104-20261130    gcc-9.5.0  cocci
parisc               randconfig-r2106-20261130    clang-24   cocci
parisc               randconfig-r2107-20261130    gcc-16.2.0 cocci
parisc               randconfig-r2108-20261130    clang-22   cocci
parisc               randconfig-r2110-20261130    clang-24   cocci
parisc               randconfig-r2301-20261130    gcc-13.5.0 sparse
parisc               randconfig-r2304-20261130    clang-24   sparse
parisc               randconfig-r2306-20261130    gcc-12.5.0 sparse
parisc               randconfig-r2307-20261130    gcc-12.5.0 sparse
parisc               randconfig-r2309-20261130    gcc-15.3.0 sparse
parisc               randconfig-r2311-20261130    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                        ebony_defconfig    clang-17
powerpc                      ep8248e_defconfig    clang-24
powerpc                  linkstation_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                       pmac32_defconfig    clang-24
powerpc                        ppc64_defconfig    clang-24
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261201    gcc-12.5.0
powerpc               randconfig-1001-20261201    gcc-12.5.0
powerpc               randconfig-2000-20261130    gcc-11.5.0
powerpc               randconfig-2001-20261130    gcc-11.5.0
powerpc               randconfig-2002-20261130    gcc-11.5.0
powerpc               randconfig-2200-20261130    clang-24   smatch
powerpc              randconfig-r2100-20261130    gcc-14     cocci
powerpc              randconfig-r2101-20261130    clang-24   cocci
powerpc              randconfig-r2108-20261130    clang-17   cocci
powerpc              randconfig-r2109-20261130    clang-17   cocci
powerpc              randconfig-r2109-20261130    clang-22   cocci
powerpc              randconfig-r2300-20261130    gcc-13.5.0 sparse
powerpc              randconfig-r2302-20261130    gcc-15.3.0 sparse
powerpc              randconfig-r2307-20261130    gcc-16.2.0 sparse
powerpc              randconfig-r2311-20261130    gcc-13.5.0 sparse
powerpc              randconfig-r2311-20261130    gcc-15.3.0 sparse
powerpc                   storcenter_defconfig    clang-24
powerpc                      taishan_defconfig    clang-17
powerpc64             randconfig-1000-20261201    gcc-12.5.0
powerpc64             randconfig-1001-20261201    gcc-12.5.0
powerpc64             randconfig-2000-20261130    gcc-11.5.0
powerpc64             randconfig-2001-20261130    gcc-11.5.0
powerpc64             randconfig-2002-20261130    gcc-11.5.0
powerpc64             randconfig-2200-20261130    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2102-20261130    clang-24   cocci
powerpc64            randconfig-r2103-20261130    gcc-11.5.0 cocci
powerpc64            randconfig-r2104-20261130    clang-24   cocci
powerpc64            randconfig-r2105-20261130    gcc-8.5.0  cocci
powerpc64            randconfig-r2107-20261130    clang-17   cocci
powerpc64            randconfig-r2108-20261130    gcc-8.5.0  cocci
powerpc64            randconfig-r2109-20261130    clang-22   cocci
powerpc64            randconfig-r2111-20261130    gcc-8.5.0  cocci
powerpc64            randconfig-r2302-20261130    clang-24   sparse
powerpc64            randconfig-r2302-20261130    gcc-14     sparse
powerpc64            randconfig-r2310-20261130    gcc-15.3.0 sparse
powerpc64            randconfig-r2310-20261130    gcc-16.2.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261201    gcc-16.2.0
riscv                 randconfig-1001-20261201    gcc-16.2.0
riscv                 randconfig-2000-20261130    gcc-15.3.0
riscv                 randconfig-2001-20261130    gcc-15.3.0
riscv                 randconfig-2002-20261130    gcc-15.3.0
riscv                 randconfig-2003-20261130    gcc-15.3.0
riscv                 randconfig-2004-20261130    gcc-15.3.0
riscv                 randconfig-2005-20261130    gcc-15.3.0
riscv                 randconfig-2200-20261130    gcc-8.5.0  smatch
riscv                randconfig-r2103-20261130    gcc-13.5.0 cocci
riscv                randconfig-r2105-20261130    gcc-9.5.0  cocci
riscv                randconfig-r2107-20261130    gcc-15.3.0 cocci
riscv                randconfig-r2107-20261130    gcc-8.5.0  cocci
riscv                randconfig-r2108-20261130    clang-24   cocci
riscv                randconfig-r2109-20261130    gcc-16.2.0 cocci
riscv                randconfig-r2300-20261130    clang-24   sparse
riscv                randconfig-r2303-20261130    clang-24   sparse
riscv                randconfig-r2306-20261130    gcc-15.3.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261201    gcc-16.2.0
s390                  randconfig-1001-20261201    gcc-16.2.0
s390                  randconfig-2000-20261130    gcc-8.5.0
s390                  randconfig-2001-20261130    gcc-8.5.0
s390                  randconfig-2002-20261130    gcc-8.5.0
s390                  randconfig-2003-20261130    gcc-8.5.0
s390                  randconfig-2004-20261130    gcc-8.5.0
s390                  randconfig-2005-20261130    gcc-8.5.0
s390                  randconfig-2200-20261130    gcc-11.5.0 smatch
s390                 randconfig-r2100-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2106-20261130    gcc-14     cocci
s390                 randconfig-r2106-20261130    gcc-15.3.0 cocci
s390                 randconfig-r2107-20261130    gcc-14.4.0 cocci
s390                 randconfig-r2109-20261130    gcc-8.5.0  cocci
s390                 randconfig-r2308-20261130    gcc-15.3.0 sparse
s390                 randconfig-r2309-20261130    clang-24   sparse
s390                 randconfig-r2309-20261130    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          ap325rxa_defconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261201    gcc-16.2.0
sh                    randconfig-1001-20261201    gcc-16.2.0
sh                    randconfig-2000-20261130    gcc-16.2.0
sh                    randconfig-2001-20261130    gcc-16.2.0
sh                    randconfig-2002-20261130    gcc-16.2.0
sh                    randconfig-2003-20261130    gcc-16.2.0
sh                    randconfig-2004-20261130    gcc-16.2.0
sh                    randconfig-2005-20261130    gcc-16.2.0
sh                    randconfig-2200-20261130    gcc-16.2.0 smatch
sh                   randconfig-r2100-20261130    gcc-9.5.0  cocci
sh                   randconfig-r2103-20261130    gcc-14     cocci
sh                   randconfig-r2103-20261130    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261130    clang-17   cocci
sh                   randconfig-r2111-20261130    gcc-15.3.0 cocci
sh                   randconfig-r2301-20261130    gcc-14     sparse
sh                   randconfig-r2304-20261130    gcc-13.5.0 sparse
sh                   randconfig-r2307-20261130    gcc-11.5.0 sparse
sh                   randconfig-r2307-20261130    gcc-15.3.0 sparse
sh                   randconfig-r2308-20261130    clang-24   sparse
sh                           rsk7269_defconfig    clang-24
sh                            se7721_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1000-20261201    gcc-14
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261201    gcc-14
sparc                 randconfig-2000-20261130    clang-22
sparc                 randconfig-2001-20261130    clang-22
sparc                 randconfig-2200-20261130    gcc-14.4.0 smatch
sparc                randconfig-r2102-20261130    clang-24   cocci
sparc                randconfig-r2105-20261130    clang-24   cocci
sparc                randconfig-r2108-20261130    gcc-16.2.0 cocci
sparc                randconfig-r2306-20261130    gcc-12.5.0 sparse
sparc                randconfig-r2308-20261130    gcc-10.5.0 sparse
sparc                randconfig-r2308-20261130    gcc-12.5.0 sparse
sparc                randconfig-r2309-20261130    gcc-12.5.0 sparse
sparc                randconfig-r2311-20261130    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1000-20261201    gcc-14
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261201    gcc-14
sparc64               randconfig-2000-20261130    clang-22
sparc64               randconfig-2001-20261130    clang-22
sparc64               randconfig-2200-20261130    clang-24   smatch
sparc64              randconfig-r2100-20261130    clang-24   cocci
sparc64              randconfig-r2100-20261130    gcc-8.5.0  cocci
sparc64              randconfig-r2105-20261130    gcc-11.5.0 cocci
sparc64              randconfig-r2109-20261130    gcc-15.3.0 cocci
sparc64              randconfig-r2110-20261130    clang-17   cocci
sparc64              randconfig-r2110-20261130    gcc-16.2.0 cocci
sparc64              randconfig-r2301-20261130    clang-24   sparse
sparc64              randconfig-r2307-20261130    clang-24   sparse
sparc64              randconfig-r2311-20261130    gcc-10.5.0 sparse
um                                alldefconfig    clang-17
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1000-20261201    gcc-14
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-1001-20261201    gcc-14
um                    randconfig-2000-20261130    clang-22
um                    randconfig-2001-20261130    clang-22
um                    randconfig-2200-20261130    clang-17   smatch
um                   randconfig-r2100-20261130    clang-24   cocci
um                   randconfig-r2101-20261130    gcc-11.5.0 cocci
um                   randconfig-r2101-20261130    gcc-8.5.0  cocci
um                   randconfig-r2105-20261130    gcc-8.5.0  cocci
um                   randconfig-r2107-20261130    gcc-14     cocci
um                   randconfig-r2108-20261130    gcc-14     cocci
um                   randconfig-r2110-20261130    gcc-15.3.0 cocci
um                   randconfig-r2110-20261130    gcc-8.5.0  cocci
um                   randconfig-r2111-20261130    clang-17   cocci
um                   randconfig-r2301-20261130    gcc-13.5.0 sparse
um                   randconfig-r2302-20261130    gcc-13.5.0 sparse
um                   randconfig-r2303-20261130    gcc-15.3.0 sparse
um                   randconfig-r2304-20261130    gcc-14     sparse
um                   randconfig-r2306-20261130    gcc-15.3.0 sparse
um                   randconfig-r2307-20261130    gcc-14     sparse
um                   randconfig-r2310-20261130    gcc-14     sparse
um                   randconfig-r2311-20261130    gcc-11.5.0 sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261201    clang-22
x86_64      buildonly-randconfig-1001-20261201    clang-22
x86_64      buildonly-randconfig-1002-20261201    clang-22
x86_64      buildonly-randconfig-1003-20261201    clang-22
x86_64      buildonly-randconfig-1004-20261201    clang-22
x86_64      buildonly-randconfig-1005-20261201    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261201    clang-22
x86_64                randconfig-1001-20261201    clang-22
x86_64                randconfig-1002-20261201    clang-22
x86_64                randconfig-1003-20261201    clang-22
x86_64                randconfig-1004-20261201    clang-22
x86_64                randconfig-1005-20261201    clang-22
x86_64                randconfig-2000-20261130    gcc-14
x86_64                randconfig-2001-20261130    gcc-14
x86_64                randconfig-2002-20261130    gcc-14
x86_64                randconfig-2003-20261130    gcc-14
x86_64                randconfig-2004-20261130    gcc-14
x86_64                randconfig-2005-20261130    gcc-14
x86_64                randconfig-2100-20261130    clang-22   cocci
x86_64                randconfig-2101-20261130    clang-22   cocci
x86_64                randconfig-2102-20261130    clang-22   cocci
x86_64                randconfig-2103-20261130    clang-22   cocci
x86_64                randconfig-2104-20261130    clang-22   cocci
x86_64                randconfig-2105-20261130    clang-22   cocci
x86_64                randconfig-2200-20261130    gcc-14     smatch
x86_64                randconfig-2300-20261130    clang-22   sparse
x86_64                randconfig-2301-20261130    clang-22   sparse
x86_64                randconfig-2302-20261130    clang-22   sparse
x86_64               randconfig-r2104-20261130    gcc-13.5.0 cocci
x86_64               randconfig-r2105-20261130    gcc-16.2.0 cocci
x86_64               randconfig-r2107-20261130    clang-24   cocci
x86_64               randconfig-r2108-20261130    clang-22   cocci
x86_64               randconfig-r2109-20261130    clang-17   cocci
x86_64               randconfig-r2300-20261130    gcc-15.3.0 sparse
x86_64               randconfig-r2303-20261130    gcc-14     sparse
x86_64               randconfig-r2303-20261130    gcc-8.5.0  sparse
x86_64               randconfig-r2307-20261130    gcc-12.5.0 sparse
x86_64               randconfig-r2308-20261130    gcc-16.2.0 sparse
x86_64               randconfig-r2309-20261130    clang-24   sparse
x86_64               randconfig-r2309-20261130    gcc-14     sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1000-20261201    gcc-14
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261201    gcc-14
xtensa                randconfig-2000-20261130    gcc-8.5.0
xtensa                randconfig-2001-20261130    gcc-8.5.0
xtensa                randconfig-2200-20261130    gcc-8.5.0  smatch
xtensa               randconfig-r2101-20261130    clang-24   cocci
xtensa               randconfig-r2101-20261130    gcc-16.2.0 cocci
xtensa               randconfig-r2102-20261130    gcc-11.5.0 cocci
xtensa               randconfig-r2102-20261130    gcc-14     cocci
xtensa               randconfig-r2104-20261130    gcc-16.2.0 cocci
xtensa               randconfig-r2107-20261130    clang-17   cocci
xtensa               randconfig-r2108-20261130    clang-17   cocci
xtensa               randconfig-r2109-20261130    clang-24   cocci
xtensa               randconfig-r2308-20261130    gcc-13.5.0 sparse
xtensa               randconfig-r2309-20261130    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
