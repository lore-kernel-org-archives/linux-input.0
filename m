Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798073974;
	b=aRQow6yTY1lEFucyFZSYDjDXu+6l1fedc5sjZRDO8lmrLpHC5OqigLdBuZ/ZMpKYEYWE
	 nCuS+rfLvT5UbdtyiNncgFVRM3GdNHNYjb8E9ocjfamhhCCsiUWnIIZjOE/Ww3mHZ1Dy3
	 Kct5XQ5zAWM+e4u1dqvzmiu3ioJZMkJNvBzIug2keWbAzdIYW/L5rmEmowqOr+LZ05ubG
	 T4cCI4wsrgFhc9U5ib5xqgAFngTklCx8gKEBBGwuShzqMjNniWKGAUmG+1v+lhSKYQZ8f
	 m41gPQSabDkGzkn6nQtdORzvBSO7Yh+CFb7dRRMlacx8BEYqawV26OXXDNF9tAbHjXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073974;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=+KQbatu8LoZ3ve6/dTYvp1oGSxlW40QE3n2yDD4jOJI=;
	b=T+xs89dUjrfT9tDqce7VQ8jy6CgUcIlCUe0UfGZqxNeV7AjCK+Arj4EMP982WnF7WTdO
	 VMO/DGS04kj0V0T8K1tEdPN3zFJT5eoN1ofmsEXTzX4Kvf4YP77iKExI0gfFJ364LkNSQ
	 rP4JsN7t/GZFPIN7acqOgZmhktj0SGJBJJg0hVGN4vVrH/IaSgw9N6vdBPCPYyGNSDtj8
	 arX5V0NOoEc4QGRMKHVE8aAXh76SRzWj+Pdbyp+2L7jV3NtZ63jrYmcLO5aMr7RE3Gdqt
	 BXZa2r3YXvSiuXz/O7Arwwjovg74nn2wDRfFYzpDu+vrU49HpnX3teIqCysTR+YhJCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ROd8DiuH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
