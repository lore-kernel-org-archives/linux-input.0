Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426614;
	b=wauDeC8IjLV9GlcYYdyPx/VZd4xOF+Pl8uFPcGXq/uoO7FrIY9rmho8i7bZxdUEYxSxZ
	 A+O+M6jaOjiQapj2XIiCspH/Jb8QcNAzh1KtZbnWH1eBLEgMsM3JOOiFCczdIEQQE9Ls3
	 AJSdY3W9AS9f+b3izrC1l9qat0stH7ZxI8MV1Kc/AzNi6k8TdJeh5LWtIudHZlFtZLaQ8
	 WWNEoFcdEZ28J9RnriB1TyI8qMBClhPXbENprffcGRMz68bMlbA55yTITa21WLt2vD4KI
	 CeUCGrILIY3Xz1FlpejBFqK2ZQgCeF1hXR0yUPpEgIPI31+0bhVJzEMInCJszcgD6Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426614;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dbfYWhGmbuEWhMeEpNH5mgA6LHc9ZiS9bhSrThAPXOc=;
	b=rxX3YptrqRTw4QAOBG7+bAILCXz2AOJTeLj5LFzmykuSH90+IUx57fXaJTLRHLe5SGtQ
	 yo+9Mk+GqP+EnklM04rAuhJ5JJPqfINIhEphEzjSaFWOhEjezNa1w9b+xQfsPvrp4oWjQ
	 3jXaaK7PaZyxvLxUk6bRki4XJ4RDbVQPUJYUJ3zztky9kdoEZgIY+h8Jm1tFArgNa+T/F
	 VAqAtFNrDgGpWetGVsGwq0DAukMX8UoqBSsEO7EWrKFQpH457r9+8y4JPU9NI0R3NUHg8
	 enUPWax3V18oINb3sQGLtpYrKvIaSXbAfyauDZsdIfTq4RNU/ReU1wP6eMnDcCblvKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QX6HtQB5;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B365606A31D;
	Wed, 16 Dec 2026 13:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B365606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QX6HtQB5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797426614; x=1828962614;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dbfYWhGmbuEWhMeEpNH5mgA6LHc9ZiS9bhSrThAPXOc=;
  b=QX6HtQB5OwkqPEI7vVM7xxy4Z33VcwZBa0aWBq5CBJ9blKgbBajR12WQ
   7okIrpQNlWHjoigktCn2ebC1lFS0UK54XRR3O863S3q/kwTkzVtjFQ3LD
   5s6ZlYvqBCjehA9QOJw1EiZJjFbzdLB8LvmHOqQDlIKIxxixHC7/iGEaq
   SU9pq6LA9ZSCfJJwYAsdKi/fwIdd2GbIdgC2mR2O0MONoFxb0ROeLzHPm
   hSNARMgSC4My1dIzmHnH8Y+iF57P9ld/bGdluiFsIIUnGShq23AsZiJD8
   k9z0GCZfF4rZSrmopi9r9IKk5CELYQMD+jbL1EcFFO4AeR8W5eXnOBDaQ
   g==;
X-CSE-ConnectionGUID: v6FHt7dsQu+iujDGkOmF2w==
X-CSE-MsgGUID: jGVpUQOGQEm5vvHbP7xAdw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6416494"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6416494"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 05:10:13 -0800
X-CSE-ConnectionGUID: dds3WPtsSnq5K/TfvHa2Vw==
X-CSE-MsgGUID: 41ITB098SCm1kVpouahJvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19063834"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 05:08:37 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdokD-00000000LAh-3X4a;
	Wed, 16 Dec 2026 13:08:33 +0000
Date: Wed, 16 Dec 2026 21:08:13 +0800
From: kernel test robot <lkp@intel.com>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>, jikos@kernel.org,
	bentiss@kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-input@vger.kernel.org, kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org, pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v4 5/9] HID: hid-msi: Add a commit attribute for MCU
 settings
Message-ID: <20261216210153.HjZRsIlx-lkp@intel.com>
References: <20261215181251.742256-6-derekjohn.clark@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215181251.742256-6-derekjohn.clark@gmail.com>

Hi Derek,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 47d0d5ce3cfca63a04eabcbeef7086d06240ff97]

url:    https://github.com/intel-lab-lkp/linux/commits/Derek-J-Clark/HID-hid-msi-Queue-the-RGB-work-item-on-system_dfl_wq/20261215-101243
base:   47d0d5ce3cfca63a04eabcbeef7086d06240ff97
patch link:    https://lore.kernel.org/r/20261215181251.742256-6-derekjohn.clark%40gmail.com
patch subject: [PATCH v4 5/9] HID: hid-msi: Add a commit attribute for MCU settings
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261216/20261216210153.HjZRsIlx-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216210153.HjZRsIlx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216210153.HjZRsIlx-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/hid/hid-msi.c:1939:1: warning: unused label 'update_kobjects' [-Wunused-label]
    1939 | update_kobjects:
         | ^~~~~~~~~~~~~~~~
   1 warning generated.


vim +/update_kobjects +1939 drivers/hid/hid-msi.c

