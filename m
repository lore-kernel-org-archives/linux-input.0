Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797044765;
	b=BrfOhzdpuJ1Wl/DsVx3aBzBvWgKj3IVs6SqpF38tiVJOJJixI7gs9Vj84TDELfWxrZDw
	 zevvzyJwqVKs2R71RPEvBtgvt5lUO5S9/kCZLPSI3AVwinZh+g8TwTn0HFaCl5RbrA37g
	 lxfHOOwyv0IfIkNHAQp4q8+nsecXGGUYckkCRcv8YFcjoLHeJYo04iY0V5QKUpiiTIpdm
	 BZ7pw46irNg8Os5ath+O4LTJPQr2TDZbTzJDSjJy4RAKdhBNUP8rNk0S3OSyqQ8n7mmFM
	 AAW1I0NlWoozNSO8GCoF9sR9pghg+avxoiWTll8Laz9+gadM04p9wtQ3mT27Kz6QdRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797044765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eieLQz5cX78FFLpw/TWQtZqZqo0P1yzuf0Eubd8g0ZU=;
	b=AuChkNQs7Q6Ko8q6nZtdvbQfWnfBqAgpC0P318b8oSbT7RAHiK9czn1WJA5NSLCfPkEq
	 yyoE+ICcex542k40rL8O883wy0Wm1TR+L5BfwCM7LzBrUGZPE0LY4Z5wrnIYZppU9noY+
	 kVIUm85iWth7PgGWTx6Xs3C/t8yDQTHIoSvedmg4DKOlmdq+7aE3yRFh8fMVJiCa8LVoW
	 hHj8F5BUqNCRrGBSEDZnaqDDOhwWpmduGAi++IgRvcZQdllNmbXfS8tpTNpvltp5fuRNP
	 Qq+mAw6VVcAyoRGinnFDJHbT9LfJb0entrfP07KXpkvNgeZQiiKbQFCE0qmHomwj4rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYmk7Rj1;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC62606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 03:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HYmk7Rj1
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1077030f8f.0
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 19:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797044762; x=1797649562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eieLQz5cX78FFLpw/TWQtZqZqo0P1yzuf0Eubd8g0ZU=;
        b=HYmk7Rj1kN11zYHaLps+m2Z6RqYQ23r4QMd9aAbNz0w+VOFGtdXaL7xUCTK2aAakCp
         UbYOO3B5+QqXCdxnQAuVMr9f9JHQlgZGKVcX42MUvHGgkJNgMCK+cipEjUIg+21pJUOd
         ptn4EmdDgVSDA+E4ScNdBQazLjWZpqno+bF3GU2VTQEMjBJ5x4QqjA/+T+2oQDilSFKo
         vrKGm3RoP0uDuJqf4QIO/DHyFqX+0wGCqOiPKMGmmW7k7b3cTavYcs05MASfPnu6s6uY
         I7ezvOMoZ20wcLLXeQ28voYUc6jKTGm2NPwTpEtVKXv4fr5i1qaY4Lf3OzNmp+7LQiEi
         nDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797044762; x=1797649562;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eieLQz5cX78FFLpw/TWQtZqZqo0P1yzuf0Eubd8g0ZU=;
        b=08tfRzca+LSJ0LbLeOsTNpUhdDHMziwnMAW7OL32VMdePU0/9PAqzp4CNjy5uqo8HZ
         NOuA2wmXvjkNRQBBnCPyUoceMvNxK0svFEx7DsEBgf9I8eb4okZfRBsQaJZ6wgHMGb9x
         77aTwpxfH8xXlCrCkZE/1VdSltpbudrIAPXPydKNiUCBccpxHFkCY6urnwDJCIVn/hGe
         yT7eU5dKrxwDCaJo9X3o833tDDwn/JHWnv9F5Wdj1IiDvUzB/UWHaPk0CGwLbaiEjpEN
         ByhRepKn32q5BfBWadoHf4S8amqR0wunOQ3txtdCfRh1wppuBirV3IAmebBBXxMdYWZd
         ArTg==
X-Forwarded-Encrypted: i=1; AL+hErHKVp100yShtzcDrfcyqxFsCP1fFULYHhYfguB7BnIWegI9ybl39udO4OCN9ajg62kvQlcbg4q+tforiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwP6r1rlet/JtCbugBAHH9/h87zSif+epWVmMZgWp3jcOXOUpP
	nNHeUwimbyctUbu/V8xmUegzHWLL8XCLAuB98mCOuyVlVDyXzP+obJhS
