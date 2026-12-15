Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358376;
	b=bOQlvfwQslIY7mKS9MSUg4frjTvb5BHtVj8LZMJD0Dy7++S8++7n4/RuteCttvTSQ5Qz
	 YxKYw5HhAZDzKfPBn3pddDx0xRfZuZRApX+4dPUCLIkJMZwMnzSb5bZ6aGakhK0iQ7YPc
	 cJiOnx4evbDHl1xWzH/Y4XRukk7V79BiDQn/mriyf1URJHYFbSEKvfc2ej9wVY91hMkpy
	 c/rneDKqy7gJSuN6I4PrtQlkDZJw0rR/kSL1x+qudBUqk/v1IqG77Yebht9NlxyIPbdLU
	 nXDezs/rlmUaZB+OKNCnD3otsnVJjmGV/kkf2Vb68wu7D+ocdw77HBWegpaBf+YTrxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
	b=hnf7JTBSGuHQZpC91aWWfWUuXuNzdRXnB7/dMLMsqJ3nUeiJ22k/FEDOSCppb/nWUksF
	 2bO8YznbIcixh30rqS7PqChpkrU22P9GVYf2AzBR1WkkdQwe/S0whD6ia60OKrZ52ohUf
	 AdwLNAONlPmJcAwpCWlxzp4gYKOph6bzym10lrhlV/f3EkFbkz3GWgP7PZpkUW5kgElxW
	 ZNPIrIEkt1c+gyIjGU1deixo8EiAFX6kb1+AMqgExUjhs0LiFawSSgQPKLOkRbwyP5bUv
	 026pXeTWpcuwsB+J6Zbd26wmlyalv233scOri8NG/ptQIEqhvM5Byljqs4P5tLk2fGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tdgybb64;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 283F0606A32C
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 283F0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tdgybb64
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a456f1491so2536706eec.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 10:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358375; x=1797963175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=Tdgybb64mhdLzu/ayxF3RqB2EZ+EoKFyL3cYPSATNbR3+szAuWAWH1ZpnYXzMvWbe1
         xAIemDCYuEwu5S/0bBzt6YpKRBBh8lWn7Fzct+s68V/fzsrtRV1QxEk2ATZX2EHrQ+st
         XxMypRUVDQ35R2pU9vmr9jJA83UBQcc7gS86O3UcBlS8r6cJPf1LTEtRy8iMLC6EbASL
         6Lc8TFyjgknVJMv+GodrmNNxvT9KAAXlNHER2nFltoyvK+rxkE7kNn7Eu4E5DUR+qmWP
         Th/IhDgc01O8uyL1hX8FE2vFd0RD1G0PkJ878FqeqdcLIg7Wi+DyjpeJt2lGbtWFbHl8
         cWtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358375; x=1797963175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8oCg7kR4du2sQ1NK5HET3sPu7UlwzIbgsc95Hd5hJo=;
        b=qajn1iQRLpniex+4h+Tg8Pkr45MWIN5npccmr5Rjqu5g4pIG1FuOJdEhqGBJQ1SpV5
         TrcJ43qrOCQ18y4WqRoWPNAuld8cdmtAkPJ9XGVwnRBakIzsk2ej0d9p5W1tli5P+uhj
         J7Skn/OEALUkS6XoDxSCZWGvalzAcNtoxUo/uFgpDIluWMM4ZabBd9nkp6qjbFxgJcYb
         kmF5gqZCvFbZptW4CizdTvBGl+veqMc6Niul2BdP9/9ML27Eweh0mKkc4kkkWNYsHz7n
         KvI5CoYLlpoQnTP3rZkZUODDW/w99qjoVV9lOqTHj70WrfCU3W1ADPfx4o9w6N/6aRuO
         q7Bg==
X-Gm-Message-State: AB4q+uHoJCRVLk29sshLAGzxofb9A5w7P8sruUkfd4hJKeIgeJZqcrnM
	MyySRC0UC+Fqvl4FLmEOOdyyYc0H80x20PiTuRQTj1GUHdTi8X+awFaI
X-Gm-Gg: AZFdTZc3W6Ql8VHVCijlFxadsmK8yZoZzuNDIpjm4fACelhyxByMbhpBx//TXZaaW0Z
	TVM5sJx1arWfbf1SLNVMXq7wILbE/e1T8xeK+gS/ANr7POrt2jiTJ66iFbHUSzDAfOGgEsmSlgi
	RwKGcD1POUXyjVWYn72TVPrmpmZb/I8E26Z0nyZJyjJYWmFs9GbCELUf3jtdqjDr9J+m/n3DTN0
	9tbLyeQ27mAsmqCl9YnWHl+gIvqTQ/KkYFo/svC1bb+huqrnSC4XzdJQpsbg4PiEna9t+5zbSRw
	qc0l8NNhNvZhPC3ws0UDjD/tSyMGhmTWqJNmvlrUeT0P6YiFANu4W64DbK07/0oYE4aZqMO/iY2
	zEziVRCDijOh718UOXa1d0uwTiil/X5sFUsxl/CT48xv4iSUD6kEktuNT59UwcKlQQx2I1MjlOX
	0PLW0QRRDTnNvaYL+utJAoF1zOIU/5EeZRr9612xnFo101Kf2NlEH8OWAigijtsmB2UEb4Qobgv
	tjM+8/UK0hktjoXd2/i4mnoTnpkm5SFkz5kEt7Kuz+SacKrp4u3Y2gvNAb8DSPQQWUBwjOiZjPT
	T/tdCaiQnpGnhMzOPUgZNJA5Mqy/hNJd8yoFd9Zhbdrn9e6O9T6sbmshDpsgX2h5r9ZEysmnP0H
	T1kSsl/IE05ryC7lUwpPhJTjq7hYZBbXz+koPgbc+z9HmStLbrGM=
X-Received: by 2002:a05:701a:c952:b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1b85898353bmr287535c88.15.1797358375113;
        Tue, 15 Dec 2026 10:12:55 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:54 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 2/9] HID: hid-msi: Protect the RGB state with frame_lock
Date: Tue, 15 Dec 2026 10:12:44 -0800
Message-ID: <20261215181251.742256-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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
index d4128955e463..e9fe843398a3 100644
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

