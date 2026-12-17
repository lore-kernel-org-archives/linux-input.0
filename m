Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474892;
	b=sRiuPAeYzyT+fPOLU8vhjFuWEAi/7fNiLerLgZzIXCuQjEm+5o65MibjJWhFd0cmSRXt
	 ha1MsG94MRtjEWVsBCRjkPLO1K9+YFsh2NPh39P+X5XCeVeObnqEMVWO4Vz4OfjtPqqjT
	 y2ehmuuWRshObVeyA32KCvU70YGQvup0/hd623wCAT+h9bfXWxR9GC5pvMwxMECU+FBHA
	 voyWu3NGMu3DvCw+SDwD4/GNDmyK9WDdfkEuKs36fcxFYZw27YNWTgYpQpJaJhgz/KCSl
	 iCoIetue/VlwlfRY4f+U8My3m0azhYLDTx/7rCz5v/+v0gElXm+0gi8WfgHdzqsjblQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474892;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AmQbWmKVTw5NlTqKCeU2ibIQHlaZ3tmI7Jo3PYXv92E=;
	b=PNFlUEAbGOpg1XPbF7uo8IcZEf80bnYdEEcl4+BVh/q59X8qbgx8FsXYruQVokEBlWyn
	 oVXhtUATD4FQz2jQNuTERIP0Y5PPEyJYpl0Or9OB4onvmbdPzJKRDEK+143DbeqDzqbgN
	 +KO6VFkczRV/TCIAeERNVz/6vgA+K6cteU6QAaCK2af1G8WvDdd6q3gxekCkIvuq1jZMK
	 e5RrkGSbFicTpjKjYpZIg6Ga2PsKLnUPNOQA85Tcbb01TKU3WS3ycv9BGslFDjGvI84QI
	 fdM3NX9PwAyAqd4h9d07GjOQajX/gD+Bqicqbrr1lYOgrBS54eadbhR8HXn2nsnLj0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="W/vhOjwK";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C2C606A320;
	Thu, 17 Dec 2026 02:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C2C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W/vhOjwK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797474892; x=1829010892;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=AmQbWmKVTw5NlTqKCeU2ibIQHlaZ3tmI7Jo3PYXv92E=;
  b=W/vhOjwKlZAjIGGZ4gfQEthyrdx8R/AxIuQ1F9eud9SgHyvnJLFEyXVE
   ydSVidBVMXAtlCTdNcG6sX7YioIRd9+UpxaKXN7GMXJ5gTFnBhyIlAKCl
   gGTgRpEZ3v5nHyfbwpbkUVa1rx7nkGrqNn9YDPvYpI3Jc3z6PK5MF1CGn
   EDTQ1Dyq58oq1jv2G+By84UTvloB6cfdawOFrKG8s+0LQCc/lttrS4s2x
   jzfP+p1ljL8QQQaR8ULgY6UlgH/P3XJvxdtKmB1KoAknFRUwIHtMqMhNN
   L/B5CAjN+I2xuu0g2vr8TmHK1+4DXnF3ji3MJpQZu02MJKokjgrhB3AJU
   A==;
X-CSE-ConnectionGUID: K6sBTmYvRSuZWuSE/tPUwA==
X-CSE-MsgGUID: SxDz7qulTn+hJyWhNmnYQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6607644"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6607644"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:34:52 -0800
X-CSE-ConnectionGUID: FRlgVkpHQ8yXjMF1MxY1vw==
X-CSE-MsgGUID: iYSpvtofQE+RWs5lm9evug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17495084"
Received: from shsensorbuild.sh.intel.com ([10.239.132.194])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 18:34:50 -0800
From: Even Xu <even.xu@intel.com>
To: bentiss@kernel.org,
	jikos@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Even Xu <even.xu@intel.com>
Subject: [PATCH 2/2] HID: Intel-thc-hid: Defer probe until the wake GPIO is ready
Date: Thu, 17 Dec 2026 10:36:09 +0800
Message-ID: <20261217023610.1419268-3-even.xu@intel.com>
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

Handle -EPROBE_DEFER in QuickSPI and QuickI2C probe paths in case GPIO
controller is not ready so the driver core can retry probing after the
controller becomes ready.

Signed-off-by: Even Xu <even.xu@intel.com>
---
 .../hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c    | 10 ++++++----
 .../hid/intel-thc-hid/intel-quickspi/pci-quickspi.c    | 10 ++++++----
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
index 29319b6227f3..44cd908dcff1 100644
--- a/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
+++ b/drivers/hid/intel-thc-hid/intel-quicki2c/pci-quicki2c.c
@@ -431,14 +431,16 @@ static struct quicki2c_device *quicki2c_dev_init(struct pci_dev *pdev, void __io
 	if (ret)
 		return ERR_PTR(ret);
 
+	ret = thc_wot_config(qcdev->thc_hw, &quicki2c_gpios[0]);
+	if (ret)
+		return ERR_PTR(ret);
+
 	thc_int_trigger_type_select(qcdev->thc_hw, false);
 
 	thc_interrupt_config(qcdev->thc_hw);
 
 	thc_interrupt_enable(qcdev->thc_hw, true);
 
-	thc_wot_config(qcdev->thc_hw, &quicki2c_gpios[0]);
-
 	qcdev->state = QUICKI2C_INITED;
 
 	return qcdev;
@@ -690,8 +692,8 @@ static int quicki2c_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	qcdev = quicki2c_dev_init(pdev, mem_addr, ddata);
 	if (IS_ERR(qcdev)) {
-		dev_err_once(&pdev->dev, "QuickI2C device init failed\n");
-		ret = PTR_ERR(qcdev);
+		ret = dev_err_probe(&pdev->dev, PTR_ERR(qcdev),
+				    "QuickI2C device init failed\n");
 		goto disable_pci_device;
 	}
 
diff --git a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
index ec974d549a92..818755d389a0 100644
--- a/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
+++ b/drivers/hid/intel-thc-hid/intel-quickspi/pci-quickspi.c
@@ -437,6 +437,10 @@ static struct quickspi_device *quickspi_dev_init(struct pci_dev *pdev, void __io
 		return ERR_PTR(ret);
 	}
 
+	ret = thc_wot_config(qsdev->thc_hw, &quickspi_gpios[0]);
+	if (ret)
+		return ERR_PTR(ret);
+
 	thc_ltr_config(qsdev->thc_hw,
 		       qsdev->active_ltr_val,
 		       qsdev->low_power_ltr_val);
@@ -445,8 +449,6 @@ static struct quickspi_device *quickspi_dev_init(struct pci_dev *pdev, void __io
 
 	thc_interrupt_enable(qsdev->thc_hw, true);
 
-	thc_wot_config(qsdev->thc_hw, &quickspi_gpios[0]);
-
 	qsdev->state = QUICKSPI_INITIATED;
 
 	return qsdev;
@@ -638,8 +640,8 @@ static int quickspi_probe(struct pci_dev *pdev,
 
 	qsdev = quickspi_dev_init(pdev, mem_addr, id);
 	if (IS_ERR(qsdev)) {
-		dev_err(&pdev->dev, "QuickSPI device init failed\n");
-		ret = PTR_ERR(qsdev);
+		ret = dev_err_probe(&pdev->dev, PTR_ERR(qsdev),
+				    "QuickSPI device init failed\n");
 		goto disable_pci_device;
 	}
 
-- 
2.43.0

