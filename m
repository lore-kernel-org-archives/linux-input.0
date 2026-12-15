Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358378;
	b=BJ/LywwpYsLL+aCquqd6YpRLeFrmdVIDP7Oii+CJA5ING/neM3w1DlhLUAwtYvsMIobV
	 S2GYSzJvnygG6SZUqMgx0i6ZslgLkAqgaJoeoCEFg4FiH3Gr5Dp7bEBecxL7KW43DAmiH
	 kHSgMTqjgdqsmDr15QeY+7XudW02Vy4EGdp4UXaKjZBSbhd2RqNeHQaBuvOYcnM1CipP8
	 qTJGVBbABBMRshI+bQel9ERStvJMgt90FLB/NvjUHTysxLkdBhCnJitv2NmNxF9nJ9dgw
	 O2Wx4+TaWsykwh5b1+APR4uP83Xmf7+wlrNiQv1AZUTvRMP1hI6glamK75k94EFZLmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iSoK3u1crGPvOa2P1ZhUtvaph0r8rZnqgrtj9x2oqGM=;
	b=AFWXNj9NUlpTyAyAA6cvq6dMoO7zhsmQ/UE8JiJtCO4FfHkeMA7S8fyOtYZ0pCpWxJRC
	 okMJkamUf2op8J/2IrgEobVrAh6g/ZsK3bVR5o7Cz4hgAwcPUJxfsHU83Tou5ozG1RMne
	 zF8+p6EKig9zdUAySJMsICtGeJzxxPo/IjdIzIEjPKdcxZNh0a7w32leXj8yKv4LZy6mj
	 MyKB+HVlmuiX0l1GfA5CwPpZ5Jj/ZBbNOvCp/bQYIiNDF4QX/LUwFaaIJ1EtvTS+TapON
	 wiQLiy/P3nyKCs/zmSzB3w3+CbXfrBcwgS66DVUTwZrix97fQlcIOAwq93+E/u+7ABQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwvFxUdi;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0F5606A32D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwvFxUdi
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1127530c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 10:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358376; x=1797963176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iSoK3u1crGPvOa2P1ZhUtvaph0r8rZnqgrtj9x2oqGM=;
        b=UwvFxUdixhQRBtiwmNI5pftDl7fWp+OvcEAU6tcJVvzk7FxTMlV8i/ql2xgH5wL3hC
         ujuKgEPygAuvgdqP13uyb2zzIBFsfCmiB3Da2Num36uhQhZAgSFoVYE5nzP/DutU416O
         zEyA/pF5hPOgegovV3lGcSePkDr0+5/9e9D2DjrIcYRXI2NN6riDl+yNDvNC2rO+a9gS
         7jwaQINNN0+X7qeP/eDfZNEeU3ENacNW7AMyDllK0TYdbc0C/4rkr4dxa2Cp6v2PzuHT
         MikhUWCuvSbsJZIviVon0kusjTyrePIbupi67YD4emfsmVXTXOHkLDUcr6OXKyf0zkFe
         UIdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358376; x=1797963176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iSoK3u1crGPvOa2P1ZhUtvaph0r8rZnqgrtj9x2oqGM=;
        b=gSMw4y9BUbEWXLBFfDk7PGt5ikE8CUmvSJaJUhW5OOkdr66XHlOmFYxver5n/WZnnX
         2NE9Ajw635o+ulBel72j5MG0DLf0/izv0UEQfq6jJK76ulwJp2Xgd097yDp4yeygE9En
         vC80RFvHYGoF+gr1BJxmlRg1e5knm86cvFGfkdKJJP1OUdh4Eh5dUhqq59ZQNGyyMfsz
         eeaDMSqBhSNMvTC0+epdwQdLgvDdzJMyZzTFWSHTsCMyGZtibRFDkpwCkxq8WMDfsbiA
         FlmLvNo3lyZudaYpFsujD+0U5FFQ7895jm0trHLeHT5nDC3oZQGM6ph/AjlAfsMdA80+
         PR7g==
