Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217191;
	b=Kdkoc2lbz30pptWdMCgk0k0NxOrm3hhvc7cFRrO4GqCRnRfOan5QkhQvWRLCnt8Db/zD
	 gLcHpm3wda0Bhd18e1g4MAXtwsbmFz+AwS4HKvXVhR6zyYKXvjAIOJkiAHPQmpOUC8fIJ
	 9m4JxNV6XDAVGSrzltIc5zbElxjqsnmWfmv/4DKW8s4mLiPmdaau1L3JxgLnuw+jc9Xb9
	 UEc3J8XRPWh++rsz5DSAt4EBYHvj9LvmVgvobXEic00paIPqVPrIdPCVZjlQWE4b7L7iu
	 G9ePI9vVP84naJzN+sbQMh/IXdUNqsG0D67zitA7C6kS2/m9QZPwFfm4nVU6lqUzLog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217191;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nUN9WS4uDzQp0shL37t6Qv8N+6tmK00rblVgoHEQjxs=;
	b=mPwvmBIXJEElIeP9VvYA13iiF1E6+MJoN+TgxnTOiuv5ECf3smB+lA3MSkxUOTtRccTJ
	 v72ZPHnzUaDxw8i1ykbpWSY9X2t0YpTNJy/EzkXcnsYkTYMsPtqKvwe17+2rfrONxn3pr
	 UWeKXsvoxZIjtAjOQ5k5uRahxDjCABWbDbtdjZxmarH1Za+XxUSABv2VQ6iXtzDj/OVQy
	 2QPA2K3wKcop34VFpZE9xmcsGo6BwMNu2scKiLNmyDfCNQeOqnBPiSBy0Q67/RWxNkiJ+
	 w3uPuwB/wwOe6TfheZzhuXj8A8YqdOG2qbxbkBEGX6NMCgMJsOn4u2xAGMjWgqlio2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joint-cloud.com;
	spf=none smtp.mailfrom=joint-cloud.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Z6SgF842;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42B5606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 16:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B42B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joint-cloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=joint-cloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Z6SgF842
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798217180; bh=nUN9WS4uDzQp0shL37t6Qv8N+6tmK00rblVgoHEQjxs=;
	h=From:To:Cc:Subject:Date;
	b=Z6SgF842bNyobZ6uEJ9dvxdiVvFwxSkZ0ONcafNgf4V8tMIYBaPrISQICX/ktPtca
	 V2ijUW4KJsUhvJ+tDKFAw/j8sew+Zre1XC1RrowOxlhCb/H5dfYBygMWDvwW7IqC0x
	 W77H4N7k80qMqbLbY1s3TMrducEMwmnI9Wnb5sgw=
