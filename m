Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798149740;
	b=ZhTSDKiV16FaK2vhFcqRtr2tBYoYgzXUsxtkIrxbzhPsGwGUsdZqqgagVXMZGmrYBUin
	 AeMhUk1l6GKluz65fRj+iYseZejcIV9qjuK6bfkDOMM2ZwRSNne2WPsGQxrLL0/R2qn/C
	 EJrEUJS1TQSfFLs4/wq8VdHgjPNEkzymZsffU9AfPcUz3peuk+A4WzkLqbjNSoKgNY/rK
	 x/di0f8Q1d3FAiWR0axnvDYjmbSmWLHZ/AO1wHYKZd1ee6Be2vXUzBquoy1lh5F5+f1vl
	 c309DOn47TEQ0n5n7NUnvlMGsAuPA9WiW4fG3k+GnP+hky1O65hgT1LRmJ9ZpVCVGzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149740;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=44USkqodhYZMLfqeaXrwovK9UHh2MvQfM+wWLf2F+e8=;
	b=mUKJUhNpfslHiuKxj/stYxB7UeuhN6d98WH7I3k08mR6BOHQZiiYwDlVtV5axiVZ//+O
	 wKOiZIjOeplFUT0WVOT85Yr5IuiHhWyz5ooia7LN2jYzfUSotxB6EkzSgXb7C9rLwLiZt
	 jawXmGjr6SFP+W/JIUL8VbtZRKZA+aVJKbSVds5xl7l/pp1tOtVKFCF6CqF4cjnxYtzq+
	 H/vtRbgryGIX6zdh1zWowrzamFxB9u+rvGqKzVZJVbPzdfL+kIXkLm3QNqKKODFxz1C33
	 pj58da2pEQLIAyhB2v6iosUxVHzP8sfWy9BIqcu87d2cgLn0BDiuLinncanXwBscevQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL4Cos6y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F31606A333
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 22:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GL4Cos6y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798149740;
	b=gTcaD0aL/LgnbJpE458iaI0BhrQjeoDWo1c7up1lY7koxz2o27wEDx8SOYpf6zxtbzyU
	 kWv2uwzOjpUlaTeWEMbqDcafxvE7dYqBsQjCYjzrQmtXgTWKpGEX4vl8blheZsB7pXCdD
	 pex0BQXxN2DFv6xJt0xi7ZntfB8PLMrqVRqCQKxotW5y01rWZaX2m5ka6XHi350G6hQ8W
	 xUQrOEAwU8I+ZjgyUDHoa6ycTIdBSjN2YPoNDqwuKsS4eaV4mRAdwjmmBCtTyrmjqAMrp
	 OkICBiQUbse0V+ZELah4f0aBiaaZWNXCzDLLBeKYB/kldWWTxu/iGb/crpjTyAnPLZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798149740;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=44USkqodhYZMLfqeaXrwovK9UHh2MvQfM+wWLf2F+e8=;
	b=cozg5L+f0/mIHDCZkmrhvjb8K9U9ch2ILB9e7H1jcDXpITn3OstykB/Z8CU8fN4Fne3d
	 odsEluNRVXrkcwD8d7HjHlFwHjT787bOQ/V5sQAF3mJAd4pqkdUCI1uMYSjH/SFOtbAHw
	 PqSc+GaiVaoELEyXC6RmsQahI3hGC1Z9FVp+VMEbqH801evh7HYy3A/J0qAhRj8A78eEm
	 RAZkIqA8fFrYVWcjWvDZY1HLnTT8Xcq1sqmcRHx7OzfJLhYrTWR653yU9egNqd7Ppgzl8
	 PUMfSuCsYJhradvRLuLzcfYnqO94q98VuY4XdSJ6YGx+vwUi1s7yGtFG0ttGRMY/mJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B31211F000D9;
	Thu, 24 Dec 2026 22:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149740;
	bh=44USkqodhYZMLfqeaXrwovK9UHh2MvQfM+wWLf2F+e8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=GL4Cos6yluhRBVH6t5yVRY2RA5gcidOQbZcrR1anlOG16HhXU3DLMDJR7nyiztBNc
	 jniuYrBsLiAstA5NfmpsHVreNoPIzvrCmorhZBywAUy6GR6gL3tpIXtkA1gwgh82ZL
	 MBLVyfn/qSZGzC7Hx0Foe7IS2MG6mvglHCys3dOqOVbXOWt+cb/mxHPcaM8/liMI8P
	 77tGHtIUR+wI1U0RPmzNsCjmUJUkM0wju5SXLoZKVhP01xTsfplOafR4pewbGYw0gj
	 7R1vqJ2SfdgQyw2KyXBZE3GNNXUkH5ZAVdLT0LS77xX+tsHFcnR5lO24IaOXiAbmM5
	 2jIWZQgKOvY6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0C216576E3;
	Thu, 24 Dec 2026 22:02:19 +0000 (UTC)
