Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519274;
	b=LwwiPPCKiBWQwrIags2u6ttEe8f768q1VpWQpBlcXBNfzO6BIYmkbPpflY8CWN3A0/ap
	 mq8rv961/jk89FlMlZw68JUclpEFXa1GxKNfAWvmymdqY1XW8TQWzXReHX2XkN3vU+DQC
	 Rb0y7DDcLIOmGTjlZJnqTARIE8+MkTCtjGKExmh67oAej8BNdKvADePg+sYcYpwyu2zMf
	 T8NTT2mdJePxdIhCd1QQ78cO6u6eYt6ygklUlq8SljgedDjn7U7yHInxUDqTKwiiLKADg
	 y3/ILDCJI37sYDfDxU+8ct9gNZn+QFj57CDWVAhh2Kixi59Fj8bhCWEENJDWxzO+BSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0SDck7eZOK8UhdaNtKonuLT0aYDl+WT9d03x2lbKJYM=;
	b=PWnCVlN0pKHOV10FYIkda1yyQwN+J5tqigognssrCnIj2fL9UXN9wxHB60jkDZSjvUA+
	 UF20xHi41N1h0IZPabGMHwlXFD+cH6t7qT9kbKtBAT4uIYwo3q9Husq3XQweIjIQA3dwC
	 QDmsMdYqurxIVDeFLPhYsD3VaI+G/zWk2PyJD5+NeKsLvnV9CkM12sKdFFICLQ/0g4iIv
	 Ziwfv2EFCta5UDZrq7g4/wjYsWXF/spJhESio+ia+cu9Vp0U1eudazXPOkulUzdND3pfy
	 HQ2yxcGTnU4fjaGSYFnlOjbD5vzR32kRSCmq9vkJoMioSPw3+fBANhSxBNGIEL4hJ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wsxscu8/";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF8A606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF8A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wsxscu8/
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so3586732eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519273; x=1799124073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0SDck7eZOK8UhdaNtKonuLT0aYDl+WT9d03x2lbKJYM=;
        b=Wsxscu8/SaRuwSF8dgmywj3bAySpebGhg1BI7oKiapfnbMbPjV2dGI9H4tWqHoQKnm
         Cbs/gny5r1x8Klb7JRZlsviLKZ0voh/Y6TVq9QDpJyG7bh8jGlRgBKPJFoj2k2e/SSIy
         MOgrMT3UYgtKU2Eh3oHN6vLFk9huu2KgN1JgwOHtpbVwZU82yxAhuVBukwZDgto15zaO
         dUQc7csCOekImsYb1kelUAq5WHDCuKi3wjRvRDlyq6nuCXU219daLA+pMM9DV0/UUvVe
         MAA87XwrZRMC3cAKC+Y55EsuN+1PC8ocyzfxhnFehFgaeTBs5qf/9yeWHhkgjNEEyjKO
         6V9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519273; x=1799124073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0SDck7eZOK8UhdaNtKonuLT0aYDl+WT9d03x2lbKJYM=;
        b=RjlHsEtnZem/xb+9utYW1oM1CX2WLbb6s5jakBJMfYAemLXmjtQ4ugX7Yh6AXMNaYg
         3flwnzomHxy2B/9BCrx+fdcr4zbT6lu0x6BeJE0kd35GNjfcYLuJOCHEPGPWWztQbQdL
         hS82A0ZML+gspJczTybVm+E9ogw3/Q3n7SZlUupwhFP77jGMYXE2ybHRuoyEwhLmS+wY
         1wkCCVyioId+f9Un8EwUwsK6kJIqkA5qE64smeL/kzKkWrNPXQeYtYG8yTlfsrM/R2fk
         EYtrUxstSpG0QDYt/ox4w6G3d6Wi3iGtEFQJye+1G1HSl67d5OfTKtzuW5siHlbh/mD4
         YaGQ==
