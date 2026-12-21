Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797840495;
	b=nm2EARnAQsKIflqs577afmray73ex2dlQXHnYe+LL+Dvd/7m92T97/bvlSo1AF/2tSQW
	 P3uhQ2yoO7YLhp3dOYC6Zr/tG3Yo0qqq7tliXKil4rXr6xlgiXd/+rVHGrV12mRPntmDI
	 K1q5CSI3v9nUk+RSOwN8ivWw9FNMgF8teVOFWAtH3r7asPjJp2OQl5mhx2+NWbUxvWQA5
	 4UshZ/dEmSSFvOvYvrWpFv/p/3QDaXh7jSJ3OsRYs+jnVEE5kPtwhYnk3V+1Uw8Lge8ZG
	 LemFqV0Ty7f3BPRm/ErdXe/znygzZU9nNtFHiLzuQ9P2fwTIPV6W3LzPGFwV2JJjLYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840495;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jHsOWb4XfLiTxI+SliggKmMGEuAdlmd9wuiVNrvsUfI=;
	b=E4XopchSSBiaR9ZFu7P68Sk3APzsOC5KobnAh1qx2o4yvyFEGz20NDuM+l3Q1seCL6g9
	 sr1AMOzY4VSoMu+w80GW69rumQq+nK73fbZJoYuOmF2P6Ip+fpHQS08PdZfdcjPdm5xle
	 enOz+T8r41sb5k1knFmt6FkE3JkMq7Anfxe2qwMiAV+63tDIkBZDKQ5pGYo3UbQNN1TR4
	 GTSJGLNCTH+VC4vvxYA7Bak7GDQypEOHL2vwt5F8wzMi0VtEnWTGC7eMcTfPYZuh4LDOk
	 a/PK+upLpOuvCK6Gox/+PwyTxE+0jm0C+uII/HjzhwfkS9ZP6Cx2UKPHrzn75QoMLdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E8pVcHPv;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABF0606A31A
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 08:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EABF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E8pVcHPv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797840495; x=1829376495;
  h=date:from:to:cc:subject:message-id;
  bh=jHsOWb4XfLiTxI+SliggKmMGEuAdlmd9wuiVNrvsUfI=;
  b=E8pVcHPva5ldTDAdjJyAzzQYDUZXiDtRogSmF5ZyqNq4Xnb9s+dcN+rC
   wnJGEDOO0d1L20ne5VIN0HX1Y6LyKLj85tykK9iiJndcOBQYv3a7A+UGi
   eDLHSICA7A29zr8aKT8s2otViHuq77fqVEC293CLmE/vxUkVLaUafMx3z
   wnUYsKiiwpDIA/t3mzURwxABNgZS9PU4F8nhPp05MImGm5EKLJ7B71aLH
   hUi6hRk3GfSlkAutTibqx1uKNLJDWxST0UoD3Oa3h1h1Pafii96vS2Oc/
   8eGHL1Zz40Ng1rLy/J1VwHyQSjEAHI5iZI1hwNk0HfNNqs9suljP82Dxy
   Q==;
X-CSE-ConnectionGUID: l469ilzgTe6XYhYx7xMqBQ==
X-CSE-MsgGUID: uj6IGcFtTO2GEdHNa0IL5w==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6929046"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6929046"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 00:08:14 -0800
X-CSE-ConnectionGUID: U9NCTQKnToSSdpK/o5T7sw==
X-CSE-MsgGUID: oD8UquETTP+sKH9NYswC3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18445793"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 00:08:12 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfYRG-000000001i2-16mC;
	Mon, 21 Dec 2026 08:08:10 +0000
Date: Mon, 21 Dec 2026 16:07:29 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:for-linus] BUILD SUCCESS
 6fb93782a28ab1b530495122bd15a2d7586d5bd7
Message-ID: <20261221160729.fruwRmTz-lkp@intel.com>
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
branch HEAD: 6fb93782a28ab1b530495122bd15a2d7586d5bd7  Input: ff-memless - fix 180-degree force inversion from s16 negation overflow

elapsed time: 1538m

