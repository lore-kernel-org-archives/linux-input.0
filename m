Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377804;
	b=LzvKz8sVuYGK/Bb3G5PJWi1LhvgeeS4zg7mL4tbjF3pstRhW5ALbkDiQdsGz67XOX16v
	 xfPvLVI70mGFHJoiAWqcbftgXdaArfP0GJbwV+XlQ+Im9Rjzgw7NwmNxVw1fyM8sOrcU7
	 /3itePNfCigJ6h/11PSRBJJUzFjXOO02o4gcG17Cw7vedyQEfJ++72qKtSwPKkKXnm4/a
	 rqhke7FltehPg4wR99xcXaW2DyDciwTSCJbqugrXVgUQPuvXzXVsRKBGaqbSpw0scODec
	 4J4E4eQnGXgE8YqxdvgeNnNZBHkOybAINXvEaJDlNjojMH/9hKsN4UreVI5O67Js8BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gEi82zZPDOQ5bAdRkXzE8Ai2zzji0brp4pgZNiqevBM=;
	b=Luvltl01N6N+MYJNMp0OHpBD9GDRyYqhjrHyrdmO1p6ge6dj/YA2AviicgmDmOCodXWQ
	 lGXvL13GMpKi9E2nTXOeqhgWKQIYX8md3uK3iZgHCj/84DwbxuPEuDOR1xHe2pkaXoUzM
	 WN2B0A6E3+wrZ8RdeLZfKIH/Gr5atgsYhcmVQmIuxrLda7VOToENsGRmAmftcMLzXBQMn
	 /QZ8povEEV9x5IkXjgAYgEYHEDy5Z3Mdg+sV99tOZwOUUsIlAD246jYxY+4qay16Kx2yD
	 3CoKnjgMOaiIvdOWLv6zHqxs8WxOgPZ7vS4Q8tW8fy2Id/1NPbCt+erWwDLmPGpDAUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXhdzW2T;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93471606A32D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93471606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hXhdzW2T
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d60183f9so1422649c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377803; x=1797982603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gEi82zZPDOQ5bAdRkXzE8Ai2zzji0brp4pgZNiqevBM=;
        b=hXhdzW2TvPgz0NaSO1+sfN+vUHADFxe9qWAEulZPwEEghiMwWPHL3EuR3TqQkekMAx
         AJzT829TCm2J/Izuv0f8NA5DOY6Ej94o7MIuolVDWa+H4nsGmt3qlzRwmbH0V2iPkkc4
         l0RXjNlQF36PSWNb+iCs6KZ2UPMvqbl0Gs/lTS5XBL+GsK03ujhZ5K4kHg5lL0ap11ys
         aCVgkAdoLuh1nz6dM/47mEuNvNIqmmyeIFlNAUU/thyq0W03cHf+ncON0CfU5/hwFy3E
         mxORUD8PcwT1q8F17QPEKGJg1EwizP5oGyWn9bNyTAUuPjmQJQ7OYb6KzjxSHvcUc6Xs
         e4Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377803; x=1797982603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEi82zZPDOQ5bAdRkXzE8Ai2zzji0brp4pgZNiqevBM=;
        b=Zko+kR8+uWpXtGCCkvSILcEkScMzeWpwZaAneg23ArH5HT0eBBmaGFP/iYValQNbns
         pXJtPPoURtHkFjHPMyPhuXUr9IlzsRJ58QWg1lLP36K0MaUyF3g7Ap6EyShVMNkNHRld
         IEpZS9zLHUhDnpMpmH5Y/OJfvUQHejjXvjK4xyQK2RPHdGuyCNbBhPzFBvgeRpJuEQD/
         IkG0mWOy2TlQCRCtb0dVai9j5qD+lX/aMUceU/626LWJwUDUw5e6ckhpv5pDzDY5r+Bs
         vPNrbUBPb7uEeh4Ex6p85CA2CkmYIhn0D6OPkYc61CAUBScW8qkSFtSvKjEG8drDvw+o
         8zSg==
X-Gm-Message-State: AB4q+uG/m+NAAgPVRXwPMllha7vp85O/VFq8aw4vYKDv1VT/Jnsrew3j
	AfyMCmxi7h5JlotDh/DHbU9Mjoye4duXBZxDgGXmjzrI7ayZEJKF/U0r
