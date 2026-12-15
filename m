Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797337194;
	b=ODhO7FO3VQvtCrIPRZUIRKes5YmNXdpPOLWDQivP/LLUJyxT7y+kFPZ/JFF6GnlLWFZz
	 PGYlnxr1T3nTDcVynLmfHMybckSlWp53BD481iEMsLLVztT16rpGrIgwp5RjXqv6UXp9O
	 bEPMJGJ4pcy/UNA5EPnRVt7g2/12cYghx2nQYTfT4miFfZZZIOt5Nf+//nsVePz5lqG35
	 ThG3zSClxnxkVvDk6foYCcT0xoeIxXVgKmDm0BeMHMrN7UNzQ1P+6AjCpn5mZ5Jjvhl52
	 KU/l0A2u9eXBAq8svjc56qg1iSaeHP01keQCgI2zfqh8e7W5d7/2HIcBq6AiH7GZQfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337194;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sByWrEhDYigEHyQHG/C+5J+V2kvnJp2sblSrXwRObsU=;
	b=ZvyrCzbI2LDX48bEc3m2uMZDwYEuzEGfItiDZ3kNgaN7qUDEFiNVBzYaVrZIgcM+bMmG
	 2ZVBBItiT9gV5P5VM4IpwB6iLPN2oFp3WHq7RzsVqfJq4R2JUBhqbEkM9X17cUgYF6/JE
	 NxGvDx07iZiGp4SckbKv3VR25cIRe8P4bjMQmd9DewCiqIoZoHYq7Ht1K9gzy1o4KkLpz
	 OFN8Ei2xzNQDbYD8ficOFpuDDR8vrZrQ24swJa9nmPUjkjphS6rHxYC/q6EZNgEbivpRb
	 EyLZ3fxkj06FYnaH7NlOydl4Vw5iMKx/XJ+l2Rbew9Xe+g6G6A/T9isM/S0e9cfGY3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQtamlFE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FBC606A321
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 12:19:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQtamlFE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797337194;
	b=eeqfIoixMfxgvhZSnqpoaKGKx+U/n5zIMITCHoHAhucAE2YOFkhYrLMxSmkRDYJop3Sz
	 We0ILoTqkcMYUAefELGeXyJfWnHmqAGEugSYIxYicFIj8PMSDoZut3IOjHjTIvo/lANZx
	 UUSwfkUgj1OuhUQbv2UtFDdRasDynPZaG3fldux8FZJSGY8ano21m0hWh4oyozNVIpAQY
	 0yZ8R6yQraSGrhHUodXVMbn60kf4TAzukPstiSAsfxEYLvDb+yx8f/bGEzCXjMrfUd8py
	 hF6EryG3x+iaBRkghkYVB/MQS2N36AI/ByDdR99QVh60U3IXBxIWfvuavjciRDtGE/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797337194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sByWrEhDYigEHyQHG/C+5J+V2kvnJp2sblSrXwRObsU=;
	b=QI82yF1BHqs6XCCtlh5Y6TdhnN/CHt2SdUy7grnOvjDcs9hvVDxaGfkMtm21SGoTxtmQ
	 sSG01j28YSmLz1UDYdKa1NTkG3qXa7gl3iZ3JN7mkhyxSIa8ujJ4ParpuIdIaHXx1Srr+
	 NbldoFVLSmXoEzoP+zlCJYwQz+eFWP/Ea3BKMDmCcNfW+et2TYAuV6J1+/fXPwI+zHfO8
	 ECNogTgdo9m63obrbj8FxSv7sAv4yq/UonYR+R/zW/qkdDFBtqg3h4oGxMFq6jZQ3WjHZ
	 1zwEJUvjpc4+EsYVxdzzI6iC5LPaZttLQkzkYd1aEWdKKsSCamSaegs22FvVZKBNcvQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 03D771F01565;
	Tue, 15 Dec 2026 12:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337194;
	bh=sByWrEhDYigEHyQHG/C+5J+V2kvnJp2sblSrXwRObsU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GQtamlFEkJY3JRf/isi+deolEHh0sVV7sqstERgtiMBsaXXn0okGdsvko4LOcsILT
	 2Bu9G3vIeXHGgF9piWNQRlrO8N5xIbwEisXLRnZRViRGH0V4TxbEC7aJ2BWEpXpClg
	 czKuK78orlCv5HJSYV4uEQO1RzVQEt12mNutmXJxgbHwnaEEThkVkVwGaVDk+pya0Y
	 hb1ADZs1K7aVEVQO8WbBjh0bPnMAQLv56AImzDBgyOfvqT6eTwtr8vFkl/9WxE1f29
	 Q8s1jfnXMUlLv5U/XkZptacvo0R7lGP0HQTbr7+OuJgaeRP62sZ8WreeBhbopFaDtQ
	 rWzchOnH58rWA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 841A154114;
	Tue, 15 Dec 2026 12:19:52 +0000 (UTC)
