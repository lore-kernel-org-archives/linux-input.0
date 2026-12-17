Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475767;
	b=gEBM3vvs/DR0iAW1GTn9+xn1+BHN0Z7MT2tiWAh30CYxiqknrI6zeYPQYztgnUdymHHw
	 HDv79tusvVQOtrGMoI+6dBxB2sAIWLb4rq7UyMxZcTsEiSHCT+GGAy3YRBHMVEobBJYhP
	 IQw0PT9gbyvEj59pb9xQKoSNGGuldnfbqhHybu0+VTgkUnTFR98JYenvjtDVO+LIL72FU
	 r7XGaoIaH2TtFGs2pe1C1Wu7rcT/G/esGyzsdoRC+GEowf2HoASd6feXoIIRXHYpZC2VU
	 reSaYbJ9zX9BJSb3LIskzVTMHqWOtvLakskck2RG9zE+RShoGIntB1sJKzXl22DxmVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475767;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W+ErWuj+uPO2IrE1ZfJOfUlsedK8SeamPdcUTuReaKo=;
	b=TEOSoViRHkv+XiEs4avKF8e14Xz+Ity1It/t+y7ikfy+pXRKNuD5KtksZgZyesShU7SV
	 b8xixC0MiwBKW8n/nE5Qjri1O29+1i7aI1fFzTLROxfjrsQ6AvL3zUmTd7M4xeqhLLsfX
	 uh7+382AacqHdFcHnCoiZ4/5M3mmptAUiDK9Y6XDFJ9avxcR5pAVzEXtMWvkZ/uV4TWNS
	 q33HvuIUp24GBnOSkRo3DXvXPammoSnVcYabekB9OyqI/hxAaFPJjnqSuVoJ/2h02+v9W
	 FnGIMYNpoIfzcxgRUz1ufE5T8FNcm6AINLZzuHuW7VD0h876A1fzYfvFeKQAATzALaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K8fbi6Pj;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD65A606A31D;
	Thu, 17 Dec 2026 02:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD65A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K8fbi6Pj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797475766; x=1829011766;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=W+ErWuj+uPO2IrE1ZfJOfUlsedK8SeamPdcUTuReaKo=;
  b=K8fbi6PjAuAiFmSTyCRsbHu2JddcXRf/yAX6wGZRzknMhCWI2bcQo1Ub
   o3/p2xZsjEcNmhlJienWJjdcKLHwQIUTzNC0KSWLU8SiKGPz6W8ls4XFj
   /E/MItQ3CtThITkaiT8InJMgazq/Khyv1nCNPISjmRac3n/9lx+l5E7Ww
   HAu/5v025Mu+Y1vK332ob50K8WToBeww931PqrMJEEh+oRevIAYsUuva9
   N2Nx0hQMhAZzf9e8bY7apaBFZVPZ0+8GgMuGH3eNpLqzrAWspIcL75A+H
   Y+zmtLcyZT0k8DIxIpxzuUiMO5b0hMhlRDj/as8fBarE76grg0GsQw/eT
   w==;
X-CSE-ConnectionGUID: Ox+gC1AdRmCtAT5LdjB83g==
X-CSE-MsgGUID: Wa+j/E/YR9Gg0PoFybePcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6491758"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6491758"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:49:25 -0800
X-CSE-ConnectionGUID: WrcguvIFQBSu5Lh19gpwUA==
X-CSE-MsgGUID: 1UW1DN8sSqSODWZz67C1mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17625567"
Received: from shsensorbuild.sh.intel.com ([10.239.132.194])
  by orviesa007.jf.intel.com with ESMTP; 16 Dec 2026 18:49:23 -0800
From: Even Xu <even.xu@intel.com>
To: bentiss@kernel.org,
	jikos@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Even Xu <even.xu@intel.com>,
	Rui Zhang <rui1.zhang@intel.com>
Subject: [PATCH] HID: Intel-thc-hid: Intel-quicki2c: Fix non-functional touch after S3/S4 resume
Date: Thu, 17 Dec 2026 10:50:48 +0800
Message-ID: <20261217025048.1432963-1-even.xu@intel.com>
X-Mailer: git-send-email 2.43.0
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

