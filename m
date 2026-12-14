Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253710;
	b=VvqZ+SXg2XDbRzSu5VXep4JuMPRWLF35d5lHPwKwXLDaH+6rtFTe5vackr2WdeIb1Q2U
	 3dpiv3omDE/FvkyPeOYCMBH5ARXNjloV0/7FW362LfYAeJQ1Te1qNc7EwxmDd8yPZUY/n
	 r2KcqTUZv2EGWV8iJQaD0d6tdhwNVo+4dSBuyTf7iSKkAdYwRRQvTIpDCBRWCOqTSDcFe
	 J3P1uI6OvuLuM4tV+tyfIul7i3S/0Vszq6TNn5rVAWo7Ot3aaYIZFFZadq35Tbh7nbK9D
	 /j6frOEEU39XbT9anwMilG5Vi+vyJLdxD/ndYJSvghqOwpKe0uJwRO4X8sWkK0glkKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253710;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lP1+q5G+2KNB/V613cdedqon0RLNWeGqs+TKlVdjNbQ=;
	b=hmyLVv1y5d+dVsC+ZlaNpYdEUoGC0SnoNjXi7JiR9T0w0SmP2KWmdQri2cI9cTnlNqfV
	 Ur9ALejxPGSYn5Nq4yGsBRThRp9VaAHXZHyRGMe5RxsngW84zt3edHVjOp9VqI5Sr5+pm
	 lbl6kcwgrd9CqdyH+BHoad11xMp8KGs3RMI1f3Dh5WuOai2dOmPjQRQT6k8B4GxV0sCSd
	 OFJNQpGKnBN4TcgnTLPAwTON6P8OFL5QojmgA+sjyNHRkY8CTOy/zjDN4ZgYwMTGo1kTc
	 lk8jK20Ygn3LTyF3HVLfbuT+xkcpPGZn8JrUfXytLjWVv1VA8f31bb4UaYhWRuAMzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="knIA2U0/";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2138B606A31D
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 13:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2138B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=knIA2U0/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797253709; x=1828789709;
  h=date:from:to:cc:subject:message-id;
  bh=lP1+q5G+2KNB/V613cdedqon0RLNWeGqs+TKlVdjNbQ=;
  b=knIA2U0/fQJBwuDjtrUcFqKqQqyn5s+kcT6AORwLhNZ0YKLVnGlBu3zW
   m3IIPkZXLtt0ei28uGwqldIjRjSi4IJ8CY5b4zF+KvGGJXRC/Uckhnqvn
   stE4AZ0cOPL/XKkTKAXNUsIzG6n9TZmCyzKxUhBi/OZ35gumkYSeroJOu
   gfLKPY43RCTp3gvCaAUCkwFzeKxAzxuSSjSSJotXzz8UoxVqC8e3q4CwJ
   /r303vhfOghLj4x+4kak37ZeFjEqTh9Hf2m+gY+idaddk2WusD9O+gJRC
   dLSE2IIRcfXHocFW7myg4ik8Y6x2Swpr8PyndB9vnyip1oP/jrPQDj7Pn
   Q==;
X-CSE-ConnectionGUID: UjwhIDYNQ+W+cVqKD1zH1Q==
X-CSE-MsgGUID: Zx2ZJf9FRrSqyQbezeWoyA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6254470"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6254470"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 05:08:28 -0800
X-CSE-ConnectionGUID: rZdJtH+fTR29aSeCfdlSnA==
X-CSE-MsgGUID: T4UqlV56SVyb4tDWOUDisA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16422048"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 14 Dec 2026 05:08:26 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xd5mx-00000000GnJ-3OEK;
	Mon, 14 Dec 2026 13:08:23 +0000
Date: Mon, 14 Dec 2026 21:07:53 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:master] BUILD SUCCESS
 4d9765c05ced135d791044b37822c17e99acfc69
Message-ID: <20261214210753.Vm7pRaCF-lkp@intel.com>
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
branch HEAD: 4d9765c05ced135d791044b37822c17e99acfc69  Input: cyttsp5 - use devm_regulator_bulk_get_enable()

elapsed time: 1695m

