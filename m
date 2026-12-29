Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519284;
	b=kWil7EJBUe5rFfFSpnOpuGMrbRspxqqwS0BmkwnQtgcB6SvwT7T971KPQwOkAQgrMysJ
	 bA7Z3PBuJL1n5HhYwnof5HNE34WdcaSzmDRRjsU6y3IY9U6C/11i4ZRpuEV18gi3fsIks
	 iLwBtoBw3sM1K+m2N4sCyk/Qp2lwc1FjagyXgg0d0SHxpsN5iXAaSaCW73DCuaxZyTNwm
	 iFh86BYvLrpSWjI9rMnNHOYYl4Naf6k+lnrbW/D4YEk6JnUyny1dFKINcx+OMGLJNv0ZJ
	 IPcOztHxSyA8NdH2PEG6HpwXIoBat0DJKfbc0noWwJboLGkz8kpBgkEAbxPiFLKqPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hx1S3tCQPi8RdddO8Dmx4GW8TqjBHUenTMCk5aOqmZk=;
	b=J1ln3bPdoOtz4iMkMlISoOVMpUXcPKO1cXwwSW63Kapcu/nHlC3FfYd0yAIox/3U2byR
	 AkWSM3jTdOGvr3rMp3sVF/ZRFhSgU6N1INnPz009YiTjM217JUrjwge7FjIKuz4fODNC7
	 VHAU3WpcqJzaPFGLpU+v1qQbAw/FFYGL+MUrP/G6TtBzF0XMUwQICdVkunAfZDic9ig7q
	 cdFtJ40jdxV3KISFS1gPWrunRJNT/NbxGre7oZJh99KJG1XMaXadfxa4BrLlYqobbeVoa
	 yz7cINEikYYwJIfkjxmVtU1SP2XkD0VjSFvs1c8Bg6F2BOinHoiHfxcOxxU5eQJG4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avJ5mSTC;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03666606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03666606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avJ5mSTC
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso11150990eec.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519283; x=1799124083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hx1S3tCQPi8RdddO8Dmx4GW8TqjBHUenTMCk5aOqmZk=;
        b=avJ5mSTCoRfhRoSr9vkftXUWjxbaHr7ung1kNx3bOpcqyEhOW6Sv5ruqXk57cliFLk
         t86nXeCsUwbfU4TKm+lfTO/RmoPT/5u2F6Z0ZF7uTcuejDAOXsovgjhp6081Rl9hKWW6
         et8HbNnolj70C2R8G21FE499FjgtvX+1KA1G5j/6BRI/AdJk2SV3kiKGbELqq+8GLQz6
         Th6t4hGSzgrw2RuQKXoZBmSqTVl0LqmjBaeNhj52aPbtuL86OwttVperkuF3cV/HPsy0
         hPjSQ2wc8yRwCbgPkoCcvysVTN/4cmB/OjMXwZNoQybucVqPFnyQsH9jkw+BFPoqkaqG
         hUdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519283; x=1799124083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hx1S3tCQPi8RdddO8Dmx4GW8TqjBHUenTMCk5aOqmZk=;
        b=YFYpY6ttpgCt74h0At7hoqPjzpiXLrZpkSs9kMLhpkc1a2+A/lim1aoeIqQdASV09B
         zzbifjmfqMv2Busi7h1bEUvRRjh2nyQd+CTIvlKVKkwaZI1k4be12rjGQW/VSnvTW8ZF
         RFVNKjeLCiZoU3NanQsirv+PoACaiHi/54p6fcWjAQYuTRvEVxwI1plYlvZSwZEnxwnJ
         a/49UJiyQXOegfC1DugDEzdcVqON9AO6Fp3Ro6yrHAjnLlThZFgUAiwrCqC2dRT7pbAR
         JFudeVL9moc4zTskZ6fVaUg8w90AYyAwSG4kd4c03rqh/RJ1JJG7kX7FrluINBAyuoIS
         OmJw==