X-Gm-Message-State: AB4q+uG75uUg1vbKwd4hfS+siDPYIwnv3J9VAalY1p6xLaNJPFBvrODh
	YA9xO3pfNVz5B/xQglNPH71YChwkzOTIIhf7njNy/2mODCsWkiEmB6Ov
X-Gm-Gg: AZFdTZcAhE76GLWbhHrIHowR6iQtndPWEw+wF+x145u1vgSNHjq/GRS23kEGVAdtlTo
	FXPraLnnIqmqnCGy1DL0dsXFCrP0WpphFat2tAbs7GTPiUeWsUGtjiPcP4etgcicbkkpPeO4irG
	2tpyBqt1bQQsjlWhMz3JtMJ9Al7Dk++A1iivkRXltNxEg3TnQK3+pUwzCL4e4l6RZcnL0fgP9v+
	8u5Wtq5ZAfxPvU4dnUYx/MRg2VU9qsyXZEMuKh13kQ6lE+uY7hGbUfS0YLhRyorl2s/IyDy2YDV
	6yLm7GuTs/R02G82fcWfu4Vz+4npaRNNG7Yv8wtu+83tyvjVN7LhS77+tRfuCMzFbY7T/2DuHfj
	Y655o2zikV8/dI5l11LUxPJzyphFRe31G7QlD93SaaE6M40uFjOZ99ALk/FveE/wNcmqbqvvB4+
	o+JNXo5vO8aoMqlOIntS8GL3B2qyWB+AqrY5RFqCzk+TufeSVwII1fMwoOjRfgkNy/B3prMelhq
	onqb9M4IUc33ca2Hu/2hQW6QWuwfGF9VqwJBGm+9vGKrJs70VMJeTKa9nHVbu/4yHa1R/Dj7KjV
	TVGM41A5xSAXTglrPtgAjRlzCAmTg9pNbIff0p03O3ol2cuQlgBNveN4XLW/NIeV+DTUjz2xRAW
	bf5y26XqllI7YeuFaSYjeGZa4XHSVIQ==
X-Received: by 2002:a05:7022:7f0c:b0:1b7:7922:68b8 with SMTP id a92af1059eb24-1b858b7267cmr213827c88.5.1797358376217;
        Tue, 15 Dec 2026 10:12:56 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:55 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 4/9] HID: hid-msi: Track queued RGB state with a dirty flag and generation
Date: Tue, 15 Dec 2026 10:12:46 -0800
Message-ID: <20261215181251.742256-5-derekjohn.clark@gmail.com>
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

An RGB update that lands while a write is in flight, or while the work
item is cancelled, is lost: the store has already committed the new value
to the driver copy, but no pass ever sends it to the MCU.

Track pending state with a dirty flag and a generation counter.
claw_rgb_schedule_locked bumps the counter and sets the flag, and each
store calls it inside the frame_lock section that writes its value, so no
compose reads a field that predates its generation.
claw_apply_rgb_state samples the counter before it composes frames, and
claw_write_rgb_state clears the flag only if the counter is unchanged
while its frames were going out. Sampling after the frames are composed,
or clearing the flag unconditionally, drops an update that arrives
mid-loop. A replay only arms the timer: routing it through
claw_rgb_schedule_locked would bump the counter and set the flag again,
forcing one extra write pass. The queue worker re-checks the flag after a
clean pass and re-arms once, cfg_setup_fn skips the RGB read-back while
state is pending, and cfg_resume_fn replays the state after resume.
The frame 0 handling in claw_profile_event keeps the frame bytes but skips
the speed, brightness and colour assignment while state is pending, since
what the MCU reports is stale.