Received: from fedora ([113.74.250.179])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id B8B13ED8; Sat, 26 Dec 2026 00:46:11 +0800
X-QQ-mid: xmsmtpt1798217171tgc4qe8ej
Message-ID: <tencent_1C65EFF654F87089E102620F0A2F15952C08@qq.com>
X-QQ-XMAILINFO: M5g+bqkaOkZD3BPhkzJrMNNP0ISmfMdbIQI/2u+nXYuQDNSrExhQvHOnvYfA2v
	 b/q6q3nLRw+p4nevW88Y8UpaR7oZI8xfK6cq/W7MzrsCfAgF9dlsMohuKMccLgC/STX1axwVxzU9
	 ODsOvRiS1+aCVbx8PWhXfcJQGCklJ4XSx0a8x1e2YI5ju8CYzoQPVlyjT4hPugoKTV4JCJ0al78e
	 3wobn8E9v+dN0pCB/UKYrYnV6t205Lxx6cSGzyffWHOkY4oj7doYMzE4hIaPui2en3+avSx+MNXc
	 b01jhrSHRRZYk4ORBE2Q9QrAW2H3R0PZp+lG8qoLG3otvLzoYVvLJaaGQPh27bm0wQ6hOVggQ327
	 P+9bpO2EWKi1HhnVu9+t2MTgZ0H8R2uq7pofPWXuIxLhb6EITiLH9RkQz7KM9GEKzgiscLcomoPk
	 wI+o9cP5X+7jiajCg++UWGC7aEaEY48rqAwdl+OOyxjNUykJyVc0TSJ+78unPxjdg9yoohbbIseZ
	 8HDd45L60VBylZVFaaeYR/dg9o2KrFQRKCv0Ne2u48dON0kvFhB0VV5n1LBaqPO3wF6rDLxcPBJQ
	 ab71d8AhOJDNHAjzXgAxFR0ZusqJcG+NzB4zyNTepWuB3TwKKIx2Zp2BP7ubExrTFSzEUbD67PAS
	 kyEFZC8B1YBJCYOSWEY/ta3OI5nDcFTlIYg/re6VicOhoC/zkhkLuVZ9krEdq+MzxK2MwU+0ah4n
	 nuoZtMZDiZDqF3tuaRcntsmk0El4KTnXPaxCp5xrRAASqw3knxhIF31y/LaFvhjbF2miuAocFuSJ
	 hgtaAzWmoWc05QwMu2AEoJXNKJHTjbi/MkxUoc18WCXzqXmi+4Ym+7QYVm2iHvS4/CnUP4Xh32FO
	 XzirRuQ7WC1nv+pPjR/wToFIepID5TZsiSZlmT65RaODHNZx8QMwumVpLmRZrFMD8VOIoD8AlJvO
	 N51U6h/oquxgWb2HY3B5y2zI8flBSYNUBT1Novjdmzft5+5+qlGp8ToP5mC3c5j42MAg+nTmNZ83
	 T4/3+HTIKrDqTLkuqOegAwcmcAJVYMVLuFFV57HY48ZpV7nTSikPRMwGQsPvZKL+ZjSXxy/GN+eb
	 pPlbBdCFeCwOygep19bbT+oxE0Y/ZtU9d5rI+8vfXZokkIXWUH8HVvw/Bi3g==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Steven Feng <steven@joint-cloud.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	denis.benato@linux.dev
Subject: [PATCH] HID: asus: Support single-zone I2C LampArray keyboard backlights
Date: Sat, 26 Dec 2026 00:46:08 +0800
X-OQ-MSGID: <20261225164608.18730-1-steven@joint-cloud.com>
X-Mailer: git-send-email 2.98.0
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

On the ASUS TX Gaming FA608FM, changing asus::kbd_backlight updates
the reported brightness but leaves the keyboard dark. The I2C
controller (0b05:19b6) is already bound to hid-asus, yet it lacks
the ASUS vendor input page and report 0x5a needed to register the
brightness listener. Direct HID LampArray updates light the keyboard.

Keep the vendor path first. For I2C devices already marked for
keyboard backlight support, discover the numbered feature reports
by their LampArray application, logical usages and payload sizes.
Do not send vendor handshakes to those feature reports if their IDs
overlap the vendor IDs. Require a single lamp and keyboard array kind
before taking control, without relying on board names or fixed IDs.

Use the existing WMI listener and worker to set the white level of
lamp zero. Replay brightness on I2C reset-resume and restore autonomous
mode on removal or a failed range update.

Built and booted Linux 7.4.0-asus on the FA608FM (x86-64). The
hid-asus driver bound to the I2C controller (0b05:19b6). Mock I/O
tests used the FA608FM descriptor and attributes, remapped report
IDs and negative cases.

Fixes: 9dc6fdaaa730 ("HID: asus: add i2c entry for FA808UM and other TUFs")
Link: https://github.com/OpenGamingCollective/asusctl/issues/284
Signed-off-by: Steven Feng <steven@joint-cloud.com>
---
 drivers/hid/hid-asus.c | 155 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 148 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 4f5749c9b2dbba74122fcc1c5aea9583602197a2..4514f2781b7316ea6079e7ea86b178f42f9648e1 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -51,6 +51,13 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define FEATURE_KBD_LED_REPORT_ID1 0x5d
 #define FEATURE_KBD_LED_REPORT_ID2 0x5e
 