0e2aa35846f9ec Derek J. Clark 2026-12-15  1832  
a9517958e82842 Derek J. Clark 2026-07-20  1833  static void cfg_setup_fn(struct work_struct *work)
a9517958e82842 Derek J. Clark 2026-07-20  1834  {
a9517958e82842 Derek J. Clark 2026-07-20  1835  	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
a9517958e82842 Derek J. Clark 2026-07-20  1836  	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1837  	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1838  	bool commit_registered;
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1839  	bool dirty;
a9517958e82842 Derek J. Clark 2026-07-20  1840  	int ret;
a9517958e82842 Derek J. Clark 2026-07-20  1841  
a9517958e82842 Derek J. Clark 2026-07-20  1842  	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
a9517958e82842 Derek J. Clark 2026-07-20  1843  				    NULL, 0, 25);
a9517958e82842 Derek J. Clark 2026-07-20  1844  	if (ret) {
a9517958e82842 Derek J. Clark 2026-07-20  1845  		dev_err(&drvdata->hdev->dev,
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1846  			"Failed to read gamepad mode: %d\n", ret);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1847  		goto prep_rgb;
a9517958e82842 Derek J. Clark 2026-07-20  1848  	}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1849  	gamepad_ready = true;
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1850  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1851  prep_rgb:
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1852  	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1853  	dirty = smp_load_acquire(&drvdata->rgb_dirty);
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1854  	if (dirty) {
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1855  		rgb_ready = true;
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1856  		goto try_gamepad;
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1857  	}
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1858  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1859  	ret = claw_read_rgb_config(drvdata->hdev);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1860  	if (ret) {
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1861  		dev_err(&drvdata->hdev->dev,
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1862  			"Failed to read RGB config: %d\n", ret);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1863  		goto try_gamepad;
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1864  	}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1865  	rgb_ready = true;
a9517958e82842 Derek J. Clark 2026-07-20  1866  
a9517958e82842 Derek J. Clark 2026-07-20  1867  	/* Add sysfs attributes after we get the device state */
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1868  try_gamepad:
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1869  	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1870  		/* Pairs with smp_store_release from below */
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1871  		gp_registered = smp_load_acquire(&drvdata->gp_registered);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1872  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1873  	if (!gp_registered && gamepad_ready) {
a9517958e82842 Derek J. Clark 2026-07-20  1874  		ret = device_add_group(&drvdata->hdev->dev, &claw_gamepad_attr_group);
a9517958e82842 Derek J. Clark 2026-07-20  1875  		if (ret) {
a9517958e82842 Derek J. Clark 2026-07-20  1876  			dev_err(&drvdata->hdev->dev,
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1877  				"Failed to create gamepad attrs: %d\n", ret);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1878  			goto try_rgb;
a9517958e82842 Derek J. Clark 2026-07-20  1879  		}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1880  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1881  		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
a9517958e82842 Derek J. Clark 2026-07-20  1882  			/* Pairs with smp_load_acquire in attribute show/store functions */
a9517958e82842 Derek J. Clark 2026-07-20  1883  			smp_store_release(&drvdata->gp_registered, true);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1884  			gp_registered = true;
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1885  		}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1886  	}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1887  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1888  try_rgb:
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1889  	/* Add and enable RGB interface once we have the device state */
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1890  	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1891  		/* Pairs with smp_store_release from below */
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1892  		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1893  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1894  	if (!rgb_registered && rgb_ready) {
0e2aa35846f9ec Derek J. Clark 2026-12-15  1895  		claw_rgb_seed_led_state(drvdata);
0e2aa35846f9ec Derek J. Clark 2026-12-15  1896  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1897  		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1898  						       &drvdata->led_mc);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1899  		if (ret) {
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1900  			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret);
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1901  			goto try_commit;
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1902  		}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1903  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1904  		ret = device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1905  		if (ret) {
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1906  			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1907  			led_classdev_multicolor_unregister(&drvdata->led_mc);
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1908  			goto try_commit;
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1909  		}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1910  
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1911  		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1912  			/* Pairs with smp_load_acquire in attribute show/store functions */
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1913  			smp_store_release(&drvdata->rgb_registered, true);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1914  			rgb_registered = true;
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1915  		}
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1916  	}
a9517958e82842 Derek J. Clark 2026-07-20  1917  
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1918  	/* The commit attribute serves whichever interface registered */
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1919  try_commit:
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1920  	if (gp_registered || rgb_registered) {
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1921  		scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1922  			/* Pairs with smp_store_release from below */
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1923  			commit_registered = smp_load_acquire(&drvdata->commit_registered);
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1924  
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1925  		if (!commit_registered) {
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1926  			ret = device_add_group(&drvdata->hdev->dev, &claw_commit_attr_group);
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1927  			if (ret) {
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1928  				dev_err(&drvdata->hdev->dev,
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1929  					"Failed to create commit attr: %d\n", ret);
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1930  			} else {
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1931  				scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1932  					/* Pairs with the loads in cfg_setup_fn and claw_remove */
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1933  					smp_store_release(&drvdata->commit_registered, true);
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1934  				}
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1935  			}
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1936  		}
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1937  	}
8af6dcb9d47bbe Derek J. Clark 2026-12-15  1938  
f27e2e3c80edb2 Derek J. Clark 2026-07-20 @1939  update_kobjects:
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1940  	if (gp_registered)
a9517958e82842 Derek J. Clark 2026-07-20  1941  		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1942  	if (rgb_registered)
f27e2e3c80edb2 Derek J. Clark 2026-07-20  1943  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1944  
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1945  	/* Arming through claw_rgb_schedule_locked here would bump the
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1946  	 * generation and force a second pass.
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1947  	 */
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1948  	if (rgb_ready && smp_load_acquire(&drvdata->rgb_dirty))
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1949  		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
0bd4f3908b0c9a Derek J. Clark 2026-12-15  1950  				 msecs_to_jiffies(50));
a9517958e82842 Derek J. Clark 2026-07-20  1951  }
a9517958e82842 Derek J. Clark 2026-07-20  1952  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