X-Gm-Gg: AZFdTZezCmDK4fbhXMvtyCuZhUdGcr/LJ31nUS7v1FqppkgSqGnVblnmlxcLiOpM6Gu
	HiK5oPXdINpdcAba/VnAIAevoDHmj6DaXUpcenwUv7fFStSEDuVitEW0mBHH+xnHzlXHlml5IT9
	4KhG9Gp/1n1eg5CPNmcS/wRoCwm1RDR+04zUXejGZ7VzNwnjkVHn0q0ubZ2AOY7ArlMTSiCbHgl
	jnikELbnvB5yE8h16cmlTDV+WtpusR/owp5PTHxUxYL+Zo8e6RXL+OH3H+wnlsHsckHeVIPLgZg
	6u4D/wbhcMOyUDXvYTrQ8UbJ0MAuCHuGP/sRaG44oq4qgKoWgG1lNagrmmmJxGHYNz4hdpgQKv5
	w6Ed0sPYJahxp4Va8PpJQw2vfIaRy3/Fkj1H5WthsrmtsL2H1wVYZw3am2DNzZQFqidtygbrDGU
	Ypk30rigdHnDcTJWH9EYn0b/VdcBaPsypCX5myYA/YbfxwPRudMo0a0Dkh8YtHpx0d2rPrAVKDG
	OItkpFNdz5clhaKaYrFSSjZvSS7wClbcbo2/t6NYc68ImYGX2/SdJTiNCPySL63LXVRBk36xu+d
	VdQdUFffQQGuwQOMTbMBMIS4GamDKbWFu756ASAiwds1OhVtGg==
X-Received: by 2002:a05:6000:298e:10b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4e4e69a1194mr632306f8f.16.1797044762114;
        Fri, 11 Dec 2026 19:06:02 -0800 (PST)
Received: from asusbook.tailf73661.ts.net ([103.167.163.175])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7af27sm8239597f8f.26.2026.12.11.19.06.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:06:01 -0800 (PST)
From: Abdullah Aamir <abu378072@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abdullah Aamir <abu378072@gmail.com>
Subject: [PATCH v2] HID: asus: Support I2C APMD0001 airplane mode LED
Date: Sat, 12 Dec 2026 08:05:49 +0500
Message-ID: <20261212030549.62907-1-abu378072@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Some ASUS laptops such as the ExpertBook P5440FA expose an I2C-HID
wireless radio control device (APMD0001:00, 0B05:0220) whose 35-byte
report descriptor defines a Generic Desktop / Wireless Radio Controls
collection on Report ID 0x04 with:
- 1-bit relative Input usage 0x000100C6 (HID_GD_RFKILL_BTN), which
  hid-input already maps to KEY_RFKILL.
- 1-bit Output usage 0x000100C7 (HID_GD_RFKILL_LED).

Currently the airplane mode LED on the F2 key never lights up for two
reasons:
1. hid-input ignores non-HID_UP_LED output usages, so hid-generic
   exposes no LED class device.
2. Although the descriptor declares HID_GD_RFKILL_LED as a 1-bit
   Output report, the firmware ignores HID_OUTPUT_REPORT writes and
   instead controls the LED via HID_FEATURE_REPORT (SET_REPORT) on
   Report ID 0x04 with inverted polarity: [0x04, 0x00] turns the LED
   on and [0x04, 0x01] turns it off (matching ASUS's older ACPI
   ATK4001 asus-wireless driver). GET_REPORT returns 0 bytes.

Add USB_DEVICE_ID_ASUSTEK_I2C_APMD (0x0220) to hid-asus with a new
QUIRK_RFKILL_LED flag:
- Register an "asus::airplane" LED class device using
  HID_FEATURE_REPORT Report ID 0x04 with default_trigger =
  "rfkill-none" and LED_CORE_SUSPENDRESUME.
- Warn and continue if LED initialization fails so KEY_RFKILL input
  handling remains functional.
- Keep the existing KEY_RFKILL input handling and device name intact
  (do not rename it to "Asus Keyboard").
