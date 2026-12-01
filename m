Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160711;
	b=bb+L7JQAm7cZzBi7BTP9QdJCbyaa8HJfp9CTMJtZJuhoNmaTrE/6qGagzaGwzSg72tcr
	 yUE/nVWqmKGnyrgJ3I9R49pMCiXoBFNf5v4OtR5jYG7v2xAmTDTJi711SpXEPVFe1lX2P
	 b4tm/mNsbF1sH0cNt+ZY/UI5/HixlyUpw88JkeEkd4N7xRFkm6piOxpCUw2JA14A+9BSp
	 O9YFRGBeNWKCieRoT/7Jm61oQUfpuA5FOaU/5F0h1cLeHUG1qL2WOYjyR11cYfWh91C1a
	 j9uiOWA5zQTsK/qVh/sXtzu63EWwZK8visqsSOKdp9cg7bpMn0vpBOcilx8vfOfEruQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0kFOBN3KRAwjCugB2fYQLp3cmFV0PUfLQg6pTqABUDM=;
	b=OCEmoIFAlKs72uACvHyKuSuYbg7hPgYlqsNA1WOX0awnjylikJ/VRYJdL/IHGIlvypyO
	 1G1/a2sGlPHBQicaPlbCTxA6D3b+y8Y7e1iP6LdJ6vm8wtDVckMBn5NvSDx95zKyJ14oa
	 ZWayIx/sZT3DG5IFGgwPduLg5ct27IA+JbojHbe3QbsOakV+rErDt38YUhkEWCnSXhlAJ
	 SBn0XgMOAxlhsCKil0dBf5qREEPpMc0RMeCntjKjo6ver+gun/EoAcTZCtvUaXMu9Aua3
	 X1PiZuQYbSlAKtsveSBnxKg2JpMfJDvBxsG56zF96vPgOswI5CXXQSAEgGlzBpMgOvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IL5tKCGK;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF5E606A320
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 21:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF5E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IL5tKCGK
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae25dcbd81so118880841fa.3
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 13:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160709; x=1796765509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0kFOBN3KRAwjCugB2fYQLp3cmFV0PUfLQg6pTqABUDM=;
        b=IL5tKCGKIU5EX26ZnV4Cnk/vCToY5jpgN0MdcBjkPhF/aFb26ffWiiwlHBUR8AqyHP
         ZQZVYlf5SKQKKmvp69jlJ5eMbFPUCMC7cZZIT3M6jSGO7NZd3R4Bd9M2jBkx1eDL0FBm
         vysRAOsLVbAW3NJxRFBA5xPKy6yr5anYS442Crn8JihK/X71mFvbRgPKgGQWy4zoRXfk
         JZ2Jl+aTWSnB+i2tKHEaLdIaCx0RPZJqVtgxelZV64WuMKEOnL1sKeKe6vztGhKJM9Y+
         NePvum9ZeK5MHfbMqR7t30As2IzLGtkLxmaWiBXh0PJx59gW53ke12X8nlkT7fHzcs1w
         P4nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160709; x=1796765509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0kFOBN3KRAwjCugB2fYQLp3cmFV0PUfLQg6pTqABUDM=;
        b=waDw33MrsHQnt6sI4VC1DmexiFFzK1w8O/Sh+/qvsI2DvzgSeiU1NNbRWgB86TbYrE
         HuDJbM+GK5OjfL+yCK1c4EiKMurYeocPOfGs/RIK3T6hUYIn5igMlz7jPdXXVR8j9jSI
         TnBzfp/BRwnBKNmd8xBeP0cQJHkGgu+t+UOoZWhrcoAj3kgapyFx0j1HmLtoVS4wycRx
         7+RH7RmnMu78BO7HUh/mclvrqUrfsO6n/dsM8qCY8aYPsVQp6uYLqja4OSCUQ25kyxpW
         OjSuyu9wDJw3l75U95xKEe1hzGg3ggS6sYfpnuK4uzm7UqAKE4MNK/KcDAahGikZnPSl
         4ofw==
X-Gm-Message-State: APuU4Z8vOOuVtxYEDlDcY9us8qW3WhmJ11LiQCMD0tWPVD64ztUp+kXU
	BO3x3WuZLdaEm+LTS4WK1UwtYmxizNBz2AFlmAE/VBZGPA2KpkDFDCQM