X-Gm-Message-State: AB4q+uGp4GcoWJa9Ns0LPGwh8fQvVaREIHfb9JPYiaEZfOd9C3tQzUjX
	rMPHgDiwcsGCzVNW5KSBA0jFSYemFgtdCPC5xxaB0ih/wWtj97GQ3WWC
X-Gm-Gg: AZFdTZc+rc01IpRb7w7awmps5yi7Pq1lObz6H9SCVmpYM3v4Ov/vtV9R9fdgxrc/lpL
	SuyyhdoE4VRHztzSvZagXrkbEbC6pFpT3Wp562LYoZCLC41BhTNJJaM7jItSLvTAZeJuOr9cwth
	8vad9RVaM9lqk4oy5QDgiah1/73vEC21FDq6o/HZWyPTxkypExp8HPjqan4zFYJKe5iOfU2L/Ry
	e3Fx4xDCtINoG49+tPm43wPchwW/SPYJ6eHh6JuhY9ne+glnIoCD5iFRFWaGf0JrOnDvW4NK6lB
	aFFL3dj66IVE3LiZPkAovE56EKARGwuvdW143Uqomj8H4AiDigdUtlVjEDlbBisrhaWKoZWY2u0
	t2tZvDbEaRyjHOb/vHV6NIT5nWzDLJoDfP8WpSGw0wpWS4cGmQTO6aF37NyKnGZGWdsrqdQzflQ
	GbM3MmwHrF9xvufJo+wCafTnqyF8HJTLIjo4KkEqWvV0gBzCqP+nd6JuvgFQUq0g7v8Kh4C8FdM
	7vkRr7XNBu9V+UuY8JHBubLhpj4af4XR8TSv4bVU+9M9/oloOMbXq42zOHoN4ehERKEzw3VuUdx
	tehh9kTsnJs8ikeatDAAQJ32RwAE8z6do3DROgElkc+eQRDRQreehPdn7g7bcbM10I3qNIMtlQk
	aQ72xsj5jSOB5ri1xMQudvfSakTgVU8lPId/sTOs3CGc22uPtv/jqBw==
X-Received: by 2002:a05:7300:504:b0:38a:b962:e61a with SMTP id 5a478bee46e88-38b180cde8fmr32852158eec.4.1798519283053;
        Mon, 28 Dec 2026 20:41:23 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:22 -0800 (PST)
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
Subject: [PATCH v6 4/9] HID: hid-msi: Track queued RGB state with a dirty flag and sequence counter
Date: Mon, 28 Dec 2026 20:40:51 -0800
Message-ID: <20261229044056.600035-5-derekjohn.clark@gmail.com>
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

An RGB update that lands while a write is in flight, or while the work
item is cancelled, is lost. The store has committed the new value but
no pass ever sends it to the MCU.

Track pending state with a dirty flag and a sequence counter. Stores
bump the counter and set the flag under frame_lock. A write pass
samples the counter before composing and clears the flag only if it is
unchanged when its frames are out, so an update landing mid-loop
replays. A failed write re-marks the flag under the same lock and only
for the current pass, so the worker retries without reviving state that
a newer store has already replaced. The worker re-arms while the flag
is set, setup skips the RGB read-back while pending, resume replays,
and frame 0 keeps its bytes but skips stale assignments. The brightness
store ignores writes while the LED class is unregistering. The
registration rollback clears the stale LED_UNREGISTERING flag left by
led_classdev_unregister() so a later re-registration can still deliver
LED updates, and discards pending RGB state so an interrupted store
cannot re-arm the worker against an interface that failed to register.
The resume replay needs an early return, so the registration condition
and its pairing comments are re-bracketed around it, with no behavior
change.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 138 +++++++++++++++++++++++++++++++++---------
 1 file changed, 110 insertions(+), 28 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 307ed2b5f0328..cf7719856a68e 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -372,8 +372,10 @@ struct claw_drvdata {
 	u8 rgb_frame_count;
 	u8 rgb_brightness;
 	bool rgb_enabled;
+	bool rgb_dirty; /* A queued RGB update is pending, cleared on apply or give-up */
 	u8 rgb_speed;
 	u16 rgb_addr;
+	u32 rgb_seq; /* Bumped on every queued update, guards rgb_dirty */
 };
 
 static int get_endpoint_address(struct hid_device *hdev)
