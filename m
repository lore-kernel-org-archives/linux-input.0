Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798054593;
	b=yFtWe/ZEPuwSvp0XnJ9T7MOHRhy1jEBGxSHzRMMVs0Sej854IDFWoSr1BiWaMT7uKkqa
	 7fjLj8hwfaxUpx/9hkkuhiuUX8wl+meNZmZKeW4cMbH9o5Do8RczujLuKVCOOyNa0DAyr
	 YAelUWcVMgDUw8IhPhF3jnGCQDce6nZDQUnZrHHLef/yFFcbb+nXY/U8cBCDWdJwhHnk0
	 K6+r2PtJfvKSLH/1SVrXJjKNJe1X1vZhmNSjokcTGHZksrS8z/oWDmEa4+2vfkCYydKNX
	 liDoKGFV6f0KjzKKVuv4hbYT9z0Umzodm58/qOoxhZ4GL8ktLv8P2XQo44ngZzrw77w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054593;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fJWY2ctK6h7YZ8fEiNpv48rfGCLa3TFtbhuh69+FDZ8=;
	b=JvoSY3uAqBoabiNaoRpK1LqnOVEYPoiaS3M2liy5csuWNxIQxpaEQ6aIfcX3f5YkeQ2c
	 fIeY4Y6KFiIIMcxTOy1A2ycpV30Pwyei1z5dpNCQEo3VS/T8phpqM/tjQUASnJZowXvFs
	 VYh6nwTEgwkYx3kkkcBPZoSvgVpUmrDaGoPGgdyMm5C3NNy13Z/1DYO3f7RnAslW1j9Ik
	 cL8AljU+TYw5IWYT2RPspFxzFhdi+FhsVd5JRp473z5QhNSCsJ2sJ6Pd40mmy099nO1OX
	 u+icllPMVyUSGLokpawfeIgN4n/5NpoAxm+NJqEXKXYBhSbD4g2F+22VAUHgkvkabuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yuj9xJJz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 996B1606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 19:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yuj9xJJz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798054593;
	b=hC8uUsMKPMikkiJUvcGqt/1MOWlomGkX+/rFluDWhBJMH0ftaBTUucTAl92o/Fd3RBet
	 JoeX0UXvBJA6Fang2RPaE34j/0zxzeey931/lt4GmPXmZ8QvZzx5RxZxnej6/aFAAOFI5
	 4pI1/w1lyImidO319DERJrZmXyJHRHCT+eIRVHh/P+W2Re/Bjm3VpGGLSGwtH/eOmqvBi
	 5PTy0Irft/NrmyPPr0Y8627mX6t3fhVuNlYRWXyx+XuvUkUOigVZJz59lpmqu7B0fBJOs
	 RUFzynEGyDfinbfenKRrdJjdbygmcim09pEz/g7HRRwR6JwaWIxTqHx8BdFBpT/nxzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798054593;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fJWY2ctK6h7YZ8fEiNpv48rfGCLa3TFtbhuh69+FDZ8=;
	b=2tHMHoC5+bjgrBNeAFv6eMbjorNFfQTkVi7/bw/50eFIyvd1xsHkdaOh+pPvPpSsQUp/
	 BQOMtQS7sNje9b7Uj1UwgVLV8y6q5CONGwr2U3mIqiPgZsltfvUiztVRwt6pLEIwleMuA
	 QHEnO7CW8iF1b226eZ6XVR8/nLcwuXdqslZfiD4ZDOZJtuV4Sij8liCd0XCUnBWTrRPP1
	 /jcMcQN2UhuVcHem7YPzl6l6SaoYXQDsUcEqwHLSwAGafFxtD9GRwsUFVe7JXbl+B2ieI
	 ckEKzUd8uqCTsn6vaqvw6B0tpMMuxaSA0zbF56nMBLVZ+QCSw36OaxSjQX7d3l6zsIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 761431F000D9;
	Wed, 23 Dec 2026 19:36:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798054593;
	bh=fJWY2ctK6h7YZ8fEiNpv48rfGCLa3TFtbhuh69+FDZ8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Yuj9xJJzsetfdp9FeZMTznjj3S6IUXlLULP31TKMQ/fLYRrArzQVI6VXVEc2ceEe/
	 lZKijz/ALQjBrOiRk75imNrYNHB2Z1xFx9PJYUDF7W0SxK7e3YDBXZjmTuaIcsiEiH
	 QN45KiTUzNr9dy2WFMvk4in7j4K7jvQ8QBJP832lrXEsG8wgOo6SAzTpixth7vpUjl
	 THTJgHf6CdGDbld00vmCjwfFAIy4aEX7gtdSNyaFUBFXMkMfSz+FsWe7IRsk2/QDg/
	 t1AFR+MtZRGrs20+hTbcKeh6B7BjO+dLUW71ISUJEsJVgemxhDwzXVVROZrTyD1oI2
	 IGTcdonRtLDhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D46DA57109;
	Wed, 23 Dec 2026 19:36:31 +0000 (UTC)