configs tested: 713
configs skipped: 3

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261213    gcc-13.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261213    gcc-15.3.0 smatch
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha       randconfig-r2100-20261213    gcc-14.4.0 cocci
alpha       randconfig-r2103-20261213    gcc-8.5.0  cocci
alpha       randconfig-r2109-20261213    gcc-11.5.0 cocci
alpha       randconfig-r2109-20261213    gcc-8.5.0  cocci
alpha       randconfig-r2305-20261213    gcc-16.2.0 sparse
alpha       randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2308-20261213    gcc-8.5.0  sparse
alpha       randconfig-r2308-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2310-20261213    gcc-9.5.0  sparse
alpha       randconfig-r2311-20261214    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261213    gcc-11.5.0
arc          randconfig-2000-20261213    gcc-8.5.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261213    gcc-11.5.0
arc          randconfig-2001-20261213    gcc-15.3.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261213    gcc-11.5.0
arc          randconfig-2002-20261213    gcc-13.5.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261213    gcc-11.5.0
arc          randconfig-2003-20261213    gcc-8.5.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261213    gcc-11.5.0
arc          randconfig-2004-20261213    gcc-13.5.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261213    gcc-11.5.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2006-20261213    gcc-9.5.0
arc          randconfig-2006-20261214    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2007-20261213    gcc-15.3.0
arc          randconfig-2007-20261214    gcc-8.5.0
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc          randconfig-2200-20261214    gcc-16.2.0 smatch
arc         randconfig-r2100-20261213    gcc-14.4.0 cocci
arc         randconfig-r2102-20261213    gcc-14.4.0 cocci
arc         randconfig-r2104-20261213    gcc-14.4.0 cocci
arc         randconfig-r2104-20261214    gcc-9.5.0  cocci
arc         randconfig-r2105-20261213    gcc-14.4.0 cocci
arc         randconfig-r2304-20261213    gcc-16.2.0 sparse
arc         randconfig-r2308-20261213    gcc-9.5.0  sparse
arm               aspeed_g5_defconfig    gcc-16.2.0
arm                clps711x_defconfig    clang-17
arm                         defconfig    clang-20
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm                 lpc32xx_defconfig    clang-17
arm                multi_v5_defconfig    gcc-16.2.0
arm                multi_v7_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                  pxa910_defconfig    gcc-16.2.0
arm          randconfig-2000-20261213    gcc-12.5.0
arm          randconfig-2000-20261213    gcc-15.3.0
arm          randconfig-2001-20261213    clang-24
arm          randconfig-2001-20261213    gcc-12.5.0
arm          randconfig-2002-20261213    gcc-11.5.0
arm          randconfig-2002-20261213    gcc-12.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2003-20261214    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2004-20261214    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2005-20261213    gcc-10.5.0
arm          randconfig-2005-20261214    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2006-20261214    gcc-8.5.0
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2104-20261213    clang-17   cocci
arm         randconfig-r2106-20261214    gcc-9.5.0  cocci
arm         randconfig-r2107-20261213    gcc-11.5.0 cocci
arm         randconfig-r2304-20261213    clang-17   sparse
arm         randconfig-r2305-20261213    clang-17   sparse
arm         randconfig-r2309-20261213    gcc-12     sparse
arm         randconfig-r2310-20261213    gcc-13.5.0 sparse
arm         randconfig-r2311-20261213    gcc-13.5.0 sparse
arm                spear6xx_defconfig    clang-24
arm                   spitz_defconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261213    clang-17
arm64        randconfig-2000-20261213    gcc-12.5.0
arm64        randconfig-2001-20261213    gcc-12.5.0
arm64        randconfig-2002-20261213    clang-24
arm64        randconfig-2002-20261213    gcc-12.5.0
arm64        randconfig-2003-20261213    clang-24
arm64        randconfig-2003-20261213    gcc-11.5.0
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2004-20261213    clang-24
arm64        randconfig-2004-20261213    gcc-11.5.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2005-20261213    gcc-11.5.0
arm64        randconfig-2005-20261213    gcc-12.5.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2006-20261213    gcc-11.5.0
arm64        randconfig-2006-20261213    gcc-14.4.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2106-20261213    clang-17   cocci
arm64       randconfig-r2108-20261213    gcc-8.5.0  cocci
arm64       randconfig-r2108-20261214    gcc-9.5.0  cocci
arm64       randconfig-r2111-20261213    gcc-8.5.0  cocci
arm64       randconfig-r2307-20261213    clang-17   sparse
arm64       randconfig-r2311-20261213    gcc-8.5.0  sparse
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2000-20261214    gcc-14.4.0
csky         randconfig-2001-20261213    gcc-11.5.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2001-20261214    gcc-14.4.0
csky         randconfig-2002-20261213    gcc-11.5.0
csky         randconfig-2002-20261213    gcc-16.2.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2003-20261213    gcc-11.5.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2101-20261213    clang-21   cocci
csky        randconfig-r2102-20261213    gcc-16.2.0 cocci
csky        randconfig-r2105-20261213    clang-17   cocci
csky        randconfig-r2107-20261213    gcc-14     cocci
csky        randconfig-r2108-20261213    gcc-12.5.0 cocci
csky        randconfig-r2109-20261213    gcc-11.5.0 cocci
csky        randconfig-r2110-20261213    clang-19   cocci
csky        randconfig-r2110-20261213    gcc-10.5.0 cocci
csky        randconfig-r2111-20261213    gcc-10.5.0 cocci
csky        randconfig-r2111-20261214    gcc-9.5.0  cocci
csky        randconfig-r2303-20261213    clang-24   sparse
csky        randconfig-r2303-20261213    gcc-16.2.0 sparse
csky        randconfig-r2306-20261214    gcc-16.2.0 sparse
csky        randconfig-r2308-20261213    gcc-14.4.0 sparse
csky        randconfig-r2309-20261213    gcc-8.5.0  sparse
csky        randconfig-r2311-20261213    gcc-12     sparse
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261213    clang-24
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2000-20261214    gcc-14.4.0
hexagon      randconfig-2001-20261213    clang-24
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261214    gcc-14.4.0
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2002-20261214    clang-18
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2003-20261213    clang-24
hexagon      randconfig-2003-20261214    clang-18
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon      randconfig-2200-20261214    clang-24   smatch
hexagon     randconfig-r2101-20261213    clang-17   cocci
hexagon     randconfig-r2106-20261213    clang-24   cocci
hexagon     randconfig-r2106-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2108-20261213    gcc-14     cocci
hexagon     randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261214    gcc-9.5.0  cocci
hexagon     randconfig-r2300-20261213    clang-24   sparse
hexagon     randconfig-r2306-20261213    gcc-9.5.0  sparse
hexagon     randconfig-r2307-20261213    clang-24   sparse
hexagon     randconfig-r2311-20261213    clang-18   sparse
i386                        defconfig    clang-23
i386         randconfig-2000-20261213    clang-23
i386         randconfig-2000-20261213    gcc-14
i386         randconfig-2001-20261213    clang-23
i386         randconfig-2001-20261213    gcc-14
i386         randconfig-2002-20261213    gcc-14
i386         randconfig-2003-20261213    clang-23
i386         randconfig-2003-20261213    gcc-14
i386         randconfig-2004-20261213    clang-23
i386         randconfig-2004-20261213    gcc-14
i386         randconfig-2005-20261213    gcc-14
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261213    clang-23
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261213    clang-23
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2100-20261214    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2101-20261214    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2102-20261214    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2103-20261214    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2104-20261214    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2105-20261214    clang-23   cocci
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261213    clang-23   sparse
i386         randconfig-2300-20261214    clang-23   sparse
i386         randconfig-2301-20261213    clang-23   sparse
i386         randconfig-2301-20261214    clang-23   sparse
i386         randconfig-2302-20261213    clang-23   sparse
i386         randconfig-2302-20261214    clang-23   sparse
i386        randconfig-r2101-20261213    clang-24   cocci
i386        randconfig-r2102-20261213    clang-17   cocci
i386        randconfig-r2103-20261213    clang-21   cocci
i386        randconfig-r2107-20261213    clang-17   cocci
i386        randconfig-r2108-20261213    gcc-11.5.0 cocci
i386        randconfig-r2303-20261213    gcc-8.5.0  sparse
i386        randconfig-r2307-20261213    gcc-8.5.0  sparse
i386        randconfig-r2309-20261213    clang-22   sparse
i386        randconfig-r2310-20261214    gcc-16.2.0 sparse
i386        randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261213    gcc-11.5.0
loongarch    randconfig-2000-20261213    gcc-16.2.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261213    clang-24
loongarch    randconfig-2001-20261213    gcc-11.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2002-20261213    gcc-16.2.0
loongarch    randconfig-2002-20261214    clang-18
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2003-20261213    clang-19
loongarch    randconfig-2003-20261214    clang-18
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch    randconfig-2200-20261214    clang-18   smatch
loongarch   randconfig-r2101-20261213    gcc-8.5.0  cocci
loongarch   randconfig-r2101-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2107-20261213    clang-18   cocci
loongarch   randconfig-r2107-20261213    gcc-11.5.0 cocci
loongarch   randconfig-r2109-20261214    gcc-9.5.0  cocci
loongarch   randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch   randconfig-r2305-20261213    clang-24   sparse
loongarch   randconfig-r2306-20261213    clang-18   sparse
loongarch   randconfig-r2306-20261214    gcc-16.2.0 sparse
loongarch   randconfig-r2309-20261213    clang-19   sparse
loongarch   randconfig-r2309-20261214    gcc-16.2.0 sparse
m68k                        defconfig    gcc-16.2.0
m68k               m5235evb_defconfig    gcc-16.2.0
m68k               m5249evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k                mvme16x_defconfig    gcc-16.2.0
m68k                 nettel_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2000-20261213    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-14.4.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2102-20261213    gcc-8.5.0  cocci
m68k        randconfig-r2104-20261213    gcc-13.5.0 cocci
m68k        randconfig-r2105-20261213    gcc-8.5.0  cocci
m68k        randconfig-r2109-20261213    gcc-10.5.0 cocci
m68k        randconfig-r2302-20261213    gcc-14.4.0 sparse
m68k        randconfig-r2303-20261213    gcc-15.3.0 sparse
m68k        randconfig-r2310-20261213    gcc-14     sparse
m68k                   sun3_defconfig    gcc-16.2.0
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze              mmu_defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2000-20261213    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261213    gcc-11.5.0 smatch
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze  randconfig-r2100-20261213    gcc-8.5.0  cocci
microblaze  randconfig-r2102-20261213    gcc-8.5.0  cocci
microblaze  randconfig-r2105-20261213    gcc-11.5.0 cocci
microblaze  randconfig-r2107-20261213    gcc-10.5.0 cocci
microblaze  randconfig-r2108-20261213    clang-17   cocci
microblaze  randconfig-r2108-20261213    gcc-11.5.0 cocci
microblaze  randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze  randconfig-r2300-20261213    gcc-16.2.0 sparse
microblaze  randconfig-r2302-20261213    gcc-8.5.0  sparse
microblaze  randconfig-r2306-20261213    gcc-8.5.0  sparse
microblaze  randconfig-r2307-20261213    clang-18   sparse
microblaze  randconfig-r2307-20261213    gcc-12     sparse
microblaze  randconfig-r2307-20261213    gcc-13.5.0 sparse
microblaze  randconfig-r2309-20261213    gcc-13.5.0 sparse
microblaze  randconfig-r2310-20261214    gcc-16.2.0 sparse
mips                   ci20_defconfig    gcc-16.2.0
mips        econet_en751221_defconfig    gcc-16.2.0
mips                   ip28_defconfig    gcc-16.2.0
mips                   jazz_defconfig    gcc-16.2.0
mips                  malta_defconfig    gcc-16.2.0
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2000-20261213    gcc-8.5.0
mips         randconfig-2000-20261214    clang-17
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2001-20261214    clang-17
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2002-20261214    clang-17
mips         randconfig-2200-20261213    gcc-9.5.0  smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2103-20261213    clang-17   cocci
mips        randconfig-r2103-20261213    gcc-8.5.0  cocci
mips        randconfig-r2105-20261213    clang-24   cocci
mips        randconfig-r2109-20261213    clang-17   cocci
mips        randconfig-r2110-20261213    gcc-14     cocci
mips        randconfig-r2111-20261213    gcc-11.5.0 cocci
mips        randconfig-r2302-20261213    clang-23   sparse
mips        randconfig-r2303-20261213    gcc-8.5.0  sparse
mips        randconfig-r2308-20261213    gcc-12     sparse
mips        randconfig-r2311-20261213    gcc-9.5.0  sparse
mips           sb1250_swarm_defconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261213    gcc-11.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261213    gcc-11.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2002-20261213    gcc-11.5.0
nios2        randconfig-2002-20261214    clang-18
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2003-20261213    gcc-8.5.0
nios2        randconfig-2003-20261214    clang-18
nios2        randconfig-2200-20261213    gcc-11.5.0 smatch
nios2        randconfig-2200-20261214    gcc-8.5.0  smatch
nios2       randconfig-r2101-20261213    gcc-10.5.0 cocci
nios2       randconfig-r2104-20261213    gcc-14.4.0 cocci
nios2       randconfig-r2106-20261213    gcc-14     cocci
nios2       randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2       randconfig-r2301-20261213    gcc-15.3.0 sparse
nios2       randconfig-r2304-20261213    gcc-8.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2000-20261213    gcc-16.2.0
openrisc     randconfig-2000-20261214    clang-17
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2001-20261213    gcc-16.2.0
openrisc     randconfig-2001-20261214    clang-17
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2002-20261213    gcc-13.5.0
openrisc     randconfig-2002-20261214    clang-17
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc     randconfig-2200-20261214    gcc-16.2.0 smatch
openrisc    randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc    randconfig-r2106-20261213    gcc-14.4.0 cocci
openrisc    randconfig-r2108-20261213    clang-19   cocci
openrisc    randconfig-r2110-20261213    gcc-8.5.0  cocci
openrisc    randconfig-r2303-20261213    clang-23   sparse
openrisc    randconfig-r2305-20261213    clang-23   sparse
openrisc    randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc    randconfig-r2305-20261213    gcc-8.5.0  sparse
openrisc    randconfig-r2306-20261213    clang-22   sparse
openrisc    randconfig-r2306-20261213    gcc-12     sparse
openrisc    randconfig-r2306-20261213    gcc-8.5.0  sparse
openrisc    randconfig-r2307-20261214    gcc-16.2.0 sparse
parisc                      defconfig    gcc-16.2.0
parisc        generic-32bit_defconfig    gcc-16.2.0
parisc       randconfig-2000-20261213    gcc-11.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261213    gcc-11.5.0
parisc       randconfig-2001-20261213    gcc-8.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261213    gcc-16.2.0
parisc       randconfig-2002-20261213    gcc-8.5.0
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261213    gcc-16.2.0
parisc       randconfig-2003-20261213    gcc-9.5.0
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2103-20261213    gcc-14.4.0 cocci
parisc      randconfig-r2104-20261213    clang-24   cocci
parisc      randconfig-r2106-20261213    clang-19   cocci
parisc      randconfig-r2107-20261214    gcc-9.5.0  cocci
parisc      randconfig-r2110-20261213    gcc-11.5.0 cocci
parisc      randconfig-r2300-20261213    gcc-8.5.0  sparse
parisc      randconfig-r2301-20261213    gcc-8.5.0  sparse
parisc      randconfig-r2310-20261213    gcc-8.5.0  sparse
parisc64                    defconfig    gcc-16.2.0
powerpc             akebono_defconfig    gcc-16.2.0
powerpc           currituck_defconfig    clang-17
powerpc             ep8248e_defconfig    gcc-16.2.0
powerpc           motionpro_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-24
powerpc               ppc64_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261213    clang-21
powerpc      randconfig-2000-20261213    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261213    clang-21
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261213    clang-17
powerpc      randconfig-2002-20261213    clang-21
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261213    clang-24
powerpc      randconfig-2003-20261213    gcc-16.2.0
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261213    clang-24
powerpc      randconfig-2004-20261213    gcc-16.2.0
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2100-20261213    clang-21   cocci
powerpc     randconfig-r2102-20261213    clang-21   cocci
powerpc     randconfig-r2107-20261213    clang-19   cocci
powerpc     randconfig-r2110-20261213    gcc-11.5.0 cocci
powerpc     randconfig-r2111-20261213    clang-24   cocci
powerpc     randconfig-r2302-20261213    clang-23   sparse
powerpc     randconfig-r2304-20261213    gcc-15.3.0 sparse
powerpc     randconfig-r2309-20261213    clang-24   sparse
powerpc     randconfig-r2309-20261213    gcc-9.5.0  sparse
powerpc             redwood_defconfig    gcc-16.2.0
powerpc             taishan_defconfig    gcc-16.2.0
powerpc             tqm8541_defconfig    clang-24
powerpc             tqm8541_defconfig    gcc-16.2.0
powerpc64                alldefconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261213    clang-21
powerpc64    randconfig-2000-20261213    gcc-14.4.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261213    clang-21
powerpc64    randconfig-2001-20261213    clang-23
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261213    clang-21
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261213    gcc-16.2.0
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261213    clang-17
powerpc64    randconfig-2004-20261213    gcc-16.2.0
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2100-20261213    clang-17   cocci
powerpc64   randconfig-r2100-20261214    gcc-9.5.0  cocci
powerpc64   randconfig-r2101-20261213    gcc-8.5.0  cocci
powerpc64   randconfig-r2103-20261213    gcc-14.4.0 cocci
powerpc64   randconfig-r2104-20261213    gcc-16.2.0 cocci
powerpc64   randconfig-r2108-20261213    gcc-8.5.0  cocci
powerpc64   randconfig-r2300-20261213    gcc-14.4.0 sparse
powerpc64   randconfig-r2301-20261213    gcc-14.4.0 sparse
powerpc64   randconfig-r2302-20261213    gcc-16.2.0 sparse
powerpc64   randconfig-r2304-20261213    clang-24   sparse
powerpc64   randconfig-r2306-20261213    clang-24   sparse
powerpc64   randconfig-r2308-20261213    clang-18   sparse
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261213    gcc-12.5.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2000-20261214    clang-20
riscv        randconfig-2001-20261213    clang-17
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2001-20261214    clang-20
riscv        randconfig-2002-20261213    clang-24
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2002-20261214    clang-20
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2003-20261214    clang-20
riscv        randconfig-2004-20261213    clang-24
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2004-20261214    clang-20
riscv        randconfig-2005-20261213    clang-17
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2005-20261214    clang-20
riscv        randconfig-2006-20261213    clang-23
riscv        randconfig-2006-20261213    clang-24
riscv        randconfig-2006-20261214    gcc-13.5.0
riscv        randconfig-2007-20261213    clang-24
riscv        randconfig-2007-20261214    gcc-13.5.0
riscv        randconfig-2200-20261213    clang-24   smatch
riscv        randconfig-2200-20261214    gcc-8.5.0  smatch
riscv       randconfig-r2104-20261213    clang-17   cocci
riscv       randconfig-r2105-20261213    gcc-16.2.0 cocci
riscv       randconfig-r2107-20261213    clang-19   cocci
riscv       randconfig-r2111-20261213    clang-17   cocci
riscv       randconfig-r2301-20261213    gcc-14.4.0 sparse
riscv       randconfig-r2306-20261213    gcc-13.5.0 sparse
riscv       randconfig-r2307-20261213    clang-22   sparse
riscv       randconfig-r2309-20261214    gcc-16.2.0 sparse
riscv       randconfig-r2311-20261213    gcc-14     sparse
s390                  debug_defconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2000-20261213    gcc-8.5.0
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2001-20261213    clang-24
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2003-20261213    gcc-8.5.0
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2004-20261213    gcc-16.2.0
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2005-20261213    clang-21
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2006-20261213    clang-24
s390         randconfig-2006-20261213    gcc-16.2.0
s390         randconfig-2006-20261214    gcc-13.5.0
s390         randconfig-2007-20261213    clang-24
s390         randconfig-2007-20261214    gcc-13.5.0
s390         randconfig-2200-20261213    clang-24   smatch
s390         randconfig-2200-20261214    gcc-13.5.0 smatch
s390        randconfig-r2102-20261213    clang-24   cocci
s390        randconfig-r2103-20261213    gcc-14.4.0 cocci
s390        randconfig-r2103-20261213    gcc-16.2.0 cocci
s390        randconfig-r2104-20261213    clang-17   cocci
s390        randconfig-r2106-20261213    gcc-8.5.0  cocci
s390        randconfig-r2109-20261213    gcc-11.5.0 cocci
s390        randconfig-r2111-20261213    gcc-11.5.0 cocci
s390        randconfig-r2307-20261213    gcc-14     sparse
s390        randconfig-r2308-20261213    clang-24   sparse
s390        randconfig-r2309-20261213    clang-18   sparse
s390        randconfig-r2311-20261213    clang-22   sparse
s390               zfcpdump_defconfig    clang-24
sh                          defconfig    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2001-20261213    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2002-20261213    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2003-20261213    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2005-20261213    gcc-16.2.0
sh           randconfig-2006-20261213    clang-24
sh           randconfig-2006-20261213    gcc-16.2.0
sh           randconfig-2006-20261214    gcc-13.5.0
sh           randconfig-2007-20261213    clang-24
sh           randconfig-2007-20261213    gcc-11.5.0
sh           randconfig-2007-20261214    gcc-13.5.0
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2101-20261213    gcc-16.2.0 cocci
sh          randconfig-r2104-20261213    clang-21   cocci
sh          randconfig-r2105-20261214    gcc-9.5.0  cocci
sh          randconfig-r2107-20261213    gcc-11.5.0 cocci
sh          randconfig-r2301-20261213    gcc-16.2.0 sparse
sh          randconfig-r2302-20261213    gcc-15.3.0 sparse
sh          randconfig-r2305-20261213    gcc-16.2.0 sparse
sh          randconfig-r2307-20261213    gcc-9.5.0  sparse
sh          randconfig-r2308-20261213    gcc-14     sparse
sh          randconfig-r2310-20261213    clang-18   sparse
sh          randconfig-r2310-20261213    clang-22   sparse
sh          randconfig-r2310-20261213    gcc-16.2.0 sparse
sh                  rsk7264_defconfig    gcc-16.2.0
sh                   se7343_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7721_defconfig    gcc-16.2.0
sh                   se7724_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh                     sh03_defconfig    gcc-16.2.0
sh                    titan_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2000-20261213    gcc-8.5.0
sparc        randconfig-2000-20261214    clang-20
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2001-20261213    gcc-11.5.0
sparc        randconfig-2001-20261214    clang-20
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2002-20261213    gcc-8.5.0
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2003-20261213    gcc-15.3.0
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc        randconfig-2200-20261214    gcc-12.5.0 smatch
sparc       randconfig-r2100-20261213    clang-24   cocci
sparc       randconfig-r2102-20261213    clang-17   cocci
sparc       randconfig-r2103-20261213    clang-24   cocci
sparc       randconfig-r2109-20261213    gcc-14     cocci
sparc       randconfig-r2110-20261213    gcc-16.2.0 cocci
sparc       randconfig-r2300-20261213    clang-23   sparse
sparc       randconfig-r2301-20261213    gcc-14.4.0 sparse
sparc       randconfig-r2305-20261213    gcc-15.3.0 sparse
sparc       randconfig-r2308-20261213    gcc-13.5.0 sparse
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2000-20261214    clang-20
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2001-20261213    clang-24
sparc64      randconfig-2001-20261214    clang-20
sparc64      randconfig-2002-20261213    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261213    clang-21
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64      randconfig-2200-20261214    gcc-8.5.0  smatch
sparc64     randconfig-r2101-20261213    gcc-14.4.0 cocci
sparc64     randconfig-r2105-20261213    gcc-16.2.0 cocci
sparc64     randconfig-r2301-20261213    clang-24   sparse
sparc64     randconfig-r2302-20261213    clang-24   sparse
sparc64     randconfig-r2302-20261213    gcc-14.4.0 sparse
sparc64     randconfig-r2304-20261213    clang-24   sparse
sparc64     randconfig-r2304-20261213    gcc-14.4.0 sparse
sparc64     randconfig-r2311-20261213    clang-24   sparse
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261213    clang-20
um           randconfig-2000-20261213    gcc-12
um           randconfig-2000-20261214    clang-20
um           randconfig-2001-20261213    clang-20
um           randconfig-2001-20261213    clang-24
um           randconfig-2001-20261214    clang-20
um           randconfig-2002-20261213    clang-18
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2100-20261213    clang-17   cocci
um          randconfig-r2100-20261213    clang-19   cocci
um          randconfig-r2103-20261213    clang-17   cocci
um          randconfig-r2105-20261213    clang-21   cocci
um          randconfig-r2105-20261213    gcc-14.4.0 cocci
um          randconfig-r2108-20261213    gcc-10.5.0 cocci
um          randconfig-r2109-20261213    clang-19   cocci
um          randconfig-r2300-20261213    gcc-15.3.0 sparse
um          randconfig-r2304-20261213    gcc-14.4.0 sparse
um          randconfig-r2306-20261213    gcc-14     sparse
um          randconfig-r2308-20261214    gcc-16.2.0 sparse
um          randconfig-r2309-20261213    gcc-14     sparse
um          randconfig-r2310-20261213    gcc-12     sparse
um                   x86_64_defconfig    clang-24
um                   x86_64_defconfig    clang-24
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-23
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2000-20261214    gcc-14
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2001-20261214    gcc-14
x86_64       randconfig-2002-20261213    clang-23
x86_64       randconfig-2002-20261214    gcc-14
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2003-20261214    gcc-14
x86_64       randconfig-2004-20261213    clang-23
x86_64       randconfig-2004-20261214    gcc-14
x86_64       randconfig-2005-20261213    clang-23
x86_64       randconfig-2005-20261214    gcc-14
x86_64       randconfig-2006-20261213    clang-23
x86_64       randconfig-2006-20261213    gcc-14
x86_64       randconfig-2006-20261214    gcc-14
x86_64       randconfig-2007-20261213    gcc-14
x86_64       randconfig-2007-20261214    gcc-14
x86_64       randconfig-2008-20261213    gcc-14
x86_64       randconfig-2008-20261214    gcc-14
x86_64       randconfig-2009-20261213    clang-23
x86_64       randconfig-2009-20261213    gcc-14
x86_64       randconfig-2009-20261214    gcc-14
x86_64       randconfig-2010-20261213    clang-23
x86_64       randconfig-2010-20261213    gcc-14
x86_64       randconfig-2010-20261214    gcc-14
x86_64       randconfig-2011-20261213    gcc-14
x86_64       randconfig-2011-20261214    gcc-14
x86_64       randconfig-2100-20261213    clang-23   cocci
x86_64       randconfig-2100-20261213    gcc-14     cocci
x86_64       randconfig-2100-20261214    clang-23   cocci
x86_64       randconfig-2101-20261213    clang-23   cocci
x86_64       randconfig-2101-20261214    clang-23   cocci
x86_64       randconfig-2102-20261213    clang-23   cocci
x86_64       randconfig-2102-20261213    gcc-14     cocci
x86_64       randconfig-2102-20261214    clang-23   cocci
x86_64       randconfig-2103-20261213    clang-23   cocci
x86_64       randconfig-2103-20261214    clang-23   cocci
x86_64       randconfig-2104-20261213    clang-23   cocci
x86_64       randconfig-2104-20261214    clang-23   cocci
x86_64       randconfig-2105-20261213    clang-23   cocci
x86_64       randconfig-2105-20261213    gcc-14     cocci
x86_64       randconfig-2105-20261214    clang-23   cocci
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2200-20261214    gcc-14     smatch
x86_64       randconfig-2300-20261213    clang-23   sparse
x86_64       randconfig-2300-20261214    clang-23   sparse
x86_64       randconfig-2301-20261213    clang-23   sparse
x86_64       randconfig-2301-20261214    clang-23   sparse
x86_64       randconfig-2302-20261213    clang-23   sparse
x86_64       randconfig-2302-20261214    clang-23   sparse
x86_64      randconfig-r2101-20261213    clang-17   cocci
x86_64      randconfig-r2102-20261213    clang-21   cocci
x86_64      randconfig-r2105-20261213    clang-17   cocci
x86_64      randconfig-r2106-20261213    gcc-11.5.0 cocci
x86_64      randconfig-r2107-20261213    gcc-8.5.0  cocci
x86_64      randconfig-r2109-20261213    gcc-14     cocci
x86_64      randconfig-r2110-20261213    clang-17   cocci
x86_64      randconfig-r2111-20261213    clang-19   cocci
x86_64      randconfig-r2111-20261213    gcc-14     cocci
x86_64      randconfig-r2300-20261213    clang-24   sparse
x86_64      randconfig-r2300-20261213    gcc-14.4.0 sparse
x86_64      randconfig-r2301-20261213    clang-23   sparse
x86_64      randconfig-r2301-20261213    gcc-13     sparse
x86_64      randconfig-r2303-20261213    gcc-14     sparse
x86_64      randconfig-r2303-20261213    gcc-14.4.0 sparse
x86_64      randconfig-r2304-20261213    clang-23   sparse
x86_64      randconfig-r2310-20261213    gcc-12     sparse
x86_64                       rhel-9.4    clang-23
x86_64                   rhel-9.4-bpf    clang-23
x86_64                  rhel-9.4-func    clang-23
x86_64            rhel-9.4-kselftests    clang-23
x86_64                 rhel-9.4-kunit    clang-23
x86_64                   rhel-9.4-ltp    clang-23
x86_64                  rhel-9.4-rust    clang-23
xtensa          cadence_csp_defconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2000-20261213    gcc-8.5.0
xtensa       randconfig-2000-20261214    gcc-14.4.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261214    gcc-14.4.0
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2002-20261213    gcc-15.3.0
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2003-20261213    gcc-9.5.0
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2100-20261213    gcc-10.5.0 cocci
xtensa      randconfig-r2100-20261213    gcc-16.2.0 cocci
xtensa      randconfig-r2101-20261213    gcc-14.4.0 cocci
xtensa      randconfig-r2102-20261213    gcc-14.4.0 cocci
xtensa      randconfig-r2102-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2103-20261214    gcc-9.5.0  cocci
xtensa      randconfig-r2104-20261213    gcc-8.5.0  cocci
xtensa      randconfig-r2106-20261213    gcc-10.5.0 cocci
xtensa      randconfig-r2110-20261213    gcc-13.5.0 cocci
xtensa      randconfig-r2111-20261213    gcc-11.5.0 cocci
xtensa      randconfig-r2302-20261213    gcc-16.2.0 sparse
xtensa      randconfig-r2308-20261213    clang-22   sparse
xtensa      randconfig-r2311-20261213    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
