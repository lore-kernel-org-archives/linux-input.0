Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614185;
	b=coRqhg6Swc/TGRcOYzqK5FkIKwOeuf4mPp0rWJ5+WE6Nb3lWDqT/Hq7d4ru+cJi4LFr0
	 5QhxXqQrPqTLkngTrkB6kiS9LZ9myk7y3rVCJzQWam8npFbMCKP0qc3yguqyqq56h4wbn
	 8ibNFAGNJO7mO5siaYcwFQLb/b+a8Y2/tsnCsSk9xTcn1aWEBoycmlrvsHlQl2/ZdU/l1
	 haEyJT5gTfBnvlzT/ofBCBCbNt7DdvySvTUNQefFi6kgeYWpTcV3k7kqxR702QSuXcD+v
	 MENCrfm4r2fSu+XIpYdJGb3InwxWZy+WdeBUTsMHaGnZZqgBVIj97hLFBDA756KdM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614185;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V/jHUaCwkqPYloP7PdvCaFq+Qdm95svbOTOBEjrqJAk=;
	b=c559qF1RsXXG34mGMBVljcBLLk1iASUzAKp8bNTepClgj28QQPYcMetGezTGgg8arnvv
	 P/ffcigTbjZ2REyqwll5VJ5BKHrTxRvfSrlSrNMxp4u9SgIboaDcDZ1uUpEyLOwxHPXPz
	 vlEMYfXFlXR5oLerXvcmPQuryMNuYRQ8NKQaFM/UxehNMOMjke9j89YnW+Jlqbyy1pwfF
	 plGlM2Znt4+Cz0zd1lomxj4ACAvePBdRF3QzmwrI/8iCJ+01OyG9QHxsKFJ/nNv7/5WrK
	 eL22EljIUHAwitqqHLGr9vHTl+33tYK6Hli0G9MoJp0S8zyrLz8WL6lQbYpR+V7e9Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gpTdpY4B;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDE8606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 07:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EDE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gpTdpY4B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798614184; x=1830150184;
  h=date:from:to:cc:subject:message-id;
  bh=V/jHUaCwkqPYloP7PdvCaFq+Qdm95svbOTOBEjrqJAk=;
  b=gpTdpY4B5rtrj/nvlX8gSA7xL59IwuA7O2X+/8yY0Cyn697a1XSWRDQz
   w/UGtrSj9RMEXd72fnI/LeRWhbA/pr5IwCcTi4q740hqzx6YdxpX65f2v
   WbURwcyQZ7Oo9zhwfcl8Rxw0az+jS2VK03zt7GAbJL6B5TSfF+W6GKL+z
   6ZcHaCxoTUtno1PZSxzytGSjjUj8+fVSCQEUZaO+8RV+F8lMSw/VSZd10
   HULcaYOsgaEgYBLodWKk5qQeuigLmLqSHa7mdijADRNw4elC0QPt9t9SO
   LZUEmfQE/eMRGYkbqaVIzUYJDDvU2dR10RQoUYbHMtwvuzLc9G/U0NKax
   w==;
X-CSE-ConnectionGUID: Eowfd/kxQAK4/maKYvwJXw==
X-CSE-MsgGUID: tV5V4F+/QGqJQ4YcavWm5w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7454240"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7454240"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 23:03:02 -0800
X-CSE-ConnectionGUID: vH6wPKe0Rh6M4A/4AHcBnQ==
X-CSE-MsgGUID: rdk4D0KpR8Gd6wcH8DmDGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20479382"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 29 Dec 2026 23:03:00 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xini4-00000000JRi-0NPg;
	Wed, 30 Dec 2026 07:02:56 +0000
Date: Wed, 30 Dec 2026 15:02:43 +0800
From: kernel test robot <lkp@intel.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [dtor-input:master] BUILD SUCCESS WITH UNVERIFIED WARNING
 295899b6fd1b6aac9399e15c3b5d8265c9282389
Message-ID: <20261230150243.AeC0ALSE-lkp@intel.com>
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
branch HEAD: 295899b6fd1b6aac9399e15c3b5d8265c9282389  Input: hideep - roll back regulators on power on failure

Unverified Warning (likely false positive, kindly check if interested):

    https://lore.kernel.org/oe-kbuild/20261229171947.avpfiNBy-lkp@intel.com

    arch/arm/boot/dts/hisilicon/hi3620-hi4511.dtb: gpio-keys (gpio-keys): 'call' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: gpio-keys (gpio-keys): 'pinctrl-2', 'pinctrl-3', 'pinctrl-4' do not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: gpio-keys (gpio-keys): pinctrl-names: ['default', 'default', 'default', 'default', 'default'] is too long
    arch/arm/boot/dts/microchip/at91-kizbox3-hs.dtb: gpio-keys (gpio-keys): pinctrl-names:1: 'wakeup' was expected
    arch/arm/boot/dts/microchip/mpa1600.dtb: gpio_keys (gpio-keys): 'monitor_mute' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/microchip/sama5d35ek.dtb: gpio_keys (gpio-keys): 'pb_user1' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/davinci/da850-lcdk.dtb: gpio-keys (gpio-keys): 'user1', 'user2' do not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap3-beagle-ab4.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap3-beagle-xm-ab.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap3-beagle-xm.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap3-beagle.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap3-devkit8000.dtb: gpio_keys (gpio-keys): 'user' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap3-n950.dtb: keys (gpio-keys): 'keypad_slide' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap4-panda-a4.dtb: gpio_keys (gpio-keys): 'buttonS2' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap4-panda-es.dtb: gpio_keys (gpio-keys): 'buttonS2' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'
    arch/arm/boot/dts/ti/omap/omap4-panda.dtb: gpio_keys (gpio-keys): 'buttonS2' does not match any of the regexes: '^(button|event|key|switch|(button|event|key|switch)-[a-z0-9-]+|[a-z0-9-]+-(button|event|key|switch))$'

