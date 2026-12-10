Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861857;
	b=L81N3JRn0WlPe9R0wqYzBjMf3XcwmwPiqob7Z2vZv5N6sELrHT+V69AgDcxc3Eff6TXb
	 PGaS2ciKhecjr/E44P0ImITqXZLmj+vRJsiLCFZ0xq3Fs9hNOJi27tj7FJp3h2sv78Tya
	 qard84hqu+FOESOAneEJVfzz/pC4SuSSJd/E/GQQVwZ6UOHxLlzwSofB2giVghzimT6/c
	 +tqedBY0vHqzn6qQ70nOyU2V7HZIbfJOBxxofpbly+zwcEZu8kvBCZ25RCm1jGvDx/zI4
	 CzVsonqmBf+cUz/KcyHvZzYgvysI0c+1azaw6DtPXYgx6cbQt1a8DoS2pqeTSLX4TnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D08+C0tpIoRsy9cywc0G9hx5QIT6ESXscvFmnwwNMMA=;
	b=dntwCNSA4Si1wJwUd4h2PheuMFlmHK9VleczEUXQZGfpGRMOPCn9pa20nBQ4FqS20pEx
	 K78A6MP7d+QBvvOjfHd8Pg/mg8HpqSyFWcsyi6XIZkr6JmgFyMleensHUEQULOeirQTJo
	 C/7wG5FmE71tig693b/r/yRGGUD5OHmNibaZ4GNmtTFfzq79xn2CXOyvebqQ9q6Rgrx6G
	 mOmotOUii4pgsuETnXhv4mcS4QxFkphEiUwCsyL3JMkRL/GeeG3wtiFxra4FZozFWAY0t
	 vuDu2RqhrOV2/LtU6bHjIIzXftpzRL6PnzxuVDFbWqW2bX1lelXcvgIR2WGhLCtVqbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtpGEmNl;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88A2606A32D
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88A2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtpGEmNl
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so3329528eec.1
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:17:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861856; x=1797466656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D08+C0tpIoRsy9cywc0G9hx5QIT6ESXscvFmnwwNMMA=;
        b=dtpGEmNlfi7j0ihfv0Y3RDEE9D0zN7iWA5PG2PZvswpFEc7Woy4uFHnO2NzN2j1aKU
         8rN12iBBS298K45aQaIcZgOXBszGEYfF41q1GehnruL5fAMA+1naKrdWBq7NjF9noikD
         JKuabD+N0dhijKQaMDByVdZuCxcS1hjVSYx8VCxFM6HSP4Qrm0uyQ9KkhwoZu71xOnA4
         A5d/to8cT0LCxTOVbVFFDN08JSWgp4GMnenIycWmKTe1HBwsIztMMPQC5/QkjvoHJx2u
         JPdIOfRrRi2AitROh+MxJWT3KDJylmlrCo/SIRjVhcUK0q4a8S8HyBFzOvptq5DAn9sS
         dRtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861856; x=1797466656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D08+C0tpIoRsy9cywc0G9hx5QIT6ESXscvFmnwwNMMA=;
        b=wlIoRkAVT6AwsPMBV4sgsjv2mhHE9G6OJ6bXhK1Rh8Tw98RovCPvjcpg593+NW6nC8
         Nnfo5N+pbiIccQFlg6vcujK6YkqlSWoF4007fm/SIoh4eYiur+zQgCrrqAAM2mw6PA2d
         JL1U4I16t5iZ7dOuR3yg105Bwq5OeC6JepTCuaruy3A44v0i/I5gcT8DWNeEaHVlLU5a
         E4MTkusD4k1ih9MeOg/YUeaK+W4MGBoRUE66UdjQPbnprLqSfQ1jZm3wCOXAO8mP8aq6
         T89g9kChjUKBkbeoa8NG8n39QRK2nFLhTTR97IHl6h0s2r5s3slOCcwyiK9IT0U39IVb
         fkXA==
X-Gm-Message-State: AB4q+uFUDFSIyIukGa4IO5GeOHrvWItX/jXSiyzcxgs3yF5zAbvUbCmR
	Vm5bn3QM+Zl8s7K9siXSPTLl6sOoSJPnkJgjgAzqzfrmiQQmCEtz6bHE
X-Gm-Gg: AZFdTZc361LY2VvLdDxJ4rsSITujhct+Gt5mCvgI5mLZEvmBAN6bp8iYTfemUui/uRp
	GvN5aXsGAPf2KvyzK4H/heM3fBuBG2yMFbTJMG58IyuvFDBOoQ5f7pHDBvH/tn4GBxujQkB0AIR
	85uroySa3VbwUTyKOyTQuY4xg/bq/dSLI4Fu0i1z+cXFO8WoMwohaQWwasv42+JDISsPGKvx8rV
	X7qMT4pn+3UsWvqJ6/nuIN7Zmvb5J0JFWP50gLowmhAubBN4e1EbY03TnD7hd/D7DzvERFH0Idr
	GNEDngH9ZqLmt4FrUnjFPIevBtxhUU7OOe+FoPsxpjrGUzyBiBGFIUSqVa0ZWr3TLKqqo9+iuyd
	imkQp1czOUAf0RkbDZ2G9mQEGc3+Het9qw9TM/WULoqWaEbQ2ShN+LesodUhpf5Ql9cEUFVFEzf
	XpBn8EDxeBDkfRNxzFvQpPVlSSo95QnFbJ6mLn4PO/htGhkdf2MsTkp3yUTmhaTjluFdvVnFquC
	871qpOYQej+4VrpCYKFOk6i9RnAwxBpn5ztsqKKOQE/ltK+ffaTl+sGsVdgg9b5TwX9oPlpibmu
	CrqiHOuTsTZ+5UIaPvMvP/NFkFAyF0iF3ASmT9UR5VNyF5dTDhRaudY8VLFC79manT+NF0MIXTu
	DEgP287sfNZi421X2LCLzNTcwsfCc4A==