The replay in cfg_resume_fn needs an early return, which brackets the
multi-line registration condition. This necessarily requires adjustment
of the comments to avoid checkpatch errors. Read each flag once into a
local variable with its pairing comment, without changing behavior.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 149 ++++++++++++++++++++++++++++++++----------
 1 file changed, 116 insertions(+), 33 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 6fc0dd0bea79..f81dba86e9ba 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -372,6 +372,8 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	u32 rgb_gen; /* Bumped on every queued update, guards rgb_dirty */
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -454,6 +456,13 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 			if (f_idx != 0)
 				break;
 
+			/* A queued update makes what the MCU reports stale:
+			 * driver and LED class hold what the user asked for,
+			 * so keep the frame bytes but not its values.
+			 */
+			if (smp_load_acquire(&drvdata->rgb_dirty))
+				break;
+
 			drvdata->rgb_speed = frame->speed;
 			drvdata->rgb_brightness = frame->brightness;
 			drvdata->rgb_color.red = frame->zone_data.zone[0].red;
@@ -1261,7 +1270,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 }
 
 /* Send RGB configuration to device */
-static int claw_write_rgb_state(struct claw_drvdata *drvdata)
+static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 gen)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
 			drvdata->rgb_frame_count, 0x09, 0, 0 };
@@ -1291,13 +1300,25 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		/* Serialize the rgb_report and write it to MCU */
 		ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
-		if (ret)
+		if (ret) {
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, true);
 			return ret;
+		}
 
 		/* Increment the write addr by the offset for the next frame */
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
+	/* An update queued during the loop needs another pass, and a suspend
+	 * that cancels the work item replays a dirty flag on resume.
+	 */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		if (drvdata->rgb_gen == gen)
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, false);
+	}
+
 	/* MCU will not send ACK until the USB transaction completes. ACK is sent
 	 * immediately after and will hit the stale state machine, before the next
 	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
@@ -1318,7 +1339,7 @@ static void claw_frame_fill_solid(struct rgb_frame *frame, struct rgb_zone zone)
 }
 
 /* Apply solid effect (1 frame, no color) */
