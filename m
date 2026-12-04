Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343533;
	b=fXemyXmwaAbIB2SwiG95/dz/oFXVcL/9cwB9OmxQvP2AVH+uXiFFGc/J68D6CYc1ORcn
	 td83jyVJRgFulCKlQr2uv2uyAVnAIYuPIJHPKTQPhTdjC5kZoF5hM2Q14iccl3QlbFQ1V
	 9WG6+1gudI7Qip2O1K5o1KJJ7MGKEO2w4lyDVKULOHBgtKG4HpV0dp3vcMhELt6w7oIaB
	 j9LW2h05XHSPZl4J3pWHAo5JqN6HBvj/TO7aY6sYzAFUL5LlIzhrNtS3HvlOs2Jd184qU
	 VxStWuA5u6i9ioONOT+eYfKn/I+cLHiePgBCXJQsvqxoi5keAzAqJBHcP9JWNktIEeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=liXybo5YnMV6E1e+151RMHvjJvJ0qruOaRIJ3rv+9Hk=;
	b=idBO7RfR8t+NiFM86+WqK1qw+EN/r1tuR6ZyYgAFX4oeQX3cqR5z1D7wgTZMeIxUJvc0
	 zmL5czDk/NLaS8iwg++1p+NMok0Tbnj15/htE8r1/1S7tlLvLzmoB+8qcYl5SXYJmsthS
	 yfe2spiDZ9jfyUBSHETW2TcXxDtXK9cijM8oDodpvummL+q+6CUebsR4AI1pNtXcdWIyu
	 2mmKY6dTK66IFSBBVXdsyGsQ+odNQfmGxUUx6nliMbkDeKxPYdjITNh8CmSPEK8+szw6o
	 De08/rFZlEpI23BUupzCHz0FrgG7MnSFvRvimM00ygbOH+7jPFanRAsOea2lP0g4+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1i837hY;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFDDF606A68D
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFDDF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1i837hY
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386ab9ab619so559513eec.1
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 16:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343532; x=1796948332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=liXybo5YnMV6E1e+151RMHvjJvJ0qruOaRIJ3rv+9Hk=;
        b=a1i837hYTShNR9E++cIMuh/Msvn7iGC/MfL9Vfnz2NNJnksceLD6G/n1zPlivXm9gX
         DjekIxjiJcvPUbYTmTNuyKfFFufHJQ8b8WhlayoC+kHsPFcYr+joidJur7nKyuXeC4Ce
         OTkIwKjjtJBY8+6/LGig+S5T7RrbKsDeYr45pGBeArOZ14c9M8QVA0KWZCtaxt6q5s/g
         MJsdk13REtQXzI5bNnnMNCEEZ9+1dPyyoo9K8UzznF4sUrC8Jr8VcHCYFenUV1LRXLvF
         DzlS+afsoLcND3iwovdoAsvSLIrjx9jfiYkYncN9AsGg94KIjyY0qbnvrAIeNwKSH3nx
         7NcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343532; x=1796948332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=liXybo5YnMV6E1e+151RMHvjJvJ0qruOaRIJ3rv+9Hk=;
        b=hD7s+InNKxZWnX9SW6z3S7mnlUgwN2OPsP7ho3U0Om+NyHuNki07S9BrqOZcyTlm22
         ynpMDzZNP8mIsMIJPfB+Fnp2KsucwdZdLRe9IxR1UWyMmhn+L0Hk7Z+wz8InU4SVeM5f
         6PE4UU6EAN/0KC6NNtwx74MCzKoCiNhpweOvA8Sdkqfx7EQ/iTtNEe+lokXC3dSQOAKy
         +aY7ZYd9CUa8HJFpoMzz7RjXGwJIYJnLjp3W5QwMKWYqHtK2+quKOVodKEvVbKEkZ6AY
         mg5oSz1cuVR5RGZBs/TCTH2ZP9YPWDIhtsXZJjL/7D+yH2GklsNJwmDp6N4YDLzJ4vFF
         DBmQ==
X-Gm-Message-State: APuU4Z+QnCjUEd4S+fIl+CJDZNodpMwb5hCCgX2rtW3Wr7iKC8hCOjsv
	KTxT5v9dv+Fzv+O4UpSPcHb35w+27yEGeu4VuRt1v7p6qgUHKATvnGqN
X-Gm-Gg: AZFdTZeULCJxhvOs5rr7NJTo4+DpXsP8dYLeUTr3I3XDr4RHM46YjJQPsM3qnbycpOZ
	wghCcDZGmAp9E4RnCVJKW7tfO/7jTXRX4wVLmU1FmNB0gwnW/xFxSG6Ti7lYkHwNFDLcpbXEP+9
	ms66Sk4AbxJV4ccy4of/NFmEFlQtNEGla9kIexI/RnguZMKE53Lxetb1qDL2+WL6GrVR/J+poF7
	Q3PLCQ+AJDhf4AO78zYvUvTLqvvIYvKzMaUOtR+CmpWNDOI5ho29PyFrLmlWwjHbXO7y5dOsFed
	Gm8B2NDDXRuZN3LOa7U1SAuqzKKbVX29zYd+zUhg7cSYuSxEFdm5Y1Utvkxl0V03Z2K+3bUJolX
	h0FEbz1ojUV+frb2kQE5HfQ8CMdl2xr3Ih8ytCsjSp4NPBCoLoCeRBiGX+o2kcKevxuQNKkFVnz
	faWBpiUMqc98bOqeYFbm9E1trxb6k/K3wffFdXSvwItkLYHUoTov6OVYrhbpMpThsjT7XrLt2q7
	4Ca2cRrWYjk2DQ/vkjFaK6KOjfzqs2JhY6dLW9NUuHq9h1U3z5n+Ph+37IMdgrJD0ZWFXbEQdy6
	m9/Wo+nHQwAsWkNE/m1/Jmuu+PSmG3vI89Yysujk+0apmzYQ9Np+llOv7m8WgSfoIsn+Ty3jfDR
	trAv57jZRgkjJ9e0F9tM6cinoycNPehyFlrvxc8/0SuqFDNE/E+o=
X-Received: by 2002:a05:693c:87d2:20b0:385:8aea:11bf with SMTP id 5a478bee46e88-38752191203mr382240eec.41.1796343531810;
        Thu, 03 Dec 2026 16:18:51 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:51 -0800 (PST)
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
Subject: [PATCH 3/8] HID: hid-msi: Protect the RGB state with frame_lock
Date: Thu,  3 Dec 2026 16:18:41 -0800
Message-ID: <20261204001846.3801336-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
References: <20261204001846.3801336-1-derekjohn.clark@gmail.com>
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
index 0e1e5e6f664d..c7b7399ef930 100644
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
2.56.0