From: Michael Neys via B4 Relay <devnull+michael.neys.be@kernel.org>
Date: Wed, 23 Dec 2026 20:36:30 +0100
Subject: [PATCH] HID: logitech-headset: add the PRO X3 LIGHTSPEED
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
Message-Id: <20261223-pro-x3-v1-1-91a34d86822c@neys.be>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNj3YKifN0KY920FHNDs9Qks0RLk1QloOKCotS0zAqwQdGxEH5xaVJ
 WanIJSLdSbS0AjAk4i2oAAAA=
X-Change-ID: 20261223-pro-x3-fd716eb6a94e
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>
Cc: =?utf-8?q?M=C3=A9ven_Car?= <meven@kde.org>, linux-input@vger.kernel.org, 
 Michael Neys <michael@neys.be>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798054591; l=6977;
 i=michael@neys.be; s=20261223; h=from:subject:message-id;
 bh=wytK1umSDHFoh9m0gT+NLAfVEEexXEVJSgD4JdrqYnA=;
 b=zQh+17jF2JziEqcSjYr3NLmvd9JQ+ynorZDH+DlmbOCxmaykU6k5OQ/4JUeSPKoT2xKiOmmts
 fpiO/4XIRcWAKbwxu6wJt09pgKFlqjym1GvWsKK2ZB2Ubk9gBRyeH6+
X-Developer-Key: i=michael@neys.be; a=ed25519;
 pk=KiGBRgCDl43pn82WkyYjXI9pXJOfxW1eSyj6dlv4lAc=
X-Endpoint-Received: by B4 Relay for michael@neys.be/20261223 with
 auth_id=1982
X-Original-From: Michael Neys <michael@neys.be>
Reply-To: michael@neys.be
Content-Transfer-Encoding: 7bit

From: Michael Neys <michael@neys.be>

The PRO X3 LIGHTSPEED receiver speaks the same vendor protocol as the
PRO X 2, but on report 0x50 instead of 0x51. Report 0x50 carries the
address of the headset in the second byte, so every field after it
moves along by one byte. The battery feature also sits at index 5
instead of 4 on this headset.

Describe each model with its battery request, the size of the extra
header and the battery feature index, and pass it in driver_data. The
PRO X 2 keeps the request and offsets it had.

On the PRO X3 the headset answers at address 0x23:

  request:   50 23 08 00 03 1a 00 03 00 05 0a
  reply:     50 23 0b 00 03 10 00 06 00 05 0a 64 64 00
  power off: 50 23 05 00 03 00 00 00
  power on:  50 23 05 00 03 00 00 01

The power frames follow the same one byte shift, so the existing
power handling works unchanged.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Michael Neys <michael@neys.be>
---
 drivers/hid/hid-ids.h              |  1 +
 drivers/hid/hid-logitech-headset.c | 62 +++++++++++++++++++++++++++++++-------
 2 files changed, 52 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 9134e3ef7..f629cb585 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -955,6 +955,7 @@
 #define USB_DEVICE_ID_LOGITECH_Z_10_SPK	0x0a07
 #define USB_DEVICE_ID_LOGITECH_AUDIOHUB 0x0a0e
 #define USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED	0x0af7
+#define USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED	0x0b45
 #define USB_DEVICE_ID_LOGITECH_T651	0xb00c
 #define USB_DEVICE_ID_LOGITECH_DINOVO_EDGE_KBD	0xb309
 #define USB_DEVICE_ID_LOGITECH_CASA_TOUCHPAD	0xbb00
diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitech-headset.c
index 07261688a..8092d5d87 100644
--- a/drivers/hid/hid-logitech-headset.c
+++ b/drivers/hid/hid-logitech-headset.c
@@ -19,8 +19,11 @@
  * The receiver carries a consumer collection for the media keys and two vendor
  * collections. The battery answers on usage page 0xffa0, which exchanges fixed
  * size frames on report 0x51. One request is enough, there is no handshake.
+ *
+ * Newer receivers use report 0x50 instead, which carries the address of the
+ * headset in the second byte. Everything after it moves along by one byte, so
+ * the offsets below are for report 0x51 and a model adds its own header size.
  */
-#define LOGI_HEADSET_REPORT_ID		0x51
 #define LOGI_HEADSET_FRAME_SIZE		64
 
 /* Every frame names its kind in the second byte. */
@@ -28,9 +31,11 @@
 #define LOGI_HEADSET_KIND_POWER		0x05
 #define LOGI_HEADSET_KIND_BATTERY	0x0b
 
-/* Offsets into a battery frame, which carries a tag of its own. */
+/*
+ * Offsets into a battery frame, which carries a tag of its own: the index of
+ * the battery feature on the headset.
+ */
 #define LOGI_HEADSET_BATTERY_TAG	8