From: Michael Neys via B4 Relay <devnull+michael.neys.be@kernel.org>
Date: Thu, 24 Dec 2026 23:02:01 +0100
Subject: [PATCH v2] HID: logitech-headset: add the PRO X3 LIGHTSPEED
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
Message-Id: <20261224-pro-x3-v2-1-be4bc7b52ed8@neys.be>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNQQ6CMBBFr0JmbY0zkAquuIdhUdpB6gJIBwmEc
 HdbXLp8yfvv7yAcPAs8sh0CL178OESgSwa2N8OLlXeRgW6kkShXUxjVmqvO3VFzq01VMER5Ctz
 59Qw9mx/Lp32zndM6Gb2XeQzb+bRg8v6iCypUFZq8cKUuiWw98CbXlqE5juMLbWSm4KwAAAA=
X-Change-ID: 20261223-pro-x3-fd716eb6a94e
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 =?utf-8?q?Filipe_La=C3=ADns?= <lains@riseup.net>
Cc: =?utf-8?q?M=C3=A9ven_Car?= <meven@kde.org>, linux-input@vger.kernel.org, 
 Michael Neys <michael@neys.be>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798149738; l=8420;
 i=michael@neys.be; s=20261223; h=from:subject:message-id;
 bh=/XjNBl6tOSHcLxLxN4YGxgKLaosWUhvyPBEJBL3G810=;
 b=u9GRZNbG8H6IMWENgN6WtZNb4dX9+c9eRvG4lXyLS1/Za/vh8e3Uh1kKG4omG4Sl/w73azIKS
 RMMWY1Q4xsUDcQZTQcXit8LWSHdvq82E0R5ts0Sdcd6sp32Q/hH5e2M
X-Developer-Key: i=michael@neys.be; a=ed25519;
 pk=KiGBRgCDl43pn82WkyYjXI9pXJOfxW1eSyj6dlv4lAc=
X-Endpoint-Received: by B4 Relay for michael@neys.be/20261223 with
 auth_id=1982
X-Original-From: Michael Neys <michael@neys.be>
Reply-To: michael@neys.be
Content-Transfer-Encoding: 8bit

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
Changes in v2:
- Store a model index in driver_data instead of a pointer, and return
  -ENODEV from probe when there is no model, as suggested by Méven Car
  and Sashiko.
- Compare the whole report 0x50 header, including the headset address,
  in raw_event, as suggested by Méven Car and Sashiko.
- List the PRO X3 LIGHTSPEED in the Kconfig help text.
- Link to v1: https://patch.msgid.link/20261223-pro-x3-v1-1-91a34d86822c@neys.be
---
 drivers/hid/Kconfig                |  1 +
 drivers/hid/hid-ids.h              |  1 +
 drivers/hid/hid-logitech-headset.c | 77 ++++++++++++++++++++++++++++++++------
 3 files changed, 68 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d313681..eb69f2546 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -702,6 +702,7 @@ config HID_LOGITECH_HEADSET
 
 	Supported devices:
 	- PRO X 2 LIGHTSPEED
