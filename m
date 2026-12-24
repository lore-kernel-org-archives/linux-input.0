Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083310;
	b=rYEiEp/p2r7fEYTQr18KbRHtp0uxXQgc63Q9W8qL4eUTK3lNOVqVG6Hj1I0EHm0fLijf
	 5IscTsCplGsdddbROx031ChSoYmh5eeZSzH2OrY6+roHUNhHw/TXiN8RsOe5Pyg2KI8Mj
	 vKLLvL1Qyxrq7b/8mOMjNgkpucs5eTkfQjsi0gfhnEAQ4c5gS1YQJkpjF5i2qJkmYKdCA
	 tWbiYxQiDABF0zRz1ShEEgZyT6P54ypA3YrW4rpDK0lri1RvXJ68w5FC8Qj3Avupzj574
	 1dQDOLl9GtFwgDKiKpN4g2PVnZEMCSVT/mAEGQCLx3ua+C50pBWWC7SCEKR5YLD4SJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083310;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=tvY8IHBV0tomXUALAthH3XxC4Tnj9T0mHJq5LMQTPjc=;
	b=M17mydEWuztsKrTgAo4IO0DuXCLhM5WIWmqEFPjEsfpsggkphhPNaF5QqBL7RC/gQ4/B
	 taXfnCi5XR/6NhnlzwUHblXn7ddJc0cKnPUrq6+pw9SnA6xgjxrcuhvnhPTGFQ2rGJcpT
	 cwN4eMCwpbfka3Jb/yDaPoWFbIzeIFqb9LPL4DVoueoXptOUhWyR6Z1zb4sIAfVegCoPF
	 ttwMJGr/Yay7uOKP7euFSYE2u+4znE6PPEIYeKpGjiyDQUSmGhUtxzuI6FJglqTsxGsqq
	 48ZCwN0TGGZhU1kKBYrTSKbQ0KU1MvgH9xMD/KB8g+xQshESMS4SBwFBnidtCySy3/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ftxweu19;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