X-Gm-Gg: AZFdTZfXahNpkv6flrQZ/UUpHjhdPxdsb4IzSZWcwvfumZ6zxCZclRyCANYo5LqTWQe
	Kt70K01GBCY7QtAYyD3p6NtPn+k/WakSZ2f31/Qyfce6jWlqDbUkkdt57OWVcRIocinu7jtPB3B
	cGZ4BQ0iF85MHgGtbZlaHzHH9BFt2b6e9N33YbHwI5sSMyvr+OY8iQZg/bcvUV1vXgqZ+Teq9+x
	uGVgZtD0ecyEcCc46+R9/yBcNw/qE8lv2IVfXrU8nzJuyLvfzbODVL7khHcN59eFPGPz8GowNmo
	EAuB2tpcIm6lQmfB9zFbMWIqz9A9b7zFOaJ9t75WJNeH63fLM92x3yphtzK9mqxgD9ctrKs+xSe
	dSg0RPjiEQhh/SJnSVxzlanW6V196PzzfrijuoWqYQGdhOz9Hs1/SKbJ3uJlmkcf+Nx7S3U0P3E
	CRQziFYo8DNL0zmLaaPsEpmM9WWWcIa6hQCcSMNmpMCM5Fid7dxcCBsE7mQCSX6292t8YDdZudt
	1r+8wZClV135QWQjCMaJf0wEks6e1+JxaiUieP1LNEHUhoURXiZD9KBOE2fFqs24Xo5kiGObBjT
	WIHfcpdL5RRibVU1zyfTFsU9mSfhIx+OBnsdY5A5NvGUGg0hOYkIQiXIBxqXW1tGVTBs8lWAl02
	Aiw==
X-Received: by 2002:a05:6512:2354:b0:5c3:480c:9908 with SMTP id 2adb3069b0e04-5c3480c9c59mr4256059e87.4.1796160708441;
        Tue, 01 Dec 2026 13:31:48 -0800 (PST)
Received: from fargo (0x573d5d96.static.cust.fastspeed.dk. [87.61.93.150])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8044e3c4sm93708171fa.4.2026.12.01.13.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:31:47 -0800 (PST)
From: "Jesper B. Christensen" <jaytersen@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: linux-input@vger.kernel.org,
	jikos@kernel.org,
	bentiss@kernel.org,
	"Jesper B. Christensen" <jaytersen@gmail.com>
Subject: [PATCH v3] HID: asus: support the Zenbook A14 (UX3407RA) keyboard backlight
Date: Tue,  1 Dec 2026 22:31:12 +0100
Message-ID: <20261201213143.5377-1-jaytersen@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The ASUS Zenbook A14 (UX3407RA), a Qualcomm Snapdragon X2 Elite
(Hamoa)-based laptop, carries its main keyboard on an I2C-HID device
with the ID 0B05:0220. Its Fn/media hotkeys are emitted as vendor-page
(HID_UP_ASUSVENDOR) usages on report 0x5A.

In addition to the the standard I2C keyboard quirks and the keyboard
backlight quirk, a few new have been added:

  QUIRK_KBD_REPORT_SIZE: The UX3407RA seems to only accept 64 byte
   reports
  QUIRK_KBD_OOBE: Refactor existing Out-Of-Box mitigation into a
   quirk.

The keyboard backlight is software controlled. Since WMI is not
available on Snapdragon based platforms this change registers a
separate led device that sends hid reports to the Embedded Controller
(EC).

Signed-off-by: Jesper B. Christensen <jaytersen@gmail.com>
---
 drivers/hid/hid-asus.c | 74 ++++++++++++++++++++++++++++++++++++++----
 drivers/hid/hid-ids.h  |  1 +
 2 files changed, 69 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index f8339740b9ba..93d90ac5655e 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -68,6 +68,7 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define ASUS_FAN_CTRL_KEY_CODE 0xae
 
 #define SUPPORT_KBD_BACKLIGHT BIT(0)
+#define EC_KBD_MAX_BACKLIGHT 3
 
 #define MAX_TOUCH_MAJOR 8
 #define MAX_PRESSURE 128
