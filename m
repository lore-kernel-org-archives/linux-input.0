Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798304780;
	b=yNqewcvmbH9QNQSZQp51shFXxCC7mlEYdubGizqNekYYvHvmLMFP6xGn5ICZIUhT6/h+
	 WP4BAZlofbWj50lDXtnxVXqgVcQUA0OVZu4gLSIuZHg3YBpcH0VSGL4KLe6DqjONUuQpT
	 CwPjBlAxd+Uh4jFxLr+G3OXeIPSlI64ac8mexBXkhGcIBJrScjs+S4jNRy8I+w4w2x1jR
	 DVwzZAWA6sc/FaiWw2hNNfZk8jE/v/yeVOV0/WLlMztOeOrkzeNC5c5s5WxMM/AmHGs2b
	 8H83DD1ndLnyO+O4k6etUpFL/c7/zXi5oTcAQZ835qYBFx2xUCcE+HOtIb+EQagav4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HgNApRhlU+dQ0tIJIH7+ujq+LK/JeZk8K8wc+1PMIhI=;
	b=4wTRoatkrcC1Raeopuv49cKFBOXvpkBj2U7c1AphzLy3WveSDklv0sAnaCTfqL6jcf+E
	 HmKup8/b+3q8ZN/wt6z72BZw1N2IE5XKwPDHIC1wOxSDThJ3CQbEJ0wjzVh8e49VJSuHG
	 u3oapWurCqGn2AOSAP6h+WHIx/ZWOxOZLkKlG1pP/EiwcPwZSyEeNZ4snlQAV7Jxz8rH6
	 eDJglfQwQWi6i5zbezkl+jjreILCbJmOwcRGSQUjVcvd5WQnYcHTrwPgp7StUWDl9AQiY
	 LL/oBxPyMeTdV03hDiF+mbZhfu8iU0FXeZYXeQ26AqcP5NcoH59T2FlzSBA70bL/UVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLvU4IcP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DB7606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 17:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLvU4IcP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798304779;
	b=Hh7M4RtAHdBxDWgOMCdnn3XFOc4rg1GOrvTgeo2+s03sUvpTk21+1aqpbRNEy8iJWJuW
	 rLISpf8sUfy5STPXVYjAHnm2ISwB+a9jQc4Am0HDHAmv9n/UAQQ8nI48A/5BgLy9TJrgN
	 Edxuhi74ZcB427VRmtaqrcsIHF1KEZ2uFfQ1COTyGpbcuvqe3g3j2MuKVhC/i/0rw0nXA
	 5F8vy0CXxMm7x+mQ2MC9lZiEYlDkXdZII0TXDS9eOkUFg1TAaQKqyJmFYd3tkmRAxAybd
	 PBQqZYj+Gv97y/0tgBrx1aKCnSaMSaE+j2OsfIoaW0Vc4nYmHjp/9jT6OU1dGEgV/HA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798304779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HgNApRhlU+dQ0tIJIH7+ujq+LK/JeZk8K8wc+1PMIhI=;
	b=2Q/jK+LewOViDsDqNWua3vcqa0FOW8mT21eDfQFCwMTTN3NqETAEYolJPleHdcuka/LH
	 X+7Kjsc7kq3ZXJqvjxF6NKEIiGDa27dnMz+gSGnRqKe1nwBuTvQ/FK03IRZ1q3ibhppup
	 pQctvOVWrH387UcCF3xWIu91h/QQQ3ma7NWHhSvR/4EwK13NQer+ie+jd4xyGpq808LFl
	 xSYNJHjQ6obAEliGNoe27MW+fmCkKbDrOPCpi+pdzJXKpm8pCXNW/z0uBLhesCdXjV6LZ
	 +Hm7cT5RSwrZNFVayRrHEQ36DPk+Jixzt//GdGSHiJc5ZKVdWXszsZK+TwuGK+vp35g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B565E1F000D9;
	Sat, 26 Dec 2026 17:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798304779;
	bh=HgNApRhlU+dQ0tIJIH7+ujq+LK/JeZk8K8wc+1PMIhI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=iLvU4IcPmASbEjb68X9TfD6Po60jWkLEzLT20fPhLKbQblVTHD5uM2rcSSweSYZ1n
	 vMwTCCk3MMqzUJw+NfTg/3zFvR8Uk1OHPX+HynBMGdhojJ4MmmzvncQQzj7UvRvN7A
	 0bkyT0n0l6+I4LQF29tbJbARJ6vAA67HQUIKfgFRICddh9lQzf1p7eKr5Ch+tHmWQk
	 HkC3iAbQHl76mwzzrpEudap81S2YB269/IDIbBRtx0gJgfh49WryPc/f3sZYsriW8B
	 yk4S/2Xch5zad/1CUhQMC2euUdXWd5yHwULhCrDvLO1M5adnTPCeiWAbNSeBpyB3yt
	 YEF9C/B/rhshg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 311D657D89;
	Sat, 26 Dec 2026 17:06:18 +0000 (UTC)