X-Gm-Message-State: AB4q+uE2CUbmYmntGwRxLimG/THN+pG4xcs5LF1dtgMXuH4MLqMwjVBC
	0wz0nxAesOy9L9LCdes3SWKjmDQhhE6n4tmYLbFZnuHH+rO6Hk1cavKG
X-Gm-Gg: AZFdTZe/Z1ZWJWCVGu2Gs67lYzgp5kaIR4SnNvE2xcmijN3TubhObWgqMSfjBqmxG5N
	65wP+bKekVOV59Y+8Q9L8ABeo8jH1cpY7Cv5VeT0H6NaKQnVPJR0y1H7ojxeZljIE44LVZk8jvI
	o0RzEY5TU1jFK5BTgIYauaPJaX1/GrXyko9p2H9tOKbRxStEhOo2HNgDxvlavpSkxNkqUNIHhjt
	Lwd8mLkAfwcjzv0jQR58fpgq467ALFC9NM4T7quhATnfBt6uzF0TiQUTjYAp/1wloZObZ0cn13T
	LyRADfgDuHzGp6aX65jr4JQ3J9GUXu8Ln8pvBo+257NvdtAu30VO2gOfs8+X3U0TFvtZYvrWl5w
	xHXCriNxBGwlrhXiRgkAykpLXm8DzW8L/37mmbQf1iply6TLyc2Fr0bdLJIInu7kK3Sj4n/yfpF
	zFcfaCj9DArzOADgEuf+SM7Q1r6YRK6TFipyl0AQ7ILkGRJpMQ39cAm6cT25+BvkXp3H2kPAZ8+
	co3orDJgau4rpWrurBwaIHkamqUSEhYyQamIWTJWCoiZQeAmn6Uw9yAOWiRsHiM5g84ITZxOHsc
	U2cET7WHx5n16HdR4ap5en/FmXvSYQ9hy6mMB16bwnKBsrl5Mibu3Wr6dY4KVx2yqKlc+tz6mka
	EsDRExXtTlBbs8vmYgVF/yd7gVICQz89rjA6TEh7dQ0bqZ7AzsoqXtg==
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr37109519eec.2.1798519273089;
        Mon, 28 Dec 2026 20:41:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:12 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kenhou@kenhou.net,
	green.koala2979@fastmail.com,
	stable@vger.kernel.org
Subject: [PATCH v6 2/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Mon, 28 Dec 2026 20:40:49 -0800
Message-ID: <20261229044056.600035-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229044056.600035-1-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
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
index d4128955e4637..e9fe843398a37 100644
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
@@ -1262,8 +1262,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
-			drvdata->rgb_frame_count, 0x09, drvdata->rgb_speed,
-			drvdata->led_mc.led_cdev.brightness };
+			drvdata->rgb_frame_count, 0x09, 0, 0 };
 	u16 write_addr = drvdata->rgb_addr;
 	int f, ret;
 
@@ -1273,6 +1272,11 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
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
@@ -1442,10 +1446,18 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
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
@@ -1501,7 +1513,7 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1515,6 +1527,7 @@ static ssize_t effect_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	enum claw_rgb_effect_index effect;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1522,10 +1535,13 @@ static ssize_t effect_show(struct device *dev,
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
@@ -1565,7 +1581,7 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1579,6 +1595,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
+	bool enabled;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1586,7 +1603,10 @@ static ssize_t enabled_show(struct device *dev,
 			return -ENODEV;
 	}
 
-	return sysfs_emit(buf, "%s\n", drvdata->rgb_enabled ? "true" : "false");
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		enabled = drvdata->rgb_enabled;
+
+	return sysfs_emit(buf, "%s\n", enabled ? "true" : "false");
 }
 static DEVICE_ATTR_RW(enabled);
 
@@ -1622,7 +1642,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
@@ -1636,7 +1656,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	struct led_classdev *led_cdev = dev_get_drvdata(dev);
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
-	u8 speed = 20 - drvdata->rgb_speed;
+	u8 speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -1644,6 +1664,9 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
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