@@ -102,6 +103,8 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define QUIRK_ROG_ALLY_XPAD		BIT(13)
 #define QUIRK_HID_FN_LOCK		BIT(14)
 #define QUIRK_FILTER_CAMERA_COMPANION	BIT(15)
+#define QUIRK_KBD_REPORT_SIZE		BIT(16)
+#define QUIRK_KBD_OOBE			BIT(17)
 
 #define I2C_KEYBOARD_QUIRKS			(QUIRK_FIX_NOTEBOOK_REPORT | \
 						 QUIRK_NO_INIT_REPORTS | \
@@ -176,6 +179,7 @@ struct asus_drvdata {
 	bool battery_in_query;
 	unsigned long battery_next_query;
 	struct asus_hid_listener listener;
+	struct led_classdev kbd_led_cdev;
 	bool fn_lock;
 	struct asus_xgm_led *xgm_led;
 };
@@ -585,10 +589,19 @@ static int asus_raw_event(struct hid_device *hdev,
 static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t buf_size)
 {
 	int ret;
-	u8 *dmabuf __free(kfree) = kmemdup(buf, buf_size, GFP_KERNEL);
+	size_t alloc_size = buf_size;
+	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (drvdata->quirks & QUIRK_KBD_REPORT_SIZE)
+		alloc_size = (buf_size > FEATURE_KBD_REPORT_SIZE) ?
+			buf_size : FEATURE_KBD_REPORT_SIZE;
+
+	u8 *dmabuf __free(kfree) = kzalloc(alloc_size, GFP_KERNEL);
 	if (!dmabuf)
 		return -ENOMEM;
 
+	memcpy(dmabuf, buf, buf_size);
+
 	/* The device may be runtime suspended, e.g. for a deferred backlight change */
 	ret = hid_hw_power(hdev, PM_HINT_FULLON);
 	if (ret < 0)
@@ -598,8 +611,8 @@ static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, size_t bu
 	 * The report ID should be set from the incoming buffer due to LED and key
 	 * interfaces having different pages
 	 */
-	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, buf_size, HID_FEATURE_REPORT,
-				 HID_REQ_SET_REPORT);
+	ret = hid_hw_raw_request(hdev, buf[0], dmabuf, alloc_size, HID_FEATURE_REPORT,
+				  HID_REQ_SET_REPORT);
 	hid_hw_power(hdev, PM_HINT_NORMAL);
 	return ret;
 }
@@ -706,7 +719,7 @@ static void asus_kbd_set_fn_lock(struct hid_device *hdev, bool enabled)
 		hid_err(hdev, "Asus failed to set fn lock: %d\n", ret);
 }
 
-static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
+static int asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
 {
 	const u8 buf[FEATURE_KBD_REPORT_SIZE] = {
 		FEATURE_KBD_REPORT_ID, 0xba, 0xc5, 0xc4, brightness
@@ -716,6 +729,20 @@ static void asus_kbd_set_brightness(struct hid_device *hdev, u8 brightness)
 	ret = asus_kbd_set_report(hdev, buf, sizeof(buf));
 	if (ret < 0)
 		hid_err(hdev, "Asus failed to set keyboard backlight: %d\n", ret);
+
+	return ret;
+}
+
+static int asus_kbd_set_brightness_cdev(struct led_classdev *led_cdev,
+				    enum led_brightness brightness)
+{
+	struct asus_drvdata *drvdata = container_of(led_cdev, struct asus_drvdata, kbd_led_cdev);
+	u8 level = (u8)brightness;
+
+	if (level > EC_KBD_MAX_BACKLIGHT)
+		level = EC_KBD_MAX_BACKLIGHT;
+
+	return asus_kbd_set_brightness(drvdata->hdev, level);
 }
 
 static void asus_kbd_wmi_fan(struct hid_device *hdev, struct hid_raw_event_data *data)
@@ -996,7 +1023,7 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
 	if (!(kbd_func & SUPPORT_KBD_BACKLIGHT))
 		return -ENODEV;
 
-	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16")) {
+	if (drvdata->quirks & QUIRK_KBD_OOBE) {
 		ret = asus_kbd_disable_oobe(hdev);
 		if (ret < 0)
 			return ret;
@@ -1012,10 +1039,29 @@ static int asus_kbd_register_leds(struct hid_device *hdev)
 	drvdata->listener.brightness_set = asus_kbd_backlight_set;
 	ret = asus_hid_register_listener(&drvdata->listener);
 	if (ret < 0) {
-		hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
+		if (ret != -ENODEV) {
+			hid_err(hdev, "Unable to register kbd brightness listener: %d\n", ret);
+		}
 		drvdata->listener.brightness_set = NULL;
 	}
 
+	// Non-x86 architectures do not have WMI, just register a led
+	// device directly
+	if (ret == -ENODEV) {
+		drvdata->kbd_led_cdev.name = "asus::kbd_backlight";
+		drvdata->kbd_led_cdev.brightness = 1;
+		drvdata->kbd_led_cdev.brightness_set_blocking = asus_kbd_set_brightness_cdev;
+		drvdata->kbd_led_cdev.max_brightness = EC_KBD_MAX_BACKLIGHT;
+		ret = led_classdev_register(&hdev->dev, &drvdata->kbd_led_cdev);
+		if (ret < 0) {
+			hid_err(hdev, "Unable to register kbd brightness led: %d\n", ret);
+			drvdata->kbd_led_cdev.brightness_set_blocking = NULL;
+		} else {
+			asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev,
+				drvdata->kbd_led_cdev.brightness);
+		}
+	}
+
 	return ret;
 }
 
