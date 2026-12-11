Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=0Xh9I5hVsaeRAFl3ig/9tI/z8X6spKFuRD51sIrfRdSa8fV1FcpoSQjYmyfc16HnhPfh
	 eQG1j4IQ1QUuegAQugo3WH0R3LUUPRtW/00WK/6viqEz7dXGZDYG3mZANRATx4+Jpe2TO
	 t1Ws6qlLLWwUH0P/L3wr9TmGlXD1ajLOwPaxOxeMNws4oE9xACHACe6I3ilAGlHGo2sWc
	 5uz1Ccu4ZS0/ABZsu8Vn8u+siqP1pQdbOEAswIR3Z4tUhTrvfTk94DmozxvdJ7pFJOmtl
	 kOsWLVl4D8/HhraiAHh9PYY+1skRxShkZklRUcCz7dxv+kXHUpsSkbYFzxkBbHFbIlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
	b=G5i0HY8BDF8N1xJhrD8HYvskF3M9H8HXDezFPrOVin521/Answ8O/4MWVsrTiqE/9Kin
	 A/BF97BZbj4+HHnRd3pUsFPfM/i38fTHgx+BTZv8CElZbVH6Jf5z8CEmMwUY161YxIc24
	 6F9S4TnzDcOQ/mDlbZDfhNgnEYqBGJrQxEi4TI42y15Ho2gwaZUNad3a9x2ZtxtQ1S6Pp
	 AuzhxzNHaeKkZBgb139algtecjLwobw4H2qrybycDvedh6diRrlV2Qy+lHmSvc+48qaSf
	 E/G1qde9ObO3HWV2YX4gDC5+eQhquuBT7xz9CoA9UaGsGAH5zqXyb1GaTHiQTYCXO+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRu3e5LQ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEE4606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KRu3e5LQ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so630319eec.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958528; x=1797563328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=KRu3e5LQfYfNU2oZXenn6Ah+lrL9BGWoxwPRTpx4IS1npuyRVCEUQWkSI7tZW+2NzU
         ML50hqKC4oUtxQc4v3Qwoorjpa/dUZ4gpJZrGRXpo4VjoGqPSUAuU99QrOIFJSLD+h8s
         /Cb1BJ8lwSYw8fmRANOZiC7gUFLJmYnsO7Rn/YON+qqEe8/0vMUWlXHztzK8ikHYH0yI
         LWITq0ytyxTeo64zzkio0FDgCQJyWhzETCfiYUqImZG/JA++3gDdzsF0Sknw32CU9TRs
         v+7MRK1MJaBDg/Sn2AVq24KP6JUCu8/Z2sKQkbgK24jM9Ax7dUWsXwiLkWr5sx+Ln+KR
         3clQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958528; x=1797563328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XRZ+pb0wik8XvwExxgJS5Ae06cY0lPwfMCU1D2LPrPQ=;
        b=lKYwL2huE4RkarnfMnkJ/rMhbFYIbcT9XJ9fTYrn5fOII66ItjH+mZ0Ml8Au9AmPp1
         jdABr20ROopFbChlWEsSDT3yKokC0jJUcEuLo21e9I9qpZOkoVMh37uddED+Nt542JhC
         D9XWPvffgkD4wEkKD518An9ciN0jRLA9WlHnISk0xtGSBjIqwlMtyYeYSnw66aXr13A5
         Fxjc31SHMVpFLOj90n1Lq9fHhz6ixAb5qQUV8j2//lUwEY/iEwIMO6+Fyso36kFVmoEv
         vOJ0GpQ8XW3tGxtTp9wbQ2m6B5ghOvFysV9eyfPg4RTiPVgB6sV9j5KiPhnTdT+cV1K7
         k2Zg==
X-Gm-Message-State: AB4q+uFxZj3gQSk9LQB2qxc6pr3bTLnRdYDxi/34PfS4g5wO2Pv27cvv
	sr/GJNfnfGtsD34wMcrE63mHnyeM/TJe7PKhsFjPsSQDvpUlHAvSCGRo
X-Gm-Gg: AZFdTZfjYQCL0hVR69jlvI4TCVg8/gMzWGYZT/C0/ijrPJ2qfdUJtyFHTMG11r5rj0N
	FsPHGc0+GqqSWd1mvYcs8eXGuwhj2JbqwLe9ZN7OCCsD4PXNdMosw1bWUaJ/8x2glYcXWCw7zoR
	KVwzybbqwSt97Yjsk/Gv5uGd3q4mlSJZMYmLcvACnMX5NeIbEhWz8oO7YiDMBI2tJCr20iukc6j
	jbiS4l8Lcs57mE4q74S5kHNHYPSf6RIr7WimYPm679aPLLQiaQ+4C7jafMcl4gsPuH55UZ0MjQ1
	vhLJnR2LwzIImTLF8AP6P5+Yw6bUiP9o4dwkeZdWsweYNHG6aOje9MZRYx3OhN+SW2UcqUrbtp/
	x2e6m3kEXLMYmQ2aWC0WhpoQLfPYZZgwZxnZNmVAHOY7Zzy9rMUQm3xMj/NaUokdv1GrNDYHRif
	wLLCE/LvgilPYrxG7yOPJ0R8j88q6sX2Jeov55bPQWMAnvpq/xtoOcz0ka/YT9TygDiKYnk8fLP
	1bbazUZVKtybeiKxnyNANlreN2kxyZK/PQQQeU14o1hAcoShXMl9i6HB5dBROSfQPDRTpywrqsl
	wQvzS517Yp5gA5yzubOjKXxgU3YNj03nSiOwS47qfr+BIG0hLKHMjqQ0OioToxmp9GlXzILCyev
	cpgRkAYLWdzCVk0cyQLnYg+KF529HTleVJuU4XOeuPfA0N/ceZgI=