Explicitly call the _RST ACPI method to reset the touch device after
S3/S4 resume. This ensures the touch device is properly reinitialized
and restores touch functionality.

Signed-off-by: Even Xu <even.xu@intel.com>
Tested-by: Rui Zhang <rui1.zhang@intel.com>
---
 .../intel-quicki2c/pci-quicki2c.c             | 33 +++++++++++++++++++
 .../intel-quicki2c/quicki2c-dev.h             |  3 ++
 2 files changed, 36 insertions(+)

diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
index 44cd908dcff1..0d9f0f4ebff2 100644
--- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
+++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
@@ -10,6 +10,7 @@
 #include <linux/pci.h>
 #include <linux/sizes.h>
 #include <linux/pm_runtime.h>
+#include <linux/suspend.h>
 
 #include <linux/gpio/consumer.h>
 
@@ -48,6 +49,29 @@ static const struct acpi_gpio_mapping quicki2c_gpios[] = {
 	{ }
 };
 
+/**
+ * acpi_reset_tic - Call ACPI _RST method
+ * @adev: Point to ACPI device
+ *
+ * This is a help function for device to call ACPI _RST DSM method.
+ * As this _RST method isn't mandatory required by HID-over-I2C SPEC, this function will no
+ * error return
+ */
+static void acpi_reset_tic(struct quicki2c_device *qcdev)
+{
+	acpi_status status = 0;
+	acpi_handle handle;
+
+	if (!qcdev->acpi_dev)
+		return;
+
+	handle = acpi_device_handle(qcdev->acpi_dev);
+	status = acpi_execute_simple_method(handle, "_RST", 0);
+	if (ACPI_FAILURE(status))
+		dev_info(qcdev->dev,
+			 "Failed to reset device through ACPI method, ret = %d\n", status);
+}
+
 /**
  * quicki2c_acpi_get_dsm_property - Query device ACPI DSM parameter
  * @adev: Point to ACPI device
@@ -858,6 +882,8 @@ static int quicki2c_suspend(struct device *device)
 
 	thc_dma_unconfigure(qcdev->thc_hw);
 
+	qcdev->last_suspend_state = pm_suspend_target_state;
+
 	return 0;
 }
 
@@ -871,6 +897,10 @@ static int quicki2c_resume(struct device *device)
 	if (!qcdev)
 		return -ENODEV;
 
+	/* If it's resume from S3, reset device as it was powered off */
+	if (qcdev->last_suspend_state == PM_SUSPEND_MEM)
+		acpi_reset_tic(qcdev);
+
 	ret = thc_port_select(qcdev->thc_hw, THC_PORT_TYPE_I2C);
 	if (ret)
 		return ret;
@@ -986,6 +1016,9 @@ static int quicki2c_restore(struct device *device)
 	if (!qcdev)
 		return -ENODEV;
 
+	/* Reset device as it was powered off during hibernate */
+	acpi_reset_tic(qcdev);
+
 	/* Reconfig THC HW when back from hibernate */
 	ret = thc_port_select(qcdev->thc_hw, THC_PORT_TYPE_I2C);
 	if (ret)
diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h b/drivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h
index e9ff0440fb54..f75bdc4c69d5 100644
--- a/drivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h
+++ b/drivers/hid/intel-thc-hid/intel-quicki2c/quicki2c-dev.h
@@ -5,6 +5,7 @@
 #define _QUICKI2C_DEV_H_
 
 #include <linux/hid-over-i2c.h>
+#include <linux/suspend.h>
 #include <linux/workqueue.h>
 
 #include "intel-thc-dev.h"
@@ -192,6 +193,7 @@ struct acpi_device;
  * @i2c_int_delay: Interrupt detection delay value (unit in 10 us)
  * @recover_work: Work structure for recovery
  * @recovery_disabled: Whether recovery work is blocked during teardown
+ * @last_suspend_state: save last system suspend state
  */
 struct quicki2c_device {
 	struct device *dev;
@@ -227,6 +229,7 @@ struct quicki2c_device {
 
 	struct work_struct recover_work;
 	bool recovery_disabled;
+	suspend_state_t last_suspend_state;
 };
 
 #endif /* _QUICKI2C_DEV_H_ */
-- 
2.43.0

