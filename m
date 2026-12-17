Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474890;
	b=uc/G6r2a5eEA54JuJcDKJWxchWUZdCLhyUFEQcPYdROVQgGSQVuZtTD8SbluUDbWGOAx
	 vJnbyZSfv0VSSTOviLLV7tmu9IKpNTRax4WC+/CXDy0sCU/OoetiUwQmY1skb5JbeSssz
	 zH+fwNdSfCEIJFOOBs2/1PgyWkPA3zeVbVv3d2imNPVejM0EYgLI/6evkTDzY0N8pb++j
	 fGfg/5ipL6Uso7cD8F2HQMpvq5zs9wiRvTwgEdHnxgpX7+E76qNr/JoSkInPMuV7F64yJ
	 YwMbhDpIfBY8wIbyNg7u9VXEhnY39ioGOZLPk1CWEX3SWpZ/q37fTn8ExR3Dwadh/qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474890;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NkEVkshdzBzXwWggTtOuS77AgO6DGpAVu7TRM1tZITo=;
	b=pHs9U3fvldR1L3Dg4XmUwEwGB0ihvGI/zJKcaymGlhm3jJYC56ft3XsYvFeTjaaFEhs3
	 B4nA1KIbiV8ZEcWOh7CTTcx/WrF1AYoK0SwWavTWdhc3JsBDxmbAucRJkgGgyvtcUpk5o
	 c1ERsvnNukhCkWhBrsRQIykHeeqtwc+wSNrhOCIQBgkXVmlf4Udu0w6C0oQsQEmTgCqjd
	 F7dGFpPWIyI7XqsN8bov9L0NxUNx4DEH+Tu9V7JgPCukVQzL0teDQCxf0mWpTv/FADAlW
	 6ZAjcoYizv06U9wtUexYXfmsvkzQxlfDO+X4EaHPOE430PBO4Yx+zP4CXgxSqnY6m1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZlJCgtM4;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3F2606A327;
	Thu, 17 Dec 2026 02:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A3F2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZlJCgtM4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797474890; x=1829010890;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NkEVkshdzBzXwWggTtOuS77AgO6DGpAVu7TRM1tZITo=;
  b=ZlJCgtM4brIWaKnPIvxEZC5FhOjhpa+yoe5d1rZPWNVCDbuVOzCl5cFU
   gg1DyDvvCZ/nsfbC5DjldJ7Zh2tYKWscGWzKVORSPduA21JX+Vc3GBTGU
   xctCkxVKyj+oOATBIbBQUPhpPx0H5JCCk31Riixl3nph4oxEwfPJKDhlB
   7L4UKfMj5reVttacJXN5/dOhyrjnvaqi5reicS/n992CggLzXCAYxRA6M
   jkhtraWlOcuSDSVzVgxJkx3wF/8mTYrGGebBLOZhdC0IAr8nZarPuB60Q
   SSdR4srowCi19FKV/hLccFpUZl3Q7bcJ33S7qn8ZURDxDUiScyswdFyry
   w==;
X-CSE-ConnectionGUID: LqeNa4d6RJOb1kLzsKXE3A==
X-CSE-MsgGUID: DzaAFRtVSZeBkSweMBMDHw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6607642"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6607642"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:34:50 -0800
X-CSE-ConnectionGUID: XCECYP2pTLiQnTR00KgoaQ==
X-CSE-MsgGUID: bsmdwSyTSE23Vg8ZERagZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17495079"
Received: from shsensorbuild.sh.intel.com ([10.239.132.194])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 18:34:48 -0800
From: Even Xu <even.xu@intel.com>
To: bentiss@kernel.org,
	jikos@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Even Xu <even.xu@intel.com>
Subject: [PATCH 1/2] HID: Intel-thc-hid: Intel-thc: Change thc_wot_config() to return -EPROBE_DEFER
Date: Thu, 17 Dec 2026 10:36:08 +0800
Message-ID: <20261217023610.1419268-2-even.xu@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217023610.1419268-1-even.xu@intel.com>
References: <20261217023610.1419268-1-even.xu@intel.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

thc_wot_config() currently treats all wake GPIO lookup errors as
non-fatal. If the GPIO controller is not ready, this causes wake-on-touch
to remain unavailable even after the controller becomes ready.

