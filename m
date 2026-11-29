Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996090;
	b=gR2jM4Ic5yN9wRDO/Q7FRmQ6dtn9o1Bc4d4BiESR3bICp8sJjAawkn/+AgfHnYwyX3iw
	 ebpBeEPUUQoj3spGwGKdSsUCeFzR37SJ8fsVYdwLBR7tuLoRPWlFomBd7dqdOFldgPv3q
	 ty5MApuvWByC09zZr6EsJjyTsxuU3RfpSziK6Et6w6WNJ1na7XUpgyyNzoIs0CBOUwDyF
	 HAwGBFPYKB72Fv5uZ9rJQIL/3He7d+RKYQjQJzWEquz4KIhCK6w0bCmLZ4uy/nmjRUIwd
	 cebf0mOqAmbIpQgDNyYicIHlqyY62cmM5Nz9ymgQl7BLun5viQv8u1ubvFefdyIwyrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996090;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Ne2B1VwjPB3HmOg6JlkQtCHcyaG2lNjurorDrOVgp5A=;
	b=o4qT2Px0hWJCtlqLkzfJ1YqESFH4cgK/1oQZgf5JzrUx/41/dznQo9f1lMSHvysuHb3C
	 huJCK2pc4kkCGozuxkgv5SHjx4d/ihM2W0/lrAeaHh5LGAs5M+JVxjWuMqy8BI85hrGCb
	 gsNz5V8Q+lVT9CSzWPIOJDPE0DTQ/Y2+AsoGkW4BNv2vwnP3GL4nZsxDUskdIzIXuOsnp
	 9VBuD4n/CzWYzLH+Llc4uW9AfznGMDBtD1MSoWPgCQDkehJx50C0EDhS5ZARYv4tW9aTW
	 5nB0DKfSCjLC3gDOfrH3bAjBbLHYsl7PbuvfBpgXh1gXAFELIOgqy0JilPEQ1lcN7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BGS2DYg7;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEB3606A325
	for <linux-input@vger.kernel.org>; Sun, 29 Nov 2026 23:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEB3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BGS2DYg7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795996090; x=1827532090;
  h=date:from:to:cc:subject:message-id;
  bh=aaz+nKFvd0+7xrHtmB+FohWCjIYu6HTc4pH344Tmczo=;
  b=BGS2DYg7+eaUC6pymyUoZXTCtKAssrucoopdWf/Mdmn2Rnt2aBxTjcs7
   5YMQVBK7n2EhF4N/CJYidvs6+u44/2HGj1PNfWUdazMBJVrsTm/7qQKP3
   Aedz/JBCEUHOOQLjrLs8BrG0vO42PikfFIT2PxCoXF86fTs/X8DUrr24D
   iEC4mSvVFeSzL6QLqdmwdJhb0Xw+grSFap9/GU+OeWewmHpd86sVIJqwv
   1QkfHoN2fyap8lPA9pMkvkV96DIIFOrWY3ca1pSgSAvkxHvi0U1SOhZGF
   dpl00xm6ittbc79sAieTr06G61nSgAm3GrYEpJmtQoqyw06myCOcjQRum
   w==;
X-CSE-ConnectionGUID: ra0qze3gSaaH8XrVFso5dQ==
X-CSE-MsgGUID: VKV2f1LuTKaVrrD+OvUr4A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4826286"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4826286"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:48:09 -0800
X-CSE-ConnectionGUID: iZLeAAhtRbCwN5jf5nNEhw==
X-CSE-MsgGUID: UuWP+QYCTMOM4Tun+eInIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13180777"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 29 Nov 2026 15:48:07 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXocm-00000001ZhT-3S5Q;
	Sun, 29 Nov 2026 23:48:04 +0000
Date: Mon, 30 Nov 2026 07:47:31 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:master] BUILD SUCCESS
 0d4a5266e498ac7c25511cb1fa40d5f3c0a600bc
Message-ID: <20261130074731.OyrzpbOI-lkp@intel.com>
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
branch HEAD: 0d4a5266e498ac7c25511cb1fa40d5f3c0a600bc  Input: matrix_keypad - validate GPIO counts against matrix limits

elapsed time: 1049m

