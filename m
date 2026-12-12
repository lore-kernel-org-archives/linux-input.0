Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797052532;
	b=DJtsrcY6cfqx2SsVtJ3Ag9LVd5A5wL5AnzPW1nz/vHIyDV18SSw1WayM/qn0jma8adVX
	 vtDRep7teqNMojwI/Jn/vF1khtTOTob/EWcAKQxAO53zQrRYmIwePSDQqihSIeWDplV5f
	 f1UL3M1zqhdGFwvXdkCjv6tse8vxxekZ1tXAJlApXYTXmmEJjl4Pe2VKVY1ykSgXTPRs6
	 jr5dvoXtr7PN4COE4yuo9pwI+z+a+GlY2wRKZ8gs0uMgja5gRpzlGkw43AHcTvFcT6/2a
	 dzKTb1bZh6J3KHx+kA+czD+uOOGHM0xSQOKWTxRSi+1FPqHLSy0DTkYEdndBOnwx+mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWAJnIHjpNluj1DbWdDVymVDh/2bR2MTkiU9IzeHrYg=;
	b=SqGE1WgAw9HY50Yj6/i3O38ro280a9+FZfs+6TQXxZE7O+rI46P8gcvS2EbGuWOF/mS2
	 6JLxrVJfB31xMNgGllrlPYBDugjX3zlDN+cGF0LvFhTaAhn6fZwTOxJMuOJYu4tXLoxk3
	 hMiSfe/IzlTT/VieVfz5otQ9mtRTgLfJWn1Ztid3NrHt6oUJ9l5mLNeSUvO7UmUs2HRXF
	 wT7TvnEbrpqEVYPpTxrf0jYNdXe096E+Y0DCJ7GcGadd+9xtakkgCi/i32UU0zVd+b6IU
	 ewLqBM4DNtfX2HJGOjuANvVYwcLdu3JnauYrerCq36EGiOcCib0XzPhYMxrEHqWpneA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lh5vPOl6;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78540606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 05:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78540606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lh5vPOl6
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so890342f8f.3
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 21:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797052530; x=1797657330; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EWAJnIHjpNluj1DbWdDVymVDh/2bR2MTkiU9IzeHrYg=;
        b=lh5vPOl67DiEWp7UbELEKWEgtl+2GhA2KNt2IhXg2IxT1WJxSKObjfmenUuKW4IOG/
         LhS5EWwaOyNbBbx1+0VeXq4rnlOxVMElF8YFBmkR3XGXaN+IdqJSvZw+0yDp2MJvpk9k
         TMnmob18iiXTgmpRONXFiVp4DluLBzSD37du9T0219XmFTL1539WgqzPEBLtF/LoDTm+
         2u8dl+MP+k6zOG+cOOR35k1A2aGbZhasMZc7Spy731u8X/g4vWXNYN21k1WCAqeZm4OU
         8Re2UkNkMDlh/vDFhK1BDYBDMQ5PbaotvE1w8+TDT0MEIReEqvCX22r4VF4MiGUZmMHY
         VLVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797052530; x=1797657330;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EWAJnIHjpNluj1DbWdDVymVDh/2bR2MTkiU9IzeHrYg=;
        b=fCiMkrbYMDi7DnM99MPHOVdWgXAfBNGZGEcxOZefh2A2AD+RWT/l6JWSI2vJ2Sr7ZZ
         rZF4SNYB/VTka36/Oof6eWDNhYHxkA1ndkHWn9WgrdSuruX91johKNPxk9j5abVAWRes
         ZtDNZq9J8HGKzfY5lLfn9ZsoM6SqC1iUu0zK0YSaVvgs82pizUqlWmNQ+lq2R9XoTpZd
         SoDZgA0GQ8pDkMHal1h3wroyQd/+9nyzL54Kfodbe9noAQwUjdBg8Y/eQdlOWT8bgO8i
         YrHlufDxzSeuYl9wp1t6PBfPaj5Fx07fqagWS7PsXppZlHdWe1uTmj8XWaIEEo/sFX/o
         jU2w==
X-Forwarded-Encrypted: i=1; AL+hErH7s4FB+YOXEuJSNvkCtHwgoQSG34c5pEafnCpCGQM0BlC9hm8NWnXPkZLJYIqdAn1YBnrvzc9Pp7HjLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUORbAzaFH9Dh9iCR1rFe8lJ8WHv3fZvR2DDK+nyx/AI5QXi0I
	i3t3dV9v3VYviwS7B4UpJHTJjNJaR9JayXzOC6B85ZiK0WZVDbm4OSOr