From: Nomophobia via B4 Relay <devnull+contact.nomoworx.com@kernel.org>
Date: Sat, 26 Dec 2026 19:06:14 +0200
Subject: [PATCH] HID: logitech-headset: add support for Logitech G325
 LIGHTSPEED
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-logitech-g325-v1-1-8e16bf170248@nomoworx.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDVpp0G4ilhQo0YEaRFJ4+6K5
 Vv8H8CTY/JQJQEcnex5XSJUmoAZ28WS4D4aUGKuEHMxr5Z3MqOwGjMxqKzQnZSEpYbYbI4Gvr5
 f3fz2RzeR2d8J3PcDoUc4A3EAAAA=
X-Change-ID: 20261226-logitech-g325-f1573b00e293
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>, 
 =?utf-8?q?M=C3=A9ven_Car?= <meven@kde.org>, linux-input@vger.kernel.org, 
 Nomophobia <contact@nomoworx.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798304777; l=9545;
 i=contact@nomoworx.com; s=20261226; h=from:subject:message-id;
 bh=T5vMXoVwW0F4zrgE0KaD3VjAgFAXPZ3oPFDIIXv0DRc=;
 b=i2tZpoyEh8k0Z5nNjgp2Oh7QSASW665ivK2f55Rw524p1F8xzxq7gXvLHqe8E2yU0LUkLLIyg
 PiaNKgNKF04A7IRwwvVRIsdPgkbPkZb8Uv+BtQ7ImGj8YxT0Knzjc3N
X-Developer-Key: i=contact@nomoworx.com; a=ed25519;
 pk=hQvTQc7WNSrJe3vY0txgvhr+orcqicepfVlWPN4L5S4=
X-Endpoint-Received: by B4 Relay for contact@nomoworx.com/20261226 with
 auth_id=1999
X-Original-From: Nomophobia <contact@nomoworx.com>
Reply-To: contact@nomoworx.com
Content-Transfer-Encoding: 7bit

From: Nomophobia <contact@nomoworx.com>

Add battery reporting support for the Logitech G325 LIGHTSPEED wireless
headset receiver (046d:0b21).

The G325 uses the same 64-byte vendor collection protocol on usage page
0xffa0 as the PRO X 2 LIGHTSPEED, with report ID 0x50 followed by a 0x23
prefix byte, battery tag 0x07, displayed percentage at byte 12, charging
state at byte 13 (including 0x03 for full), and power state at byte 7.

Parameterize the frame layout via a per-device protocol descriptor so the
existing PRO X 2 LIGHTSPEED handling remains unchanged and new variants
can be added cleanly.

Tested on physical Logitech G325 LIGHTSPEED hardware (046d:0b21): verified
battery percentage, discharging/charging/full transitions, power on/off
events, and media keys with UPower and KDE Plasma.

Signed-off-by: Nomophobia <contact@nomoworx.com>
---
Companion systemd hwdb PR to tag 046d:0b21 with SOUND_FORM_FACTOR=headset:
https://github.com/systemd/systemd/pull/45641

Tooling note: an AI coding assistant was used to help draft the patch and
commit message; protocol framing was captured and verified on physical
Logitech G325 LIGHTSPEED hardware, and all changes were reviewed and tested
by the author.
---
 drivers/hid/hid-ids.h              |   1 +
 drivers/hid/hid-logitech-headset.c | 118 ++++++++++++++++++++++++++-----------
 2 files changed, 83 insertions(+), 36 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..b76944a83 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -955,6 +955,7 @@
 #define USB_DEVICE_ID_LOGITECH_Z_10_SPK	0x0a07
 #define USB_DEVICE_ID_LOGITECH_AUDIOHUB 0x0a0e
 #define USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED	0x0af7
+#define USB_DEVICE_ID_LOGITECH_G325_LIGHTSPEED		0x0b21
 #define USB_DEVICE_ID_LOGITECH_T651	0xb00c
 #define USB_DEVICE_ID_LOGITECH_DINOVO_EDGE_KBD	0xb309
 #define USB_DEVICE_ID_LOGITECH_CASA_TOUCHPAD	0xbb00
diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitech-headset.c
index 07261688a..0ae036832 100644
--- a/drivers/hid/hid-logitech-headset.c
+++ b/drivers/hid/hid-logitech-headset.c
@@ -18,47 +18,76 @@
 /*
  * The receiver carries a consumer collection for the media keys and two vendor
  * collections. The battery answers on usage page 0xffa0, which exchanges fixed
- * size frames on report 0x51. One request is enough, there is no handshake.
+ * size frames. One request is enough, there is no handshake.
  */
-#define LOGI_HEADSET_REPORT_ID		0x51
 #define LOGI_HEADSET_FRAME_SIZE		64
 
-/* Every frame names its kind in the second byte. */
+/* Every frame names its kind at proto->kind_offset. */
 #define LOGI_HEADSET_KIND_ACK		0x03
 #define LOGI_HEADSET_KIND_POWER		0x05
 #define LOGI_HEADSET_KIND_BATTERY	0x0b
 
-/* Offsets into a battery frame, which carries a tag of its own. */
-#define LOGI_HEADSET_BATTERY_TAG	8
-#define LOGI_HEADSET_BATTERY_TAG_VALUE	0x04
-#define LOGI_HEADSET_BATTERY_LEVEL	10
-#define LOGI_HEADSET_BATTERY_STATE	12
 #define LOGI_HEADSET_STATE_CHARGING	0x02
-
-/*
- * A power frame carries zero here when the headset was switched off, and
- * non-zero when it came on.
- */
-#define LOGI_HEADSET_POWER_STATE	6
+#define LOGI_HEADSET_STATE_FULL		0x03
 
 #define LOGI_HEADSET_POLL_INTERVAL	(120 * HZ)
 
 /* Wait between a power-on event and the request, so the radio link settles. */
 #define LOGI_HEADSET_WAKE_DELAY		HZ
 