Received: from sender6-pp-f119.zoho.com (sender6-pp-f119.zoho.com [165.173.180.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0D5606A31A;
	Thu, 24 Dec 2026 03:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F0D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=ftxweu19
ARC-Seal: i=1; a=rsa-sha256; t=1798083277; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=AEGKXZdFBzyof2bRjlEJmioASoKIjZJzLruGQBMKQY66Xn5N98WPUloG1KSwv6RLvvmX5OIEvV/Bo0P9omJduDZqjILk21R+jSrqlNz+Eo2fX4NRjG6ZW2msNJdGGR9Ql7vzu0kflXZMO0ktRJlT7+h5TkjIjYi+IIBVUalgFuw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798083277; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tvY8IHBV0tomXUALAthH3XxC4Tnj9T0mHJq5LMQTPjc=; 
	b=TYkX42Vgs9wT/kkeYa+Aq811aBGNztzG+0/fET5qyfpmx1ed41cNJ/O3ERa/Ol7DpfFxF8rYAR3ZfVhylnnKD0U8YNsa6LAX4A0SwR2f7sef6ohZbBNmzSgaxVXt0sYalCSZldHkWw6vh/NnuU4INcbgVmLMn/cHyVgK+bpNa68=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=ftxweu19JP5TaczWl+v1oRvHuGPM+zdctC1zR3Yrxsz1RFL8NcrwX8FdTRy6GIPaiExRx1XHyCW/Ds+s8ftMGgVuZUyMRCWGzpQkypQV/U2iD8nWp21X6+kS4jWx99La2OLBhEkzFS0pztqDnXSd0gx2fXmgBLZ3U5H1oOd96BM=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=tvY8IHBV0tomXUALAthH3XxC4Tnj9T0mHJq5LMQTPjc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798083276334239.75743938643086;
	Wed, 23 Dec 2026 19:34:36 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] HID: hp: Add support for HyperX Cloud Alpha Wireless
Date: Wed, 23 Dec 2026 19:34:18 -0800
Message-ID: <20261224033418.3235929-5-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224033418.3235929-1-brian@bmak.me>
References: <20261224033418.3235929-1-brian@bmak.me>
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
only canceling it. If the device cannot be reset on resume, the driver
is not resumed, so keep track of whether the poll is disabled.

[1] https://github.com/Sapd/HeadsetControl
[2] https://github.com/IllicitFrog/HyerpxAlpha

Signed-off-by: Brian Mak <brian@bmak.me>
---
 drivers/hid/hid-hp.c  | 67 ++++++++++++++++++++++++++++++++++++-------
 drivers/hid/hid-ids.h |  1 +
 2 files changed, 58 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
index fe62e4ff4045..d8ef2bfd0545 100644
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
@@ -23,12 +23,18 @@
 
 #define HYPERX_PREFIX "HP, Inc "
 
+/* Does not send its battery on connect, and only answers while connected */
+#define HP_HEADSET_POLL_CONNECTED BIT(0)
+
 /* Index into hp_headset_infos, used as driver_data */
 enum hp_headset_model {
 	HYPERX_CLOUD_III_WIRELESS,	/* default for IDs added through new_id */
+	HYPERX_CLOUD_ALPHA_WIRELESS,
 };
 
 struct hp_headset_info {
+	unsigned long flags;
+
 	/* Start of every report, including the report ID */
 	u8 header[2];
 	u8 header_len;
@@ -62,6 +68,19 @@ static const struct hp_headset_info hp_headset_infos[] = {
 		.connected_value = 1,
 		.battery_level_offset = 2,
 	},
+	[HYPERX_CLOUD_ALPHA_WIRELESS] = {
+		.flags = HP_HEADSET_POLL_CONNECTED,
+		.header = { 0x21, 0xbb },
+		.header_len = 2,
+		.report_size = 31,
+		.get_connected = 0x03,
+		.get_battery = 0x0b,
+		.get_charging = 0x0c,
+		.connected_event = 0x24,
+		.battery_event = 0x25,
+		.charging_event = 0x26,
+		.connected_value = 2,
+	},
 };
 
 struct hp_headset_device {
@@ -77,6 +96,7 @@ struct hp_headset_device {
 	bool is_connected;
 
 	struct delayed_work poll_work;
+	bool poll_disabled;	/* for suspend and resume */
 	struct work_struct battery_work;
 };
 
@@ -174,11 +194,20 @@ static void hp_headset_poll_work(struct work_struct *work)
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
@@ -308,13 +337,18 @@ hp_headset_parse_connected_event(struct hp_headset_device *drvdata, const u8 *va
 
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
@@ -455,7 +489,14 @@ static int hp_suspend(struct hid_device *hdev, pm_message_t message)
 	if (!drvdata)
 		return 0;
 
-	cancel_delayed_work_sync(&drvdata->poll_work);
+	/*
+	 * Reports can still arrive, and a new connection would queue it again.
+	 * It is still disabled if the last resume failed to reset the device.
+	 */
+	if (!drvdata->poll_disabled) {
+		disable_delayed_work_sync(&drvdata->poll_work);
+		drvdata->poll_disabled = true;
+	}
 
 	return 0;
 }
@@ -467,6 +508,10 @@ static int hp_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return 0;
 
+	if (drvdata->poll_disabled) {
+		enable_delayed_work(&drvdata->poll_work);
+		drvdata->poll_disabled = false;
+	}
 	schedule_delayed_work(&drvdata->poll_work, 0);
 
 	return 0;
@@ -475,6 +520,8 @@ static int hp_resume(struct hid_device *hdev)
 static const struct hid_device_id hp_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WIRELESS),
 	  .driver_data = HYPERX_CLOUD_III_WIRELESS },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_ALPHA_WIRELESS),
+	  .driver_data = HYPERX_CLOUD_ALPHA_WIRELESS },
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