X-Received: by 2002:a05:7301:9c83:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-389e36b25e6mr1233158eec.32.1796958528099;
        Thu, 10 Dec 2026 19:08:48 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 3/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Thu, 10 Dec 2026 19:08:38 -0800
Message-ID: <20261211030844.1379480-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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

The driver keeps one spinlock per data family and takes it on both sides
of the MCU. The reply handler and the attribute paths use the same lock
for the same field, and profile_lock only publishes which reply is
outstanding. The RGB family does not follow that. claw_profile_event()
writes rgb_frames, rgb_speed and led_cdev.brightness under frame_lock,
while effect_store(), enabled_store() and speed_store() wrote their field
under profile_lock, and claw_apply_rgb_state(), effect_show() and
enabled_show() read them with no lock at all.

Take frame_lock for the whole family. claw_apply_rgb_state() reads the
effect selection before calling the apply helpers, which take that lock
themselves to write the frame data, and claw_write_rgb_state() builds
its report from one critical section, so a store landing mid-sample
cannot produce a report that mixes values the MCU was never given.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 47 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 48ce986a056e..4836d4e6490c 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -366,7 +366,7 @@ struct claw_drvdata {
 	enum claw_rgb_effect_index rgb_effect;
 	struct led_classdev_mc led_mc;
 	struct delayed_work rgb_queue;
-	spinlock_t frame_lock; /* lock for rgb_frames read/write */
+	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
@@ -1273,8 +1273,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
-			drvdata->rgb_frame_count, 0x09, drvdata->rgb_speed,
-			drvdata->led_mc.led_cdev.brightness };
+			drvdata->rgb_frame_count, 0x09, 0, 0 };
 	u16 write_addr = drvdata->rgb_addr;
 	int f, ret;
 
@@ -1284,6 +1283,11 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	if (!drvdata->rgb_frame_count)
 		return -EINVAL;
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		report.speed = drvdata->rgb_speed;
+		report.brightness = drvdata->led_mc.led_cdev.brightness;
+	}
+
 	guard(mutex)(&drvdata->rom_mutex);
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
@@ -1446,10 +1450,18 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 /* Apply current state to device */
 static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
-	if (!drvdata->rgb_enabled)
+	enum claw_rgb_effect_index effect;
+	bool enabled;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		enabled = drvdata->rgb_enabled;
+		effect = drvdata->rgb_effect;
+	}
+
+	if (!enabled)
 		return claw_apply_disabled(drvdata);
 
-	switch (drvdata->rgb_effect) {
+	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
 		return claw_apply_monocolor(drvdata);
 	case CLAW_RGB_EFFECT_BREATHE:
@@ -1505,7 +1517,7 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1519,6 +1531,7 @@ static ssize_t effect_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	enum claw_rgb_effect_index effect;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1526,10 +1539,13 @@ static ssize_t effect_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	if (drvdata->rgb_effect >= ARRAY_SIZE(claw_rgb_effect_text))
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		effect = drvdata->rgb_effect;
+
+	if (effect >= ARRAY_SIZE(claw_rgb_effect_text))
 		return -EINVAL;
 
-	return sysfs_emit(buf, "%s\n", claw_rgb_effect_text[drvdata->rgb_effect]);
+	return sysfs_emit(buf, "%s\n", claw_rgb_effect_text[effect]);
 }
 
 static DEVICE_ATTR_RW(effect);
@@ -1569,7 +1585,7 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1583,6 +1599,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	bool enabled;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1590,7 +1607,10 @@ static ssize_t enabled_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	return sysfs_emit(buf, "%s\n", drvdata->rgb_enabled ? "true" : "false");
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		enabled = drvdata->rgb_enabled;
+
+	return sysfs_emit(buf, "%s\n", enabled ? "true" : "false");
 }
 static DEVICE_ATTR_RW(enabled);
 
@@ -1626,7 +1646,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1640,7 +1660,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
-	u8 speed = 20 - drvdata->rgb_speed;
+	u8 speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1648,6 +1668,9 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 			return -ENODEV;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		speed = 20 - drvdata->rgb_speed;
+
 	return sysfs_emit(buf, "%u\n", speed);
 }
 static DEVICE_ATTR_RW(speed);
-- 
2.56.1

