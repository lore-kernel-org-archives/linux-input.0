Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519299;
	b=Obi73f56Av/JQd514CH9++PiGiezEyUIjv/WccA+2NMmvGod3/MlftLe+Fq+TMDrifTv
	 sdplLJjai6l5BJVNZlzPOw4UEK9B6Xaaz3SD4GOo5H1dARXClYswWu7Do0lmWYimyl0rc
	 tAySfqZT/yIRCp5jRHDWpRnCuvAUDrzXtnX2MuKY7thP02KSIk1vxBxOL6s91mu7s93/1
	 W7hn7I3KqL5B0Y5oorAMm3QBm08DP8rl+6zlK+t8uoXe3VqF4tSqN+dZrcNUzJ3tWSfsb
	 Gzn0oYpGc8dz954iKqY2Tq2CP49I8cIVXA4URYxRaUzWOT9Ya/v7SDIrjQDkk72coqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CzAtKDYZMJJZyettOAaseIdyTHDoSefMqs3ej7NUpn8=;
	b=LKUKLiEEcQOGMnvWLtpXxlEQh3P1E0xbxEA+itrctvo0CQ7QvmAuqhK8/AXpyxzHTrXE
	 kXzTHBi4JF5dJe5T9qcxaTPZ/MzV+iiriyVwrtLjnMfEwy9fMyIUPxq9ZruXrQ67Spwu/
	 joKLyjcM1NljpQB083O1pGrLSSlnREP2ZdD3iUzqxUABHPay5BJ0BYnU0sj/qDZwo2O0H
	 Ad2tCVyKB3Y8lxJgQE5ARkhMyKDsuehTBpJnFjdFr8FDkfZ7DnVEE/V9nhv+4RC4huQQT
	 S9MH2XlghtMTvNrdMvpH8vt0nRNWoYc2UqTtW0/iKNSAM23vhDboKg3gBP4Vm+tSLxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYIZ4CJA;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC769606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC769606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYIZ4CJA
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa42d64daso9945386eec.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519298; x=1799124098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzAtKDYZMJJZyettOAaseIdyTHDoSefMqs3ej7NUpn8=;
        b=gYIZ4CJApyk1nEMnhZQMSgrCFDan/HkB8+UBAzjVFLnJg2pHQgOn42oMvV5f/6NO+1
         MuQK9X+SKZP2mY5imv+jacX6m16E344e/O1BB12QF8DuCJ7Tro7sDkyxjTrpELax0wmw
         Yx4YT7XQbPvac65mRAK4hyTBF+Vsh/Fbs/qrOFPEcD35DbS5PPwq/n85jsArN8qNMH1R
         LGuqcZBc+GwFlBhdsH08zfu1xcd25cDbIrp5a8koty9Xl6Fa+CB0G8fpqDiwPf59AQv1
         IMTda3aXUQV8TYwewH7F1CQG/lDj4F0GAivkpn6iN6tD2BeaVud1+BB54oH5ax7HNzq8
         MFpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519298; x=1799124098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzAtKDYZMJJZyettOAaseIdyTHDoSefMqs3ej7NUpn8=;
        b=fHXsxjFsI73heS6fYwGZ0UQDTVOPYq8yaYHLCIFtBup/jnQecDdjaBfB8CODLF/R1h
         pOYlkQwa1+yCYJOr7Ua4XRpAB4lMfbi5Zzkas7Pl+itytJP4U3Wncv7PzV64L6EpN9a5
         Ikausyb8VrBumVlTyd/2vsitMVlAzKLe7uUf6StW1wl+QRwFMRmWbC6/m6+hNfYsurUl
         in4qmM/I524rfgu60iUgtprRicmJ6wTkJ+O2f3nk40eIzeWlcNOKuBZCzTlfunK3zv3G
         XgEByn42Qwy1Dl+fYQsWOaQ07J+3a1x1VNama+Q5fOTywVnc0Ba7lnLg9DcIifqFyej/
         XGGw==
X-Gm-Message-State: AB4q+uFBDroIZwNB2TZkbIygN0Ya/ig9lGpU1+DDi8UIU7QlhxCEOZPL
	dQ/loVKk5hRzUd27esANHK+KVGGoqEtBaz6L7gwiyp6QmzsI0+GPX3DP