-static int claw_apply_disabled(struct claw_drvdata *drvdata)
+static int claw_apply_disabled(struct claw_drvdata *drvdata, u32 gen)
 {
 	struct rgb_zone off = { 0x00, 0x00, 0x00};
 
@@ -1327,11 +1348,11 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply solid effect (1 frame, all zones same color) */
-static int claw_apply_monocolor(struct claw_drvdata *drvdata)
+static int claw_apply_monocolor(struct claw_drvdata *drvdata, u32 gen)
 {
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		struct rgb_zone zone = drvdata->rgb_color;
@@ -1340,11 +1361,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply breathe effect (2 frames: color -> off) */
-static int claw_apply_breathe(struct claw_drvdata *drvdata)
+static int claw_apply_breathe(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone off = { 0, 0, 0 };
 
@@ -1356,11 +1377,11 @@ static int claw_apply_breathe(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[1], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply chroma effect (6 frames: rainbow cycle, all zones sync) */
-static int claw_apply_chroma(struct claw_drvdata *drvdata)
+static int claw_apply_chroma(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red     */
@@ -1380,11 +1401,11 @@ static int claw_apply_chroma(struct claw_drvdata *drvdata)
 			claw_frame_fill_solid(&drvdata->rgb_frames[f], colors[f]);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* Apply rainbow effect (4 frames: rotating colors around joysticks) */
-static int claw_apply_rainbow(struct claw_drvdata *drvdata)
+static int claw_apply_rainbow(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red   */
@@ -1407,7 +1428,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /*
@@ -1416,7 +1437,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
  * Left joystick: ice blue -> dark -> fire red -> dark (counter-clockwise)
  * ABXY: fire red -> dark -> ice blue -> dark
  */
-static int claw_apply_frostfire(struct claw_drvdata *drvdata)
+static int claw_apply_frostfire(struct claw_drvdata *drvdata, u32 gen)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* fire red */
@@ -1439,7 +1460,7 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, gen);
 }
 
 /* multi_intensity_store() writes subled_info under led_access */
@@ -1463,6 +1484,13 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
 	enum claw_rgb_effect_index effect;
 	bool enabled;
+	u32 gen;
+
+	/* Sample the generation before composing frames so an update
+	 * landing during the write keeps rgb_dirty set.
+	 */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		gen = drvdata->rgb_gen;
 
 	claw_rgb_snapshot_color(drvdata);
 
@@ -1472,19 +1500,19 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	if (!enabled)
-		return claw_apply_disabled(drvdata);
+		return claw_apply_disabled(drvdata, gen);
 
 	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
-		return claw_apply_monocolor(drvdata);
+		return claw_apply_monocolor(drvdata, gen);
 	case CLAW_RGB_EFFECT_BREATHE:
-		return claw_apply_breathe(drvdata);
+		return claw_apply_breathe(drvdata, gen);
 	case CLAW_RGB_EFFECT_CHROMA:
-		return claw_apply_chroma(drvdata);
+		return claw_apply_chroma(drvdata, gen);
 	case CLAW_RGB_EFFECT_RAINBOW:
-		return claw_apply_rainbow(drvdata);
+		return claw_apply_rainbow(drvdata, gen);
 	case CLAW_RGB_EFFECT_FROSTFIRE:
-		return claw_apply_frostfire(drvdata);
+		return claw_apply_frostfire(drvdata, gen);
 	default:
 		dev_err(&drvdata->hdev->dev, "No supported rgb_effect selected\n");
 		return -EINVAL;
@@ -1509,6 +1537,26 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	ret = claw_apply_rgb_state(drvdata);
 	if (ret)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
+
+	/* The write clears dirty only while the generation holds still. A
+	 * store that raced the work item start can lose its re-arm, so
+	 * close that gap here.
+	 */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				 msecs_to_jiffies(50));
+}
+
+/* Record a new state and arm the update in one frame_lock section, so no
+ * compose reads a field that predates its generation.
+ */
+static void claw_rgb_schedule_locked(struct claw_drvdata *drvdata)
+{
+	lockdep_assert_held(&drvdata->frame_lock);
+
+	drvdata->rgb_gen++;
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
 }
 
 static ssize_t effect_store(struct device *dev,
@@ -1530,8 +1578,10 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_effect = ret;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1598,8 +1648,10 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_enabled = val;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1659,8 +1711,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_speed = speed;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1701,15 +1755,17 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
-	/* LED core blink teardown hands over an unclamped value */
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
-		drvdata->rgb_brightness = min_t(unsigned int, brightness,
-						led_cdev->max_brightness);
-
-	/* Queue whether or not the interface is registered. The worker
+	/* LED core blink teardown hands over an unclamped value.
+	 * Queue whether or not the interface is registered. The worker
 	 * drops its own write before registration, but a value set while
 	 * unregistered must still reach the MCU once setup registers it.
 	 */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		drvdata->rgb_brightness = min_t(unsigned int, brightness,
+						led_cdev->max_brightness);
+		claw_rgb_schedule_locked(drvdata);
+	}
+
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
 
@@ -1760,6 +1816,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1772,6 +1829,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	gamepad_ready = true;
 
 prep_rgb:
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	dirty = smp_load_acquire(&drvdata->rgb_dirty);
+	if (dirty) {
+		rgb_ready = true;
+		goto try_gamepad;
+	}
+
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1836,19 +1900,38 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	/* Arming through claw_rgb_schedule_locked here would bump the
+	 * generation and force a second pass.
+	 */
+	if (rgb_ready && smp_load_acquire(&drvdata->rgb_dirty))
+		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				 msecs_to_jiffies(50));
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, rgb_dirty;
 
 	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	gp_registered = smp_load_acquire(&drvdata->gp_registered);
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+
+	if (!gp_registered || !rgb_registered) {
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+		return;
+	}
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
+	if (rgb_dirty)
+		mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				 msecs_to_jiffies(50));
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.1

