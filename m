Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042033;
	b=zSJx3oXjiKKhesAUylnvl4FTntgsmJ8gfuOYpQtBua5Zxj4HziC8XSc+lJdgMm5kQVNq
	 qq5NJscNr5/NPJkP/MWuxI7DYOw1jXSxrijtXe767OdH9McahMziT3hKY3y3ZwujCIa/+
	 PZY5Ou7zitK9spsjTKWPq3gRdY4fKKLwPjNo2sxB5q/uofVvzIKt+/zwHqh1i+J80YETw
	 ekWKhl9+rb/cXVS6jED0RF/SZMl1RMsyPzzO1U5EK6xBFJL7B1a3UYF3Nhy6cY7dyLqY/
	 aNk++f81Z+1/UJ/cdTCokZJkzkcg9YzFzKtLw91BpOmvrRtLbNIEesNUjWPqnV15mcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dsN2nEXNG4ZJeY4i7kh1l23etYfR0cWYN748ipzOsBc=;
	b=nnpEAZx0TaYcaa4HlfPod+s8u2vIMjOXLg+cT5jc4vTWvk8xW34etsoE+NJcWWgxy2lw
	 OuogdKE4e4p0vO4KLSMjdz+nCYMSkCqWVUorwB7AbbNpCZO399XLdPU29MB9RPEZ8FBK7
	 uiHVJpBWFu48BqU+IHBSkH3R9g7JukN24UZo67apheS1adMHVEjRBncf17JjRQ/v9rmp0
	 ZJw8A4jo+dJvweEpresgBt6THvQ/oNd2Zg3mcQQdgSTaV5wm0V3W8TuUsQaAvYlTq2UNR
	 nqsGUyQcBr0+ZdOEYDy2S4d82+tKEyYD3jJoPLMuz+yCa/yXe16hkn/yBr+oqyMFAng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB5ePgYD;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2141A606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2141A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dB5ePgYD
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so15416325e9.1
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 18:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797042030; x=1797646830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsN2nEXNG4ZJeY4i7kh1l23etYfR0cWYN748ipzOsBc=;
        b=dB5ePgYDNYBHZwDgA7BljAEziXt1IWWW0hMfmjh60n/GTy6U17AXJ3y+oZ/5pb3TRO
         hooekXAaAIH70GsDi9bm/63t/vuBhEngLGmcua7Cmcunoqg8k6oY7g+d1n/POd4r9hRr
         AS3iSwYG8rHiskJUO32G+NgIihdQgnaK5Sfg9y2f1s0mtvt7G4nTNnHcWysFxAMMEqhU
         wMJMO/nvrLNkpoDbgBug2CuUTjDZfZV9qNXJSOEvnAQgffds/nwXRJIjiYCKAuJCerkU
         FZCq4NoqNnTu7tFIKmtiegJE5NBT6G9Ia3bY6YOq3OPZkO30iHqd+1qKuJr5Ocz4w4ZU
         bUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042030; x=1797646830;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsN2nEXNG4ZJeY4i7kh1l23etYfR0cWYN748ipzOsBc=;
        b=kTU4MaVMii5Zg2oU7fpBulZSR4MWyoDtuR8BNxlTXwFVJP6zKy3PI28ANcrmVUsRsp
         FUUu6y7J9cFCxjnNrJsboMmb+uQap8Qbxoq8o2DS8JZykqCq54tABQqDweDXLnMPfEkq
         uipxj5P1bl1nNdRLJzpdeP1zWh4/V6gs0aI+jpygqjWbGIs89u5z43CnZQaCMikZuQe6
         yQxScGOhpXeyzbqp8VsaYwIPiWuPnNlfHw+B+QhsuyAvrVv8ypZhTjoC5QFAyofHQTeI
         HQzfGFeM3569f4TqyHGbC/HyhqrdUf0nteR5YOaD8b2+/bW1f/yerP4WGFIaxtY/RIxt
         tbxQ==
X-Forwarded-Encrypted: i=1; AL+hErEUzhl7HZy8CNEYQrkFJLtn4xbRDLooLpRRl3mKlZFdKVPoTPV0iJkNa2YtUE+MDsyfrUCx3z3WHKqVgQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/95ee/SbnwFsFIDpvPueH43eKJSzZRZVVYYEG81j3tPs6/0MpA
	I6vJ1VLlkPjx6RWCUgtLN9FVkSzgvLrs8G0+BMHqMDehn1Q2KIX0wM8l