+	- PRO X3 LIGHTSPEED
 
 config HID_LOGITECH_HIDPP
 	tristate "Logitech HID++ devices support"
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
index 07261688a..6cc1cc820 100644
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
@@ -46,12 +51,50 @@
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
+/* Report 0x50, headset at address 0x23, battery feature at index 5. */
+static const u8 logi_headset_pro_x3_request[] = {
+	0x50, 0x23, 0x08, 0x00, 0x03, 0x1a, 0x00, 0x03, 0x00, 0x05, 0x0a
+};
+
+/*
+ * driver_data is an index into this table, not a pointer, because new_id in
+ * sysfs can bind a device with any driver_data value. It starts at 1, so a
+ * device bound through new_id without driver_data has no model.
+ */
+enum logi_headset_model_id {
+	LOGI_HEADSET_PRO_X_2 = 1,
+	LOGI_HEADSET_PRO_X3,
+};
+
+static const struct logi_headset_model logi_headset_models[] = {
+	[LOGI_HEADSET_PRO_X_2] = {
+		.request = logi_headset_pro_x_2_request,
+		.request_len = sizeof(logi_headset_pro_x_2_request),
+		.offset = 0,
+		.battery_tag = 0x04,
+	},
+	[LOGI_HEADSET_PRO_X3] = {
+		.request = logi_headset_pro_x3_request,
+		.request_len = sizeof(logi_headset_pro_x3_request),
+		.offset = 1,
+		.battery_tag = 0x05,
+	},
 };
 
 struct logi_headset {
 	struct hid_device *hdev;
+	const struct logi_headset_model *model;
 	struct power_supply *battery;
 	struct power_supply_desc desc;
 	struct delayed_work poll;
@@ -140,8 +183,7 @@ static int logi_headset_ask(struct logi_headset *headset)
 	if (!frame)
 		return -ENOMEM;
 
-	memcpy(frame, logi_headset_battery_request,
-	       sizeof(logi_headset_battery_request));
+	memcpy(frame, headset->model->request, headset->model->request_len);
 
 	/* Same fallback as hidraw, for a device without an interrupt out endpoint. */
 	ret = hid_hw_output_report(headset->hdev, frame, LOGI_HEADSET_FRAME_SIZE);
@@ -176,17 +218,22 @@ static int logi_headset_raw_event(struct hid_device *hdev,
 				  struct hid_report *report, u8 *data, int size)
 {
 	struct logi_headset *headset = hid_get_drvdata(hdev);
+	const struct logi_headset_model *model = headset->model;
 	unsigned long flags;
 	bool changed = false;
 
-	if (size <= LOGI_HEADSET_BATTERY_STATE ||
-	    data[0] != LOGI_HEADSET_REPORT_ID)
+	/* The report ID, and for report 0x50 the headset address, must match. */
+	if (size <= LOGI_HEADSET_BATTERY_STATE + model->offset ||
+	    memcmp(data, model->request, 1 + model->offset))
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
@@ -233,11 +280,15 @@ static int logi_headset_probe(struct hid_device *hdev,
 	const char *name;
 	int ret;
 
+	if (!id->driver_data || id->driver_data >= ARRAY_SIZE(logi_headset_models))
+		return -ENODEV;
+
 	headset = devm_kzalloc(&hdev->dev, sizeof(*headset), GFP_KERNEL);
 	if (!headset)
 		return -ENOMEM;
 
 	headset->hdev = hdev;
+	headset->model = &logi_headset_models[id->driver_data];
 	spin_lock_init(&headset->lock);
 	INIT_DELAYED_WORK(&headset->poll, logi_headset_poll);
 	hid_set_drvdata(hdev, headset);
@@ -300,7 +351,11 @@ static void logi_headset_remove(struct hid_device *hdev)
 
 static const struct hid_device_id logi_headset_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
-			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED) },
+			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED),
+	  .driver_data = LOGI_HEADSET_PRO_X_2 },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
+			 USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED),
+	  .driver_data = LOGI_HEADSET_PRO_X3 },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, logi_headset_devices);

---
base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
change-id: 20261223-pro-x3-fd716eb6a94e

Best regards,
--  
Michael Neys <michael@neys.be>