- Suspend the LED in asus_suspend() if not already LED_SUSPENDED so
  parent i2c-hid removal turns the LED off before I2C_HID_PWR_SLEEP
  instead of issuing a SET_REPORT after sleep during
  led_classdev_unregister().
- Unregister the LED before hid_hw_stop() on remove and probe error.

Tested on ASUS ExpertBook P5440FA (BIOS P5440FA.317): bound hid-asus
to APMD0001:00 (0B05:0220) and verified /sys/class/leds/asus::airplane
manual sysfs toggling, automatic rfkill-none trigger syncing with
rfkill block/unblock, intact APMD0001:00 input name and KEY_RFKILL
capability, and clean driver unbind (backported to running 7.3 kernel;
compile-tested against hid/for-next).

Signed-off-by: Abdullah Aamir <abu378072@gmail.com>
---
Changes in v2:
- Add asus_suspend() calling led_classdev_suspend() on rfkill_led when
  LED_SUSPENDED is not already set, preventing a post-sleep SET_REPORT
  during led_classdev_unregister() when parent i2c-hid is removed.
- Link to v1: https://lore.kernel.org/linux-input/20261212022019.54608-1-abu378072@gmail.com/

 drivers/hid/hid-asus.c | 107 +++++++++++++++++++++++++++++++++++++++--
 drivers/hid/hid-ids.h  |   1 +
 2 files changed, 105 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df5..cd1140cd5 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -45,6 +45,8 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 
 #define E1239T_TP_TOGGLE_REPORT_ID 0x05
 #define T100CHI_MOUSE_REPORT_ID 0x06
+#define FEATURE_RFKILL_LED_REPORT_ID 0x04
+#define FEATURE_RFKILL_LED_REPORT_SIZE 2
 #define FEATURE_REPORT_ID 0x0d
 #define INPUT_REPORT_ID 0x5d
 #define FEATURE_KBD_REPORT_ID 0x5a
@@ -104,6 +106,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define QUIRK_HID_FN_LOCK		BIT(14)
 #define QUIRK_FILTER_CAMERA_COMPANION	BIT(15)
 #define QUIRK_ZENBOOK_DUO_KEYBOARD	BIT(16)
+#define QUIRK_RFKILL_LED		BIT(17)
 
 #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
 						 QUIRK_NO_INIT_REPORTS | \
@@ -154,6 +157,11 @@ struct asus_xgm_led {
 	struct hid_device *hdev;
 };
 
+struct asus_rfkill_led {
+	struct led_classdev cdev;
+	struct hid_device *hdev;
+};
+
 struct asus_touchpad_info {
 	int max_x;
 	int max_y;
@@ -181,6 +189,7 @@ struct asus_drvdata {
 	struct asus_hid_listener listener;
 	bool fn_lock;
 	struct asus_xgm_led *xgm_led;
+	struct asus_rfkill_led *rfkill_led;
 };
 
 static int asus_report_battery(struct asus_drvdata *, u8 *, int);
@@ -1265,6 +1274,34 @@ static int asus_xgm_led_set(struct led_classdev *led_cdev, enum led_brightness v
 	return 0;
 }
 
+static int asus_rfkill_led_set(struct led_classdev *led_cdev,
+			       enum led_brightness value)
+{
+	struct asus_rfkill_led *led =
+		container_of(led_cdev, struct asus_rfkill_led, cdev);
+	/* Inverted polarity: 0x00 turns the airplane LED on, 0x01 turns it off */
+	const u8 buf[FEATURE_RFKILL_LED_REPORT_SIZE] = {
+		FEATURE_RFKILL_LED_REPORT_ID,
+		value == LED_OFF ? 0x01 : 0x00,
+	};
+	int ret;
+
+	ret = asus_kbd_set_report(led->hdev, buf, sizeof(buf));
+	if (ret < 0) {
+		if (ret != -ENODEV)
+			hid_err(led->hdev, "Unable to set rfkill led state: %d\n",
+				ret);
+		return ret;
+	}
+	if (ret != sizeof(buf)) {
+		hid_err(led->hdev,
+			"Unexpected partial transfer for rfkill led: %d\n", ret);
+		return -EIO;
+	}
+
+	return 0;
+}
+
 static int asus_input_configured(struct hid_device *hdev, struct hid_input *hi)
 {
 	struct input_dev *input = hi->input;
@@ -1557,6 +1594,50 @@ asus_xgm_init_err:
 	return ret;
 }
 
+static int asus_rfkill_led_init(struct hid_device *hdev,
+				struct asus_drvdata *drvdata)
+{
+	struct asus_rfkill_led *led;
+	int ret;
+
+	led = devm_kzalloc_obj(&hdev->dev, *led);
+	if (!led)
+		return -ENOMEM;
+
+	led->hdev = hdev;
+	led->cdev.name = "asus::airplane";
+	led->cdev.brightness = LED_OFF;
+	led->cdev.max_brightness = LED_ON;
+	led->cdev.brightness_set_blocking = asus_rfkill_led_set;
+	led->cdev.default_trigger = "rfkill-none";
+	led->cdev.flags = LED_CORE_SUSPENDRESUME;
+
+	ret = asus_rfkill_led_set(&led->cdev, led->cdev.brightness);
+	if (ret)
+		return ret;
+
+	ret = devm_led_classdev_register(&hdev->dev, &led->cdev);
+	if (ret) {
+		hid_err(hdev, "Asus failed to register rfkill led: %d\n", ret);
+		return ret;
+	}
+
+	drvdata->rfkill_led = led;
+	return 0;
+}
+
+static int __maybe_unused asus_suspend(struct hid_device *hdev,
+				       pm_message_t message)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (drvdata->rfkill_led &&
+	    !(drvdata->rfkill_led->cdev.flags & LED_SUSPENDED))
+		led_classdev_suspend(&drvdata->rfkill_led->cdev);
+
+	return 0;
+}
+
 static int __maybe_unused asus_resume(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1715,6 +1796,14 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		}
 	}
 
