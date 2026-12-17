Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544686;
	b=lbmQZUtd2Qt2c9JVm9wMCPwUIMmrtwE1+aWYAjauSB+sX9JdnN4mZ1SkFOCdezIg5vbA
	 jIhLosww5vnKJgVIvgYdHLVss/zvIEYySr/fmyXUnWUTdzFhtdidomuKx4wVhuE3Impx5
	 PWzqJWXFdGvnHNj66uM7LvYzsKNAredkqATBu6zwj/otFxGKA6a6UA0iJhSbmsc6LZDBF
	 8VfPO6kyIrOBlZ/RZ6IZwrjP0LYtgNeEkiD4oOssEBuf3qpi3VoKz9Qnf+18gVkydjPDo
	 xiGQi6UOMqQ8aI0PXDqTUzuiyX4u9akaWRSO+n4vqL0qt9ELe4gvR1I7a8thPaapLvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=TQ6yljqTx4lcIiZJrMV1186SRWYBJYJdxODFAAUnKgg=;
	b=JggiixWrBIzLbvFo0KuWd2HFDx5HGUZggsd0o5HVaODGVJXKgavo4yLe00+R5CxiSrVE
	 pecuFiOphRFyqtFTryGdkod8utHLkXf9ZrhHRywDU+1/nLZhgEOXGgAqODw9OkuPHxmsa
	 W8nND4Xbwy7VsIocIZKm3bZNEnwNqacapKUaqhkUsvwrQeHyo3x3gnl/rESd2XhRw8eM+
	 MTEIVJKLGfIcw3b5/UwTZ1iJoLsSDX8cl5kYZqoOMfJnjlWyZdlhkF/KcMf1xZfzO47wR
	 tdSvqVbBf8v0YeOubzoM0S7IKNFC6sAb0UlhmqfbqaOZbBT7KDLECmvlo2acWcHdIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=gy1SMTEm;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F3B606A323
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F3B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=gy1SMTEm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797544684; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=TQ6yljqTx4lcIiZJrMV1186SRWYBJYJdxODFAAUnKgg=;
 b=gy1SMTEmaVsKiTAyRPSSBIfRFkEVnbxRpcUEbbkPCKsNAnROgPHZKWLnYqJc4BYYym//J
 afBbU6V5KheoOjYRloZSpulGwRrpS5EyA2emmh+eDYFe0pMQSyQSWhYp8wxIAkHfx+LkG2+
 tZpvs+JIzX1eilvZw48Cv8+h9+kDml+ZSNLYw7itXbVKKWDSsa6wzfCvf7/YDL7SdOAyx+M
 F2mRpKKVxf/5l0Vb+68WmUT9gyYWJqohRS0YOUiD0gJT7quoHYd6MTvyCA9w4ReCssrL9Jb
 oKmSyoVZ/VL9fopRqZ7M7T22QAlzYKnkVNnR6PQI6ht5QPnWS4xyEzBl6HOQ==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xeJUA-FnQW0hPymoy-JSjl;
	Thu, 17 Dec 2026 21:58:02 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH v3 3/3] HID: hp: Pause polling across suspend and resume
Date: Thu, 17 Dec 2026 18:57:52 -0300
Message-ID: <20261217215752.707057-4-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217215752.707057-1-sofia@schn.dev>
References: <20261217215752.707057-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540swFMiHydPr
X-smtpcorp-track: ImC_g1e0mcfW.8Q50V1qU63Co.jI3QGQEG3AI

Cancel poll_work on suspend and reschedule a poll on resume/reset_resume
so polling does not run while the device is suspended and headset state
is refreshed upon wake.

Also switch hp_remove() to disable_delayed_work_sync() and
disable_work_sync() so a concurrent resume/reset_resume during unbind
cannot re-queue work after teardown.

Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
Assisted-by: LLM
Signed-off-by: Sofia Schneider <sofia@schn.dev>
---
v2 -> v3:
- Guard hp_raw_event() with if (!drvdata) return 0; so reports arriving
  during hid_hw_start() via hid_pidff_init() cannot dereference a NULL
  drvdata before hid_set_drvdata() runs (reported by Sashiko AI review).

v1 -> v2:
- Move hid_set_drvdata() after hid_hw_open() in hp_probe() and add
  NULL drvdata checks in hp_suspend() and hp_resume() to address the
  probe/PM race findings reported by Sashiko AI review.
- Note on Sashiko's remaining finding (hp_suspend()/hp_resume() racing
  with devres_release_group() in hid_device_remove()): I am still new
  to kernel development and could be wrong here, but from checking
  hid-core.c and other devm-based HID drivers it looks like serializing
  HID PM callbacks against driver unbind would be better fixed in
  hid-core. Happy to rework this in hid-hp if there is a better way.

v1: https://lore.kernel.org/linux-input/20261213075115.553207-1-sofia@schn.dev/
v2: https://lore.kernel.org/linux-input/20261215193546.134076-1-sofia@schn.dev/

 drivers/hid/hid-hp.c | 38 +++++++++++++++++++++++++++++++++++---
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 01733e5c95ed..4140f0c2c849 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -9,6 +9,7 @@
 
 #include <linux/hid.h>
 #include <linux/module.h>
+#include <linux/pm.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -282,7 +283,6 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	drvdata->is_charging = false;
 	drvdata->battery_level = 100;
 	spin_lock_init(&drvdata->lock);
-	hid_set_drvdata(hdev, drvdata);
 
 	drvdata->battery_desc.type = POWER_SUPPLY_TYPE_BATTERY;
 	drvdata->battery_desc.properties = hp_headset_battery_props;
@@ -317,6 +317,8 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		goto err_stop_hw;
 	}
 
+	hid_set_drvdata(hdev, drvdata);
+
 	schedule_delayed_work(&drvdata->poll_work, 0);
 
 	return 0;
@@ -341,6 +343,9 @@ static int hp_raw_event(struct hid_device *hdev, struct hid_report *report, u8 *
 {
 	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
 
+	if (!drvdata)
+		return 0;
+
 	if (size < 5 || data[0] != HYPERX_REPORT_ID)
 		return 0;
 
@@ -373,12 +378,12 @@ static void hp_remove(struct hid_device *hdev)
 	struct power_supply *ps;
 	unsigned long flags;
 
-	cancel_delayed_work_sync(&drvdata->poll_work);
+	disable_delayed_work_sync(&drvdata->poll_work);
 
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 
-	cancel_work_sync(&drvdata->battery_work);
+	disable_work_sync(&drvdata->battery_work);
 
 	spin_lock_irqsave(&drvdata->lock, flags);
 	ps = drvdata->battery;
@@ -389,6 +394,30 @@ static void hp_remove(struct hid_device *hdev)
 		power_supply_unregister(ps);
 }
 
+static int hp_suspend(struct hid_device *hdev, pm_message_t message)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return 0;
+
+	cancel_delayed_work_sync(&drvdata->poll_work);
+
+	return 0;
+}
+
+static int hp_resume(struct hid_device *hdev)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return 0;
+
+	schedule_delayed_work(&drvdata->poll_work, 0);
+
+	return 0;
+}
+
 static const struct hid_device_id hp_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS) },
 	{}
@@ -401,6 +430,9 @@ static struct hid_driver hp_driver = {
 	.probe = hp_probe,
 	.raw_event = hp_raw_event,
 	.remove = hp_remove,
+	.suspend = pm_ptr(hp_suspend),
+	.resume = pm_ptr(hp_resume),
+	.reset_resume = pm_ptr(hp_resume),
 };
 module_hid_driver(hp_driver);
 
-- 
2.56.1