configs tested: 654
configs skipped: 8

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
alpha          randconfig-r2105-20261220    gcc-8.5.0  cocci
alpha          randconfig-r2106-20261220    gcc-8.5.0  cocci
alpha          randconfig-r2109-20261220    gcc-8.5.0  cocci
alpha          randconfig-r2111-20261221    clang-23   cocci
alpha          randconfig-r2304-20261220    gcc-11.5.0 sparse
arc                         alldefconfig    clang-24
arc                         allmodconfig    clang-24
arc                          allnoconfig    gcc-16.2.0
arc                         allyesconfig    clang-24
arc                     axs103_defconfig    clang-24
arc                     axs103_defconfig    gcc-16.2.0
arc                            defconfig    gcc-16.2.0
arc                haps_hs_smp_defconfig    gcc-16.2.0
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
arc            randconfig-r2103-20261220    gcc-13.5.0 cocci
arc            randconfig-r2106-20261220    clang-24   cocci
arc            randconfig-r2109-20261220    gcc-8.5.0  cocci
arc            randconfig-r2304-20261220    gcc-15.3.0 sparse
arc            randconfig-r2305-20261221    gcc-16.2.0 sparse
arc            randconfig-r2308-20261220    gcc-15.3.0 sparse
arm                          allnoconfig    gcc-16.2.0
arm                         allyesconfig    clang-24
arm                am200epdkit_defconfig    gcc-16.2.0
arm                    at91_dt_defconfig    gcc-16.2.0
arm                            defconfig    clang-20
arm                 footbridge_defconfig    gcc-16.2.0
arm                     gemini_defconfig    gcc-16.2.0
arm                       hisi_defconfig    gcc-16.2.0
arm                     ixp4xx_defconfig    gcc-16.2.0
arm                     moxart_defconfig    gcc-16.2.0
arm                  multi_v4t_defconfig    clang-24
arm                   multi_v5_defconfig    gcc-16.2.0
arm                  omap2plus_defconfig    clang-24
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
arm            randconfig-r2108-20261220    gcc-15.3.0 cocci
arm            randconfig-r2108-20261221    clang-23   cocci
arm            randconfig-r2110-20261221    clang-23   cocci
arm            randconfig-r2111-20261221    gcc-11.5.0 cocci
arm            randconfig-r2300-20261221    gcc-16.2.0 sparse
arm            randconfig-r2301-20261221    gcc-16.2.0 sparse
arm            randconfig-r2303-20261221    gcc-16.2.0 sparse
arm            randconfig-r2309-20261220    gcc-13.5.0 sparse
arm            randconfig-r2310-20261220    gcc-14.4.0 sparse
arm            randconfig-r2310-20261220    gcc-15.3.0 sparse
arm                   shmobile_defconfig    gcc-16.2.0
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
arm64          randconfig-r2109-20261220    gcc-15.3.0 cocci
arm64          randconfig-r2302-20261221    gcc-16.2.0 sparse
arm64          randconfig-r2304-20261220    clang-17   sparse
arm64          randconfig-r2305-20261221    gcc-16.2.0 sparse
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
csky           randconfig-r2104-20261221    gcc-10.5.0 cocci
csky           randconfig-r2306-20261221    gcc-13.5.0 sparse
csky           randconfig-r2311-20261220    gcc-13.5.0 sparse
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
hexagon        randconfig-r2100-20261220    gcc-13.5.0 cocci
hexagon        randconfig-r2102-20261220    gcc-13.5.0 cocci
hexagon        randconfig-r2103-20261220    gcc-14     cocci
hexagon        randconfig-r2104-20261220    clang-24   cocci
hexagon        randconfig-r2105-20261220    clang-18   cocci
hexagon        randconfig-r2111-20261220    gcc-8.5.0  cocci
hexagon        randconfig-r2301-20261221    gcc-14     sparse
hexagon        randconfig-r2306-20261220    gcc-13.5.0 sparse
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
i386           randconfig-r2100-20261220    gcc-8.5.0  cocci
i386           randconfig-r2103-20261220    gcc-13.5.0 cocci
i386           randconfig-r2305-20261221    gcc-14     sparse
i386           randconfig-r2307-20261220    gcc-15.3.0 sparse
loongarch                   alldefconfig    gcc-16.2.0
loongarch                   allmodconfig    clang-24
loongarch                    allnoconfig    gcc-16.2.0
loongarch                      defconfig    gcc-16.2.0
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
loongarch      randconfig-r2108-20261220    gcc-8.5.0  cocci
loongarch      randconfig-r2110-20261220    gcc-8.5.0  cocci
loongarch      randconfig-r2301-20261220    gcc-14     sparse
loongarch      randconfig-r2302-20261220    clang-17   sparse
loongarch      randconfig-r2305-20261220    gcc-11.5.0 sparse
loongarch      randconfig-r2307-20261220    gcc-15.3.0 sparse
loongarch      randconfig-r2308-20261220    gcc-13.5.0 sparse
m68k                        allmodconfig    gcc-16.2.0
m68k                         allnoconfig    gcc-16.2.0
m68k                        allyesconfig    clang-24
m68k                  bvme6000_defconfig    gcc-16.2.0
m68k                           defconfig    gcc-16.2.0
m68k                   m5407c3_defconfig    gcc-16.2.0
m68k                     multi_defconfig    gcc-16.2.0
m68k                    nettel_defconfig    clang-24
m68k            randconfig-2000-20261220    gcc-9.5.0
m68k            randconfig-2000-20261221    gcc-11.5.0
m68k            randconfig-2001-20261220    gcc-8.5.0
m68k            randconfig-2001-20261221    gcc-11.5.0
m68k            randconfig-2200-20261220    gcc-15.3.0 smatch
m68k            randconfig-2200-20261221    gcc-10.5.0 smatch
m68k           randconfig-r2103-20261221    gcc-10.5.0 cocci
m68k           randconfig-r2105-20261220    gcc-14     cocci
m68k           randconfig-r2106-20261220    gcc-12.5.0 cocci
m68k           randconfig-r2108-20261221    gcc-11.5.0 cocci
m68k           randconfig-r2109-20261220    clang-24   cocci
m68k           randconfig-r2110-20261221    gcc-15.3.0 cocci
m68k           randconfig-r2301-20261220    gcc-15.3.0 sparse
m68k           randconfig-r2305-20261220    gcc-14     sparse
m68k                      sun3_defconfig    clang-24
microblaze                   allnoconfig    gcc-16.2.0
microblaze                  allyesconfig    gcc-16.2.0
microblaze                     defconfig    gcc-16.2.0
microblaze      randconfig-2000-20261220    gcc-8.5.0
microblaze      randconfig-2000-20261221    gcc-11.5.0
microblaze      randconfig-2001-20261220    gcc-10.5.0
microblaze      randconfig-2001-20261221    gcc-11.5.0
microblaze      randconfig-2200-20261221    gcc-15.3.0 smatch
microblaze     randconfig-r2102-20261220    gcc-12.5.0 cocci
microblaze     randconfig-r2105-20261221    gcc-10.5.0 cocci
microblaze     randconfig-r2107-20261221    clang-23   cocci
microblaze     randconfig-r2300-20261221    gcc-16.2.0 sparse
microblaze     randconfig-r2311-20261221    gcc-13.5.0 sparse
mips                        allmodconfig    gcc-16.2.0
mips                         allnoconfig    gcc-16.2.0
mips                        allyesconfig    gcc-16.2.0
mips                   bcm63xx_defconfig    clang-24
mips             decstation_64_defconfig    gcc-16.2.0
mips                      ip22_defconfig    gcc-16.2.0
mips                 loongson1_defconfig    clang-24
mips                 maltasmvp_defconfig    gcc-16.2.0
mips             maltasmvp_eva_defconfig    gcc-16.2.0
mips            randconfig-2000-20261220    gcc-12.5.0
mips            randconfig-2000-20261221    gcc-13.5.0
mips            randconfig-2001-20261220    gcc-12.5.0
mips            randconfig-2001-20261221    gcc-13.5.0
mips            randconfig-2002-20261220    gcc-12.5.0
mips            randconfig-2002-20261221    gcc-13.5.0
mips            randconfig-2200-20261220    clang-24   smatch
mips            randconfig-2200-20261221    gcc-9.5.0  smatch
mips           randconfig-r2110-20261220    clang-24   cocci
mips           randconfig-r2301-20261220    gcc-11.5.0 sparse
mips           randconfig-r2306-20261220    gcc-15.3.0 sparse
mips                      rs90_defconfig    gcc-16.2.0
mips                      xway_defconfig    gcc-16.2.0
nios2                    10m50_defconfig    gcc-16.2.0
nios2                       allmodconfig    gcc-16.2.0
nios2                        allnoconfig    gcc-16.2.0
nios2                          defconfig    gcc-16.2.0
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
nios2          randconfig-r2309-20261220    gcc-8.5.0  sparse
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
openrisc       randconfig-r2300-20261220    clang-17   sparse
openrisc       randconfig-r2309-20261220    gcc-15.3.0 sparse
openrisc            simple_smp_defconfig    gcc-16.2.0
openrisc                  virt_defconfig    gcc-16.2.0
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
parisc         randconfig-r2106-20261221    gcc-16.2.0 cocci
parisc         randconfig-r2109-20261221    gcc-11.5.0 cocci
parisc         randconfig-r2109-20261221    gcc-15.3.0 cocci
parisc         randconfig-r2110-20261220    gcc-10.5.0 cocci
parisc         randconfig-r2110-20261221    gcc-11.5.0 cocci
parisc         randconfig-r2301-20261221    gcc-16.2.0 sparse
parisc         randconfig-r2306-20261220    gcc-11.5.0 sparse
parisc64                       defconfig    gcc-16.2.0
powerpc                     allmodconfig    gcc-16.2.0
powerpc                      allnoconfig    gcc-16.2.0
powerpc                 bamboo_defconfig    gcc-16.2.0
powerpc                 mgcoge_defconfig    gcc-16.2.0
powerpc              microwatt_defconfig    gcc-16.2.0
powerpc            mpc8313_rdb_defconfig    gcc-16.2.0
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
powerpc        randconfig-r2103-20261220    gcc-8.5.0  cocci
powerpc        randconfig-r2107-20261220    gcc-8.5.0  cocci
powerpc        randconfig-r2108-20261220    gcc-11.5.0 cocci
powerpc        randconfig-r2110-20261220    gcc-15.3.0 cocci
powerpc        randconfig-r2111-20261220    gcc-8.5.0  cocci
powerpc        randconfig-r2111-20261221    gcc-16.2.0 cocci
powerpc        randconfig-r2302-20261221    gcc-16.2.0 sparse
powerpc        randconfig-r2305-20261220    gcc-15.3.0 sparse
powerpc        randconfig-r2311-20261220    gcc-15.3.0 sparse
powerpc             storcenter_defconfig    gcc-16.2.0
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
powerpc64      randconfig-r2307-20261220    gcc-13.5.0 sparse
powerpc64      randconfig-r2309-20261220    gcc-15.3.0 sparse
powerpc64      randconfig-r2310-20261220    gcc-15.3.0 sparse
powerpc64      randconfig-r2311-20261220    clang-24   sparse
riscv                       allmodconfig    clang-24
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
riscv          randconfig-r2107-20261220    gcc-8.5.0  cocci
riscv          randconfig-r2108-20261221    gcc-16.2.0 cocci
riscv          randconfig-r2304-20261221    gcc-16.2.0 sparse
s390                        allmodconfig    clang-24
s390                         allnoconfig    gcc-16.2.0
s390                        allyesconfig    gcc-16.2.0
s390                     debug_defconfig    gcc-16.2.0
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
s390           randconfig-r2100-20261220    gcc-14     cocci
s390           randconfig-r2101-20261220    gcc-15.3.0 cocci
s390           randconfig-r2101-20261220    gcc-8.5.0  cocci
s390           randconfig-r2102-20261220    gcc-14     cocci
s390           randconfig-r2103-20261220    gcc-13.5.0 cocci
s390           randconfig-r2106-20261221    gcc-15.3.0 cocci
s390           randconfig-r2108-20261221    gcc-15.3.0 cocci
s390           randconfig-r2110-20261220    gcc-8.5.0  cocci
s390           randconfig-r2111-20261220    gcc-15.3.0 cocci
s390           randconfig-r2303-20261220    gcc-11.5.0 sparse
s390           randconfig-r2304-20261221    gcc-16.2.0 sparse
s390           randconfig-r2306-20261220    gcc-15.3.0 sparse
s390           randconfig-r2307-20261221    gcc-13.5.0 sparse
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
sh             randconfig-r2101-20261220    gcc-13.5.0 cocci
sh             randconfig-r2104-20261220    gcc-14     cocci
sh             randconfig-r2303-20261220    gcc-14     sparse
sh             randconfig-r2303-20261221    gcc-14     sparse
sh             randconfig-r2304-20261221    gcc-14     sparse
sh             randconfig-r2306-20261220    gcc-12.5.0 sparse
sh             randconfig-r2307-20261220    gcc-12.5.0 sparse
sh             randconfig-r2311-20261220    gcc-15.3.0 sparse
sh                     rsk7201_defconfig    gcc-16.2.0
sh                     rsk7269_defconfig    clang-24
sh                     sdk7780_defconfig    gcc-16.2.0
sh                     sdk7786_defconfig    gcc-16.2.0
sh                      se7705_defconfig    gcc-16.2.0
sh                      se7724_defconfig    gcc-16.2.0
sh                        shx3_defconfig    gcc-16.2.0
sh                         ul2_defconfig    gcc-16.2.0
sparc                       alldefconfig    gcc-16.2.0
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
sparc          randconfig-r2104-20261220    gcc-8.5.0  cocci
sparc          randconfig-r2106-20261220    gcc-8.5.0  cocci
sparc          randconfig-r2107-20261221    gcc-15.3.0 cocci
sparc          randconfig-r2111-20261220    clang-24   cocci
sparc          randconfig-r2111-20261220    gcc-8.5.0  cocci
sparc          randconfig-r2303-20261221    gcc-16.2.0 sparse
sparc          randconfig-r2309-20261220    gcc-12.5.0 sparse
sparc          randconfig-r2309-20261221    gcc-13.5.0 sparse
sparc          randconfig-r2310-20261220    gcc-13.5.0 sparse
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
sparc64        randconfig-r2100-20261220    clang-24   cocci
sparc64        randconfig-r2104-20261220    gcc-13.5.0 cocci
sparc64        randconfig-r2106-20261221    clang-23   cocci
sparc64        randconfig-r2108-20261220    clang-24   cocci
sparc64        randconfig-r2301-20261220    clang-17   sparse
sparc64        randconfig-r2302-20261220    gcc-11.5.0 sparse
sparc64        randconfig-r2303-20261220    clang-17   sparse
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
um             randconfig-r2300-20261220    gcc-14     sparse
um             randconfig-r2300-20261221    gcc-14     sparse
um             randconfig-r2302-20261220    gcc-15.3.0 sparse
um             randconfig-r2302-20261221    gcc-14     sparse
um             randconfig-r2305-20261220    clang-17   sparse
um                      x86_64_defconfig    clang-24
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
x86_64          randconfig-2006-20261221    clang-23
x86_64          randconfig-2007-20261220    clang-23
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
x86_64         randconfig-r2102-20261220    gcc-8.5.0  cocci
x86_64         randconfig-r2107-20261220    gcc-14     cocci
x86_64         randconfig-r2107-20261220    gcc-15.3.0 cocci
x86_64         randconfig-r2108-20261220    gcc-8.5.0  cocci
x86_64         randconfig-r2109-20261220    clang-23   cocci
x86_64         randconfig-r2111-20261221    gcc-15.3.0 cocci
x86_64         randconfig-r2300-20261220    gcc-11.5.0 sparse
x86_64         randconfig-r2304-20261220    gcc-14     sparse
x86_64         randconfig-r2307-20261220    clang-23   sparse
x86_64         randconfig-r2308-20261220    gcc-14     sparse
x86_64         randconfig-r2311-20261220    gcc-12.5.0 sparse
x86_64                          rhel-9.4    gcc-14
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    gcc-14
x86_64               rhel-9.4-kselftests    gcc-14
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa                       allnoconfig    gcc-16.2.0
xtensa                      allyesconfig    gcc-16.2.0
xtensa                  common_defconfig    gcc-16.2.0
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
xtensa         randconfig-r2300-20261220    gcc-15.3.0 sparse
xtensa         randconfig-r2303-20261220    gcc-15.3.0 sparse
xtensa               xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