+	if ((drvdata->quirks & QUIRK_RFKILL_LED) &&
+	    asus_has_report_id(hdev, FEATURE_RFKILL_LED_REPORT_ID)) {
+		ret = asus_rfkill_led_init(hdev, drvdata);
+		if (ret)
+			hid_warn(hdev, "Failed to initialize rfkill led: %d\n",
+				 ret);
+	}
+
 	/* Laptops keyboard backlight is always at 0x5a */
 	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
 	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
@@ -1722,10 +1811,13 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		hid_warn(hdev, "Failed to initialize backlight.\n");
 
 	/*
-	 * For ROG and Zenbook Duo keyboards, skip rename for consistency and
-	 * ->input check as some devices do not have inputs.
+	 * For ROG, Zenbook Duo keyboards, and standalone RFKILL devices, skip
+	 * rename for consistency and ->input check as some devices do not have
+	 * inputs.
 	 */
-	if (drvdata->quirks & (QUIRK_ROG_NKEY_KEYBOARD | QUIRK_ZENBOOK_DUO_KEYBOARD))
+	if (drvdata->quirks & (QUIRK_ROG_NKEY_KEYBOARD |
+			       QUIRK_ZENBOOK_DUO_KEYBOARD |
+			       QUIRK_RFKILL_LED))
 		return 0;
 
 	/*
@@ -1755,6 +1847,9 @@ err_stop_hw:
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->rfkill_led)
+		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 	return ret;
@@ -1770,6 +1865,9 @@ static void asus_remove(struct hid_device *hdev)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->rfkill_led)
+		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 }
@@ -1909,6 +2007,8 @@ static const struct hid_device_id asus_devices[] = {
 	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+		USB_DEVICE_ID_ASUSTEK_I2C_APMD), QUIRK_RFKILL_LED },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1), QUIRK_USE_KBD_BACKLIGHT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
@@ -2008,6 +2108,7 @@ static struct hid_driver asus_driver = {
 	.remove			= asus_remove,
 	.input_mapping          = asus_input_mapping,
 	.input_configured       = asus_input_configured,
+	.suspend		= pm_ptr(asus_suspend),
 	.reset_resume           = pm_ptr(asus_reset_resume),
 	.resume			= pm_ptr(asus_resume),
 	.event			= asus_event,
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index f84166707..07180044f 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -227,6 +227,7 @@
 #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
 #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
 #define USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD	0x0101
+#define USB_DEVICE_ID_ASUSTEK_I2C_APMD		0x0220
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1 0x1854
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2 0x1837
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD3 0x1822
-- 
2.55.0

