Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950756;
	b=NrkD6q4vIKugm8yXVmHpwUr5S0xU8zAY68wz6pXGKQQFWPfTmMbNbc7gebYlIeMWBLeJ
	 tW7yckf1BIqtpIX8Vy2Cu77U8LRRi1Ad3w9vhi+i1gCP4i8xTWYDQxWSP0/TvvITWCa2h
	 l3rhPLs7PWXlUjOSUIUitEB4v4H1sBzmpLTs1rYtSGQf1GMksKlDPF/S0XYRXo06d/sxU
	 QVc2e0nWFMkHUdS/9wpv25gl780eCx9Vfr9ni0jgvVElPuhgKSHY/XiMOl6VETT9h5ueP
	 FMQ3K/FUSKKxHn4AdtyzIIHS21YF1GQZ6YiwTQUoqt8vWLX23HvrCmy+WgxRUmIHIIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
	b=gvSMMcg01JN60ASsUXKeldSLK5LM+Yc6cE6b6TuRkPRJIxurpeiKGdOXt0TfeFZp8VwZ
	 FXDGG/ZxzPwzAy1vV0yEH4HqB0hLArSXJ1Ls3JuqWoGksNhcHAbFUDjtaClqO/fS86/Q8
	 AV7+C3L67FrhjKq7q3HUTIP7LJnCHrdfh4xZQBQWBKnlIw2VY81T4eiCW9GAjxogAWJxa
	 hrzxWHCKfLID05yhT7yoMMCeKhz8YMkANG3IAKCCKsta+Ez4rj/JDMV2H7thYTM61+JMU
	 AmEw5F+AppjxHEYPg1xFqjCfv75hwSCz1ngso9chXNnUx0OKR4CNvGlZ8KwCI1N2jfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO7pMaen;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CC4606A682
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 00:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CC4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO7pMaen
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1aefd1bf74aso76127c88.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 16:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950755; x=1797555555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
        b=CO7pMaenrlHztfL4+Y/OQ5na3P/5tOlPdH0p1OGcOTniR/Nuhbh2PjmdnyeUpWdqlG
         HlH22d9oPpU2VZ7/u0gU9nyYsNbSqqA9qIW6fSQUMiBtvgJgU/zlqHEfAJr5wNhNrJHE
         Xed8mCXnL5ZxmuRiBNXTeokiKxzeEMSO/yxND0QqAf3SG3A/9TqBo0PSW7bsXqrS/fEC
         Q/jn+dDEibyc9x7Qqzw7+bSNozqLBPY5DzWUcOJ+QDCe/jpO90LYhJlHF4cujnDyRbnA
         atm+PEUT7AiwTA9vJN/zUCnufhw/sgxONNJqAChXzA7gj50/2sqCjbNVas9k/ja23UYK
         oRwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950755; x=1797555555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g+SPmj8Amq3LswuZh118jnvfc1PD4FP+hlD5Tbw71hM=;
        b=qXs5kYu3AOBR3A5RgYTn6m26GCXaPXpeqLeyxoQp4mk3NqFrWeqMwv61+8loB3WJAH
         0onaKy7UlGfqAmbFfkN5ZzF1aTP7UItSg4hNlxPztTOFSHPnGLCPq3FIZ+J0x1DLPbxp
         mZ0fPIl6ik1E/17kVpb4viZpDFsyIgbbQf2jX1neWjcitwMVWYSxQDfENViqf/Vv1Xfw
         7xzMQGy/oOnHiEWBmtmIxSF2+LyOmYDPUe59fMpG2lFgNW4e/Zr1nnBRC1mDqQqQgYtP
         xeMxPb6c9Ogdsg570UIbw/bI2lYezt+FmFB9+cOUiFqBlz77KmUn4Xo2L6rHSW2B0Qsy
         goqA==
X-Forwarded-Encrypted: i=1; AL+hErHnAqapumgk9ZZXSIAttYggXX7q/3nGde9/LPmnuRL7EQ2R51kEOkJsCJP8V5+uzhZGP196wHKVVnxsvQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/S9+LVU0+5WS+/NoEp255vIezXV64vJZ6OFIkmgG2pbgapV+2Q
	GspdMVbI3DGJNX+24MYq9uuktciLTK1rLrjishm62ocKrLKTyJiCBBu9
