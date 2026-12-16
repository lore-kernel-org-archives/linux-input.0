Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797406358;
	b=rwoeAVMXx7Eo5QO2aZuulxGNxR7R39m6z18dJIDMOvJMj+4wtx+uKM2O+BC2i3Vi4iHk
	 4W3TO5+OrbCrjgz6u4roIYEMpksC91vXB8MBrPry8NLmOac/MMENlKOWcdJobTZ7aH030
	 XrM/wjSwrI4ko98LqkaGR8/siS8tPQOTb/5+dXdAuUJeIaMdjFAkEO3h9R7gVcxbiehba
	 Od3nO0gPKI0RzH34LgdXjN+eNDnE5G2l5loId4k75UX4yOVAoAyuqBZmPyd1nwjeI8C14
	 /8bb4/UeZ1VBYEywuGVfjOtG8/V5pIlsmz4ZxDOihftCP1oaf1JBalj3M3Qdg0H76vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406358;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ARns1FNOkdQ5sdDkd+Z7YHEx+2GV5FS/YmVRNhX0+2s=;
	b=KcdXd7NbpFZm6B8mWK4xFz2ihmxqxqJmuoUUJDPb9vRdyvM9N6Mcse37ir2DvKTs/1XX
	 3IoOwb5it8/XPP4fzlWKstjw4tSVnEoib4WC3urvq/zblKbmu9BwzLsUmjGy1sbHtYaJm
	 5xjGdpdeAJLs7FSvSq2sW7/208gJnZj4j/V5IOq4eGSrtZoPJTDUxOU0ZeCVMq/0cDkTx
	 d+3N5no9s6yJULYMVhNkf891bPNvY4GkEForpHv7KfccdGYnoWXELrbIRoYu9TJNtDPbB
	 LsAV5PzmNdOuDdmi80OG8E0qLpw4rJkIXRluAnQaeuxdHfubI2sprDiqZbI/R5yaENw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l5PuVqb7;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E61606A338;
	Wed, 16 Dec 2026 07:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E61606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l5PuVqb7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797406358; x=1828942358;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ARns1FNOkdQ5sdDkd+Z7YHEx+2GV5FS/YmVRNhX0+2s=;
  b=l5PuVqb7i1qzJZFM2RD9xvSrF77RSzXY50A+8u3w/8baxvccc4kKYf+b
   3RWLkGT11gg3+wopPR3G7iyn2jF+T2omQgeT3yZd+j2UwMRJpY+7yh1lX
   wA/GhgI46xuEjZI2REgNzeRCnlblpADcRRqriR9UTqHHuGfQOyuRzD2rl
   DHN4HDCiY1SNyyg+6IZ+XT19tmArkFXR2H7RmXqjmdEx4q3e3khXxcIMU
   yjllOzPuTIPVfOLtcCHh/5gxAZzHRdIrLE7CVKtLYBs5wz+Ono1LIFw7p
   gn9v+bjKTzJSCEex9+kUP/BPqKkQv/sXbb7PcHnT1d84CDxFoLgQh1w3s
   w==;
X-CSE-ConnectionGUID: HLq387j3SI2MOWP8DFPg8Q==
X-CSE-MsgGUID: Wds3c4AnTv2xWFkeiy3WRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6415479"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6415479"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 23:32:37 -0800
X-CSE-ConnectionGUID: b/zrgg8aRAKv9YRg2SCysw==
X-CSE-MsgGUID: YShHJ+qcR2ujle4mXQWr5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17207724"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 15 Dec 2026 23:32:32 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdjUz-00000000Kbr-3CRr;
	Wed, 16 Dec 2026 07:32:29 +0000
Date: Wed, 16 Dec 2026 15:31:51 +0800
From: kernel test robot <lkp@intel.com>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>, jikos@kernel.org,
	bentiss@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org, linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com, derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v4 5/9] HID: hid-msi: Add a commit attribute for MCU
 settings
Message-ID: <20261216152341.uRF5WbXf-lkp@intel.com>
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
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261216/20261216152341.uRF5WbXf-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216152341.uRF5WbXf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216152341.uRF5WbXf-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/hid/hid-msi.c: In function 'cfg_setup_fn':
>> drivers/hid/hid-msi.c:1939:1: warning: label 'update_kobjects' defined but not used [-Wunused-label]
    1939 | update_kobjects:
         | ^~~~~~~~~~~~~~~


vim +/update_kobjects +1939 drivers/hid/hid-msi.c