X-Gm-Gg: AZFdTZdHhoRt7QaJan5wgqPS4/m8hgb3uQV17DKnIhZBHsBDiDjy0nqXMmGLUmTdR+d
	FGn0NmZWCUgY0CyKmAgtp5wyOLVJQu9upWvSzFH+uMgUG9AJLaqqoLmGrgDL32hcnOsaNNDihur
	94CwJiiU1CqfQB9bchXWB7ZNkkwK0xjXIVYHbpxJBpieCAakMFiENoMBfCv87PwSzkOAamOFpHK
	xWtWjCf3qEIuiF57l62mGGcR4HDqmKf78L1jIwG5Trpr7jUGDTGMpvvC9x7lU/f5JJE0BE7rdE/
	nn4X9OY6KUq4MMJwXisWz0XncbHmn0JylnDM+X/Hef4PTsy4n71lmz3XsXPSHQyEQHqQ8y5FWYb
	zUIowhiZFoP5JryGukk6j23dL0BanJ6S+5RnFEXTYJqJBV2qBwdmlAOzfanMEC8EZuPPh1CbA5H
	aTHZ+uGG2z3gvH7zlWzz8C/i+Bk90HqlcV8h9wQhXEEX8R6cIFu6qLeLpo2Nl7L9y5HlyWzHQvi
	hGaC4CiaWxOJEgm7juJxJvfYvP1x6inPYLGX4w9FqH1Ecc3NeNOF2KBfRjBY1Q8FpenUuOpnbcd
	TNI/qTxDRaCTNtPjgBW90pceZW8LSRBPJuXJQst1DF1k1J1qhkaeRg94NpY4lId5XvIOjMY=
X-Received: by 2002:a05:6000:4b03:b0:4a9:5848:3640 with SMTP id ffacd0b85a97d-4e4e8940ff9mr1093390f8f.55.1797052529546;
        Fri, 11 Dec 2026 21:15:29 -0800 (PST)
Received: from asusbook.tailf73661.ts.net ([103.167.163.171])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm10114038f8f.11.2026.12.11.21.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:15:29 -0800 (PST)
From: Abdullah Aamir <abu378072@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abdullah Aamir <abu378072@gmail.com>
Subject: [PATCH v3] HID: asus: Support I2C APMD0001 airplane mode LED
Date: Sat, 12 Dec 2026 10:15:22 +0500
Message-ID: <20261212051522.83096-1-abu378072@gmail.com>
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
  "rfkill-none".
- Warn and continue if LED initialization fails so KEY_RFKILL input
  handling remains functional.
- Keep the existing KEY_RFKILL input handling and device name intact
  (do not rename it to "Asus Keyboard").
- Serialize LED updates and suspend/resume transitions under a mutex
  in struct asus_rfkill_led: asus_suspend() turns the LED off before
  I2C_HID_PWR_SLEEP and blocks subsequent hardware writes until
  asus_resume() / asus_reset_resume() restores the cached brightness,
  avoiding post-sleep transfers during parent i2c-hid removal.
- Unregister the LED before hid_hw_stop() on remove and probe error.

Tested on ASUS ExpertBook P5440FA (BIOS P5440FA.317): bound hid-asus
to APMD0001:00 (0B05:0220) and verified /sys/class/leds/asus::airplane
manual sysfs toggling, automatic rfkill-none trigger syncing with
rfkill block/unblock, intact APMD0001:00 input name and KEY_RFKILL
capability, and clean driver unbind (backported to running 7.3 kernel;
compile-tested against hid/for-next).

Signed-off-by: Abdullah Aamir <abu378072@gmail.com>
---
Changes in v3:
- Drop LED_CORE_SUSPENDRESUME and manage rfkill LED suspend/resume
  symmetrically in asus_suspend(), asus_resume(), and asus_reset_resume().
- Serialize SET_REPORT updates, cached brightness, and suspended state
  under a devm-managed mutex in struct asus_rfkill_led so concurrent
  triggers/userspace/timers cannot race past asus_suspend() into a
  post-sleep I2C transfer during parent i2c-hid removal.
- Link to v2: https://lore.kernel.org/linux-input/20261212030549.62907-1-abu378072@gmail.com/

Changes in v2:
- Add asus_suspend() to turn off the rfkill LED before I2C_HID_PWR_SLEEP
  when parent i2c-hid is removed.
- Link to v1: https://lore.kernel.org/linux-input/20261212022019.54608-1-abu378072@gmail.com/

 drivers/hid/hid-asus.c | 151 ++++++++++++++++++++++++++++++++++++++++-
 drivers/hid/hid-ids.h  |   1 +
 2 files changed, 149 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df5..03f8da179 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -25,6 +25,7 @@
 #include <linux/dmi.h>
 #include <linux/hid.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_data/x86/asus-wmi.h>
 #include <linux/input/mt.h>
 #include <linux/usb.h> /* For to_usb_interface for T100 touchpad intf check */
@@ -45,6 +46,8 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 
 #define E1239T_TP_TOGGLE_REPORT_ID 0x05
 #define T100CHI_MOUSE_REPORT_ID 0x06
+#define FEATURE_RFKILL_LED_REPORT_ID 0x04
+#define FEATURE_RFKILL_LED_REPORT_SIZE 2
 #define FEATURE_REPORT_ID 0x0d
 #define INPUT_REPORT_ID 0x5d
 #define FEATURE_KBD_REPORT_ID 0x5a