Warning ids grouped by kconfigs:

recent_errors
`-- arm-allnoconfig
    |-- arch-arm-boot-dts-hisilicon-hi3620-hi4511.dtb:gpio-keys-(gpio-keys):call-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-microchip-at91-kizbox3-hs.dtb:gpio-keys-(gpio-keys):pinctrl-names:default-default-default-default-default-is-too-long
    |-- arch-arm-boot-dts-microchip-at91-kizbox3-hs.dtb:gpio-keys-(gpio-keys):pinctrl-names:wakeup-was-expected
    |-- arch-arm-boot-dts-microchip-at91-kizbox3-hs.dtb:gpio-keys-(gpio-keys):pinctrl-pinctrl-pinctrl-do-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event
    |-- arch-arm-boot-dts-microchip-mpa1600.dtb:gpio_keys-(gpio-keys):monitor_mute-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-microchip-sama5d35ek.dtb:gpio_keys-(gpio-keys):pb_user1-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-davinci-da850-lcdk.dtb:gpio-keys-(gpio-keys):user1-user2-do-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap3-beagle-ab4.dtb:gpio_keys-(gpio-keys):user-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap3-beagle.dtb:gpio_keys-(gpio-keys):user-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap3-beagle-xm-ab.dtb:gpio_keys-(gpio-keys):user-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap3-beagle-xm.dtb:gpio_keys-(gpio-keys):user-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap3-devkit8000.dtb:gpio_keys-(gpio-keys):user-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap3-n950.dtb:keys-(gpio-keys):keypad_slide-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap4-panda-a4.dtb:gpio_keys-(gpio-keys):buttonS2-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    |-- arch-arm-boot-dts-ti-omap-omap4-panda.dtb:gpio_keys-(gpio-keys):buttonS2-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))
    `-- arch-arm-boot-dts-ti-omap-omap4-panda-es.dtb:gpio_keys-(gpio-keys):buttonS2-does-not-match-any-of-the-regexes:(button-event-key-switch-(button-event-key-switch)-a-z0-a-z0-(button-event-key-switch))

elapsed time: 1466m

configs tested: 579
configs skipped: 7