configs tested: 616
configs skipped: 4

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261128    gcc-13.5.0
alpha                 randconfig-2001-20261128    gcc-13.5.0
alpha                 randconfig-2200-20261128    gcc-11.5.0 smatch
alpha                randconfig-r2100-20261128    gcc-13.5.0 cocci
alpha                randconfig-r2101-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2104-20261128    gcc-13.5.0 cocci
alpha                randconfig-r2105-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261128    gcc-10.5.0 cocci
alpha                randconfig-r2107-20261128    gcc-8.5.0  cocci
alpha                randconfig-r2301-20261128    clang-20   sparse
alpha                randconfig-r2301-20261128    clang-22   sparse
alpha                randconfig-r2301-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2304-20261128    clang-22   sparse
alpha                randconfig-r2305-20261128    gcc-8.5.0  sparse
alpha                randconfig-r2306-20261128    gcc-16.2.0 sparse
alpha                randconfig-r2307-20261128    gcc-9.5.0  sparse
alpha                randconfig-r2308-20261128    gcc-15.3.0 sparse
alpha                randconfig-r2311-20261128    gcc-9.5.0  sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261129    gcc-11.5.0
arc                   randconfig-1001-20261129    gcc-11.5.0
arc                   randconfig-2000-20261128    gcc-15.3.0
arc                   randconfig-2000-20261128    gcc-9.5.0
arc                   randconfig-2001-20261128    gcc-11.5.0
arc                   randconfig-2001-20261128    gcc-15.3.0
arc                   randconfig-2002-20261128    gcc-13.5.0
arc                   randconfig-2002-20261128    gcc-15.3.0
arc                   randconfig-2003-20261128    gcc-11.5.0
arc                   randconfig-2003-20261128    gcc-15.3.0
arc                   randconfig-2004-20261128    gcc-13.5.0
arc                   randconfig-2004-20261128    gcc-15.3.0
arc                   randconfig-2005-20261128    gcc-15.3.0
arc                   randconfig-2200-20261128    gcc-15.3.0 smatch
arc                  randconfig-r2100-20261128    gcc-16.2.0 cocci
arc                  randconfig-r2105-20261128    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261128    gcc-12.5.0 cocci
arc                  randconfig-r2301-20261128    gcc-8.5.0  sparse
arc                  randconfig-r2307-20261128    clang-24   sparse
arc                  randconfig-r2308-20261128    gcc-9.5.0  sparse
arc                     vdk_hs38_smp_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261129    gcc-11.5.0
arm                   randconfig-1001-20261129    gcc-11.5.0
arm                   randconfig-1002-20261129    gcc-11.5.0
arm                   randconfig-1003-20261129    gcc-11.5.0
arm                   randconfig-2000-20261128    clang-21
arm                   randconfig-2000-20261128    clang-24
arm                   randconfig-2001-20261128    clang-24
arm                   randconfig-2002-20261128    clang-24
arm                   randconfig-2002-20261128    gcc-11.5.0
arm                   randconfig-2200-20261128    clang-24   smatch
arm                   randconfig-2200-20261129    clang-17   smatch
arm                  randconfig-r2101-20261128    gcc-13.5.0 cocci
arm                  randconfig-r2105-20261128    clang-17   cocci
arm                  randconfig-r2105-20261128    clang-22   cocci
arm                  randconfig-r2107-20261128    gcc-16.2.0 cocci
arm                  randconfig-r2108-20261128    gcc-13.5.0 cocci
arm                  randconfig-r2108-20261128    gcc-8.5.0  cocci
arm                  randconfig-r2110-20261129    gcc-11.5.0 cocci
arm                  randconfig-r2300-20261128    gcc-8.5.0  sparse
arm                  randconfig-r2302-20261128    gcc-8.5.0  sparse
arm                  randconfig-r2309-20261128    clang-24   sparse
arm                  randconfig-r2310-20261128    gcc-9.5.0  sparse
arm                            u8500_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261129    clang-20
arm64                 randconfig-1001-20261129    clang-20
arm64                 randconfig-1002-20261129    clang-20
arm64                 randconfig-1003-20261129    clang-20
arm64                 randconfig-2000-20261128    clang-24
arm64                 randconfig-2000-20261128    gcc-10.5.0
arm64                 randconfig-2001-20261128    clang-24
arm64                 randconfig-2001-20261128    gcc-16.2.0
arm64                 randconfig-2002-20261128    clang-24
arm64                 randconfig-2200-20261128    clang-24   smatch
arm64                randconfig-r2100-20261128    gcc-8.5.0  cocci
arm64                randconfig-r2104-20261128    gcc-15.3.0 cocci
arm64                randconfig-r2105-20261128    clang-24   cocci
arm64                randconfig-r2106-20261128    gcc-8.5.0  cocci
arm64                randconfig-r2111-20261128    gcc-15.3.0 cocci
arm64                randconfig-r2300-20261128    clang-22   sparse
arm64                randconfig-r2300-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2303-20261128    gcc-10.5.0 sparse
arm64                randconfig-r2303-20261128    gcc-8.5.0  sparse
arm64                randconfig-r2309-20261128    gcc-14     sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261129    clang-20
csky                  randconfig-1001-20261129    clang-20
csky                  randconfig-2000-20261128    gcc-16.2.0
csky                  randconfig-2000-20261128    gcc-9.5.0
csky                  randconfig-2000-20261129    gcc-16.2.0
csky                  randconfig-2001-20261128    gcc-16.2.0
csky                  randconfig-2001-20261129    gcc-16.2.0
csky                  randconfig-2200-20261128    gcc-11.5.0 smatch
csky                 randconfig-r2101-20261128    gcc-16.2.0 cocci
csky                 randconfig-r2104-20261128    clang-22   cocci
csky                 randconfig-r2110-20261128    gcc-13.5.0 cocci
csky                 randconfig-r2300-20261128    gcc-8.5.0  sparse
csky                 randconfig-r2301-20261128    gcc-10.5.0 sparse
csky                 randconfig-r2302-20261128    gcc-8.5.0  sparse
csky                 randconfig-r2308-20261128    gcc-14     sparse
csky                 randconfig-r2311-20261128    clang-24   sparse
csky                 randconfig-r2311-20261128    gcc-14     sparse
csky                 randconfig-r2311-20261128    gcc-16.2.0 sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261129    gcc-8.5.0
hexagon               randconfig-1000-20261130    clang-17
hexagon               randconfig-1001-20261129    gcc-8.5.0
hexagon               randconfig-1001-20261130    clang-17
hexagon               randconfig-2000-20261128    clang-24
hexagon               randconfig-2000-20261128    gcc-16.2.0
hexagon               randconfig-2000-20261129    gcc-16.2.0
hexagon               randconfig-2001-20261128    clang-17
hexagon               randconfig-2001-20261128    gcc-16.2.0
hexagon               randconfig-2001-20261129    gcc-16.2.0
hexagon               randconfig-2200-20261128    clang-24   smatch
hexagon              randconfig-r2100-20261128    gcc-15.3.0 cocci
hexagon              randconfig-r2102-20261128    gcc-16.2.0 cocci
hexagon              randconfig-r2102-20261128    gcc-8.5.0  cocci
hexagon              randconfig-r2109-20261128    gcc-16.2.0 cocci
hexagon              randconfig-r2109-20261129    gcc-11.5.0 cocci
hexagon              randconfig-r2306-20261128    gcc-14     sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261129    clang-22
i386        buildonly-randconfig-1000-20261130    gcc-14
i386        buildonly-randconfig-1001-20261129    clang-22
i386        buildonly-randconfig-1001-20261130    gcc-14
i386        buildonly-randconfig-1002-20261129    clang-22
i386        buildonly-randconfig-1002-20261130    gcc-14
i386        buildonly-randconfig-1003-20261129    clang-22
i386        buildonly-randconfig-1003-20261130    gcc-14
i386        buildonly-randconfig-1004-20261129    clang-22
i386        buildonly-randconfig-1004-20261130    gcc-14
i386        buildonly-randconfig-1005-20261129    clang-22
i386        buildonly-randconfig-1005-20261130    gcc-14
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261129    clang-22
i386                  randconfig-1001-20261129    clang-22
i386                  randconfig-1002-20261129    clang-22
i386                  randconfig-1003-20261129    clang-22
i386                  randconfig-1004-20261129    clang-22
i386                  randconfig-1005-20261129    clang-22
i386                  randconfig-1006-20261129    clang-22
i386                  randconfig-2000-20261128    clang-22
i386                  randconfig-2000-20261128    gcc-14
i386                  randconfig-2001-20261128    clang-22
i386                  randconfig-2001-20261128    gcc-14
i386                  randconfig-2002-20261128    clang-22
i386                  randconfig-2003-20261128    clang-22
i386                  randconfig-2004-20261128    clang-22
i386                  randconfig-2004-20261128    gcc-14
i386                  randconfig-2005-20261128    clang-22
i386                  randconfig-2100-20261128    gcc-14     cocci
i386                  randconfig-2101-20261128    gcc-14     cocci
i386                  randconfig-2102-20261128    gcc-14     cocci
i386                  randconfig-2103-20261128    gcc-14     cocci
i386                  randconfig-2104-20261128    gcc-14     cocci
i386                  randconfig-2105-20261128    gcc-14     cocci
i386                  randconfig-2200-20261128    gcc-14     smatch
i386                  randconfig-2200-20261129    gcc-14     smatch
i386                  randconfig-2300-20261128    gcc-14     sparse
i386                  randconfig-2301-20261128    gcc-14     sparse
i386                  randconfig-2302-20261128    gcc-14     sparse
i386                 randconfig-r2104-20261128    clang-22   cocci
i386                 randconfig-r2104-20261128    gcc-8.5.0  cocci
i386                 randconfig-r2110-20261128    gcc-16.2.0 cocci
i386                 randconfig-r2300-20261128    gcc-8.5.0  sparse
i386                 randconfig-r2303-20261128    clang-22   sparse
i386                 randconfig-r2305-20261128    clang-22   sparse
i386                 randconfig-r2308-20261128    gcc-14     sparse
i386                 randconfig-r2310-20261128    gcc-14     sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261129    gcc-8.5.0
loongarch             randconfig-1000-20261130    clang-17
loongarch             randconfig-1001-20261129    gcc-8.5.0
loongarch             randconfig-1001-20261130    clang-17
loongarch             randconfig-2000-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-18
loongarch             randconfig-2001-20261128    clang-19
loongarch             randconfig-2200-20261128    clang-22   smatch
loongarch             randconfig-2200-20261129    gcc-16.2.0 smatch
loongarch            randconfig-r2103-20261128    gcc-16.2.0 cocci
loongarch            randconfig-r2105-20261128    gcc-8.5.0  cocci
loongarch            randconfig-r2109-20261128    gcc-15.3.0 cocci
loongarch            randconfig-r2111-20261128    gcc-12.5.0 cocci
loongarch            randconfig-r2300-20261128    gcc-10.5.0 sparse
loongarch            randconfig-r2309-20261128    clang-24   sparse
loongarch            randconfig-r2309-20261128    gcc-16.2.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261128    gcc-13.5.0
m68k                  randconfig-2001-20261128    gcc-13.5.0
m68k                  randconfig-2200-20261128    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261129    gcc-8.5.0  smatch
m68k                 randconfig-r2103-20261128    gcc-15.3.0 cocci
m68k                 randconfig-r2107-20261128    gcc-15.3.0 cocci
m68k                 randconfig-r2110-20261128    gcc-8.5.0  cocci
m68k                 randconfig-r2304-20261128    gcc-8.5.0  sparse
m68k                 randconfig-r2305-20261128    gcc-10.5.0 sparse
m68k                 randconfig-r2306-20261128    clang-24   sparse
m68k                 randconfig-r2307-20261128    gcc-15.3.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261128    gcc-13.5.0
microblaze            randconfig-2001-20261128    gcc-13.5.0
microblaze            randconfig-2200-20261128    gcc-11.5.0 smatch
microblaze           randconfig-r2102-20261128    clang-22   cocci
microblaze           randconfig-r2102-20261128    gcc-15.3.0 cocci
microblaze           randconfig-r2103-20261128    gcc-8.5.0  cocci
microblaze           randconfig-r2104-20261128    gcc-16.2.0 cocci
microblaze           randconfig-r2106-20261128    gcc-13.5.0 cocci
microblaze           randconfig-r2106-20261128    gcc-16.2.0 cocci
microblaze           randconfig-r2301-20261128    gcc-10.5.0 sparse
microblaze           randconfig-r2302-20261128    gcc-10.5.0 sparse
microblaze           randconfig-r2304-20261128    gcc-8.5.0  sparse
microblaze           randconfig-r2305-20261128    clang-20   sparse
microblaze           randconfig-r2306-20261128    gcc-15.3.0 sparse
microblaze           randconfig-r2309-20261128    gcc-9.5.0  sparse
microblaze           randconfig-r2311-20261128    gcc-14.4.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261128    gcc-15.3.0
mips                  randconfig-2000-20261128    gcc-16.2.0
mips                  randconfig-2000-20261129    gcc-16.2.0
mips                  randconfig-2001-20261128    gcc-13.5.0
mips                  randconfig-2001-20261128    gcc-16.2.0
mips                  randconfig-2001-20261129    gcc-16.2.0
mips                  randconfig-2002-20261128    gcc-15.3.0
mips                  randconfig-2002-20261128    gcc-16.2.0
mips                  randconfig-2002-20261129    gcc-16.2.0
mips                  randconfig-2200-20261128    clang-17   smatch
mips                  randconfig-2200-20261129    gcc-12.5.0 smatch
mips                 randconfig-r2101-20261128    clang-22   cocci
mips                 randconfig-r2102-20261128    gcc-8.5.0  cocci
mips                 randconfig-r2107-20261128    gcc-12.5.0 cocci
mips                 randconfig-r2109-20261128    gcc-12.5.0 cocci
mips                 randconfig-r2301-20261128    gcc-8.5.0  sparse
mips                 randconfig-r2308-20261128    clang-24   sparse
mips                 randconfig-r2309-20261128    clang-24   sparse
mips                 randconfig-r2309-20261128    gcc-14     sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261129    gcc-8.5.0
nios2                 randconfig-1000-20261130    clang-17
nios2                 randconfig-1001-20261129    gcc-8.5.0
nios2                 randconfig-1001-20261130    clang-17
nios2                 randconfig-2000-20261128    clang-18
nios2                 randconfig-2000-20261128    gcc-11.5.0
nios2                 randconfig-2001-20261128    clang-18
nios2                 randconfig-2001-20261128    gcc-11.5.0
nios2                 randconfig-2200-20261128    gcc-8.5.0  smatch
nios2                 randconfig-2200-20261129    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2101-20261128    gcc-8.5.0  cocci
nios2                randconfig-r2106-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261128    gcc-12.5.0 cocci
nios2                randconfig-r2301-20261128    gcc-8.5.0  sparse
nios2                randconfig-r2302-20261128    gcc-10.5.0 sparse
nios2                randconfig-r2306-20261128    gcc-14     sparse
nios2                randconfig-r2306-20261128    gcc-9.5.0  sparse
nios2                randconfig-r2310-20261128    gcc-14     sparse
nios2                randconfig-r2310-20261128    gcc-15.3.0 sparse
nios2                randconfig-r2311-20261128    gcc-8.5.0  sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261128    gcc-13.5.0
openrisc              randconfig-2000-20261128    gcc-16.2.0
openrisc              randconfig-2000-20261129    gcc-16.2.0
openrisc              randconfig-2001-20261128    gcc-16.2.0
openrisc              randconfig-2001-20261129    gcc-16.2.0
openrisc              randconfig-2002-20261128    gcc-16.2.0
openrisc              randconfig-2002-20261129    gcc-16.2.0
openrisc              randconfig-2200-20261128    gcc-11.5.0 smatch
openrisc              randconfig-2200-20261129    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261128    gcc-8.5.0  cocci
openrisc             randconfig-r2103-20261128    gcc-13.5.0 cocci
openrisc             randconfig-r2106-20261128    gcc-15.3.0 cocci
openrisc             randconfig-r2108-20261128    gcc-16.2.0 cocci
openrisc             randconfig-r2108-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2109-20261128    gcc-12.5.0 cocci
openrisc             randconfig-r2111-20261128    gcc-10.5.0 cocci
openrisc             randconfig-r2111-20261129    gcc-11.5.0 cocci
openrisc             randconfig-r2300-20261128    clang-20   sparse
openrisc             randconfig-r2304-20261128    gcc-8.5.0  sparse
openrisc             randconfig-r2305-20261128    gcc-8.5.0  sparse
openrisc             randconfig-r2307-20261128    gcc-16.2.0 sparse
openrisc             randconfig-r2308-20261128    gcc-16.2.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261129    gcc-14.4.0
parisc                randconfig-1000-20261130    gcc-11.5.0
parisc                randconfig-1001-20261129    gcc-14.4.0
parisc                randconfig-1001-20261130    gcc-11.5.0
parisc                randconfig-2000-20261128    clang-18
parisc                randconfig-2000-20261128    gcc-8.5.0
parisc                randconfig-2001-20261128    clang-18
parisc                randconfig-2001-20261128    gcc-9.5.0
parisc                randconfig-2200-20261128    gcc-9.5.0  smatch
parisc                randconfig-2200-20261129    gcc-12.5.0 smatch
parisc               randconfig-r2102-20261128    gcc-13.5.0 cocci
parisc               randconfig-r2104-20261128    gcc-8.5.0  cocci
parisc               randconfig-r2110-20261128    gcc-10.5.0 cocci
parisc               randconfig-r2110-20261128    gcc-12.5.0 cocci
parisc               randconfig-r2302-20261128    gcc-8.5.0  sparse
parisc               randconfig-r2303-20261128    gcc-8.5.0  sparse
parisc               randconfig-r2304-20261128    clang-20   sparse
parisc               randconfig-r2307-20261128    gcc-16.2.0 sparse
parisc               randconfig-r2310-20261128    gcc-16.2.0 sparse
parisc               randconfig-r2311-20261128    gcc-15.3.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc               randconfig-1000-20261129    gcc-14.4.0
powerpc               randconfig-1000-20261130    gcc-11.5.0
powerpc               randconfig-1001-20261129    gcc-14.4.0
powerpc               randconfig-1001-20261130    gcc-11.5.0
powerpc               randconfig-2000-20261128    clang-24
powerpc               randconfig-2001-20261128    clang-24
powerpc               randconfig-2002-20261128    clang-24
powerpc               randconfig-2200-20261128    clang-24   smatch
powerpc              randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc              randconfig-r2111-20261128    gcc-8.5.0  cocci
powerpc              randconfig-r2307-20261128    gcc-14     sparse
powerpc              randconfig-r2310-20261128    clang-24   sparse
powerpc                     socrates_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261129    gcc-14.4.0
powerpc64             randconfig-1000-20261130    gcc-11.5.0
powerpc64             randconfig-1001-20261129    gcc-14.4.0
powerpc64             randconfig-1001-20261130    gcc-11.5.0
powerpc64             randconfig-2000-20261128    clang-24
powerpc64             randconfig-2001-20261128    clang-24
powerpc64             randconfig-2002-20261128    clang-24
powerpc64             randconfig-2200-20261128    clang-22   smatch
powerpc64            randconfig-r2101-20261128    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261129    gcc-11.5.0 cocci
powerpc64            randconfig-r2107-20261128    gcc-10.5.0 cocci
powerpc64            randconfig-r2108-20261128    gcc-10.5.0 cocci
powerpc64            randconfig-r2303-20261128    gcc-8.5.0  sparse
powerpc64            randconfig-r2304-20261128    gcc-8.5.0  sparse
powerpc64            randconfig-r2307-20261128    gcc-8.5.0  sparse
powerpc64            randconfig-r2308-20261128    clang-24   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261129    gcc-15.3.0
riscv                 randconfig-1000-20261130    gcc-10.5.0
riscv                 randconfig-1001-20261129    gcc-15.3.0
riscv                 randconfig-1001-20261130    gcc-10.5.0
riscv                 randconfig-2000-20261128    clang-24
riscv                 randconfig-2000-20261129    gcc-13.5.0
riscv                 randconfig-2001-20261128    clang-24
riscv                 randconfig-2001-20261129    gcc-13.5.0
riscv                 randconfig-2002-20261128    clang-24
riscv                 randconfig-2002-20261129    gcc-13.5.0
riscv                 randconfig-2003-20261128    clang-24
riscv                 randconfig-2003-20261129    gcc-13.5.0
riscv                 randconfig-2004-20261128    clang-24
riscv                 randconfig-2004-20261129    gcc-13.5.0
riscv                 randconfig-2005-20261128    clang-24
riscv                 randconfig-2005-20261129    gcc-13.5.0
riscv                 randconfig-2200-20261128    clang-24   smatch
riscv                randconfig-r2100-20261128    clang-19   cocci
riscv                randconfig-r2102-20261129    gcc-11.5.0 cocci
riscv                randconfig-r2105-20261128    gcc-15.3.0 cocci
riscv                randconfig-r2109-20261128    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261128    gcc-8.5.0  sparse
riscv                randconfig-r2303-20261128    clang-20   sparse
riscv                randconfig-r2305-20261128    gcc-8.5.0  sparse
riscv                randconfig-r2306-20261128    clang-17   sparse
riscv                randconfig-r2310-20261128    clang-20   sparse
riscv                randconfig-r2311-20261128    gcc-14     sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261129    gcc-15.3.0
s390                  randconfig-1000-20261130    gcc-10.5.0
s390                  randconfig-1001-20261129    gcc-15.3.0
s390                  randconfig-1001-20261130    gcc-10.5.0
s390                  randconfig-2000-20261128    clang-17
s390                  randconfig-2000-20261129    gcc-13.5.0
s390                  randconfig-2001-20261128    clang-17
s390                  randconfig-2001-20261129    gcc-13.5.0
s390                  randconfig-2002-20261128    clang-17
s390                  randconfig-2002-20261129    gcc-13.5.0
s390                  randconfig-2003-20261128    clang-17
s390                  randconfig-2003-20261129    gcc-13.5.0
s390                  randconfig-2004-20261128    clang-17
s390                  randconfig-2004-20261129    gcc-13.5.0
s390                  randconfig-2005-20261128    clang-17
s390                  randconfig-2005-20261129    gcc-13.5.0
s390                  randconfig-2200-20261128    clang-24   smatch
s390                  randconfig-2200-20261129    clang-24   smatch
s390                 randconfig-r2100-20261128    gcc-8.5.0  cocci
s390                 randconfig-r2100-20261129    gcc-11.5.0 cocci
s390                 randconfig-r2101-20261129    gcc-11.5.0 cocci
s390                 randconfig-r2104-20261128    gcc-8.5.0  cocci
s390                 randconfig-r2106-20261128    gcc-12.5.0 cocci
s390                 randconfig-r2109-20261128    gcc-10.5.0 cocci
s390                 randconfig-r2305-20261128    gcc-10.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261129    gcc-15.3.0
sh                    randconfig-1000-20261130    gcc-10.5.0
sh                    randconfig-1001-20261129    gcc-15.3.0
sh                    randconfig-1001-20261130    gcc-10.5.0
sh                    randconfig-2000-20261128    gcc-13.5.0
sh                    randconfig-2000-20261128    gcc-15.3.0
sh                    randconfig-2000-20261129    gcc-16.2.0
sh                    randconfig-2001-20261128    gcc-15.3.0
sh                    randconfig-2001-20261129    gcc-16.2.0
sh                    randconfig-2002-20261128    gcc-15.3.0
sh                    randconfig-2002-20261128    gcc-16.2.0
sh                    randconfig-2002-20261129    gcc-16.2.0
sh                    randconfig-2003-20261128    gcc-15.3.0
sh                    randconfig-2003-20261129    gcc-16.2.0
sh                    randconfig-2004-20261128    gcc-13.5.0
sh                    randconfig-2004-20261128    gcc-15.3.0
sh                    randconfig-2004-20261129    gcc-16.2.0
sh                    randconfig-2005-20261128    gcc-15.3.0
sh                    randconfig-2005-20261128    gcc-16.2.0
sh                    randconfig-2005-20261129    gcc-16.2.0
sh                    randconfig-2200-20261128    gcc-11.5.0 smatch
sh                   randconfig-r2101-20261128    gcc-15.3.0 cocci
sh                   randconfig-r2103-20261128    gcc-15.3.0 cocci
sh                   randconfig-r2104-20261128    gcc-16.2.0 cocci
sh                   randconfig-r2104-20261129    gcc-11.5.0 cocci
sh                   randconfig-r2105-20261128    gcc-13.5.0 cocci
sh                   randconfig-r2304-20261128    gcc-10.5.0 sparse
sh                   randconfig-r2306-20261128    gcc-14     sparse
sh                   randconfig-r2307-20261128    gcc-14     sparse
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                             alldefconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261129    gcc-14
sparc                 randconfig-1000-20261130    gcc-8.5.0
sparc                 randconfig-1001-20261129    gcc-14
sparc                 randconfig-1001-20261130    gcc-8.5.0
sparc                 randconfig-2000-20261128    gcc-10.5.0
sparc                 randconfig-2000-20261128    gcc-13.5.0
sparc                 randconfig-2001-20261128    gcc-10.5.0
sparc                 randconfig-2001-20261128    gcc-11.5.0
sparc                 randconfig-2200-20261128    gcc-8.5.0  smatch
sparc                randconfig-r2106-20261128    gcc-10.5.0 cocci
sparc                randconfig-r2302-20261128    gcc-8.5.0  sparse
sparc                randconfig-r2304-20261128    gcc-10.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261129    gcc-14
sparc64               randconfig-1000-20261130    gcc-8.5.0
sparc64               randconfig-1001-20261129    gcc-14
sparc64               randconfig-1001-20261130    gcc-8.5.0
sparc64               randconfig-2000-20261128    gcc-10.5.0
sparc64               randconfig-2000-20261128    gcc-16.2.0
sparc64               randconfig-2001-20261128    gcc-10.5.0
sparc64               randconfig-2200-20261128    clang-24   smatch
sparc64              randconfig-r2102-20261128    clang-20   cocci
sparc64              randconfig-r2103-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2104-20261128    gcc-8.5.0  cocci
sparc64              randconfig-r2107-20261129    gcc-11.5.0 cocci
sparc64              randconfig-r2108-20261128    gcc-10.5.0 cocci
sparc64              randconfig-r2110-20261128    gcc-15.3.0 cocci
sparc64              randconfig-r2111-20261128    gcc-13.5.0 cocci
sparc64              randconfig-r2303-20261128    gcc-8.5.0  sparse
sparc64              randconfig-r2307-20261128    gcc-14     sparse
sparc64              randconfig-r2308-20261128    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261129    gcc-14
um                    randconfig-1000-20261130    gcc-8.5.0
um                    randconfig-1001-20261129    gcc-14
um                    randconfig-1001-20261130    gcc-8.5.0
um                    randconfig-2000-20261128    gcc-10.5.0
um                    randconfig-2000-20261128    gcc-14
um                    randconfig-2001-20261128    gcc-10.5.0
um                    randconfig-2001-20261128    gcc-14
um                    randconfig-2200-20261128    gcc-12     smatch
um                   randconfig-r2107-20261128    gcc-13.5.0 cocci
um                   randconfig-r2110-20261128    gcc-10.5.0 cocci
um                   randconfig-r2111-20261128    gcc-12.5.0 cocci
um                   randconfig-r2111-20261128    gcc-16.2.0 cocci
um                   randconfig-r2302-20261128    clang-20   sparse
um                   randconfig-r2302-20261128    clang-22   sparse
um                   randconfig-r2303-20261128    gcc-10.5.0 sparse
um                   randconfig-r2306-20261128    clang-21   sparse
um                   randconfig-r2309-20261128    gcc-15.3.0 sparse
um                   randconfig-r2310-20261128    clang-24   sparse
um                   randconfig-r2311-20261128    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261129    gcc-14
x86_64      buildonly-randconfig-1000-20261130    gcc-14
x86_64      buildonly-randconfig-1001-20261129    gcc-14
x86_64      buildonly-randconfig-1001-20261130    gcc-14
x86_64      buildonly-randconfig-1002-20261129    gcc-14
x86_64      buildonly-randconfig-1002-20261130    gcc-14
x86_64      buildonly-randconfig-1003-20261129    gcc-14
x86_64      buildonly-randconfig-1003-20261130    gcc-14
x86_64      buildonly-randconfig-1004-20261129    gcc-14
x86_64      buildonly-randconfig-1004-20261130    gcc-14
x86_64      buildonly-randconfig-1005-20261129    gcc-14
x86_64      buildonly-randconfig-1005-20261130    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261129    clang-22
x86_64                randconfig-1000-20261130    clang-22
x86_64                randconfig-1001-20261129    clang-22
x86_64                randconfig-1001-20261130    clang-22
x86_64                randconfig-1002-20261129    clang-22
x86_64                randconfig-1002-20261130    clang-22
x86_64                randconfig-1003-20261129    clang-22
x86_64                randconfig-1003-20261130    clang-22
x86_64                randconfig-1004-20261129    clang-22
x86_64                randconfig-1004-20261130    clang-22
x86_64                randconfig-1005-20261129    clang-22
x86_64                randconfig-1005-20261130    clang-22
x86_64                randconfig-2000-20261128    clang-22
x86_64                randconfig-2000-20261128    gcc-14
x86_64                randconfig-2001-20261128    clang-22
x86_64                randconfig-2001-20261128    gcc-14
x86_64                randconfig-2002-20261128    gcc-14
x86_64                randconfig-2003-20261128    clang-22
x86_64                randconfig-2003-20261128    gcc-14
x86_64                randconfig-2004-20261128    gcc-14
x86_64                randconfig-2005-20261128    clang-22
x86_64                randconfig-2005-20261128    gcc-14
x86_64                randconfig-2100-20261128    clang-22   cocci
x86_64                randconfig-2101-20261128    clang-22   cocci
x86_64                randconfig-2102-20261128    clang-22   cocci
x86_64                randconfig-2103-20261128    clang-22   cocci
x86_64                randconfig-2104-20261128    clang-22   cocci
x86_64                randconfig-2105-20261128    clang-22   cocci
x86_64                randconfig-2200-20261128    clang-22   smatch
x86_64                randconfig-2300-20261128    gcc-14     sparse
x86_64                randconfig-2301-20261128    gcc-14     sparse
x86_64                randconfig-2302-20261128    gcc-14     sparse
x86_64               randconfig-r2100-20261128    clang-22   cocci
x86_64               randconfig-r2102-20261128    clang-22   cocci
x86_64               randconfig-r2102-20261128    gcc-8.5.0  cocci
x86_64               randconfig-r2105-20261129    gcc-11.5.0 cocci
x86_64               randconfig-r2106-20261129    gcc-11.5.0 cocci
x86_64               randconfig-r2107-20261128    gcc-12.5.0 cocci
x86_64               randconfig-r2108-20261128    gcc-12.5.0 cocci
x86_64               randconfig-r2108-20261128    gcc-15.3.0 cocci
x86_64               randconfig-r2109-20261128    gcc-10.5.0 cocci
x86_64               randconfig-r2309-20261128    gcc-14     sparse
x86_64               randconfig-r2310-20261128    gcc-14     sparse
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
xtensa                randconfig-1000-20261129    gcc-14
xtensa                randconfig-1000-20261130    gcc-8.5.0
xtensa                randconfig-1001-20261129    gcc-14
xtensa                randconfig-1001-20261130    gcc-8.5.0
xtensa                randconfig-2000-20261128    gcc-16.2.0
xtensa                randconfig-2000-20261128    gcc-8.5.0
xtensa                randconfig-2000-20261129    gcc-16.2.0
xtensa                randconfig-2001-20261128    gcc-13.5.0
xtensa                randconfig-2001-20261128    gcc-16.2.0
xtensa                randconfig-2001-20261129    gcc-16.2.0
xtensa                randconfig-2200-20261128    gcc-8.5.0  smatch
xtensa                randconfig-2200-20261129    gcc-16.2.0 smatch
xtensa               randconfig-r2103-20261128    clang-22   cocci
xtensa               randconfig-r2105-20261128    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261128    gcc-13.5.0 cocci
xtensa               randconfig-r2303-20261128    gcc-8.5.0  sparse
xtensa               randconfig-r2305-20261128    gcc-8.5.0  sparse
xtensa               randconfig-r2308-20261128    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