+#define ASUS_LAMP_ARRAY_USAGE		0x00590001
+#define ASUS_LAMP_ARRAY_ATTRIBUTES	0x00590002
+#define ASUS_LAMP_ARRAY_KIND_KEYBOARD	1
+#define ASUS_LAMP_RANGE_UPDATE		0x00590060
+#define ASUS_LAMP_ARRAY_CONTROL		0x00590070
+#define ASUS_LAMP_UPDATE_COMPLETE	BIT(0)
+
 #define ROG_XGM_REPORT_SIZE 300
 
 #define ROG_ALLY_REPORT_SIZE 64
@@ -176,6 +183,8 @@ struct asus_drvdata {
 	bool battery_in_query;
 	unsigned long battery_next_query;
 	struct asus_hid_listener listener;
+	u8 lamp_array_control_id;
+	u8 lamp_range_update_id;
 	bool fn_lock;
 	struct asus_xgm_led *xgm_led;
 };
@@ -706,14 +715,54 @@ static void asus_kbd_set_fn_lock(struct hid_device *hdev, bool enabled)
 		hid_err(hdev, "Asus failed to set fn lock: %d\n", ret);
 }
 
+static int asus_lamp_array_control(struct hid_device *hdev, bool autonomous)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	const u8 buf[] = { drvdata->lamp_array_control_id, autonomous };
+	int ret;
+
+	ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
+	if (ret < 0)
+		return ret;
+
+	return ret == sizeof(buf) ? 0 : -EIO;
+}
+
+static int asus_lamp_array_set_brightness(struct hid_device *hdev, u8 brightness)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	u8 value = brightness * U8_MAX / ASUS_EV_MAX_BRIGHTNESS;
+	const u8 buf[] = {
+		drvdata->lamp_range_update_id, ASUS_LAMP_UPDATE_COMPLETE,
+		0, 0, 0, 0,	/* First and last lamp ID, both zero */
+		value, value, value, U8_MAX,
+	};
+	int ret;
+
+	ret = asus_lamp_array_control(hdev, false);
+	if (ret)
+		return ret;
+
+	ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
+	if (ret == sizeof(buf))
+		return 0;
+
+	asus_lamp_array_control(hdev, true);
+	return ret < 0 ? ret : -EIO;
+}
+
 static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
 {
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
 	const u8 buf[FEATURE_KBD_REPORT_SIZE] = {
 		FEATURE_KBD_REPORT_ID, 0xba, 0xc5, 0xc4, brightness
 	};
 	int ret;
 
-	ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
+	if (drvdata->lamp_array_control_id)
+		ret = asus_lamp_array_set_brightness(hdev, brightness);
+	else
+		ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
 	if (ret < 0)
 		hid_err(hdev, "Asus failed to set keyboard backlight: %d\n", ret);
 }
@@ -979,7 +1028,80 @@ static bool asus_has_report_id(struct hid_device *hdev, u16 report_id)
 	return false;
 }
 