X-Gm-Gg: AZFdTZehER57G6bMjoQC009EdSzVGZ1ho2jV6OQC+ukea/p5FEpwqbSCDDnukNGRA1N
	JHJLvn4KBQ52X12YOvUnb3xJF9c9UOlrCGp36Prk/NJpb8iUrEVFJZAxkC3b32rft5hQaPw7ryK
	3fxdqg3fjyol8bIKoWOUHmvNdNtZcJoX5t5VyDamC6HIgag4b5e5XmVZSsx2lkX7iQJGDZlFA2J
	M+jaeW9hv1ES6XHL/bHNR+fNU3XeLy7a7UdFvlpjArQX3IJeIC36kh1quVy6fn0n1/yG6ZFHY2z
	HHnrrqnKaDdNr1GyT1RDIlJ1TfpSLem+81yVkaDlc7dWK2cKXgpsrIPJ2/D8G9x8iMU2AEtPGyU
	YsdRsj4bnGz9J498yTJ+DKj2GuaUaEPZ/FR2kSygQdBNTuw0GZzHjYk9OagDXCVoXq7sZDLBX/u
	TV/E90W60Y36oRcjxIXsDAsOQG7HfTehgJIIjbH/YfjVTnqgGisPOjgYmGCLOAheo4h+piRQlSC
	x2RmX4Sxpy8PIsVicpphFr0DIfe1wEKad29Sey3ff8KBb1un1DQz4j5fRro1s1v65fzOOCwAAW3
	3HgTgfCqC2YyRbhwdr5rUWWVczdcQEA4swoL9xFajSL6T/1bjL6rSWsidYyc27MGqd4gyDmrV41
	4tdPYrq6jy/YfUyrDPlJUbiJvWxGYuQ==
X-Received: by 2002:a05:701a:8148:10b0:1b5:2746:8cee with SMTP id a92af1059eb24-1b85913770fmr1028381c88.18.1797377802647;
        Tue, 15 Dec 2026 15:36:42 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:42 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
Date: Tue, 15 Dec 2026 15:36:33 -0800
Message-ID: <20261215233634.1433248-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

The RGB brightness callback takes cfg_mutex, allocates with GFP_KERNEL
and waits up to 5 ms for the MCU reply, but brightness_set must not
sleep. Register it as brightness_set_blocking so the core defers the
call to workqueue context. The sysfs store returns before the MCU
reply arrives, and the core reports failed writes, so the callback
returns the error instead of logging it. The -ENODEV reply during a
switch to IAP and the -ENOSYS reply during module removal are expected
and are reported as success.

The workqueue path needs its own gates. Drop all MCU writes while
suspended and drain queued work before the transport stops. There is
no replay, so a dropped write leaves sysfs and the MCU apart for one
suspend cycle. Hold led_access across the profile composition in the
callback and in both stores, so a queued write never reads a
half-updated color. The lock order is led_access then cfg_mutex. Clamp
brightness above the maximum and publish the applied value.

Clear rgb_registered and unregister the classdev before closing the
transport, so a worker past the flag check cannot write after usbhid
freed the output URB. Both are skipped when setup never registered the
classdev, and the later devm action is a no-op.

Fixes: be6d7dbb368ba840d7f7624d90e93d0acb2a1e94 ("HID: hid-lenovo-go-s: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 144 +++++++++++++++++++++-------------
 1 file changed, 90 insertions(+), 54 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 3692d6d5d23b..70b94649f7db 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -39,6 +39,7 @@ struct gos_cfg_drvdata {
 	struct delayed_work gos_cfg_setup;
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
+	bool suspended;
 	struct mutex cfg_mutex; /*ensure single synchronous output report*/
 	int cmd_status;
 
@@ -472,6 +473,12 @@ static int mcu_property_out(struct hid_device *hdev, u8 command, u8 index,
 	if (header_size + len > GO_S_PACKET_SIZE)
 		return -EINVAL;
 
+	/* The transport is closed while suspended and writes are not replayed.
+	 * Pairs with smp_store_release from hid_gos_cfg_suspend
+	 */
+	if (smp_load_acquire(&drvdata->suspended))
+		return -EBUSY;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	/*
@@ -997,19 +1004,23 @@ static ssize_t rgb_effect_store(struct device *dev,
 		return ret;
 
 	effect = ret;
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      led_mc->led_cdev.brightness,
-			      drvdata->rgb_speed };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	if (ret)
-		return ret;
+	/* Compose, write, and publish the effect as one step. */
+	scoped_guard(mutex, &led_cdev->led_access) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      led_mc->led_cdev.brightness,
+				      drvdata->rgb_speed };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		if (ret)
+			return ret;
+
+		drvdata->rgb_effect = effect;
+	}
 
-	drvdata->rgb_effect = effect;
 	return count;
 };
 