-#define LOGI_HEADSET_BATTERY_TAG_VALUE	0x04
 #define LOGI_HEADSET_BATTERY_LEVEL	10
 #define LOGI_HEADSET_BATTERY_STATE	12
 #define LOGI_HEADSET_STATE_CHARGING	0x02
@@ -46,12 +51,39 @@
 /* Wait between a power-on event and the request, so the radio link settles. */
 #define LOGI_HEADSET_WAKE_DELAY		HZ
 
-static const u8 logi_headset_battery_request[] = {
-	LOGI_HEADSET_REPORT_ID, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x04, 0x0a
+struct logi_headset_model {
+	const u8 *request;	/* the battery request; its first byte is the report ID */
+	size_t request_len;
+	u8 offset;		/* header bytes in front of the report 0x51 layout */
+	u8 battery_tag;
+};
+
+static const u8 logi_headset_pro_x_2_request[] = {
+	0x51, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x04, 0x0a
+};
+
+static const struct logi_headset_model logi_headset_pro_x_2 = {
+	.request = logi_headset_pro_x_2_request,
+	.request_len = sizeof(logi_headset_pro_x_2_request),
+	.offset = 0,
+	.battery_tag = 0x04,
+};
+
+/* Report 0x50, headset at address 0x23, battery feature at index 5. */
+static const u8 logi_headset_pro_x3_request[] = {
+	0x50, 0x23, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x05, 0x0a
+};
+
+static const struct logi_headset_model logi_headset_pro_x3 = {
+	.request = logi_headset_pro_x3_request,
+	.request_len = sizeof(logi_headset_pro_x3_request),
+	.offset = 1,
+	.battery_tag = 0x05,
 };
 
 struct logi_headset {
 	struct hid_device *hdev;
+	const struct logi_headset_model *model;
 	struct power_supply *battery;
 	struct power_supply_desc desc;
 	struct delayed_work poll;
@@ -140,8 +172,7 @@ static int logi_headset_ask(struct logi_headset *headset)
 	if (!frame)
 		return -ENOMEM;
 
-	memcpy(frame, logi_headset_battery_request,
-	       sizeof(logi_headset_battery_request));
+	memcpy(frame, headset->model->request, headset->model->request_len);
 
 	/* Same fallback as hidraw, for a device without an interrupt out endpoint. */
 	ret = hid_hw_output_report(headset->hdev, frame, LOGI_HEADSET_FRAME_SIZE);
@@ -176,17 +207,21 @@ static int logi_headset_raw_event(struct hid_device *hdev,
 				  struct hid_report *report, u8 *data, int size)
 {
 	struct logi_headset *headset = hid_get_drvdata(hdev);
+	const struct logi_headset_model *model = headset->model;
 	unsigned long flags;
 	bool changed = false;
 
-	if (size <= LOGI_HEADSET_BATTERY_STATE ||
-	    data[0] != LOGI_HEADSET_REPORT_ID)
+	if (size <= LOGI_HEADSET_BATTERY_STATE + model->offset ||
+	    data[0] != model->request[0])
 		return 0;
 
+	/* From here on, the offsets are the same for every model. */
+	data += model->offset;
+
 	spin_lock_irqsave(&headset->lock, flags);
 	switch (data[1]) {
 	case LOGI_HEADSET_KIND_BATTERY:
-		if (data[LOGI_HEADSET_BATTERY_TAG] == LOGI_HEADSET_BATTERY_TAG_VALUE &&
+		if (data[LOGI_HEADSET_BATTERY_TAG] == model->battery_tag &&
 		    data[LOGI_HEADSET_BATTERY_LEVEL] <= 100) {
 			headset->capacity = data[LOGI_HEADSET_BATTERY_LEVEL];
 			headset->charging = data[LOGI_HEADSET_BATTERY_STATE] ==
@@ -238,6 +273,7 @@ static int logi_headset_probe(struct hid_device *hdev,
 		return -ENOMEM;
 
 	headset->hdev = hdev;
+	headset->model = (const struct logi_headset_model *)id->driver_data;
 	spin_lock_init(&headset->lock);
 	INIT_DELAYED_WORK(&headset->poll, logi_headset_poll);
 	hid_set_drvdata(hdev, headset);
@@ -300,7 +336,11 @@ static void logi_headset_remove(struct hid_device *hdev)
 
 static const struct hid_device_id logi_headset_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
-			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED) },
+			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED),
+	  .driver_data = (kernel_ulong_t)&logi_headset_pro_x_2 },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
+			 USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED),
+	  .driver_data = (kernel_ulong_t)&logi_headset_pro_x3 },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, logi_headset_devices);

---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261223-pro-x3-fd716eb6a94e

Best regards,
--  
Michael Neys <michael@neys.be>