X-Gm-Gg: AZFdTZfcBjSRLkvQlf3B4El/NnowznIK8G1Sbm3RuQ/5wO0IInKyPbb0n2BB2LII8fl
	ol3YxJosgGZO46BZ32RePCkvY2arR4MyaEXGYJnQZNOylflqwGnYnZMm6+PyOgktU8srlQjslA7
	290NYQtdV4hgYBhUvb0R+5E0M08gqeTNdZA3Ed+IQ5ngPtLtmDXJg+axbR5R4sPYXgnNuFfFlKU
	Za8zSGuNDaCbZKSO1QP0oGCSPOWLHJfMFAst2mHKpjHVAMslpthJedpmI6iFHxFVL9mPaN9d+AW
	ZVeEAt9XI8MpK5z+Gl3I45Pij4IxwuPqqkf1sZGcTpo8sJ6F7ZLvKKYfHR/GqMciQtfcpUKgSfy
	CsloAni9x8RBJe/D2fUE9dkfhnacp5v8pqa+XvhOZYOESwTryvPqGlOhQhtyqAoMePizM2nWHHf
	ZysxZ1NuXkgqCNkaLo2IBrQN+cTpCe1RmzE9roIoF+BkX7mEJ2s7yeIA9CdpCDJCJ047j9g6lS9
	ZqUWZzQ26H6nPY+PsdPAKUXpwrqLmciAnIgsiU2R27YMU11bPoPgVed8Rqpd63vGl560ZiuaNA8
	9OtLA6AgfpLZwG52fSkFBi7t7Z+PXpdqQVG2Do+3g40SO41hbTLxRsVPcrvEruDYslSxp9/WFnR
	1M0VbHgpv1Vp3qcUt0C7od8xhjnaiSIYDP/gqCXF9NeqBqqA2uHszuA==
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr32722994eec.22.1798519297804;
        Mon, 28 Dec 2026 20:41:37 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:37 -0800 (PST)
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
Subject: [PATCH v6 8/9] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Mon, 28 Dec 2026 20:40:55 -0800
Message-ID: <20261229044056.600035-9-derekjohn.clark@gmail.com>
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

An RGB update that arrives while the MCU is suspended, or is still
coming back after resume, is rejected with -EBUSY and lost. The sysfs
store has already committed the new value, so it reports a setting the
MCU never received.

The queue worker now retries. A busy return re-arms at 500 ms unless the
device is suspended: suspend owns the drain and a re-arm would survive
its cancel, while the dirty flag replays the state on resume. A failed
write re-arms up to three times, and the final give-up clears the flag with
a warning so commit stops refusing for good. The worker holds off while a
reset re-read is running, and a new store or a resume starts a fresh retry
budget. A store that
raced the work item start and lost its re-arm is picked up by the same
path, which also makes the commit attribute's -EAGAIN refusal temporary
instead of permanent.

After a resync the re-read returns the MCU's ROM profile, not the user's
pending values. While state is dirty, snapshot the LED class values into
the driver instead of publishing the stale copy the re-read returned.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 82 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 69 insertions(+), 13 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 559824f8a64bb..c760264803f55 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -380,6 +380,7 @@ struct claw_drvdata {
 	u8 rgb_brightness;
 	bool rgb_enabled;
 	bool rgb_dirty; /* A queued RGB update is pending, cleared on apply or give-up */
+	u8 rgb_retries; /* Consecutive write failures by the RGB queue worker */
 	u8 rgb_speed;
 	u16 rgb_addr;
 	u32 rgb_seq; /* Bumped on every queued update, guards rgb_dirty */
@@ -1575,20 +1576,26 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata, u32 seq)
 	return claw_write_rgb_state(drvdata, seq);
 }
 