@@ -1076,19 +1087,22 @@ static ssize_t rgb_speed_store(struct device *dev,
 	if (val < 0 || val > 100)
 		return -EINVAL;
 
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { drvdata->rgb_effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      led_mc->led_cdev.brightness,
-			      val };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	if (ret)
-		return ret;
+	/* Compose, write, and publish the speed as one step. */
+	scoped_guard(mutex, &led_cdev->led_access) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      led_mc->led_cdev.brightness,
+				      val };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		if (ret)
+			return ret;
 
-	drvdata->rgb_speed = val;
+		drvdata->rgb_speed = val;
+	}
 
 	return count;
 };
@@ -1256,8 +1270,8 @@ static ssize_t rgb_profile_range_show(struct device *dev,
 	return sysfs_emit(buf, "1-3\n");
 }
 
-static void hid_gos_brightness_set(struct led_classdev *led_cdev,
-				   enum led_brightness brightness)
+static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = lcdev_to_mccdev(led_cdev);
 	struct gos_cfg_drvdata *drvdata = container_of(led_mc, struct gos_cfg_drvdata, led_mc);
@@ -1268,34 +1282,34 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 /* Pairs with smp_store_release from gos_cfg_setup */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	if (!rgb_registered)
-		return;
-
-	if (brightness > led_cdev->max_brightness) {
-		dev_err(led_cdev->dev, "Invalid argument\n");
-		return;
-	}
+		return 0;
 
-	index = drvdata->rgb_profile + 2;
-	u8 rgb_profile[6] = { drvdata->rgb_effect,
-			      led_mc->subled_info[0].intensity,
-			      led_mc->subled_info[1].intensity,
-			      led_mc->subled_info[2].intensity,
-			      brightness,
-			      drvdata->rgb_speed };
-
-	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
-	switch (ret) {
-	case 0:
-		led_cdev->brightness = brightness;
-		break;
-	case -ENODEV: /* during switch to IAP -ENODEV is expected */
-	case -ENOSYS: /* during rmmod -ENOSYS is expected */
-		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
-		break;
-	default:
-		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
+	/* The early-return path of led_set_brightness queues an unclamped value. */
+	brightness = min_t(enum led_brightness, brightness,
+			   led_cdev->max_brightness);
+
+	/* Compose and write as one step against multi_intensity stores. */
+	scoped_guard(mutex, &led_cdev->led_access) {
+		index = drvdata->rgb_profile + 2;
+		u8 rgb_profile[6] = { drvdata->rgb_effect,
+				      led_mc->subled_info[0].intensity,
+				      led_mc->subled_info[1].intensity,
+				      led_mc->subled_info[2].intensity,
+				      brightness,
+				      drvdata->rgb_speed };
+
+		ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
+		switch (ret) {
+		case -ENODEV: /* during switch to IAP -ENODEV is expected */
+		case -ENOSYS: /* during rmmod -ENOSYS is expected */
+			dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
+				ret);
+			return 0;
+		default:
+			if (!ret)
+				led_cdev->brightness = brightness;
+			return ret;
+		}
 	}
 }
 
@@ -1644,7 +1658,7 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = hid_gos_brightness_set_blocking;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, gos_rgb_subled_info,
 						   sizeof(gos_rgb_subled_info), GFP_KERNEL);
@@ -1673,6 +1687,12 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 
 	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
 	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
+	/* Drain queued LED work while the transport is still open. */
+	if (smp_load_acquire(&drvdata->rgb_registered)) {
+		/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
+		smp_store_release(&drvdata->rgb_registered, false);
+		devm_led_classdev_multicolor_unregister(&hdev->dev, &drvdata->led_mc);
+	}
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 	hid_set_drvdata(hdev, NULL);
@@ -1694,6 +1714,9 @@ static int hid_gos_cfg_resume(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	/* Pairs with smp_load_acquire from mcu_property_out */
+	smp_store_release(&drvdata->suspended, false);
+
 	if (cfg_registered(drvdata))
 		return 0;
 
@@ -1714,6 +1737,9 @@ static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 	if (!cfg_registered(drvdata))
 		return hid_gos_cfg_resume(hdev);
 
+	/* Pairs with smp_load_acquire from mcu_property_out */
+	smp_store_release(&drvdata->suspended, false);
+
 	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
@@ -1830,7 +1856,17 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
+	/* Drop queued LED writes before the USB core ceases I/O. There is no
+	 * replay protocol, so a write lost here stays out of the MCU until
+	 * userspace writes it again.
+	 */
+	smp_store_release(&drvdata->suspended, true);
 	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
+	/* Not initialized until the LED is registered. Pairs with
+	 * smp_store_release in cfg_setup.
+	 */
+	if (smp_load_acquire(&drvdata->rgb_registered))
+		flush_work(&drvdata->led_mc.led_cdev.set_brightness_work);
 
 	return 0;
 }
-- 
2.56.1