@@ -454,6 +456,10 @@ static int claw_profile_event(struct claw_drvdata *drvdata, struct claw_command_
 			if (f_idx != 0)
 				break;
 
+			/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+			if (smp_load_acquire(&drvdata->rgb_dirty))
+				break;
+
 			/* The vendor tool can leave out-of-range bytes */
 			drvdata->rgb_speed = min_t(u8, frame->speed, 20);
 			drvdata->rgb_brightness = min_t(u8, frame->brightness,
@@ -1263,7 +1269,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 }
 
 /* Send RGB configuration to device */
-static int claw_write_rgb_state(struct claw_drvdata *drvdata)
+static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 {
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
 			drvdata->rgb_frame_count, 0x09, 0, 0 };
@@ -1293,13 +1299,25 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		/* Serialize the rgb_report and write it to MCU */
 		ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
-		if (ret)
+		if (ret) {
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+				if (drvdata->rgb_seq == seq)
+					/* Pairs with smp_load_acquire from cfg_resume_fn */
+					smp_store_release(&drvdata->rgb_dirty, true);
+			}
 			return ret;
+		}
 
 		/* Increment the write addr by the offset for the next frame */
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		if (drvdata->rgb_seq == seq)
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->rgb_dirty, false);
+	}
+
 	/* MCU will not send ACK until the USB transaction completes. ACK is sent
 	 * immediately after and will hit the stale state machine, before the next
 	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
@@ -1320,7 +1338,7 @@ static void claw_frame_fill_solid(struct rgb_frame *frame, struct rgb_zone zone)
 }
 
 /* Apply solid effect (1 frame, no color) */