-/* multi_intensity_store() writes subled_info under led_access */
-static void claw_rgb_snapshot_color(struct claw_drvdata *drvdata)
+/* Caller holds led_access and frame_lock */
+static void claw_rgb_snapshot_color_locked(struct claw_drvdata *drvdata)
 {
-	struct led_classdev *led_cdev = &drvdata->led_mc.led_cdev;
 	struct mc_subled *subleds = drvdata->led_mc.subled_info;
 	struct rgb_zone color;
 
-	guard(mutex)(&led_cdev->led_access);
 	color.red = subleds[0].intensity;
 	color.green = subleds[1].intensity;
 	color.blue = subleds[2].intensity;
 
+	lockdep_assert_held(&drvdata->led_mc.led_cdev.led_access);
+	lockdep_assert_held(&drvdata->frame_lock);
+	drvdata->rgb_color = color;
+}
+
+static void claw_rgb_snapshot_color(struct claw_drvdata *drvdata)
+{
+	guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
-		drvdata->rgb_color = color;
+		claw_rgb_snapshot_color_locked(drvdata);
 }
 
 /* Apply current state to device */
@@ -1647,12 +1654,51 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 			return;
 	}
 
+	/* Pairs with smp_store_release from claw_resume and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync)) {
+		/* Re-arm until re-init finishes so a store during resync is not lost.
+		 * Suspend owns the drain, and cfg_setup_fn re-arms the dirty store.
+		 */
+		if (!READ_ONCE(drvdata->suspended))
+			queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+					   msecs_to_jiffies(500));
+		return;
+	}
+
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret == -EBUSY)
-		return; /* claw_resume_fn re-arms the queue on resume */
-	if (ret)
+	if (ret == -EBUSY) {
+		if (!READ_ONCE(drvdata->suspended))
+			queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+					   msecs_to_jiffies(500));
+		return;
+	}
+
+	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
+		/* frame_lock: a store resetting the budget rules out give-up. */
+		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+			if (drvdata->rgb_retries < 3) {
+				drvdata->rgb_retries++;
+				queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+						   msecs_to_jiffies(500));
+				return;
+			}
+
+			dev_warn(&drvdata->hdev->dev,
+				 "Giving up on RGB update, device state is stale\n");
+			/* Pairs with the loads in commit_store and cfg_setup_fn */
+			smp_store_release(&drvdata->rgb_dirty, false);
+		}
+		return;
+	}
+
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_retries = 0;
+
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	if (smp_load_acquire(&drvdata->rgb_dirty))
 		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
@@ -1663,6 +1709,7 @@ static void claw_rgb_schedule_locked(struct claw_drvdata *drvdata)
 {
 	lockdep_assert_held(&drvdata->frame_lock);
 
+	drvdata->rgb_retries = 0;
 	drvdata->rgb_seq++;
 	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
 	smp_store_release(&drvdata->rgb_dirty, true);
@@ -2048,6 +2095,7 @@ static void cfg_setup_fn(struct work_struct *work)
 			scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 				/* Pairs with the smp_load_acquire readers */
 				smp_store_release(&drvdata->rgb_dirty, false);
+				drvdata->rgb_retries = 0;
 			}
 			goto try_commit;
 		}
@@ -2114,11 +2162,16 @@ static void cfg_setup_fn(struct work_struct *work)
 		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
 		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
-			claw_rgb_publish_locked(drvdata);
-			/* The reload drops enabled state; push it */
-			if (was_resync && !drvdata->rgb_enabled) {
-				/* Pairs with the smp_load_acquire readers */
-				smp_store_release(&drvdata->rgb_dirty, true);
+			/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+			if (smp_load_acquire(&drvdata->rgb_dirty)) {
+				claw_rgb_snapshot_color_locked(drvdata);
+			} else {
+				claw_rgb_publish_locked(drvdata);
+				/* The reload drops enabled state; push it */
+				if (was_resync && !drvdata->rgb_enabled) {
+					/* Pairs with the smp_load_acquire readers */
+					smp_store_release(&drvdata->rgb_dirty, true);
+				}
 			}
 		}
 	}
@@ -2379,6 +2432,9 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 	if (!drvdata)
 		return -ENODEV;
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_retries = 0;
+
 	if (resync) {
 		/*
 		 * rom_mutex pins the re-check in the commit store: a sync
-- 
2.56.1