From: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 20:19:51 +0800
Subject: [PATCH v2 2/3] HID: hyperx: add HyperX Cloud Stinger Core Wireless
 + 7.1 mute and link status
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
Message-Id: <20261215-hid-hyperx-stinger-v2-2-71c37bbd1e09@proton.me>
References: <20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me>
In-Reply-To: <20261215-hid-hyperx-stinger-v2-0-71c37bbd1e09@proton.me>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Benjamin Blume <benjaminblume@posteo.de>
Cc: linux-input@vger.kernel.org, Veltos-Core <veltoscore@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337191; l=12399;
 i=veltoscore@proton.me; s=20261208; h=from:subject:message-id;
 bh=8BjUAtPpZuhkNP9iGsrs5LmyFAAba+qKxlaKiP10YUU=;
 b=DdFrjMAtepr3gh2tV7YYbRNOz4riyHitIr8SrZbUwNxKl+iPc3qK13NMX/eRI+c7mw24I8tc1
 ioVvcYZiVHBA1UhOkLFgDyegNZYYSN2k29K0u+5rTYrkHx2b2SpGw2y
X-Developer-Key: i=veltoscore@proton.me; a=ed25519;
 pk=eVwJgZqZkdElt45bqpJ//w9AtRhTrkiLwaeIzeV08QM=
X-Endpoint-Received: by B4 Relay for veltoscore@proton.me/20261208 with
 auth_id=1796
X-Original-From: Veltos-Core <veltoscore@proton.me>
Reply-To: veltoscore@proton.me
Content-Transfer-Encoding: 7bit

From: Veltos-Core <veltoscore@proton.me>

Add basic support for the Kingston HyperX Cloud Stinger Core Wireless +
7.1 wireless headset dongle (0951:170b) to hid-hyperx:

- Map vendor flip-to-mute reports (Report ID 0x65, bit 2) to KEY_MICMUTE
  using the shared hyperx_emit_micmute() helper. Because firmware emits
  a spurious muted report (0x65 0x04) ~430 ms before POWER_OFF without
  sending an unmuted report on the next POWER_ON, defer muted transitions
  by 700 ms and cancel mute_work (guarded by a jiffies deadline) when
  POWER_OFF or unmute arrives.
- Suppress the 1 ms bogus Consumer Control report (01 7f 00 00 00) sent
  ~30 ms after POWER_ON with VolumeUp, VolumeDown, Mute, and reserved
  bits all set so powering on the headset does not spuriously mute audio.
- Track asynchronous wireless connection reports (Report ID 0x64: 0x01
  connected, 0x03 disconnected) and update USB wireless status via
  usb_set_wireless_status(), initializing it only after hid_hw_open()
  succeeds.
- Keep the HID transport open via hid_hw_open() while bound so the
  dongle continues delivering asynchronous link and mute reports even
  when no userspace client holds the input or hidraw node open.

Signed-off-by: Veltos-Core <veltoscore@proton.me>
---
 drivers/hid/Kconfig      |  11 +--
 drivers/hid/hid-hyperx.c | 214 ++++++++++++++++++++++++++++++++++++++++++++---
 drivers/hid/hid-ids.h    |   3 +
 3 files changed, 211 insertions(+), 17 deletions(-)

diff --git a/drivers/hid/Kconfig b/drivers/hid/Kconfig
index 51d313681..8f449f4d4 100644
--- a/drivers/hid/Kconfig
+++ b/drivers/hid/Kconfig
@@ -434,17 +434,18 @@ config HOLTEK_FF
 	  and want to have force feedback support for it.
 
 config HID_HYPERX
-	tristate "HyperX microphones"
+	tristate "HyperX audio devices"
 	depends on USB_HID
 	help
-	  Support for the mute button of HyperX microphones.
+	  Support for HyperX USB microphones and wireless headsets.
 