@@ -1499,6 +1545,9 @@ static int __maybe_unused asus_resume(struct hid_device *hdev)
 	if (drvdata->listener.brightness_set)
 		asus_kbd_backlight_set(&drvdata->listener, drvdata->kbd_backlight_brightness);
 
+	if (drvdata->kbd_led_cdev.brightness_set_blocking)
+		asus_kbd_set_brightness_cdev(&drvdata->kbd_led_cdev, drvdata->kbd_led_cdev.brightness);
+
 	return 0;
 }
 
@@ -1636,6 +1685,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		}
 	}
 
+	if (dmi_match(DMI_PRODUCT_FAMILY, "ProArt P16"))
+		drvdata->quirks |= QUIRK_KBD_OOBE;
+
 	/* Laptops keyboard backlight is always at 0x5a */
 	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
 	    (asus_has_report_id(hdev, FEATURE_KBD_REPORT_ID)) &&
@@ -1676,6 +1728,9 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->kbd_led_cdev.brightness_set_blocking)
+		led_classdev_unregister(&drvdata->kbd_led_cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 	return ret;
@@ -1691,6 +1746,9 @@ static void asus_remove(struct hid_device *hdev)
 	if (drvdata->xgm_led)
 		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
 
+	if (drvdata->kbd_led_cdev.brightness_set_blocking)
+		led_classdev_unregister(&drvdata->kbd_led_cdev);
+
 	asus_worker_stop(drvdata->worker);
 	hid_hw_stop(hdev);
 }
@@ -1813,6 +1871,10 @@ static const struct hid_device_id asus_devices[] = {
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD),
 	  I2C_KEYBOARD_QUIRKS | QUIRK_FILTER_CAMERA_COMPANION },
+	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
+		USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD),
+	  I2C_KEYBOARD_QUIRKS | QUIRK_USE_KBD_BACKLIGHT | QUIRK_KBD_REPORT_SIZE |
+	  QUIRK_KBD_OOBE},
 	{ HID_I2C_DEVICE(USB_VENDOR_ID_ASUSTEK,
 		USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD), I2C_TOUCHPAD_QUIRKS },
 	{ HID_USB_DEVICE(USB_VENDOR_ID_ASUSTEK,
diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
index 61c1c6673de1..fc6d93338fec 100644
--- a/drivers/hid/hid-ids.h
+++ b/drivers/hid/hid-ids.h
@@ -222,6 +222,7 @@
 #define USB_DEVICE_ID_ASUSTEK_T304_KEYBOARD	0x184a
 #define USB_DEVICE_ID_ASUSTEK_I2C_KEYBOARD	0x8585
 #define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_KEYBOARD	0x4b42
+#define USB_DEVICE_ID_ASUSTEK_I2C_ZENBOOK_A14_KEYBOARD	0x0220
 #define USB_DEVICE_ID_ASUSTEK_I2C_TOUCHPAD	0x0101
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD1 0x1854
 #define USB_DEVICE_ID_ASUSTEK_ROG_KEYBOARD2 0x1837
-- 
2.53.0