Received: from sender6-pp-g120.zoho.com (sender6-pp-g120.zoho.com [165.173.180.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38900606A31F;
	Thu, 24 Dec 2026 00:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38900606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ROd8DiuH
ARC-Seal: i=1; a=rsa-sha256; t=1798073941; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=dQ4FcTlKS6inimQjr6Lu2JGg6L1U4PInUs5HQUaPY4I01aa3dWkH/+31WT/oAZ8wwdwL40pX3uiX2QklmOODn0YlxRgM0DSS8wD2GBd2sr2XX6APCsTGtOLHoJH0u8fWR+/Dn1CtEkVWpGZbtvXSYPOUTKRD70tUGO3J6MV/+ck=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798073941; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+KQbatu8LoZ3ve6/dTYvp1oGSxlW40QE3n2yDD4jOJI=; 
	b=oJ1h9FGMMhKCUzTM1VDFTPIuQ0gfHVsDVuAnx8utX1VDHGrjPFuYNHPRxhKrMAgOADHDINnLY3Mnspr6AVnr+ErDQYjeiLPGv7qg93mRLLqM5nQCF7bploh5AX8Z0rLd5S2qjpW4xwDmDI+bvUmCjnBy3IQ4vtplnwfwvAlIhP0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=ROd8DiuHIVD+8waNtUs9ZkEoGH7M8fGw2JBZp0OQJunBd2w2Lmc44wztv1xFigIVWLurAmQBJhAowe5aArLbbNlt9+YlzqQWS06yLjdhez8kWarLumHUUlzISpOedGAxzjjCvpPlScZaJliCgLwqH73XNYAA9ATgDm5Cl7+Oabs=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=+KQbatu8LoZ3ve6/dTYvp1oGSxlW40QE3n2yDD4jOJI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798073939038747.9359044014523;
	Wed, 23 Dec 2026 16:58:59 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] HID: hp: Add support for HyperX Cloud Alpha Wireless
Date: Wed, 23 Dec 2026 16:58:25 -0800
Message-ID: <20261224005825.1716517-5-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224005825.1716517-1-brian@bmak.me>
References: <20261224005825.1716517-1-brian@bmak.me>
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
X-ZohoMailClient: External

The HyperX Cloud Alpha Wireless (03f0:098d) currently binds to
hid-generic, so its battery level and charging status are not available
through the power supply class.

The headset uses 31-byte reports, which start with report ID 0x21 and
0xbb, followed by the command and its value. Commands 0x03, 0x0b, and
0x0c read the connection state, the battery percentage, and the charging
status. Changes are also reported on their own as events 0x24, 0x25, and
0x26. This is based on userspace tools [1] [2], and on the reports
recorded from a real headset.

The dongle does not answer battery and charging requests while the
headset is off, so only send them if the headset was last known to be
connected.

Unlike the Cloud III Wireless, the headset does not report its battery
state when it connects. Request it then, instead of waiting up to two
minutes for the next poll.

The headset can still connect while the dongle is being suspended, which
would queue the poll again. Disable the poll until resume, instead of
only canceling it.

[1] https://github.com/Sapd/HeadsetControl
[2] https://github.com/IllicitFrog/HyerpxAlpha

Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hid/hid-hp.c  | 57 +++++++++++++++++++++++++++++++++++--------
 drivers/hid/hid-ids.h |  1 +
 2 files changed, 48 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index 524d8b503484..1a2fe560e296 100644
--- a/drivers/hid/hid-hp.c
+++ b/drivers/hid/hid-hp.c
@@ -2,7 +2,7 @@
 /*
  *  HID driver for HP devices
  *
- *  Supports HyperX Cloud III Wireless headsets.
+ *  Supports HyperX Cloud III Wireless and Cloud Alpha Wireless headsets.
  *
  *  Copyright (c) 2026 Sofia Schneider
  */
@@ -23,7 +23,12 @@
 
 #define HYPERX_PREFIX "HP, Inc "
 
+/* Does not send its battery on connect, and only answers while connected */
+#define HP_HEADSET_POLL_CONNECTED BIT(0)
+
 struct hp_headset_info {
+	unsigned long flags;
+
 	/* Start of every report, including the report ID */
 	u8 header[2];
 	u8 header_len;
@@ -57,6 +62,20 @@ static const struct hp_headset_info cloud_iii_info = {
 	.battery_level_offset = 2,
 };
 
+static const struct hp_headset_info cloud_alpha_info = {
+	.flags = HP_HEADSET_POLL_CONNECTED,
+	.header = { 0x21, 0xbb },
+	.header_len = 2,
+	.report_size = 31,
+	.get_connected = 0x03,
+	.get_battery = 0x0b,
+	.get_charging = 0x0c,
+	.connected_event = 0x24,
+	.battery_event = 0x25,
+	.charging_event = 0x26,
+	.connected_value = 2,
+};
+
 struct hp_headset_device {
 	struct hid_device *hdev;
 	const struct hp_headset_info *info;
@@ -167,11 +186,20 @@ static void hp_headset_poll_work(struct work_struct *work)
 	struct hp_headset_device *drvdata =
 		container_of(work, struct hp_headset_device, poll_work.work);
 	const struct hp_headset_info *info = drvdata->info;
+	unsigned long flags;
+	bool connected;
 
 	hp_headset_send_command(drvdata, info->get_connected);
-	/* The level makes the status known, so request it last */
-	hp_headset_send_command(drvdata, info->get_charging);
-	hp_headset_send_command(drvdata, info->get_battery);
+
+	spin_lock_irqsave(&drvdata->lock, flags);
+	connected = drvdata->is_connected;
+	spin_unlock_irqrestore(&drvdata->lock, flags);
+
+	if (connected || !(info->flags & HP_HEADSET_POLL_CONNECTED)) {
+		/* The level makes the status known, so request it last */
+		hp_headset_send_command(drvdata, info->get_charging);
+		hp_headset_send_command(drvdata, info->get_battery);
+	}
 
 	schedule_delayed_work(&drvdata->poll_work, msecs_to_jiffies(HYPERX_POLL_INTERVAL_MS));
 }
@@ -301,13 +329,18 @@ hp_headset_parse_connected_event(struct hp_headset_device *drvdata, const u8 *va
 
 	spin_unlock_irqrestore(&drvdata->lock, flags);
 
+	if (!state_changed)
+		return;
+
+	schedule_work(&drvdata->battery_work);
+
 	/*
-	 * When the headset powers on and connects, the firmware automatically
-	 * sends unsolicited battery (0x0D) and charging (0x0C) reports right
-	 * after the connection report, so no explicit poll is needed here.
+	 * When the Cloud III Wireless powers on and connects, the firmware
+	 * automatically sends unsolicited battery and charging reports right
+	 * after the connection report. Others have to be polled.
 	 */
-	if (state_changed)
-		schedule_work(&drvdata->battery_work);
+	if (connected && (drvdata->info->flags & HP_HEADSET_POLL_CONNECTED))
+		mod_delayed_work(system_percpu_wq, &drvdata->poll_work, 0);
 }
 
 static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
@@ -448,7 +481,8 @@ static int hp_suspend(struct hid_device *hdev, pm_message_t message)
 	if (!drvdata)
 		return 0;
 
-	cancel_delayed_work_sync(&drvdata->poll_work);
+	/* Reports can still arrive, and a new connection would queue it again */
+	disable_delayed_work_sync(&drvdata->poll_work);
 
 	return 0;
 }
@@ -460,6 +494,7 @@ static int hp_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return 0;
 
+	enable_delayed_work(&drvdata->poll_work);
 	schedule_delayed_work(&drvdata->poll_work, 0);
 
 	return 0;
@@ -468,6 +503,8 @@ static int hp_resume(struct hid_device *hdev)
 static const struct hid_device_id hp_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS),
 	  .driver_data = (kernel_ulong_t)&cloud_iii_info },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_ALPHA_WIRELESS),
+	  .driver_data = (kernel_ulong_t)&cloud_alpha_info },
 	{}
 };
 MODULE_DEVICE_TABLE(hid, hp_devices);
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9ff3b4fa5a27..27fd804ff7ff 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -730,6 +730,7 @@
 #define USB_PRODUCT_ID_HP_PIXART_OEM_USB_OPTICAL_MOUSE_0641	0x0641
 #define USB_PRODUCT_ID_HP_PIXART_OEM_USB_OPTICAL_MOUSE_1f4a	0x1f4a
 #define USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS              0x05b7
+#define USB_DEVICE_ID_HP_HYPERX_CLOUD_ALPHA_WIRELESS            0x098d
 
 #define USB_VENDOR_ID_HUION		0x256c
 #define USB_DEVICE_ID_HUION_TABLET	0x006e
-- 
2.56.1

