Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571744;
	b=RV/st/JxK7IH4YyYSZOT7+r+sz2EniudbxlE646gxZPu7UCMA2yq+QJJP0akGH46ihJF
	 ZP8b7t4+1fWvc9Mjk/1sF9RXaoAd1j0h7q7/+SapSkLuRpOqLnOq1LoV/RlEtDcnUJ0v5
	 671hDSJ39S1WSdE96+luwZfpIaQxC2F0IziIK4NVS4y3t/eow1a4PRQ2pnrP0T3KHgg/D
	 bkZ4mbR+ycnbM53EWJdUaf2sMVDFjrgfPR/1mBWqtkJC0oz4fIDCx64wtfpxtRap0ssez
	 jyTY8y8YsmXBWBwICKDOQnp07w1vhyZ6tRCwc1BmIVQ0Gs7zNFO0TaDFJiJRMky3wvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KptWpKTvdBm62KirjDcDeBPOx+g0vtRxIMy/ohcc4mk=;
	b=XHtvEp0DQSfoVjDHb3n+mjT156dEOf6MP6xGTH6nAFhtEKlDUHSAlCSEKecl76N59KnG
	 i9CBRu3ChBLDLb9YKjBKhmSd7k7VajQBKhWw7rO78TS3JDuZWQby97cJN9oqXc2ldXRcl
	 sgkslH8tl7rPlb9hIqIDK4n70sjDM1gXxNtAi9aNAatHCpM01Z1Xv+inV+OfPtPUbiV8V
	 +XamG+K0hke+S1fVq1sPhJDQ54bYkDecOsFlD5zdDWhtaNQb653ayFam22R5DcBRqvClH
	 M2YUJDGyk185mACaRVTbq679SdMK01wndQZLt0XslQwlb6J3/s/f2gJRzLAdd2rnUSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2kdR3xe;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96988606A33E
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 05:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96988606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2kdR3xe
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1aefd1bf74aso207696c88.1
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571744; x=1798176544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KptWpKTvdBm62KirjDcDeBPOx+g0vtRxIMy/ohcc4mk=;
        b=d2kdR3xenzOTnGokCAe+rxpKUIjxx08m+zdii31VyP2B3FfEvOzH1M7llYo68skYyi
         m7eizIff3Q86kMfDSfzSFSq+AV3cuLWtgSYYFwmxmMqGyrmfpiF0ktEsFHWpY8oTUNFp
         +U+q+ilpLxU9HPfUBwIYHpuUZ8Hh2b5aZqYXJpJvhsrI7hmWhYyzGGqx5R5StypMkOp7
         n5ULajQgKDkcFKXEP3NrKb0KbJF/+UxyG9mvKQ9laL3ejg/QVzJPZDzQjD6ZUWqGsW9i
         Rx/sKjv8B7X7rhD7jEuzySewkkY8DSV4P4MLQ1nCVC3j7ZrrKr9Xwh/PpH1Nht/xynNa
         n7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571744; x=1798176544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KptWpKTvdBm62KirjDcDeBPOx+g0vtRxIMy/ohcc4mk=;
        b=Ilw17/LF/3l1QWiZGTdCQHXoy8L509dzyUPmU74fOSuB6/BI4HAwen4qPkR9x0LEpA
         kOx4nDLEgHwPDjpeiAQahT71Vhk6JFphx/xPb1jyAgZRaXxlL9aQHzAor25oNJdE2/IL
         nguLTSYU6wxErmB4R3nVb98ZX3DiYQbr1fpS5g6xoy2qDtan+2JqSrmcPm9ONjN1Z0uo
         5GlSoX/Qww6L9hA4PXd+kBd173krkFUt1g4tPSHSK/uXyJp5WHsiS88CXuK0hdgxjTm8
         fuG7zbH1AxNoPQyvOBu0B3xWM37ovhZyWL+1sb9hBFXQnBrPD/MZElQDPZKFqAEbpN1I
         LCug==
X-Gm-Message-State: AB4q+uExq7MkEOcLO5HkM4yHfevwvVpg1pvBaXAZ0vAx1ldX0uPH2vLC
	XQ4sLhyGwbZv+qZZMxfYhykFX2Gd7rxU3bJDVOy/eT8S9RnKUQ19wTfn