-static int claw_apply_disabled(struct claw_drvdata *drvdata)
+static int claw_apply_disabled(struct claw_drvdata *drvdata, u32 seq)
 {
 	struct rgb_zone off = { 0x00, 0x00, 0x00};
 
@@ -1329,11 +1347,11 @@ static int claw_apply_disabled(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply solid effect (1 frame, all zones same color) */
-static int claw_apply_monocolor(struct claw_drvdata *drvdata)
+static int claw_apply_monocolor(struct claw_drvdata *drvdata, u32 seq)
 {
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		struct rgb_zone zone = drvdata->rgb_color;
@@ -1342,11 +1360,11 @@ static int claw_apply_monocolor(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[0], zone);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply breathe effect (2 frames: color -> off) */
-static int claw_apply_breathe(struct claw_drvdata *drvdata)
+static int claw_apply_breathe(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone off = { 0, 0, 0 };
 
@@ -1358,11 +1376,11 @@ static int claw_apply_breathe(struct claw_drvdata *drvdata)
 		claw_frame_fill_solid(&drvdata->rgb_frames[1], off);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply chroma effect (6 frames: rainbow cycle, all zones sync) */
-static int claw_apply_chroma(struct claw_drvdata *drvdata)
+static int claw_apply_chroma(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red     */
@@ -1382,11 +1400,11 @@ static int claw_apply_chroma(struct claw_drvdata *drvdata)
 			claw_frame_fill_solid(&drvdata->rgb_frames[f], colors[f]);
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* Apply rainbow effect (4 frames: rotating colors around joysticks) */
-static int claw_apply_rainbow(struct claw_drvdata *drvdata)
+static int claw_apply_rainbow(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* red   */
@@ -1409,7 +1427,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /*
@@ -1418,7 +1436,7 @@ static int claw_apply_rainbow(struct claw_drvdata *drvdata)
  * Left joystick: ice blue -> dark -> fire red -> dark (counter-clockwise)
  * ABXY: fire red -> dark -> ice blue -> dark
  */
-static int claw_apply_frostfire(struct claw_drvdata *drvdata)
+static int claw_apply_frostfire(struct claw_drvdata *drvdata, u32 seq)
 {
 	static const struct rgb_zone colors[] = {
 		{255,   0,   0},  /* fire red */
@@ -1441,7 +1459,7 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata)
 		}
 	}
 
-	return claw_write_rgb_state(drvdata);
+	return claw_write_rgb_state(drvdata, seq);
 }
 
 /* multi_intensity_store() writes subled_info under led_access */
@@ -1465,6 +1483,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
 	enum claw_rgb_effect_index effect;
 	bool enabled;
+	u32 seq;
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		seq = drvdata->rgb_seq;
 
 	claw_rgb_snapshot_color(drvdata);
 
@@ -1474,19 +1496,19 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	if (!enabled)
-		return claw_apply_disabled(drvdata);
+		return claw_apply_disabled(drvdata, seq);
 
 	switch (effect) {
 	case CLAW_RGB_EFFECT_MONOCOLOR:
-		return claw_apply_monocolor(drvdata);
+		return claw_apply_monocolor(drvdata, seq);
 	case CLAW_RGB_EFFECT_BREATHE:
-		return claw_apply_breathe(drvdata);
+		return claw_apply_breathe(drvdata, seq);
 	case CLAW_RGB_EFFECT_CHROMA:
-		return claw_apply_chroma(drvdata);
+		return claw_apply_chroma(drvdata, seq);
 	case CLAW_RGB_EFFECT_RAINBOW:
-		return claw_apply_rainbow(drvdata);
+		return claw_apply_rainbow(drvdata, seq);
 	case CLAW_RGB_EFFECT_FROSTFIRE:
-		return claw_apply_frostfire(drvdata);
+		return claw_apply_frostfire(drvdata, seq);
 	default:
 		dev_err(&drvdata->hdev->dev, "No supported rgb_effect selected\n");
 		return -EINVAL;
@@ -1511,6 +1533,20 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	ret = claw_apply_rgb_state(drvdata);
 	if (ret)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
+}
+
+static void claw_rgb_schedule_locked(struct claw_drvdata *drvdata)
+{
+	lockdep_assert_held(&drvdata->frame_lock);
+
+	drvdata->rgb_seq++;
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
 }
 
 static ssize_t effect_store(struct device *dev,
@@ -1532,8 +1568,10 @@ static ssize_t effect_store(struct device *dev,
 	if (ret < 0)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_effect = ret;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1600,8 +1638,10 @@ static ssize_t enabled_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_enabled = val;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1661,8 +1701,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	/* 0 is fastest, invert value for intuitive userspace speed */
 	speed = 20 - val;
 
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_speed = speed;
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
@@ -1703,10 +1745,15 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
+	if (led_cdev->flags & LED_UNREGISTERING)
+		return;
+
 	/* LED core blink teardown hands over an unclamped value */
-	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		drvdata->rgb_brightness = min_t(unsigned int, brightness,
 						led_cdev->max_brightness);
+		claw_rgb_schedule_locked(drvdata);
+	}
 
 	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
@@ -1764,6 +1811,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1776,6 +1824,13 @@ static void cfg_setup_fn(struct work_struct *work)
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
@@ -1825,6 +1880,16 @@ static void cfg_setup_fn(struct work_struct *work)
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
 			led_classdev_multicolor_unregister(&drvdata->led_mc);
+			/* Clear LED_UNREGISTERING left set by
+			 * led_classdev_unregister
+			 */
+			drvdata->led_mc.led_cdev.flags &= ~LED_UNREGISTERING;
+			cancel_delayed_work_sync(&drvdata->rgb_queue);
+			/* Discard pending RGB state with the registration */
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+				/* Pairs with the smp_load_acquire readers */
+				smp_store_release(&drvdata->rgb_dirty, false);
+			}
 			goto update_kobjects;
 		}
 
@@ -1840,19 +1905,36 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (rgb_registered && smp_load_acquire(&drvdata->rgb_dirty))
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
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
+		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+				   msecs_to_jiffies(50));
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.1