tested configs:
alpha                    alldefconfig    clang-23
alpha                     allnoconfig    gcc-16.2.0
alpha                    allyesconfig    gcc-14
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261229    gcc-8.5.0
alpha        randconfig-2000-20261230    gcc-11.5.0
alpha        randconfig-2001-20261229    gcc-11.5.0
alpha        randconfig-2001-20261230    gcc-11.5.0
alpha        randconfig-2200-20261229    gcc-11.5.0 smatch
alpha       randconfig-r2101-20261229    gcc-11.5.0 cocci
alpha       randconfig-r2104-20261229    gcc-8.5.0  cocci
alpha       randconfig-r2107-20261229    gcc-8.5.0  cocci
alpha       randconfig-r2110-20261229    gcc-8.5.0  cocci
alpha       randconfig-r2305-20261229    gcc-14     sparse
arc                      alldefconfig    gcc-16.2.0
arc                      allmodconfig    clang-24
arc                       allnoconfig    gcc-16.2.0
arc                      allyesconfig    clang-24
arc              axs103_smp_defconfig    gcc-16.2.0
arc                         defconfig    gcc-16.2.0
arc                 haps_hs_defconfig    gcc-16.2.0
arc             haps_hs_smp_defconfig    gcc-16.2.0
arc             nsimosci_hs_defconfig    clang-23
arc         nsimosci_hs_smp_defconfig    gcc-16.2.0
arc          randconfig-2000-20261229    gcc-9.5.0
arc          randconfig-2000-20261230    gcc-15.3.0
arc          randconfig-2001-20261229    gcc-11.5.0
arc          randconfig-2001-20261230    gcc-15.3.0
arc          randconfig-2002-20261229    gcc-8.5.0
arc          randconfig-2002-20261230    gcc-15.3.0
arc          randconfig-2003-20261229    gcc-8.5.0
arc          randconfig-2003-20261230    gcc-15.3.0
arc          randconfig-2004-20261229    gcc-8.5.0
arc          randconfig-2004-20261230    gcc-15.3.0
arc          randconfig-2005-20261229    gcc-11.5.0
arc          randconfig-2005-20261230    gcc-15.3.0
arc          randconfig-2006-20261229    gcc-8.5.0
arc          randconfig-2006-20261230    gcc-11.5.0
arc          randconfig-2007-20261229    gcc-8.5.0
arc          randconfig-2007-20261230    gcc-11.5.0
arc          randconfig-2200-20261229    gcc-11.5.0 smatch
arc          randconfig-2200-20261230    gcc-11.5.0 smatch
arc         randconfig-r2100-20261229    clang-19   cocci
arc         randconfig-r2302-20261229    gcc-14     sparse
arc         randconfig-r2304-20261229    gcc-8.5.0  sparse
arc         randconfig-r2309-20261229    gcc-14.4.0 sparse
arm                      alldefconfig    gcc-16.2.0
arm                       allnoconfig    gcc-16.2.0
arm                      allyesconfig    clang-24
arm                 bcm2835_defconfig    gcc-16.2.0
arm                         defconfig    clang-20
arm                  gemini_defconfig    clang-19
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                   imxrt_defconfig    clang-24
arm                keystone_defconfig    clang-23
arm                multi_v7_defconfig    gcc-16.2.0
arm                     mxs_defconfig    clang-19
arm                     mxs_defconfig    gcc-16.2.0
arm                  pxa910_defconfig    gcc-16.2.0
arm          randconfig-2000-20261229    gcc-11.5.0
arm          randconfig-2000-20261230    gcc-10.5.0
arm          randconfig-2001-20261229    gcc-10.5.0
arm          randconfig-2001-20261230    gcc-10.5.0
arm          randconfig-2002-20261229    clang-24
arm          randconfig-2002-20261230    gcc-10.5.0
arm          randconfig-2003-20261229    gcc-8.5.0
arm          randconfig-2003-20261230    gcc-11.5.0
arm          randconfig-2004-20261229    gcc-8.5.0
arm          randconfig-2004-20261230    gcc-11.5.0
arm          randconfig-2005-20261229    gcc-8.5.0
arm          randconfig-2005-20261230    gcc-11.5.0
arm          randconfig-2006-20261229    gcc-8.5.0
arm          randconfig-2006-20261230    gcc-11.5.0
arm          randconfig-2200-20261229    gcc-8.5.0  smatch
arm          randconfig-2200-20261230    clang-24   smatch
arm         randconfig-r2104-20261229    gcc-8.5.0  cocci
arm         randconfig-r2300-20261229    clang-24   sparse
arm         randconfig-r2303-20261229    clang-24   sparse
arm         randconfig-r2303-20261229    gcc-14     sparse
arm         randconfig-r2303-20261229    gcc-8.5.0  sparse
arm         randconfig-r2307-20261229    clang-18   sparse
arm         randconfig-r2308-20261229    clang-18   sparse
arm         randconfig-r2308-20261229    gcc-14     sparse
arm         randconfig-r2310-20261229    clang-18   sparse
arm                realview_defconfig    clang-23
arm                   sama7_defconfig    clang-19
arm                 socfpga_defconfig    gcc-16.2.0
arm               versatile_defconfig    gcc-16.2.0
arm64                     allnoconfig    gcc-16.2.0
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261229    clang-21
arm64        randconfig-2000-20261230    gcc-10.5.0
arm64        randconfig-2001-20261229    clang-19
arm64        randconfig-2001-20261230    gcc-10.5.0
arm64        randconfig-2002-20261229    clang-17
arm64        randconfig-2002-20261230    gcc-10.5.0
arm64        randconfig-2003-20261229    gcc-16.2.0
arm64        randconfig-2004-20261229    gcc-8.5.0
arm64        randconfig-2005-20261229    clang-24
arm64        randconfig-2006-20261229    clang-24
arm64        randconfig-2200-20261229    clang-23   smatch
arm64        randconfig-2200-20261230    gcc-12.5.0 smatch
arm64       randconfig-r2101-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2105-20261229    gcc-8.5.0  cocci
arm64       randconfig-r2305-20261229    gcc-10.5.0 sparse
arm64       randconfig-r2306-20261229    gcc-16.2.0 sparse
arm64       randconfig-r2307-20261229    gcc-8.5.0  sparse
csky                     allmodconfig    gcc-16.2.0
csky                      allnoconfig    gcc-16.2.0
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261229    gcc-9.5.0
csky         randconfig-2000-20261230    gcc-13.5.0
csky         randconfig-2001-20261229    gcc-11.5.0
csky         randconfig-2001-20261230    gcc-13.5.0
csky         randconfig-2002-20261229    gcc-9.5.0
csky         randconfig-2003-20261229    gcc-15.3.0
csky         randconfig-2200-20261229    gcc-15.3.0 smatch
csky         randconfig-2200-20261230    gcc-15.3.0 smatch
csky        randconfig-r2100-20261229    gcc-8.5.0  cocci
csky        randconfig-r2102-20261229    gcc-8.5.0  cocci
csky        randconfig-r2104-20261229    clang-24   cocci
csky        randconfig-r2106-20261229    gcc-8.5.0  cocci
csky        randconfig-r2106-20261230    gcc-8.5.0  cocci
csky        randconfig-r2108-20261229    gcc-9.5.0  cocci
csky        randconfig-r2109-20261230    gcc-8.5.0  cocci
csky        randconfig-r2303-20261229    clang-24   sparse
hexagon                  allmodconfig    gcc-14
hexagon                   allnoconfig    gcc-16.2.0
hexagon                     defconfig    clang-22
hexagon      randconfig-2000-20261229    clang-24
hexagon      randconfig-2000-20261230    gcc-13.5.0
hexagon      randconfig-2001-20261229    clang-21
hexagon      randconfig-2001-20261230    gcc-13.5.0
hexagon      randconfig-2002-20261229    clang-24
hexagon      randconfig-2002-20261230    gcc-8.5.0
hexagon      randconfig-2003-20261229    clang-17
hexagon      randconfig-2003-20261230    gcc-8.5.0
hexagon      randconfig-2200-20261229    clang-17   smatch
hexagon      randconfig-2200-20261230    clang-24   smatch
hexagon     randconfig-r2300-20261229    clang-24   sparse
hexagon     randconfig-r2309-20261229    clang-18   sparse
i386                     allmodconfig    gcc-14
i386                      allnoconfig    gcc-16.2.0
i386                     allyesconfig    gcc-14
i386                        defconfig    clang-23
i386         randconfig-2000-20261229    clang-23
i386         randconfig-2001-20261229    clang-23
i386         randconfig-2002-20261229    clang-23
i386         randconfig-2003-20261229    gcc-14
i386         randconfig-2004-20261229    clang-23
i386         randconfig-2005-20261229    clang-23
i386         randconfig-2006-20261229    gcc-13
i386         randconfig-2007-20261229    clang-23
i386         randconfig-2008-20261229    clang-23
i386         randconfig-2009-20261229    clang-23
i386         randconfig-2010-20261229    gcc-14
i386         randconfig-2011-20261229    clang-23
i386         randconfig-2012-20261229    clang-23
i386         randconfig-2100-20261229    clang-23   cocci
i386         randconfig-2100-20261230    gcc-14     cocci
i386         randconfig-2101-20261229    gcc-14     cocci
i386         randconfig-2101-20261230    gcc-14     cocci
i386         randconfig-2102-20261229    gcc-14     cocci
i386         randconfig-2102-20261230    gcc-14     cocci
i386         randconfig-2103-20261229    gcc-14     cocci
i386         randconfig-2103-20261230    gcc-14     cocci
i386         randconfig-2104-20261229    gcc-14     cocci
i386         randconfig-2104-20261230    gcc-14     cocci
i386         randconfig-2105-20261229    clang-23   cocci
i386         randconfig-2105-20261230    gcc-14     cocci
i386         randconfig-2200-20261229    clang-23   smatch
i386         randconfig-2200-20261230    clang-23   smatch
i386         randconfig-2300-20261229    gcc-14     sparse
i386         randconfig-2301-20261229    clang-23   sparse
i386         randconfig-2302-20261229    gcc-12     sparse
i386        randconfig-r2101-20261229    gcc-14     cocci
i386        randconfig-r2109-20261229    gcc-14     cocci
i386        randconfig-r2300-20261229    gcc-8.5.0  sparse
i386        randconfig-r2304-20261229    clang-23   sparse
i386        randconfig-r2306-20261229    gcc-14     sparse
i386        randconfig-r2309-20261229    gcc-9.5.0  sparse
loongarch                allmodconfig    clang-24
loongarch                 allnoconfig    gcc-16.2.0
loongarch                   defconfig    clang-22
loongarch    randconfig-2000-20261229    clang-18
loongarch    randconfig-2000-20261230    gcc-8.5.0
loongarch    randconfig-2001-20261229    clang-23
loongarch    randconfig-2001-20261230    gcc-8.5.0
loongarch    randconfig-2002-20261229    gcc-16.2.0
loongarch    randconfig-2002-20261230    gcc-8.5.0
loongarch    randconfig-2003-20261229    clang-19
loongarch    randconfig-2003-20261230    gcc-8.5.0
loongarch    randconfig-2200-20261229    clang-19   smatch
loongarch    randconfig-2200-20261230    clang-19   smatch
loongarch   randconfig-r2101-20261229    gcc-14.4.0 cocci
loongarch   randconfig-r2109-20261229    gcc-15.3.0 cocci
loongarch   randconfig-r2305-20261229    gcc-8.5.0  sparse
loongarch   randconfig-r2310-20261229    gcc-16.2.0 sparse
m68k                     allmodconfig    gcc-16.2.0
m68k                      allnoconfig    gcc-16.2.0
m68k                     allyesconfig    clang-24
m68k               bvme6000_defconfig    gcc-16.2.0
m68k                        defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k               m5475evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261229    gcc-16.2.0
m68k         randconfig-2000-20261230    gcc-11.5.0
m68k         randconfig-2001-20261229    gcc-10.5.0
m68k         randconfig-2001-20261230    gcc-11.5.0
m68k         randconfig-2200-20261229    gcc-14.4.0 smatch
m68k         randconfig-2200-20261230    gcc-8.5.0  smatch
m68k        randconfig-r2107-20261229    gcc-11.5.0 cocci
m68k        randconfig-r2109-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2111-20261229    gcc-8.5.0  cocci
m68k        randconfig-r2302-20261229    clang-24   sparse
m68k                  sun3x_defconfig    gcc-16.2.0
microblaze                allnoconfig    gcc-16.2.0
microblaze               allyesconfig    gcc-16.2.0
microblaze                  defconfig    gcc-16.2.0
microblaze   randconfig-2000-20261229    gcc-13.5.0
microblaze   randconfig-2000-20261230    gcc-11.5.0
microblaze   randconfig-2001-20261229    gcc-11.5.0
microblaze   randconfig-2001-20261230    gcc-11.5.0
microblaze   randconfig-2200-20261229    gcc-15.3.0 smatch
microblaze   randconfig-2200-20261230    gcc-8.5.0  smatch
microblaze  randconfig-r2105-20261229    clang-19   cocci
microblaze  randconfig-r2105-20261229    gcc-14     cocci
microblaze  randconfig-r2105-20261229    gcc-8.5.0  cocci
microblaze  randconfig-r2302-20261229    gcc-8.5.0  sparse
microblaze  randconfig-r2309-20261229    gcc-14     sparse
microblaze  randconfig-r2310-20261229    gcc-9.5.0  sparse
microblaze  randconfig-r2311-20261229    gcc-10.5.0 sparse
mips                     allmodconfig    gcc-16.2.0
mips                      allnoconfig    gcc-16.2.0
mips                     allyesconfig    gcc-16.2.0
mips                  ath25_defconfig    clang-24
mips                  ath79_defconfig    gcc-16.2.0
mips                 bigsur_defconfig    gcc-16.2.0
mips                   gcw0_defconfig    clang-24
mips                   ip28_defconfig    gcc-16.2.0
mips               lemote2f_defconfig    gcc-16.2.0
mips          maltasmvp_eva_defconfig    clang-23
mips                maltaup_defconfig    gcc-16.2.0
mips                qi_lb60_defconfig    gcc-16.2.0
mips         randconfig-2000-20261229    clang-24
mips         randconfig-2001-20261229    clang-24
mips         randconfig-2002-20261229    gcc-15.3.0
mips         randconfig-2200-20261229    gcc-9.5.0  smatch
mips         randconfig-2200-20261230    gcc-8.5.0  smatch
mips        randconfig-r2100-20261229    gcc-14     cocci
mips        randconfig-r2102-20261229    clang-24   cocci
mips        randconfig-r2105-20261229    clang-24   cocci
mips        randconfig-r2308-20261229    clang-23   sparse
mips        randconfig-r2310-20261229    gcc-14     sparse
nios2                 3c120_defconfig    clang-19
nios2                 3c120_defconfig    gcc-16.2.0
nios2                    allmodconfig    gcc-16.2.0
nios2                     allnoconfig    gcc-16.2.0
nios2                       defconfig    gcc-11.5.0
nios2        randconfig-2000-20261229    gcc-8.5.0
nios2        randconfig-2000-20261230    gcc-8.5.0
nios2        randconfig-2001-20261229    gcc-11.5.0
nios2        randconfig-2001-20261230    gcc-8.5.0
nios2        randconfig-2002-20261229    gcc-9.5.0
nios2        randconfig-2002-20261230    gcc-8.5.0
nios2        randconfig-2003-20261229    gcc-11.5.0
nios2        randconfig-2003-20261230    gcc-8.5.0
nios2        randconfig-2200-20261229    gcc-11.5.0 smatch
nios2        randconfig-2200-20261230    gcc-11.5.0 smatch
nios2       randconfig-r2101-20261229    clang-24   cocci
nios2       randconfig-r2107-20261229    gcc-9.5.0  cocci
nios2       randconfig-r2108-20261229    gcc-8.5.0  cocci
nios2       randconfig-r2111-20261229    gcc-9.5.0  cocci
nios2       randconfig-r2302-20261229    gcc-8.5.0  sparse
nios2       randconfig-r2303-20261229    gcc-11.5.0 sparse
nios2       randconfig-r2308-20261229    gcc-9.5.0  sparse
nios2       randconfig-r2311-20261229    gcc-14     sparse
openrisc                 allmodconfig    gcc-16.2.0
openrisc                  allnoconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261229    gcc-13.5.0
openrisc     randconfig-2001-20261229    gcc-11.5.0
openrisc     randconfig-2002-20261229    gcc-13.5.0
openrisc     randconfig-2200-20261229    gcc-16.2.0 smatch
openrisc     randconfig-2200-20261230    gcc-15.3.0 smatch
openrisc    randconfig-r2101-20261229    clang-19   cocci
openrisc    randconfig-r2104-20261229    gcc-10.5.0 cocci
openrisc    randconfig-r2106-20261229    gcc-9.5.0  cocci
openrisc    randconfig-r2110-20261229    gcc-15.3.0 cocci
openrisc    randconfig-r2300-20261229    gcc-16.2.0 sparse
openrisc    randconfig-r2301-20261229    gcc-14     sparse
openrisc    randconfig-r2301-20261229    gcc-14.4.0 sparse
openrisc    randconfig-r2305-20261229    clang-24   sparse
openrisc    randconfig-r2306-20261229    gcc-14     sparse
openrisc    randconfig-r2306-20261229    gcc-9.5.0  sparse
openrisc    randconfig-r2308-20261229    gcc-12.5.0 sparse
openrisc    randconfig-r2311-20261229    gcc-9.5.0  sparse
openrisc         simple_smp_defconfig    gcc-16.2.0
openrisc               virt_defconfig    gcc-16.2.0
parisc                   allmodconfig    gcc-16.2.0
parisc                    allnoconfig    gcc-16.2.0
parisc                   allyesconfig    clang-24
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261229    gcc-15.3.0
parisc       randconfig-2000-20261230    gcc-8.5.0
parisc       randconfig-2001-20261229    gcc-8.5.0
parisc       randconfig-2001-20261230    gcc-8.5.0
parisc       randconfig-2002-20261229    gcc-11.5.0
parisc       randconfig-2002-20261230    clang-24
parisc       randconfig-2003-20261229    gcc-8.5.0
parisc       randconfig-2003-20261230    clang-24
parisc       randconfig-2200-20261229    gcc-9.5.0  smatch
parisc       randconfig-2200-20261230    gcc-13.5.0 smatch
parisc      randconfig-r2103-20261229    gcc-8.5.0  cocci
parisc      randconfig-r2109-20261229    gcc-8.5.0  cocci
parisc      randconfig-r2109-20261229    gcc-9.5.0  cocci
parisc      randconfig-r2300-20261229    gcc-14     sparse
parisc      randconfig-r2301-20261229    gcc-16.2.0 sparse
parisc64                 alldefconfig    gcc-16.2.0
parisc64                    defconfig    gcc-16.2.0
powerpc                  allmodconfig    gcc-16.2.0
powerpc                   allnoconfig    gcc-16.2.0
powerpc              katmai_defconfig    gcc-16.2.0
powerpc             mpc5200_defconfig    clang-23
powerpc         mpc832x_rdb_defconfig    clang-19
powerpc              pasemi_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc             ppa8548_defconfig    clang-19
powerpc             rainier_defconfig    gcc-16.2.0
powerpc      randconfig-2000-20261229    clang-19
powerpc      randconfig-2000-20261230    clang-17
powerpc      randconfig-2001-20261229    clang-21
powerpc      randconfig-2001-20261230    clang-17
powerpc      randconfig-2002-20261229    clang-23
powerpc      randconfig-2002-20261230    clang-17
powerpc      randconfig-2003-20261229    gcc-10.5.0
powerpc      randconfig-2003-20261230    clang-24
powerpc      randconfig-2004-20261229    clang-24
powerpc      randconfig-2004-20261230    clang-24
powerpc      randconfig-2200-20261229    clang-24   smatch
powerpc      randconfig-2200-20261230    clang-24   smatch
powerpc     randconfig-r2102-20261229    clang-19   cocci
powerpc     randconfig-r2103-20261229    gcc-8.5.0  cocci
powerpc     randconfig-r2104-20261229    clang-19   cocci
powerpc     randconfig-r2106-20261229    gcc-8.5.0  cocci
powerpc     randconfig-r2108-20261229    gcc-15.3.0 cocci
powerpc     randconfig-r2110-20261229    gcc-13.5.0 cocci
powerpc     randconfig-r2302-20261229    clang-23   sparse
powerpc     randconfig-r2307-20261230    gcc-10.5.0 sparse
powerpc          storcenter_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    clang-19
powerpc                 wii_defconfig    clang-23
powerpc                 wii_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261229    gcc-8.5.0
powerpc64    randconfig-2000-20261230    clang-17
powerpc64    randconfig-2001-20261229    clang-17
powerpc64    randconfig-2001-20261230    clang-17
powerpc64    randconfig-2002-20261229    gcc-8.5.0
powerpc64    randconfig-2002-20261230    clang-17
powerpc64    randconfig-2003-20261229    gcc-12.5.0
powerpc64    randconfig-2003-20261230    clang-24
powerpc64    randconfig-2004-20261229    clang-17
powerpc64    randconfig-2004-20261230    clang-24
powerpc64    randconfig-2200-20261229    clang-24   smatch
powerpc64    randconfig-2200-20261230    gcc-8.5.0  smatch
powerpc64   randconfig-r2102-20261229    clang-24   cocci
powerpc64   randconfig-r2103-20261229    gcc-14     cocci
powerpc64   randconfig-r2301-20261229    clang-24   sparse
powerpc64   randconfig-r2304-20261229    clang-24   sparse
powerpc64   randconfig-r2305-20261229    clang-19   sparse
powerpc64   randconfig-r2311-20261229    gcc-15.3.0 sparse
riscv                     allnoconfig    gcc-16.2.0
riscv                    allyesconfig    clang-24
riscv                       defconfig    clang-19
riscv                       defconfig    clang-19
riscv        randconfig-2000-20261229    clang-24
riscv        randconfig-2000-20261230    gcc-8.5.0
riscv        randconfig-2001-20261229    gcc-10.5.0
riscv        randconfig-2001-20261230    gcc-8.5.0
riscv        randconfig-2002-20261229    gcc-16.2.0
riscv        randconfig-2002-20261230    gcc-8.5.0
riscv        randconfig-2003-20261229    gcc-8.5.0
riscv        randconfig-2003-20261230    gcc-8.5.0
riscv        randconfig-2004-20261229    gcc-16.2.0
riscv        randconfig-2004-20261230    gcc-8.5.0
riscv        randconfig-2005-20261229    gcc-10.5.0
riscv        randconfig-2005-20261230    gcc-8.5.0
riscv        randconfig-2006-20261229    clang-24
riscv        randconfig-2006-20261230    gcc-11.5.0
riscv        randconfig-2007-20261229    clang-17
riscv        randconfig-2007-20261230    gcc-11.5.0
riscv        randconfig-2200-20261229    clang-24   smatch
riscv        randconfig-2200-20261230    clang-24   smatch
riscv       randconfig-r2103-20261229    clang-19   cocci
riscv       randconfig-r2110-20261229    gcc-9.5.0  cocci
riscv       randconfig-r2306-20261229    clang-18   sparse
s390                     allmodconfig    clang-24
s390                      allnoconfig    gcc-16.2.0
s390                     allyesconfig    gcc-16.2.0
s390                        defconfig    clang-23
s390                        defconfig    clang-23
s390         randconfig-2000-20261229    gcc-8.5.0
s390         randconfig-2000-20261230    clang-24
s390         randconfig-2001-20261229    gcc-14.4.0
s390         randconfig-2001-20261230    clang-24
s390         randconfig-2002-20261229    gcc-8.5.0
s390         randconfig-2002-20261230    clang-24
s390         randconfig-2003-20261229    gcc-14.4.0
s390         randconfig-2003-20261230    clang-24
s390         randconfig-2004-20261229    clang-24
s390         randconfig-2004-20261230    clang-24
s390         randconfig-2005-20261229    gcc-10.5.0
s390         randconfig-2005-20261230    clang-24
s390         randconfig-2006-20261229    clang-17
s390         randconfig-2006-20261230    gcc-11.5.0
s390         randconfig-2007-20261229    clang-24
s390         randconfig-2007-20261230    gcc-11.5.0
s390         randconfig-2200-20261229    gcc-8.5.0  smatch
s390         randconfig-2200-20261230    gcc-8.5.0  smatch
s390        randconfig-r2100-20261229    clang-24   cocci
s390        randconfig-r2105-20261229    clang-24   cocci
s390        randconfig-r2301-20261229    gcc-14     sparse
s390        randconfig-r2305-20261229    gcc-14     sparse
s390        randconfig-r2309-20261229    gcc-12.5.0 sparse
sh                       allmodconfig    gcc-14
sh                        allnoconfig    gcc-16.2.0
sh                       allyesconfig    clang-24
sh                 ap325rxa_defconfig    gcc-16.2.0
sh                apsh4ad0a_defconfig    gcc-16.2.0
sh                          defconfig    gcc-16.2.0
sh                edosk7705_defconfig    gcc-16.2.0
sh                  kfr2r09_defconfig    gcc-16.2.0
sh           randconfig-2000-20261229    gcc-16.2.0
sh           randconfig-2000-20261230    gcc-11.5.0
sh           randconfig-2001-20261229    gcc-15.3.0
sh           randconfig-2001-20261230    gcc-11.5.0
sh           randconfig-2002-20261229    gcc-16.2.0
sh           randconfig-2002-20261230    gcc-11.5.0
sh           randconfig-2003-20261229    gcc-15.3.0
sh           randconfig-2003-20261230    gcc-11.5.0
sh           randconfig-2004-20261229    gcc-13.5.0
sh           randconfig-2004-20261230    gcc-11.5.0
sh           randconfig-2005-20261229    gcc-15.3.0
sh           randconfig-2005-20261230    gcc-11.5.0
sh           randconfig-2006-20261229    gcc-16.2.0
sh           randconfig-2006-20261230    gcc-11.5.0
sh           randconfig-2007-20261229    gcc-11.5.0
sh           randconfig-2007-20261230    gcc-11.5.0
sh           randconfig-2200-20261229    gcc-11.5.0 smatch
sh           randconfig-2200-20261230    gcc-16.2.0 smatch
sh          randconfig-r2102-20261229    gcc-13.5.0 cocci
sh          randconfig-r2103-20261229    gcc-15.3.0 cocci
sh          randconfig-r2104-20261229    gcc-14     cocci
sh          randconfig-r2106-20261229    gcc-13.5.0 cocci
sh          randconfig-r2107-20261229    gcc-15.3.0 cocci
sh          randconfig-r2108-20261230    gcc-8.5.0  cocci
sh          randconfig-r2306-20261230    gcc-10.5.0 sparse
sh          randconfig-r2307-20261229    gcc-9.5.0  sparse
sh                   se7721_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sparc                     allnoconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261229    gcc-13.5.0
sparc        randconfig-2000-20261230    gcc-14
sparc        randconfig-2001-20261229    gcc-15.3.0
sparc        randconfig-2001-20261230    gcc-14
sparc        randconfig-2002-20261229    gcc-16.2.0
sparc        randconfig-2003-20261229    gcc-11.5.0
sparc        randconfig-2200-20261229    gcc-11.5.0 smatch
sparc        randconfig-2200-20261230    gcc-8.5.0  smatch
sparc       randconfig-r2103-20261229    clang-24   cocci
sparc       randconfig-r2301-20261229    gcc-8.5.0  sparse
sparc       randconfig-r2304-20261229    gcc-14     sparse
sparc       randconfig-r2304-20261229    gcc-8.5.0  sparse
sparc64                  allmodconfig    gcc-16.2.0
sparc64                     defconfig    clang-24
sparc64      randconfig-2000-20261229    clang-20
sparc64      randconfig-2000-20261230    gcc-14
sparc64      randconfig-2001-20261229    clang-20
sparc64      randconfig-2001-20261230    gcc-14
sparc64      randconfig-2002-20261229    clang-24
sparc64      randconfig-2003-20261229    clang-20
sparc64      randconfig-2200-20261229    gcc-14.4.0 smatch
sparc64      randconfig-2200-20261230    gcc-14.4.0 smatch
sparc64     randconfig-r2100-20261229    clang-24   cocci
sparc64     randconfig-r2107-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2107-20261230    gcc-8.5.0  cocci
sparc64     randconfig-r2108-20261229    gcc-8.5.0  cocci
sparc64     randconfig-r2111-20261229    clang-24   cocci
um                       allmodconfig    clang-24
um                        allnoconfig    gcc-16.2.0
um                       allyesconfig    gcc-14
um                          defconfig    clang-24
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261229    gcc-14
um           randconfig-2000-20261230    gcc-14
um           randconfig-2001-20261229    clang-17
um           randconfig-2001-20261230    gcc-14
um           randconfig-2002-20261229    gcc-14
um           randconfig-2003-20261229    clang-24
um           randconfig-2200-20261229    gcc-14     smatch
um           randconfig-2200-20261230    clang-20   smatch
um          randconfig-r2102-20261229    gcc-14     cocci
um          randconfig-r2110-20261230    gcc-8.5.0  cocci
um          randconfig-r2303-20261229    gcc-14     sparse
um          randconfig-r2304-20261229    gcc-14     sparse
um          randconfig-r2307-20261229    gcc-14     sparse
um          randconfig-r2311-20261229    clang-18   sparse
um                   x86_64_defconfig    clang-24
x86_64                   allmodconfig    gcc-14
x86_64                    allnoconfig    gcc-16.2.0
x86_64                   allyesconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    gcc-14
x86_64       randconfig-2000-20261229    gcc-13
x86_64       randconfig-2000-20261230    gcc-13
x86_64       randconfig-2001-20261229    gcc-14
x86_64       randconfig-2001-20261230    gcc-13
x86_64       randconfig-2002-20261229    clang-23
x86_64       randconfig-2002-20261230    gcc-13
x86_64       randconfig-2003-20261229    clang-23
x86_64       randconfig-2003-20261230    gcc-13
x86_64       randconfig-2004-20261229    clang-23
x86_64       randconfig-2004-20261230    gcc-13
x86_64       randconfig-2005-20261229    clang-23
x86_64       randconfig-2005-20261230    gcc-13
x86_64       randconfig-2006-20261229    clang-23
x86_64       randconfig-2006-20261230    clang-23
x86_64       randconfig-2007-20261229    clang-23
x86_64       randconfig-2007-20261230    clang-23
x86_64       randconfig-2008-20261229    clang-23
x86_64       randconfig-2008-20261230    clang-23
x86_64       randconfig-2009-20261229    clang-23
x86_64       randconfig-2009-20261230    clang-23
x86_64       randconfig-2010-20261229    clang-23
x86_64       randconfig-2010-20261230    clang-23
x86_64       randconfig-2011-20261229    gcc-14
x86_64       randconfig-2011-20261230    clang-23
x86_64       randconfig-2100-20261229    gcc-14     cocci
x86_64       randconfig-2101-20261229    gcc-12     cocci
x86_64       randconfig-2102-20261229    clang-23   cocci
x86_64       randconfig-2103-20261229    gcc-14     cocci
x86_64       randconfig-2104-20261229    gcc-14     cocci
x86_64       randconfig-2105-20261229    gcc-14     cocci
x86_64       randconfig-2200-20261229    gcc-14     smatch
x86_64       randconfig-2200-20261230    clang-23   smatch
x86_64       randconfig-2300-20261229    clang-23   sparse
x86_64       randconfig-2301-20261229    clang-23   sparse
x86_64       randconfig-2302-20261229    gcc-14     sparse
x86_64      randconfig-r2106-20261229    gcc-15.3.0 cocci
x86_64      randconfig-r2110-20261229    gcc-8.5.0  cocci
x86_64      randconfig-r2111-20261229    gcc-15.3.0 cocci
x86_64      randconfig-r2302-20261229    gcc-14     sparse
x86_64      randconfig-r2308-20261230    gcc-10.5.0 sparse
x86_64      randconfig-r2310-20261230    gcc-10.5.0 sparse
x86_64      randconfig-r2311-20261230    gcc-10.5.0 sparse
x86_64                       rhel-9.9    gcc-14
x86_64                   rhel-9.9-bpf    clang-23
x86_64                  rhel-9.9-func    gcc-14
x86_64            rhel-9.9-kselftests    gcc-14
x86_64                 rhel-9.9-kunit    clang-23
x86_64                   rhel-9.9-ltp    clang-23
x86_64                  rhel-9.9-rust    clang-23
xtensa                    allnoconfig    gcc-16.2.0
xtensa                   allyesconfig    gcc-16.2.0
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261229    gcc-11.5.0
xtensa       randconfig-2000-20261230    gcc-13.5.0
xtensa       randconfig-2001-20261229    gcc-9.5.0
xtensa       randconfig-2001-20261230    gcc-13.5.0
xtensa       randconfig-2002-20261229    gcc-8.5.0
xtensa       randconfig-2003-20261229    gcc-8.5.0
xtensa       randconfig-2200-20261229    gcc-13.5.0 smatch
xtensa       randconfig-2200-20261230    gcc-13.5.0 smatch
xtensa      randconfig-r2100-20261229    gcc-10.5.0 cocci
xtensa      randconfig-r2111-20261229    gcc-8.5.0  cocci
xtensa      randconfig-r2111-20261230    gcc-8.5.0  cocci
xtensa      randconfig-r2309-20261230    gcc-10.5.0 sparse
xtensa      randconfig-r2310-20261229    gcc-8.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