0e2aa35846f9ecd Derek J. Clark 2026-12-15  1832  
a9517958e828429 Derek J. Clark 2026-07-20  1833  static void cfg_setup_fn(struct work_struct *work)
a9517958e828429 Derek J. Clark 2026-07-20  1834  {
a9517958e828429 Derek J. Clark 2026-07-20  1835  	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
a9517958e828429 Derek J. Clark 2026-07-20  1836  	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1837  	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1838  	bool commit_registered;
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1839  	bool dirty;
a9517958e828429 Derek J. Clark 2026-07-20  1840  	int ret;
a9517958e828429 Derek J. Clark 2026-07-20  1841  
a9517958e828429 Derek J. Clark 2026-07-20  1842  	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
a9517958e828429 Derek J. Clark 2026-07-20  1843  				    NULL, 0, 25);
a9517958e828429 Derek J. Clark 2026-07-20  1844  	if (ret) {
a9517958e828429 Derek J. Clark 2026-07-20  1845  		dev_err(&drvdata->hdev->dev,
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1846  			"Failed to read gamepad mode: %d\n", ret);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1847  		goto prep_rgb;
a9517958e828429 Derek J. Clark 2026-07-20  1848  	}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1849  	gamepad_ready = true;
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1850  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1851  prep_rgb:
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1852  	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1853  	dirty = smp_load_acquire(&drvdata->rgb_dirty);
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1854  	if (dirty) {
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1855  		rgb_ready = true;
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1856  		goto try_gamepad;
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1857  	}
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1858  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1859  	ret = claw_read_rgb_config(drvdata->hdev);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1860  	if (ret) {
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1861  		dev_err(&drvdata->hdev->dev,
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1862  			"Failed to read RGB config: %d\n", ret);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1863  		goto try_gamepad;
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1864  	}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1865  	rgb_ready = true;
a9517958e828429 Derek J. Clark 2026-07-20  1866  
a9517958e828429 Derek J. Clark 2026-07-20  1867  	/* Add sysfs attributes after we get the device state */
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1868  try_gamepad:
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1869  	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1870  		/* Pairs with smp_store_release from below */
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1871  		gp_registered = smp_load_acquire(&drvdata->gp_registered);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1872  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1873  	if (!gp_registered && gamepad_ready) {
a9517958e828429 Derek J. Clark 2026-07-20  1874  		ret = device_add_group(&drvdata->hdev->dev, &claw_gamepad_attr_group);
a9517958e828429 Derek J. Clark 2026-07-20  1875  		if (ret) {
a9517958e828429 Derek J. Clark 2026-07-20  1876  			dev_err(&drvdata->hdev->dev,
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1877  				"Failed to create gamepad attrs: %d\n", ret);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1878  			goto try_rgb;
a9517958e828429 Derek J. Clark 2026-07-20  1879  		}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1880  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1881  		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
a9517958e828429 Derek J. Clark 2026-07-20  1882  			/* Pairs with smp_load_acquire in attribute show/store functions */
a9517958e828429 Derek J. Clark 2026-07-20  1883  			smp_store_release(&drvdata->gp_registered, true);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1884  			gp_registered = true;
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1885  		}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1886  	}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1887  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1888  try_rgb:
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1889  	/* Add and enable RGB interface once we have the device state */
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1890  	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1891  		/* Pairs with smp_store_release from below */
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1892  		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1893  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1894  	if (!rgb_registered && rgb_ready) {
0e2aa35846f9ecd Derek J. Clark 2026-12-15  1895  		claw_rgb_seed_led_state(drvdata);
0e2aa35846f9ecd Derek J. Clark 2026-12-15  1896  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1897  		ret = led_classdev_multicolor_register(&drvdata->hdev->dev,
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1898  						       &drvdata->led_mc);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1899  		if (ret) {
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1900  			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret);
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1901  			goto try_commit;
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1902  		}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1903  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1904  		ret = device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1905  		if (ret) {
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1906  			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1907  			led_classdev_multicolor_unregister(&drvdata->led_mc);
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1908  			goto try_commit;
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1909  		}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1910  
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1911  		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1912  			/* Pairs with smp_load_acquire in attribute show/store functions */
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1913  			smp_store_release(&drvdata->rgb_registered, true);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1914  			rgb_registered = true;
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1915  		}
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1916  	}
a9517958e828429 Derek J. Clark 2026-07-20  1917  
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1918  	/* The commit attribute serves whichever interface registered */
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1919  try_commit:
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1920  	if (gp_registered || rgb_registered) {
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1921  		scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1922  			/* Pairs with smp_store_release from below */
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1923  			commit_registered = smp_load_acquire(&drvdata->commit_registered);
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1924  
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1925  		if (!commit_registered) {
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1926  			ret = device_add_group(&drvdata->hdev->dev, &claw_commit_attr_group);
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1927  			if (ret) {
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1928  				dev_err(&drvdata->hdev->dev,
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1929  					"Failed to create commit attr: %d\n", ret);
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1930  			} else {
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1931  				scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1932  					/* Pairs with the loads in cfg_setup_fn and claw_remove */
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1933  					smp_store_release(&drvdata->commit_registered, true);
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1934  				}
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1935  			}
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1936  		}
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1937  	}
8af6dcb9d47bbed Derek J. Clark 2026-12-15  1938  
f27e2e3c80edb2f Derek J. Clark 2026-07-20 @1939  update_kobjects:
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1940  	if (gp_registered)
a9517958e828429 Derek J. Clark 2026-07-20  1941  		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1942  	if (rgb_registered)
f27e2e3c80edb2f Derek J. Clark 2026-07-20  1943  		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1944  
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1945  	/* Arming through claw_rgb_schedule_locked here would bump the
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1946  	 * generation and force a second pass.
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1947  	 */
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1948  	if (rgb_ready && smp_load_acquire(&drvdata->rgb_dirty))
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1949  		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
0bd4f3908b0c9a0 Derek J. Clark 2026-12-15  1950  				 msecs_to_jiffies(50));
a9517958e828429 Derek J. Clark 2026-07-20  1951  }
a9517958e828429 Derek J. Clark 2026-07-20  1952  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