-	  The button is handled in the device firmware and only reports the
-	  resulting mute state through a vendor-defined collection, so without
-	  this driver userspace never learns that the microphone was muted.
+	  Handles vendor-defined mute state reports that hid-input cannot map
+	  to KEY_MICMUTE, as well as wireless connection reporting for
+	  supported wireless headsets.
 
 	  Supported devices:
 	  - HyperX QuadCast 2
+	  - Kingston HyperX Cloud Stinger Core Wireless + 7.1
 
 config HID_VIVALDI_COMMON
 	tristate
diff --git a/drivers/hid/hid-hyperx.c b/drivers/hid/hid-hyperx.c
index f16d542df..57732507d 100644
--- a/drivers/hid/hid-hyperx.c
+++ b/drivers/hid/hid-hyperx.c
@@ -1,38 +1,78 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
- *  HID driver for the HyperX QuadCast 2 microphone
+ *  HID driver for HyperX audio devices
  *
- *  The tap-to-mute button is handled entirely in the device firmware: it gates
- *  the audio internally and does not send the Telephony "Phone Mute" usage its
- *  own report descriptor advertises.  The resulting mute state is only reported
- *  through a vendor-defined collection, which hid-input cannot map, so the
- *  button is invisible to userspace.
+ *  Supported devices:
+ *  - HyperX QuadCast 2 microphone (03f0:07b4): tap-to-mute button
+ *  - Kingston HyperX Cloud Stinger Core Wireless + 7.1 (0951:170b):
+ *    flip-to-mute microphone status and wireless connection status
  *
  *  Copyright (c) 2026 Benjamin Blume <benjaminblume@posteo.de>
+ *  Copyright (c) 2026 Veltos-Core <veltoscore@proton.me>
  */
 
 #include <linux/hid.h>
 #include <linux/input.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/spinlock.h>
+#include <linux/usb.h>
+#include <linux/workqueue.h>
 
 #include "hid-ids.h"
 
-#define HYPERX_QC2_REPORT_ID	0x77
-#define HYPERX_QC2_EVENT_MUTE	0x06
-#define HYPERX_QC2_MUTE_LEN	3
+/* HyperX QuadCast 2 */
+#define HYPERX_QC2_REPORT_ID		0x77
+#define HYPERX_QC2_EVENT_MUTE		0x06
+#define HYPERX_QC2_MUTE_LEN		3
+
+/* Kingston HyperX Cloud Stinger Core Wireless + 7.1 */
+#define HYPERX_STINGER_REPORT_CONSUMER	0x01
+#define HYPERX_STINGER_CONSUMER_GLITCH	0x7f
+
+#define HYPERX_STINGER_REPORT_POWER	0x64
+#define HYPERX_STINGER_POWER_ON		0x01
+#define HYPERX_STINGER_POWER_OFF	0x03
+
+#define HYPERX_STINGER_REPORT_MUTE	0x65
+#define HYPERX_STINGER_MUTE_BIT		BIT(2)
+#define HYPERX_STINGER_MUTE_DELAY_MS	700
 
 enum hyperx_device_type {
 	HYPERX_QUADCAST_2,
+	HYPERX_STINGER_CORE_WL,
 };
 
 struct hyperx_drvdata {
 	struct hid_device *hdev;
 	enum hyperx_device_type type;
 	struct input_dev *input;
+
+	spinlock_t lock; /* Protects connection, mute state, and lifecycle */
+	bool removed;
+	bool connected;
+
 	bool muted;
 	bool have_mute_state;
+	bool mute_pending;
+	unsigned long mute_deadline;
+	struct delayed_work mute_work;
 };
 
+static void hyperx_set_wireless_status(struct hid_device *hdev, bool connected)
+{
+	struct usb_interface *intf;
+
+	if (!hid_is_usb(hdev))
+		return;
+
+	intf = to_usb_interface(hdev->dev.parent);
+	usb_set_wireless_status(intf, connected ?
+				USB_WIRELESS_STATUS_CONNECTED :
+				USB_WIRELESS_STATUS_DISCONNECTED);
+}
+
+/* Callers serialize access (raw_event for QC2, drvdata->lock for Stinger). */
 static void hyperx_emit_micmute(struct hyperx_drvdata *drvdata, bool muted)
 {
 	if (!(drvdata->hdev->claimed & HID_CLAIMED_INPUT) || !drvdata->input)
@@ -55,13 +95,40 @@ static void hyperx_emit_micmute(struct hyperx_drvdata *drvdata, bool muted)
 	input_sync(drvdata->input);
 }
 