-static int asus_kbd_register_leds(struct hid_device *hdev)
+/* Never send a vendor handshake to a LampArray feature report. */
+static bool asus_has_vendor_report(struct hid_device *hdev, u8 id)
+{
+	struct hid_report *report = hdev->report_enum[HID_FEATURE_REPORT].report_id_hash[id];
+
+	if (hdev->bus == BUS_I2C && report && report->application == ASUS_LAMP_ARRAY_USAGE)
+		return false;
+
+	return asus_has_report_id(hdev, id);
+}
+
+/* Report IDs are assigned by firmware, so match the logical collections. */
+static u8 asus_lamp_report_id(struct hid_device *hdev, u32 usage, u32 size)
+{
+	struct hid_report_enum *features = &hdev->report_enum[HID_FEATURE_REPORT];
+	struct hid_report *report;
+	u8 id = 0;
+
+	list_for_each_entry(report, &features->report_list, list) {
+		if (report->application != ASUS_LAMP_ARRAY_USAGE ||
+		    !report->maxfield || report->field[0]->logical != usage)
+			continue;
+
+		/* Only accept an unambiguous, numbered report of the expected size. */
+		if (id || !report->id || report->size != (size - 1) * 8)
+			return 0;
+
+		id = report->id;
+	}
+
+	return id;
+}
+
+struct asus_lamp_array_attributes {
+	u8 id;
+	__le16 lamp_count;
+	__le32 bounding_box[3];
+	__le32 kind;
+	__le32 min_update_interval;
+} __packed;
+
+static bool asus_kbd_init_lamp_array(struct hid_device *hdev)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	struct asus_lamp_array_attributes *attrs __free(kfree) = NULL;
+	u8 attributes, control, update;
+	int ret;
+
+	if (hdev->bus != BUS_I2C)
+		return false;
+
+	attributes = asus_lamp_report_id(hdev, ASUS_LAMP_ARRAY_ATTRIBUTES, sizeof(*attrs));
+	control = asus_lamp_report_id(hdev, ASUS_LAMP_ARRAY_CONTROL, 2);
+	update = asus_lamp_report_id(hdev, ASUS_LAMP_RANGE_UPDATE, 10);
+	if (!attributes || !control || !update)
+		return false;
+
+	attrs = kzalloc_obj(*attrs);
+	if (!attrs)
+		return false;
+
+	ret = hid_hw_raw_request(hdev, attributes, (u8 *)attrs, sizeof(*attrs),
+				 HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
+	if (ret != sizeof(*attrs) || attrs->id != attributes ||
+	    le16_to_cpu(attrs->lamp_count) != 1 ||
+	    le32_to_cpu(attrs->kind) != ASUS_LAMP_ARRAY_KIND_KEYBOARD)
+		return false;
+
+	drvdata->lamp_array_control_id = control;
+	drvdata->lamp_range_update_id = update;
+	return true;
+}
+
+static int asus_kbd_init_vendor_leds(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
 	struct usb_interface *intf;
@@ -1009,6 +1131,22 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
 			le16_to_cpu(udev->descriptor.idProduct));
 	}
 
+	return 0;
+}
+
+static int asus_kbd_register_leds(struct hid_device *hdev, bool is_vendor)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	int ret;
+
+	if (is_vendor && asus_has_vendor_report(hdev, FEATURE_KBD_REPORT_ID)) {
+		ret = asus_kbd_init_vendor_leds(hdev);
+		if (ret)
+			return ret;
+	} else if (!asus_kbd_init_lamp_array(hdev)) {
+		return 0;
+	}
+
 	drvdata->listener.brightness_set = asus_kbd_backlight_set;
 	ret = asus_hid_register_listener(&drvdata->listener);
 	if (ret < 0) {
@@ -1435,7 +1573,7 @@ static void asus_initialize_reports(struct hid_device *hdev)
 	int ret;
 
 	for (int r = 0; r < ARRAY_SIZE(asus_report_id_init); r++) {
-		if (asus_has_report_id(hdev, asus_report_id_init[r])) {
+		if (asus_has_vendor_report(hdev, asus_report_id_init[r])) {
 			ret = asus_kbd_init(hdev, asus_report_id_init[r]);
 			if (ret < 0)
 				hid_warn(hdev, "Failed to initialize 0x%x: %d.\n",
@@ -1509,6 +1647,9 @@ static int __maybe_unused asus_reset_resume(struct hid_device *hdev)
 	if (!drvdata->tp)
 		asus_initialize_reports(hdev);
 
+	if (drvdata->lamp_array_control_id)
+		return asus_resume(hdev);
+
 	if (drvdata->tp)
 		return asus_start_multitouch(hdev);
 
@@ -1636,10 +1777,8 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		}
 	}
 
-	/* Laptops keyboard backlight is always at 0x5a */
-	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
-	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
-		(asus_kbd_register_leds(hdev)))
+	if ((drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
+	    asus_kbd_register_leds(hdev, is_vendor))
 		hid_warn(hdev, "Failed to initialize backlight.\n");
 
 	/*
@@ -1692,6 +1831,8 @@ static void asus_remove(struct hid_device *hdev)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
 	asus_worker_stop(drvdata->worker);
+	if (drvdata->lamp_array_control_id && drvdata->listener.brightness_set)
+		asus_lamp_array_control(hdev, true);
 	hid_hw_stop(hdev);
 }
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88

