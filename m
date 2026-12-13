Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148297;
	b=CGSU4iTj6TVHk4UZ0bozyVpsj3DSOPcYt/KcUJfq+HznTHUCrB0qwBDdA6C4rbvs4tO+
	 77+zewqmr49BFZNmF3rCXDAkZyalfo9lAKWNqDOTOcVto4SO/oO2KQ68JEuJpebRBoRmu
	 DOVcxSTPGpIaXRZOSNQ0TRh5cjMoIgxiyY+35X9QZr7inESare5Ss+bQvHQvH8psyM47q
	 4FX9tLH7H9RBXCUxO2DikeT6SfXUI4c5uDofV4iPz8W3kiQ6WWPX2sRTOHEWpkRdHuMJ5
	 VR73ZpcPpaPEiKxfamvZnI20e8aEkcJNJOZWWkCaYNV7SHpGuA6ssTIPQkY58EV6JeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148297;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=ZG1jRyeLW+Cp0kemufGVFg8nqVjoVYSqbcpAd/ET1BM=;
	b=gBVv/hv61pwTCxfSuyBdsjGjw1w3iJmN/CBbeSKG58tmlR3unxGS5t4m4+TbMyG1TcvH
	 pg1MQ/BSn5VUKiQbTGUFfViRODvzHl5J0IdhXTbeAQuOaUl/AHBYZu8KcFK+Dc46LRrGp
	 5fdow8DC4Ip7w7YTaqS86B6upSmECW2Atiez9yZu5OJq2tAWlzb5q2rW8epb9eOoMEVQA
	 x8yMR/TTQkeMfMRFQUtqen4uO0Lg5J/ydMiHwDEHIQLKzyewjXLyvPHHGtTRzkhYFt2mC
	 YtHP/LZGUFbMF97jBYfPeBwx7v5gFUBGc5M1CmNcwd2DIwCdtEN6c2Oa4h82HKQuujg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=jCvybyi1;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1207F606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1207F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=jCvybyi1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148296; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=ZG1jRyeLW+Cp0kemufGVFg8nqVjoVYSqbcpAd/ET1BM=;
 b=jCvybyi1XQ6fvXYxQE40+qRdZjr4uWzGbgiGujYinK3kvL8lZjRge44laA1SOCSHpZH84
 7QQv2Q5OGlL+rhgce7r9y4qkwUbPS7jfz3P9FMBTb91mbozdt3zD/Ikcu0bmyNYQfy3u47n
 hbo6OPzSESy6Ps1rm6ZE66R7WXhC8T7o6a0nHfeHv+USm7Y1LKZ0Rt/4LRsG4bKUYX7I/pf
 zEGkpPeiTC292y3exz1Fc7xnJ1FexGOkow+MvFW9meK+9N6MUVq1XTxz5+ugO8hL6KZFIcr
 9P9kzg/J71/AVBlcnpYmWwHiKeCcObo7DrCc3TTN1tKqkErRSw9m6ZbcSD3Q==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMl-4o5NDgrr47U-nise;
	Sun, 13 Dec 2026 07:51:32 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 3/3] HID: hp: Pause polling across suspend and resume
Date: Sun, 13 Dec 2026 04:51:15 -0300
Message-ID: <20261213075115.553207-4-sofia@schn.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213075115.553207-1-sofia@schn.dev>
References: <20261213075115.553207-1-sofia@schn.dev>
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
Feedback-ID: 1293540m:1293540aeMqBQq:1293540sRIAYfr75s
X-smtpcorp-track: XD6Md9_GwWIY.ozFv97Ks8XNS.yTzmwgBkPOf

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
 drivers/hid/hid-hp.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 01733e5c95ed..72f2a250a670 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -9,6 +9,7 @@
 
 #include <linux/hid.h>
 #include <linux/module.h>
+#include <linux/pm.h>
 #include <linux/power_supply.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
@@ -373,12 +374,12 @@ static void hp_remove(struct hid_device *hdev)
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
@@ -389,6 +390,24 @@ static void hp_remove(struct hid_device *hdev)
 		power_supply_unregister(ps);
 }
 
+static int hp_suspend(struct hid_device *hdev, pm_message_t message)
+{
+	struct hp_headset_device *drvdata = hid_get_drvdata(hdev);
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
+	schedule_delayed_work(&drvdata->poll_work, 0);
+
+	return 0;
+}
+
 static const struct hid_device_id hp_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS) },
 	{}
@@ -401,6 +420,9 @@ static struct hid_driver hp_driver = {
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