-static const u8 logi_headset_battery_request[] = {
-	LOGI_HEADSET_REPORT_ID, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x04, 0x0a
+struct logi_headset_protocol {
+	u8 report_id;
+	u8 prefix;		/* second header byte, or 0 if unused */
+	u8 kind_offset;
+	u8 battery_tag_offset;
+	u8 battery_tag;
+	u8 battery_level_offset;
+	u8 battery_state_offset;
+	u8 power_state_offset;
+	u8 request_len;
+	u8 request[12];
+};
+
+static const struct logi_headset_protocol logi_pro_x_2_protocol = {
+	.report_id = 0x51,
+	.kind_offset = 1,
+	.battery_tag_offset = 8,
+	.battery_tag = 0x04,
+	.battery_level_offset = 10,
+	.battery_state_offset = 12,
+	.power_state_offset = 6,
+	.request_len = 10,
+	.request = {
+		0x51, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x04, 0x0a,
+	},
+};
+
+static const struct logi_headset_protocol logi_g325_protocol = {
+	.report_id = 0x50,
+	.prefix = 0x23,
+	.kind_offset = 2,
+	.battery_tag_offset = 9,
+	.battery_tag = 0x07,
+	.battery_level_offset = 12,
+	.battery_state_offset = 13,
+	.power_state_offset = 7,
+	.request_len = 11,
+	.request = {
+		0x50, 0x23, 0x0b, 0x00, 0x03, 0x1a, 0x00, 0x03,
+		0x00, 0x07, 0x0a,
+	},
 };
 
 struct logi_headset {
 	struct hid_device *hdev;
+	const struct logi_headset_protocol *proto;
 	struct power_supply *battery;
 	struct power_supply_desc desc;
 	struct delayed_work poll;
 	spinlock_t lock;	/* guards the values below */
 	int capacity;
-	bool charging;
-	bool present;		/* capacity and charging hold a reading from the headset */
+	int status;
+	bool present;		/* capacity and status hold a reading from the headset */
 	bool wake_queued;	/* a power-on event moved the next request forward */
 	bool removing;		/* power events no longer queue a request */
 };
@@ -87,12 +116,8 @@ static int logi_headset_get_property(struct power_supply *psy,
 		val->intval = headset->present;
 		break;
 	case POWER_SUPPLY_PROP_STATUS:
-		if (!headset->present)
-			val->intval = POWER_SUPPLY_STATUS_UNKNOWN;
-		else if (headset->charging)
-			val->intval = POWER_SUPPLY_STATUS_CHARGING;
-		else
-			val->intval = POWER_SUPPLY_STATUS_DISCHARGING;
+		val->intval = headset->present ? headset->status :
+			      POWER_SUPPLY_STATUS_UNKNOWN;
 		break;
 	case POWER_SUPPLY_PROP_CAPACITY:
 		if (headset->present)
@@ -133,6 +158,7 @@ static int logi_headset_get_property(struct power_supply *psy,
 
 static int logi_headset_ask(struct logi_headset *headset)
 {
+	const struct logi_headset_protocol *proto = headset->proto;
 	u8 *frame;
 	int ret;
 
@@ -140,8 +166,7 @@ static int logi_headset_ask(struct logi_headset *headset)
 	if (!frame)
 		return -ENOMEM;
 
-	memcpy(frame, logi_headset_battery_request,
-	       sizeof(logi_headset_battery_request));
+	memcpy(frame, proto->request, proto->request_len);
 
 	/* Same fallback as hidraw, for a device without an interrupt out endpoint. */
 	ret = hid_hw_output_report(headset->hdev, frame, LOGI_HEADSET_FRAME_SIZE);
@@ -172,31 +197,46 @@ static void logi_headset_poll(struct work_struct *work)
 	queue_delayed_work(system_dfl_wq, &headset->poll, LOGI_HEADSET_POLL_INTERVAL);
 }
 
+static int logi_headset_map_status(u8 state)
+{
+	switch (state) {
+	case LOGI_HEADSET_STATE_CHARGING:
+		return POWER_SUPPLY_STATUS_CHARGING;
+	case LOGI_HEADSET_STATE_FULL:
+		return POWER_SUPPLY_STATUS_FULL;
+	default:
+		return POWER_SUPPLY_STATUS_DISCHARGING;
+	}
+}
+
 static int logi_headset_raw_event(struct hid_device *hdev,
 				  struct hid_report *report, u8 *data, int size)
 {
 	struct logi_headset *headset = hid_get_drvdata(hdev);
+	const struct logi_headset_protocol *proto = headset->proto;
 	unsigned long flags;
 	bool changed = false;
 
-	if (size <= LOGI_HEADSET_BATTERY_STATE ||
-	    data[0] != LOGI_HEADSET_REPORT_ID)
+	if (size <= proto->battery_state_offset ||
+	    data[0] != proto->report_id ||
+	    (proto->prefix && data[1] != proto->prefix))
 		return 0;
 
 	spin_lock_irqsave(&headset->lock, flags);
-	switch (data[1]) {
+	switch (data[proto->kind_offset]) {
 	case LOGI_HEADSET_KIND_BATTERY:
-		if (data[LOGI_HEADSET_BATTERY_TAG] == LOGI_HEADSET_BATTERY_TAG_VALUE &&
-		    data[LOGI_HEADSET_BATTERY_LEVEL] <= 100) {
-			headset->capacity = data[LOGI_HEADSET_BATTERY_LEVEL];
-			headset->charging = data[LOGI_HEADSET_BATTERY_STATE] ==
-					    LOGI_HEADSET_STATE_CHARGING;
+		if (data[proto->battery_tag_offset] == proto->battery_tag &&
+		    data[proto->battery_level_offset] <= 100) {
+			u8 state = data[proto->battery_state_offset];
+
+			headset->capacity = data[proto->battery_level_offset];
+			headset->status = logi_headset_map_status(state);
 			headset->present = true;
 			changed = true;
 		}
 		break;
 	case LOGI_HEADSET_KIND_POWER:
-		if (data[LOGI_HEADSET_POWER_STATE] == 0x00) {
+		if (data[proto->power_state_offset] == 0x00) {
 			if (headset->present) {
 				headset->present = false;
 				changed = true;
@@ -238,6 +278,8 @@ static int logi_headset_probe(struct hid_device *hdev,
 		return -ENOMEM;
 
 	headset->hdev = hdev;
+	headset->proto = (const struct logi_headset_protocol *)id->driver_data;
+	headset->status = POWER_SUPPLY_STATUS_UNKNOWN;
 	spin_lock_init(&headset->lock);
 	INIT_DELAYED_WORK(&headset->poll, logi_headset_poll);
 	hid_set_drvdata(hdev, headset);
@@ -300,7 +342,11 @@ static void logi_headset_remove(struct hid_device *hdev)
 
 static const struct hid_device_id logi_headset_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
-			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED) },
+			 USB_DEVICE_ID_LOGITECH_G325_LIGHTSPEED),
+	  .driver_data = (kernel_ulong_t)&logi_g325_protocol },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
+			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED),
+	  .driver_data = (kernel_ulong_t)&logi_pro_x_2_protocol },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, logi_headset_devices);

---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261226-logitech-g325-f1573b00e293

Best regards,
--  
Nomophobia <contact@nomoworx.com>