Change thc_wot_config() to return an int and propagate -EPROBE_DEFER
so the caller can retry probing. Keep other errors non-fatal and warn
that wake-on-touch is unavailable,

Signed-off-by: Even Xu <even.xu@intel.com>
---
 .../intel-thc-hid/intel-thc/intel-thc-wot.c   | 29 +++++++++++++------
 .../intel-thc-hid/intel-thc/intel-thc-wot.h   |  2 +-
 2 files changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.c b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.c
index 1291b4ea2cd8..afe564a91d7f 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.c
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.c
@@ -17,45 +17,54 @@
  * mapping manually, then queries wake-on-touch GPIO resource from ACPI,
  * if it exists and is wake-able, configure driver to enable it, otherwise,
  * return immediately.
- * This function will not return error as it doesn't impact major function.
+ *
+ * Return: -EPROBE_DEFER if the wake GPIO or IRQ provider is not ready, otherwise
+ * 0, including when wake-on-touch is unavailable.
  */
-void thc_wot_config(struct thc_device *thc_dev, const struct acpi_gpio_mapping *gpio_map)
+int thc_wot_config(struct thc_device *thc_dev, const struct acpi_gpio_mapping *gpio_map)
 {
 	struct acpi_device *adev;
 	struct thc_wot *wot;
 	int ret;
 
 	if (!thc_dev)
-		return;
+		return 0;
 
 	adev = ACPI_COMPANION(thc_dev->dev);
 	if (!adev)
-		return;
+		return 0;
 
 	wot = &thc_dev->wot;
 
 	ret = acpi_dev_add_driver_gpios(adev, gpio_map);
 	if (ret) {
 		dev_warn(thc_dev->dev, "Can't add wake GPIO resource, ret = %d\n", ret);
-		return;
+		return 0;
 	}
 
 	wot->gpio_irq = acpi_dev_gpio_irq_wake_get_by(adev, "wake-on-touch", 0,
 						      &wot->gpio_irq_wakeable);
+	if (wot->gpio_irq == -EPROBE_DEFER) {
+		acpi_dev_remove_driver_gpios(adev);
+		return -EPROBE_DEFER;
+	}
+
 	if (wot->gpio_irq <= 0) {
-		dev_warn(thc_dev->dev, "Can't find wake GPIO resource\n");
-		return;
+		dev_warn(thc_dev->dev,
+			 "Wake-on-touch unavailable: no wake GPIO resource, ret = %d\n",
+			 wot->gpio_irq);
+		return 0;
 	}
 
 	if (!wot->gpio_irq_wakeable) {
 		dev_warn(thc_dev->dev, "GPIO resource isn't wakeable\n");
-		return;
+		return 0;
 	}
 
 	ret = device_init_wakeup(thc_dev->dev, true);
 	if (ret) {
 		dev_warn(thc_dev->dev, "Failed to init wake up.\n");
-		return;
+		return 0;
 	}
 
 	ret = dev_pm_set_dedicated_wake_irq(thc_dev->dev, wot->gpio_irq);
@@ -63,6 +72,8 @@ void thc_wot_config(struct thc_device *thc_dev, const struct acpi_gpio_mapping *
 		dev_warn(thc_dev->dev, "Failed to set wake up IRQ.\n");
 		device_init_wakeup(thc_dev->dev, false);
 	}
+
+	return 0;
 }
 EXPORT_SYMBOL_NS_GPL(thc_wot_config, "INTEL_THC");
 
diff --git a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.h b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.h
index 6c700621b242..4c2307a6be69 100644
--- a/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.h
+++ b/drivers/hid/intel-thc-hid/intel-thc/intel-thc-wot.h
@@ -20,7 +20,7 @@ struct thc_wot {
 
 struct thc_device;
 
-void thc_wot_config(struct thc_device *thc_dev, const struct acpi_gpio_mapping *gpio_map);
+int thc_wot_config(struct thc_device *thc_dev, const struct acpi_gpio_mapping *gpio_map);
 void thc_wot_unconfig(struct thc_device *thc_dev);
 
 #endif /* _INTEL_THC_WOT_H_ */
-- 
2.43.0