@@ -104,6 +107,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define QUIRK_HID_FN_LOCK		BIT(14)
 #define QUIRK_FILTER_CAMERA_COMPANION	BIT(15)
 #define QUIRK_ZENBOOK_DUO_KEYBOARD	BIT(16)
+#define QUIRK_RFKILL_LED		BIT(17)
 
 #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
 						 QUIRK_NO_INIT_REPORTS | \
@@ -154,6 +158,14 @@ struct asus_xgm_led {
 	struct hid_device *hdev;
 };
 
+struct asus_rfkill_led {
+	struct led_classdev cdev;
+	struct hid_device *hdev;
+	struct mutex lock; /* protects brightness, suspended, and SET_REPORT */
+	enum led_brightness brightness;
+	bool suspended;
+};
+
 struct asus_touchpad_info {
 	int max_x;
 	int max_y;
@@ -181,6 +193,7 @@ struct asus_drvdata {
 	struct asus_hid_listener listener;
 	bool fn_lock;
 	struct asus_xgm_led *xgm_led;
+	struct asus_rfkill_led *rfkill_led;
 };
 
 static int asus_report_battery(struct asus_drvdata *, u8 *, int);
@@ -1265,6 +1278,46 @@ static int asus_xgm_led_set(struct led_classdev *led_cdev, enum led_brightness v
 	return 0;
 }
 
+static int asus_rfkill_led_set_locked(struct asus_rfkill_led *led,
+				      enum led_brightness value)
+{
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
+static int asus_rfkill_led_set(struct led_classdev *led_cdev,
+			       enum led_brightness value)
+{
+	struct asus_rfkill_led *led =
+		container_of(led_cdev, struct asus_rfkill_led, cdev);
+
+	guard(mutex)(&led->lock);
+	led->brightness = value;
+	if (led->suspended)
+		return 0;
+
+	return asus_rfkill_led_set_locked(led, value);
+}
+
 static int asus_input_configured(struct hid_device *hdev, struct hid_input *hi)
 {
 	struct input_dev *input = hi->input;
@@ -1557,6 +1610,74 @@ asus_xgm_init_err:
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
+	ret = devm_mutex_init(&hdev->dev, &led->lock);
+	if (ret)
+		return ret;
+
+	led->hdev = hdev;
+	led->brightness = LED_OFF;
+	led->cdev.name = "asus::airplane";
+	led->cdev.brightness = LED_OFF;
+	led->cdev.max_brightness = LED_ON;
+	led->cdev.brightness_set_blocking = asus_rfkill_led_set;
+	led->cdev.default_trigger = "rfkill-none";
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
+static void __maybe_unused asus_rfkill_led_resume(struct asus_drvdata *drvdata)
+{
+	struct asus_rfkill_led *led = drvdata->rfkill_led;
+
+	if (!led)
+		return;
+
+	guard(mutex)(&led->lock);
+	if (!led->suspended)
+		return;
+
+	led->suspended = false;
+	asus_rfkill_led_set_locked(led, led->brightness);
+}
+
+static int __maybe_unused asus_suspend(struct hid_device *hdev,
+				       pm_message_t message)
+{
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+	struct asus_rfkill_led *led = drvdata->rfkill_led;
+
+	if (led) {
+		guard(mutex)(&led->lock);
+		if (!led->suspended) {
+			asus_rfkill_led_set_locked(led, LED_OFF);
+			led->suspended = true;
+		}
+	}
+
+	return 0;
+}
+
 static int __maybe_unused asus_resume(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1569,6 +1690,8 @@ static int __maybe_unused asus_resume(struct hid_device *hdev)
 	if (drvdata->listener.brightness_set)
 		asus_kbd_backlight_set(&drvdata->listener, drvdata->kbd_backlight_brightness);
 
+	asus_rfkill_led_resume(drvdata);
+
 	return 0;
 }
 
@@ -1579,6 +1702,8 @@ static int __maybe_unused asus_reset_resume(struct hid_device *hdev)
 	if (!drvdata->tp)
 		asus_initialize_reports(hdev);
 
+	asus_rfkill_led_resume(drvdata);
+
 	if (drvdata->tp)
 		return asus_start_multitouch(hdev);
 
@@ -1715,6 +1840,14 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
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
@@ -1722,10 +1855,13 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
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
@@ -1755,6 +1891,9 @@ err_stop_hw:
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->rfkill_led)
+		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 	return ret;
@@ -1770,6 +1909,9 @@ static void asus_remove(struct hid_device *hdev)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->rfkill_led)
+		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 }
@@ -1909,6 +2051,8 @@ static const struct hid_device_id asus_devices[] = {
 	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+		USB_DEVICE_ID_ASUSTEK_I2C_APMD), QUIRK_RFKILL_LED },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1), QUIRK_USE_KBD_BACKLIGHT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
@@ -2008,6 +2152,7 @@ static struct hid_driver asus_driver = {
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