X-Received: by 2002:a05:693c:2212:10b0:389:b0dd:7f8e with SMTP id 5a478bee46e88-389bc5657e1mr3631363eec.32.1796861855931;
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:35 -0800 (PST)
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
Subject: [PATCH v2 7/9] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Wed,  9 Dec 2026 16:17:26 -0800
Message-ID: <cdde45dd49be00dcbf7afcd52acdd77dbbfb541a.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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

An RGB update that arrives while the MCU is suspended, or still coming
back after resume, is rejected with -EBUSY and lost. The sysfs store has
already committed the new value, so it reports a setting the MCU never
received.

Track pending state with a dirty flag and a generation counter. An
update sets the flag and bumps the counter. claw_write_rgb_state() reads
the counter along with the rest of the frame and clears the flag only if
no update arrived while its frames were going out. Clearing the flag
unconditionally drops an update that arrives mid-loop, and if suspend
then cancels the work item nothing replays it. State left dirty is
replayed on resume. claw_rgb_schedule takes no mutex, so the LED path
stays non-blocking. cfg_setup_fn skips the RGB read-back while state is
pending, since the read would overwrite a newer change.

The commit to flash covers the M-key mapping, the rumble intensity
values and the RGB state. RGB is the only one of those paths that is
queued, and the only one that spans more than one report, so a pending
RGB write is the only state a commit can miss. commit_store reports
-EAGAIN while state is pending. That covers a frame write that failed
part way through a profile and a store that races the suspend transition.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 65 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 58 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 7490d8f4f192..83b0d02f7844 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -377,6 +377,8 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	u32 rgb_gen; /* Bumped on every queued update, guards rgb_dirty */
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -893,6 +895,10 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	if (drvdata->suspended)
 		return -EBUSY;
 
+	/* Pairs with smp_store_release from claw_rgb_schedule */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		return -EAGAIN;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	if (ret)
 		return ret;
@@ -1301,6 +1307,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	struct claw_rgb_report report = { {0x01, 0}, CLAW_RGB_FRAME_OFFSET, 0x00,
 			drvdata->rgb_frame_count, 0x09, 0, 0 };
 	u16 write_addr = drvdata->rgb_addr;
+	u32 gen;
 	int f, ret;
 
 	if (!drvdata->rgb_addr)
@@ -1312,6 +1319,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 		report.speed = drvdata->rgb_speed;
 		report.brightness = drvdata->rgb_brightness;
+		gen = drvdata->rgb_gen;
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1329,13 +1337,25 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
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
 	return 0;
 }
 
@@ -1538,10 +1558,21 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret)
+	if (ret && ret != -EBUSY)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 }
 
+static void claw_rgb_schedule(struct claw_drvdata *drvdata)
+{
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_gen++;
+
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
+
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+}
+
 static ssize_t effect_store(struct device *dev,
 			    struct device_attribute *attr,
 			    const char *buf, size_t count)
@@ -1564,7 +1595,7 @@ static ssize_t effect_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1632,7 +1663,7 @@ static ssize_t enabled_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1693,7 +1724,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1741,7 +1772,7 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_brightness = brightness;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1791,6 +1822,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1803,6 +1835,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	gamepad_ready = true;
 
 prep_rgb:
+	/* Pairs with smp_store_release from claw_rgb_schedule */
+	dirty = smp_load_acquire(&drvdata->rgb_dirty);
+	if (dirty) {
+		rgb_ready = true;
+		goto try_gamepad;
+	}
+
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1883,6 +1922,13 @@ static void cfg_setup_fn(struct work_struct *work)
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
 
+	if (rgb_ready) {
+		/* Pairs with smp_store_release from claw_rgb_schedule */
+		dirty = smp_load_acquire(&drvdata->rgb_dirty);
+		if (dirty)
+			claw_rgb_schedule(drvdata);
+	}
+
 	/* Pairs with smp_store_release from cfg_resume_fn */
 	if (smp_load_acquire(&drvdata->resync)) {
 		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
@@ -1900,7 +1946,7 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, resync;
+	bool gp_registered, rgb_registered, resync, rgb_dirty;
 
 	scoped_guard(mutex, &drvdata->rom_mutex)
 		scoped_guard(mutex, &drvdata->cfg_mutex)
@@ -1909,6 +1955,9 @@ static void cfg_resume_fn(struct work_struct *work)
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
+	/* Pairs with smp_store_release from claw_rgb_schedule */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1918,6 +1967,8 @@ static void cfg_resume_fn(struct work_struct *work)
 
 	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
+		claw_rgb_schedule(drvdata);
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.1