X-Gm-Gg: AZFdTZdrVuq7DuA9zdk+tuqCEo24BlymvHAu1G2VNktIbuKNakT8w1b2M5cVquvAydN
	fJikroZN1uwMBt6oHm3y4kTU/Af6M6S/DOs/+ar/0U9dCCUeSB0C7CR1YsU+ZaIGbRD8v1560v8
	4SQKYQpOse5IutFvzXvzOK//UO9/g2X1Ng1KdUly+cvtrd0BaVkWqU6eUvbU0GhSIDbmSzNZUVt
	VVmZsq2zTuEAz2jCKM4SXURHC2Rgs8pt/4xksE/oWVYbSXfYB5TV4IuwNKQQQpSmjobGyQ70uXp
	qUsmnzTw2Nmferw6bn+77+X2zeHLhVzRbN+WyQXEqSkM+tQ2NnIO6vVE8rscF/x+9Lk8gej8hxu
	MZYh8xb5wGMfbh6p7NTWG/y1t49rVWwJlSYervIzeDZfy4uxEWia1FEIJVKdS4WesWB4T2unx5p
	Rf3+6OGR/AhhYWYEBq6BEYAnRa0hoZsF0tJ/oO/SeGs63lYr2n3yBu72YNrN7TxMpsoMHkDGmoy
	oxcEmb3DZ32ll7Ly9lGCUTh/jHPK+CHVcbl2hOKPkGeSYVPX3WBzJ01cVT2+Zk1XehyJjblryOB
	YFKvvRCsMcKSx/oCNXepA7FIdhkPYKqFWVj6GzcGwnm/VECJC9TnOrB+tHUiXa96fcU/tjPr3Cr
	AEgBOrvTESTaKvywqcrQMasJGcQFj85ew93vkaPOHxIVaD0pbewA=
X-Received: by 2002:a05:701a:cbd6:20b0:1ba:e55e:a51f with SMTP id a92af1059eb24-1bae55ea99amr5708568c88.8.1797571743652;
        Thu, 17 Dec 2026 21:29:03 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:29:03 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 8/9] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Thu, 17 Dec 2026 21:28:49 -0800
Message-ID: <20261218052854.3224704-8-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797555152.git.derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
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
 drivers/hid/hid-msi.c | 58 +++++++++++++++++++++++++++++++++++++++----
 1 file changed, 53 insertions(+), 5 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 2daf47c19eb0..d0911c4e64cb 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -380,6 +380,7 @@ struct claw_drvdata {
 	bool rgb_enabled;
 	u32 rgb_seq; /* Bumped on every queued update, guards rgb_dirty */
 	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
+	u8 rgb_retries; /* Consecutive write failures by the RGB queue worker */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -1518,13 +1519,11 @@ static int claw_apply_frostfire(struct claw_drvdata *drvdata, u32 seq)
 }
 
 /* multi_intensity_store() writes subled_info under led_access */
-static void claw_rgb_snapshot_color(struct claw_drvdata *drvdata)
+static void claw_rgb_snapshot_color_locked(struct claw_drvdata *drvdata)
 {
-	struct led_classdev *led_cdev = &drvdata->led_mc.led_cdev;
 	struct mc_subled *subleds = drvdata->led_mc.subled_info;
 	struct rgb_zone color;
 
-	guard(mutex)(&led_cdev->led_access);
 	color.red = subleds[0].intensity;
 	color.green = subleds[1].intensity;
 	color.blue = subleds[2].intensity;
@@ -1533,6 +1532,12 @@ static void claw_rgb_snapshot_color(struct claw_drvdata *drvdata)
 		drvdata->rgb_color = color;
 }
 
+static void claw_rgb_snapshot_color(struct claw_drvdata *drvdata)
+{
+	guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+	claw_rgb_snapshot_color_locked(drvdata);
+}
+
 /* Apply current state to device */
 static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 {
@@ -1589,10 +1594,44 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 			return;
 	}
 
+	/* Pairs with smp_store_release from claw_resume and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return;
+
 	ret = claw_apply_rgb_state(drvdata);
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
@@ -1603,6 +1642,7 @@ static void claw_rgb_schedule_locked(struct claw_drvdata *drvdata)
 {
 	lockdep_assert_held(&drvdata->frame_lock);
 
+	drvdata->rgb_retries = 0;
 	drvdata->rgb_seq++;
 	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
 	smp_store_release(&drvdata->rgb_dirty, true);
@@ -2016,7 +2056,12 @@ static void cfg_setup_fn(struct work_struct *work)
 	if (was_resync && rgb_ready && rgb_registered) {
 		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
 		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
-		claw_rgb_publish(drvdata);
+
+		/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+		if (smp_load_acquire(&drvdata->rgb_dirty))
+			claw_rgb_snapshot_color_locked(drvdata);
+		else
+			claw_rgb_publish(drvdata);
 	}
 
 	if (clear_resync)
@@ -2267,6 +2312,9 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 	if (!drvdata)
 		return -ENODEV;
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		drvdata->rgb_retries = 0;
+
 	if (resync) {
 		drvdata->resync_attempts = 0;
 		scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
-- 
2.56.1