X-Gm-Gg: AZFdTZfhGxM733fWqVfVZqy0FBu4gEztntgfgykoOJ7g7AixoXOi254UmbS/ki4XWPm
	dxcl3tWoAvkcbde3KjgDD3He2dpeXSzef2Y3AztzyrNXZGhZog8JeuJ//27opq5IWL0cvzqmqqN
	QNIfzbMZVtjbS9ICQgxg76Twv8WK06mGgybIO6LVN4y0LduqKgVxSHMAde6d7WXb3B672lxPNs3
	Z9EEFs9tbb39h3Q8YDEDix302fMdawIBuUQBqxsgskZCcw4FdE85lHZrspDCbP5kuouAZWxdTKA
	RvVCT2z9CKh+msibxRRTqAA1gfqW9FRGDF/EJ1IRG07VxgrB6Pyurfcd1tlySMYZIgWME5GktXE
	oMSddNPyfLl9COfHx+JfKcltoH7HWfkjIudZAezBsNmZ54OIliZtrUn3F9XnhWyWw3tEQbqLmGG
	+rdC8kRN+fxPG/lujvz8U73D878fqwwvOFyYb2PGFSn80gb0fNACYwFDNrpapXtsLx9MCmZ1AQy
	QWOMmleTcGKTPlNsEYTFcjQDde5Izfgkpz+vYI2bOs0P/Dzh9RzHDpVnO97eRKtZW1qrPDio2Ts
	9jb/wk8rfZHAFv5GDOBWz2bDYJ3YjjyTo1f++vN7qYGpLf+nMQ==
X-Received: by 2002:a05:600c:6995:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc27a47310mr95062485e9.25.1797042030467;
        Fri, 11 Dec 2026 18:20:30 -0800 (PST)
Received: from asusbook.tailf73661.ts.net ([103.167.163.172])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3f7dc4089sm5993449f8f.42.2026.12.11.18.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 18:20:30 -0800 (PST)
From: Abdullah Aamir <abu378072@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Luke D . Jones" <luke@ljones.dev>,
	Denis Benato <denis.benato@linux.dev>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Abdullah Aamir <abu378072@gmail.com>
Subject: [PATCH] HID: asus: Support I2C APMD0001 airplane mode LED
Date: Sat, 12 Dec 2026 07:20:18 +0500
Message-ID: <20261212022019.54608-1-abu378072@gmail.com>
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
- Unregister the LED before hid_hw_stop() on remove and probe error.

Tested on ASUS ExpertBook P5440FA (BIOS P5440FA.317): bound hid-asus
to APMD0001:00 (0B05:0220) and verified /sys/class/leds/asus::airplane
manual sysfs toggling, automatic rfkill-none trigger syncing with
rfkill block/unblock, intact APMD0001:00 input name and KEY_RFKILL
capability, and clean driver unbind (backported to running 7.3 kernel;
compile-tested against hid/for-next).

Signed-off-by: Abdullah Aamir <abu378072@gmail.com>
---
 drivers/hid/hid-asus.c | 94 ++++++++++++++++++++++++++++++++++++++++--
 drivers/hid/hid-ids.h  |  1 +
 2 files changed, 92 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index e41874df5..8d0bd7ed4 100644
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
@@ -1557,6 +1594,38 @@ asus_xgm_init_err:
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
 static int __maybe_unused asus_resume(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1715,6 +1784,14 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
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
@@ -1722,10 +1799,13 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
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
@@ -1755,6 +1835,9 @@ err_stop_hw:
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->rfkill_led)
+		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 	return ret;
@@ -1770,6 +1853,9 @@ static void asus_remove(struct hid_device *hdev)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->rfkill_led)
+		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 }
@@ -1909,6 +1995,8 @@ static const struct hid_device_id asus_devices[] = {
 	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+		USB_DEVICE_ID_ASUSTEK_I2C_APMD), QUIRK_RFKILL_LED },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1), QUIRK_USE_KBD_BACKLIGHT },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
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