X-Gm-Gg: AZFdTZfcqk1ndXYW/bviZLub5HC4IbA6+mUQGa4gdjVTccgvt1m6zeFiyktlHiv+a9F
	eNyuILEJa5xZ+PQneArkqCMxmK/MLLqrykMpSUQYYfcF0y6DnSatrwD/ev8ZA/pt1CXHOCs9wpj
	zFRNryJ3iU2voNeMZEQDHVaHZuKgs+ppdqhs1xYuTgYVqYXsZPAk2cLsPa0TVLJqmJFxYJQxYW0
	NmCnRbnhfCNnrY9UoIOLmZX+3D1GFeB4/UH7FfW2AXF8NSRQZ9/f65eVNDFcJJlFBOiocIHnQgm
	MnbWMY9JP9ecNBkESRXIeLFEuL+1xdKphvc7j4bEturdnfvnOr7xIdueflZ62tdGShNL9h8uZvq
	GiZOfd+CcmuyBDP0q0sjt+16WJjzkSJcFzguOo2jbJQlWuvhlLvBthm1xT7Y9H1O7rsGXS6F0kg
	3Vw2i2M609maAQoXhK0p3TahDxzXS0hkARIxNiVU4hz1Icrqb8+Smz4nSQBRSLlGyMdylvpbB6y
	Qp0MIfwWaxtE/093kwp7ShhCMXQuzqlR82sfHzZSF8bGmoT/5Gx/b9qQ9yfHMxQYOXJ9OH46wHZ
	jITX69NwKEyoreAFDvmm7xY7+ltEYIX7deyk9lVLZcL9+IaPUvnb0AwHs9eYm5evyhOrzQ4hTsn
	fte1Kc5Je6fxRHXeOblNLHfLc6AT7ZYypa/SNSYZZlAmhNEqoyc4=
X-Received: by 2002:a05:701a:cc41:10b0:1ab:cbd0:1c96 with SMTP id a92af1059eb24-1b618c94132mr35647c88.4.1796950754922;
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:14 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 5/6] HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
Date: Thu, 10 Dec 2026 16:59:07 -0800
Message-ID: <20261211005908.1162868-6-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

The RGB LED is registered with brightness_set and the callback sleeps.
It takes cfg_mutex, allocates with GFP_KERNEL and waits up to 5 ms for
the MCU reply. include/linux/leds.h documents
brightness_set as "Must not sleep", and led_set_brightness_nopm() calls
that op directly in the caller's context.

The core reaches the op from a context that must not sleep once the LED
blinks. The driver has no blink_set, so led_blink_set() falls back to
software blinking, and led_timer_function() then calls the op from
timer softirq on every tick. That path sleeps in atomic context today.

Register the callback as brightness_set_blocking so the core defers the
call to led_cdev->set_brightness_work on led_cdev->wq, which runs in
process context. A brightness write is no longer inline, so the sysfs
store returns before the MCU reply arrives. The core updates
led_cdev->brightness itself and logs a failed write, so the callback
returns the error instead of logging it. The -ENODEV reply during a
switch to IAP and the -ENOSYS reply during module removal are expected
and are reported as success so the core stays quiet for them.

Clear rgb_registered before the transport is closed. The LED is devm
managed and unregisters after remove returns, so a queued write would hit
a closed transport.

Fixes: be6d7dbb368ba840d7f7624d90e93d0acb2a1e94 ("HID: hid-lenovo-go-s: Add RGB LED control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 80b5db72fce6..6069007a6c6a 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1256,8 +1256,8 @@ static ssize_t rgb_profile_range_show(struct device *dev,
 	return sysfs_emit(buf, "1-3\n");
 }
 
-static void hid_gos_brightness_set(struct led_classdev *led_cdev,
-				   enum led_brightness brightness)
+static int hid_gos_brightness_set_blocking(struct led_classdev *led_cdev,
+					   enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = lcdev_to_mccdev(led_cdev);
 	struct gos_cfg_drvdata *drvdata = container_of(led_mc, struct gos_cfg_drvdata, led_mc);
@@ -1268,11 +1268,11 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 /* Pairs with smp_store_release from gos_cfg_setup */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 	if (!rgb_registered)
-		return;
+		return 0;
 
 	if (brightness > led_cdev->max_brightness) {
 		dev_err(led_cdev->dev, "Invalid argument\n");
-		return;
+		return -EINVAL;
 	}
 
 	index = drvdata->rgb_profile + 2;
@@ -1285,17 +1285,13 @@ static void hid_gos_brightness_set(struct led_classdev *led_cdev,
 
 	ret = rgb_cfg_call(drvdata->hdev, SET_RGB_CFG, index, rgb_profile, 6);
 	switch (ret) {
-	case 0:
-		led_cdev->brightness = brightness;
-		break;
 	case -ENODEV: /* during switch to IAP -ENODEV is expected */
 	case -ENOSYS: /* during rmmod -ENOSYS is expected */
 		dev_dbg(led_cdev->dev, "Failed to write RGB profile: %i\n",
 			ret);
-		break;
+		return 0;
 	default:
-		dev_err(led_cdev->dev, "Failed to write RGB profile: %i\n",
-			ret);
+		return ret;
 	}
 }
 
@@ -1641,7 +1637,7 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = hid_gos_brightness_set_blocking;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, gos_rgb_subled_info,
 						   sizeof(gos_rgb_subled_info), GFP_KERNEL);
@@ -1670,6 +1666,8 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 
 	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
 	sysfs_remove_groups(&hdev->dev.kobj, top_level_attr_groups);
+	/* Pairs with smp_load_acquire in hid_gos_brightness_set_blocking */
+	smp_store_release(&drvdata->rgb_registered, false);
 	hid_hw_close(hdev);
 	hid_hw_stop(hdev);
 	hid_set_drvdata(hdev, NULL);
-- 
2.56.1