+static void hyperx_stinger_mute_work(struct work_struct *work)
+{
+	struct hyperx_drvdata *drvdata =
+		container_of(work, struct hyperx_drvdata, mute_work.work);
+	unsigned long flags;
+
+	spin_lock_irqsave(&drvdata->lock, flags);
+	if (drvdata->mute_pending && !drvdata->removed &&
+	    !time_before(jiffies, drvdata->mute_deadline)) {
+		drvdata->mute_pending = false;
+		hyperx_emit_micmute(drvdata, true);
+	}
+	spin_unlock_irqrestore(&drvdata->lock, flags);
+}
+
+static void hyperx_stinger_teardown(struct hyperx_drvdata *drvdata)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&drvdata->lock, flags);
+	drvdata->removed = true;
+	drvdata->mute_pending = false;
+	spin_unlock_irqrestore(&drvdata->lock, flags);
+
+	cancel_delayed_work_sync(&drvdata->mute_work);
+}
+
 static int hyperx_input_configured(struct hid_device *hdev,
 				   struct hid_input *hi)
 {
 	struct hyperx_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	/*
-	 * The device exposes several application collections.  Prefer the
+	 * The device exposes several application collections. Prefer the
 	 * telephony one, which already advertises KEY_MICMUTE, and fall back
 	 * to the first collection otherwise.
 	 */
@@ -73,11 +140,100 @@ static int hyperx_input_configured(struct hid_device *hdev,
 	return 0;
 }
 
+static int hyperx_stinger_raw_event(struct hyperx_drvdata *drvdata,
+				    u8 *data, int size)
+{
+	unsigned long mute_delay =
+		msecs_to_jiffies(HYPERX_STINGER_MUTE_DELAY_MS);
+	unsigned long flags;
+	bool new_connected;
+
+	if (size < 2)
+		return 0;
+
+	/*
+	 * Firmware emits a 1 ms bogus Consumer Control report (01 7f 00 00 00)
+	 * ~30 ms after POWER_ON with VolumeUp, VolumeDown, Mute, and reserved
+	 * bits all set, which spuriously toggles output mute. Clear it before
+	 * hid-input processes the report.
+	 */
+	if (data[0] == HYPERX_STINGER_REPORT_CONSUMER &&
+	    data[1] == HYPERX_STINGER_CONSUMER_GLITCH) {
+		data[1] = 0;
+		return 0;
+	}
+
+	if (data[0] == HYPERX_STINGER_REPORT_MUTE) {
+		bool muted = !!(data[1] & HYPERX_STINGER_MUTE_BIT);
+
+		/*
+		 * Firmware emits a spurious muted report ~430 ms before
+		 * POWER_OFF (0x64 0x03) without sending an unmuted report on
+		 * the next POWER_ON. Defer muted transitions so a pending
+		 * shutdown mute is cancelled when POWER_OFF arrives.
+		 */
+		spin_lock_irqsave(&drvdata->lock, flags);
+		if (drvdata->removed) {
+			spin_unlock_irqrestore(&drvdata->lock, flags);
+			return 0;
+		}
+		if (muted) {
+			if (!drvdata->mute_pending &&
+			    (!drvdata->have_mute_state || !drvdata->muted)) {
+				drvdata->mute_pending = true;
+				drvdata->mute_deadline = jiffies + mute_delay;
+				mod_delayed_work(system_percpu_wq,
+						 &drvdata->mute_work,
+						 mute_delay);
+			}
+		} else if (drvdata->mute_pending) {
+			drvdata->mute_pending = false;
+			cancel_delayed_work(&drvdata->mute_work);
+			drvdata->muted = false;
+			drvdata->have_mute_state = true;
+		} else {
+			hyperx_emit_micmute(drvdata, false);
+		}
+		spin_unlock_irqrestore(&drvdata->lock, flags);
+		return 0;
+	}
+
+	if (data[0] == HYPERX_STINGER_REPORT_POWER) {
+		if (data[1] == HYPERX_STINGER_POWER_ON)
+			new_connected = true;
+		else if (data[1] == HYPERX_STINGER_POWER_OFF)
+			new_connected = false;
+		else
+			return 0;
+
+		spin_lock_irqsave(&drvdata->lock, flags);
+		if (drvdata->removed) {
+			spin_unlock_irqrestore(&drvdata->lock, flags);
+			return 0;
+		}
+		if (!new_connected) {
+			drvdata->mute_pending = false;
+			cancel_delayed_work(&drvdata->mute_work);
+		}
+		if (drvdata->connected != new_connected) {
+			drvdata->connected = new_connected;
+			hyperx_set_wireless_status(drvdata->hdev,
+						   new_connected);
+		}
+		spin_unlock_irqrestore(&drvdata->lock, flags);
+	}
+
+	return 0;
+}
+
 static int hyperx_raw_event(struct hid_device *hdev, struct hid_report *report,
 			    u8 *data, int size)
 {
 	struct hyperx_drvdata *drvdata = hid_get_drvdata(hdev);
 
+	if (drvdata->type == HYPERX_STINGER_CORE_WL)
+		return hyperx_stinger_raw_event(drvdata, data, size);
+
 	if (size < HYPERX_QC2_MUTE_LEN || data[0] != HYPERX_QC2_REPORT_ID ||
 	    data[1] != HYPERX_QC2_EVENT_MUTE)
 		return 0;
@@ -97,19 +253,51 @@ static int hyperx_probe(struct hid_device *hdev, const struct hid_device_id *id)
 
 	drvdata->hdev = hdev;
 	drvdata->type = id->driver_data;
+	spin_lock_init(&drvdata->lock);
+	INIT_DELAYED_WORK(&drvdata->mute_work, hyperx_stinger_mute_work);
 	hid_set_drvdata(hdev, drvdata);
 
 	ret = hid_parse(hdev);
 	if (ret)
 		return ret;
 
-	return hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+	ret = hid_hw_start(hdev, HID_CONNECT_DEFAULT);
+	if (ret)
+		return ret;
+
+	if (drvdata->type == HYPERX_STINGER_CORE_WL) {
+		ret = hid_hw_open(hdev);
+		if (ret) {
+			hyperx_stinger_teardown(drvdata);
+			hid_hw_stop(hdev);
+			return ret;
+		}
+
+		hyperx_set_wireless_status(hdev, false);
+	}
+
+	return 0;
+}
+
+static void hyperx_remove(struct hid_device *hdev)
+{
+	struct hyperx_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (drvdata->type == HYPERX_STINGER_CORE_WL) {
+		hyperx_stinger_teardown(drvdata);
+		hid_hw_close(hdev);
+	}
+
+	hid_hw_stop(hdev);
 }
 
 static const struct hid_device_id hyperx_devices[] = {
 	{ HID_USB_DEVICE(USB_VENDOR_ID_HP,
 			 USB_PRODUCT_ID_HP_HYPERX_QUADCAST_2),
 	  .driver_data = HYPERX_QUADCAST_2 },
+	{ HID_USB_DEVICE(USB_VENDOR_ID_KINGSTON,
+			 USB_DEVICE_ID_KINGSTON_HYPERX_CLOUD_STINGER_CORE_WL),
+	  .driver_data = HYPERX_STINGER_CORE_WL },
 	{ }
 };
 MODULE_DEVICE_TABLE(hid, hyperx_devices);
@@ -118,11 +306,13 @@ static struct hid_driver hyperx_driver = {
 	.name			= "hyperx",
 	.id_table		= hyperx_devices,
 	.probe			= hyperx_probe,
+	.remove			= hyperx_remove,
 	.input_configured	= hyperx_input_configured,
 	.raw_event		= hyperx_raw_event,
 };
 module_hid_driver(hyperx_driver);
 
-MODULE_DESCRIPTION("HID driver for the HyperX QuadCast 2 microphone");
+MODULE_DESCRIPTION("HID driver for HyperX audio devices");
 MODULE_AUTHOR("Benjamin Blume <benjaminblume@posteo.de>");
+MODULE_AUTHOR("Veltos-Core <veltoscore@proton.me>");
 MODULE_LICENSE("GPL");
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f84166707..34c10e433 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -826,6 +826,9 @@
 #define USB_VENDOR_ID_KEYTOUCH		0x0926
 #define USB_DEVICE_ID_KEYTOUCH_IEC	0x3333
 
+#define USB_VENDOR_ID_KINGSTON		0x0951
+#define USB_DEVICE_ID_KINGSTON_HYPERX_CLOUD_STINGER_CORE_WL	0x170b
+
 #define USB_VENDOR_ID_KYE		0x0458
 #define USB_DEVICE_ID_KYE_ERGO_525V	0x0087
 #define USB_DEVICE_ID_GENIUS_GILA_GAMING_MOUSE	0x0138

-- 
2.56.1


