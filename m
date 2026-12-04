Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343534;
	b=TVKrl1S/diHyPsRqcEcAcDX5+R6hYtiHf8uI0Kmqc2w17L70gl7EC804JtfcXTISvnkH
	 8wxWneCFakpgFIPSFWKZEc1hHCmZPBnEYQWCA2w8lN6HZZQhLl7l6lHU2B0tCoyyHEjFY
	 BZKD25sEDmDW9+NxmpLeW3fdnre9k+mWQiIiqP3GN5XzenoGvKRlbywWupc5/UBvuw+J9
	 GrF1/gpQbX5Ik1/ilemXr3fV40QKaQJ7PSexoY84PmyFfyggOpifkVKJRmNfeLOZzfnW1
	 lXfiADtzBxhtAU6ccKxK7s137+Dx17yW6dUcloy7XeEMFlnFuOgKbHaYa+iyfmSwUiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tnWL/YSWBzw2ccsfga7clg2/+W9Qo/8rlEDeRVYi7Cg=;
	b=j5L/IJOsVmTWdniStfg7C6sWVfYTVdsKl0sSZvxa+kFzzJ29g3Z/7cKQ40tCtWGYkR3D
	 k7tGK8p6IesLs4ThHN5k3gKsBpnWvsRH8VzhxW/JCS/IXlYGkZU+BiSpcDq4//DdyD/Ax
	 9TUyWYcCoXYuiITExaSj9DlFTzqbCPHVsrOiMvNzlRkYsaaVV3EE1bqpAT67nu9Wwo1ij
	 oU5A8J4KiUvnmRRjBjAzKUviVIZ+o1AK+dRRiLKhGU8a75IPWYZzl4tqfFiqAI5XfKthC
	 F7mqyubyye8PB0v/9o7okRXkfMUfhApGRwY+6vrZ6PCsu+aK6htCXnh1es8/y1xwrZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ8lPNqF;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F46B606A69D
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F46B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZ8lPNqF
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386ab9ab619so559531eec.1
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 16:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343533; x=1796948333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tnWL/YSWBzw2ccsfga7clg2/+W9Qo/8rlEDeRVYi7Cg=;
        b=gZ8lPNqFhRwOEj9GlQhH6zBJqT1Ux+l5PEFfEytTpDMdr/+9xVuhmAoNMdSTu/0Ur+
         5DUSdHrr07kCpUQGAjMd1LXfc88+yM4Kp9iZ0tQP0CmWNJYkL2crcGeIls0rk6Q4+eKe
         cYwDSSiWRm4KnLhUvio1B9fLwpsbfiEB4q2/f9i9BWTpCN8BX3gIXcQQZwYSCT6jMELx
         fKCyZ6USf1rykpYI3nfvCfBG9AcFlniL/L/Hb22w+aaNVDBQSI3keoMW6uj7rLgGTFN9
         ipnQQLK26O5Mmss72S2U8ahap0pffpIntPMSoSs8VTA2m4/oE0yqZLphWcgPwD/Ojcb7
         yt5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343533; x=1796948333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tnWL/YSWBzw2ccsfga7clg2/+W9Qo/8rlEDeRVYi7Cg=;
        b=CZjHNHBqfZUqNv7om0tUuCMFODw9E4fyw9Xdv70mlfX9InYn/MoaVhqaOq2P24Ws3s
         74bACHtecgvfnPUCGA49C9y313k0OwJE6YdecXq04pWg3rI9K4G+pnl5RuY0zfZr3DdD
         kPjmR8aIVTCGGV1SJHZbLdQYB1NaX8KQd16UHCL8BT+Th6HfU+igTKgnL+IOdBd94WoZ
         SWFKVZy9V2F/IhrITDq4tSUG7MsDwd6FVdXe2I9WoNtxEa9p3ExThvOD2m/4GxgVT8D3
         +jcWBJUT9MMRgud0qjeuF1Rt8xCiNgnOY8Q0q2wC3UcbkO1Zm6CZgrspcOZvui//UW+K
         tD7w==
X-Gm-Message-State: APuU4Z+RO1kI9oghWemKh6exVtVAbKGtzg+sGLFo8LvTE5+6oh9Q/yXm
	+uUoksfbU6MW0u+dvFpOOXnlEWN6yUZ6FhRpv2KWI42HUZSK//aBqySV
X-Gm-Gg: AZFdTZfDj8vKxidFBZbl+On/CqlpZXzs70Xa0vEgVRcCQHzQIKWuCNRQNHAVKEWesTQ
	n4sUcANeCkskuSr29ELCRnkl+r8+p0fDwZ6gPv31qPE1xkaYjIhBSIE+uFA2QVdS3u7xGKn/HCr
	9u4DDqGU6L8I/VDRk/GBlR13Wacy3PsfHYb61y+GsZR2tNwtrHRreWuXLlEIgOIRzkxSwZUD/YN
	1UGh8bBkI8esMtIjchho7N8JLXqLVLfcqJ3PpGawMFqQao1KHazgWrNW+f3X30AjVM6rMSIKhLK
	yIszDglQqJYLOomD14dsSGLQW4d7fnVbObjt4c0rXTy2am6EobLo4Q+eHzwTfEk4TiZ10DvFM4p
	xsp45elyAYo2iBKYqH9m7YPLOkc2Gj8fNGrqV3tUnWTArzOr1ckeeQTtzgu+qwCWpBYFJfyx7ZX
	hO2Qvi1Ym+siHjDMgCOyhI8vXfrG0YpGy6kUHv+xtBwzRihZIwRiHYs5zKpt6AYVI7Jl4KAhso4
	FWSMStoQnHLuF4k4r0IIGSLeEUeZqHVRlXitnlpcdSB6W77JeQCaoEE0QKYDkf/lwDh41pHQ68M
	+CLu//4PdrH/IA5UbUdpltmrH8UKiRMVFRWvsF+xkkt/j/SfNo3Cl1z2/JJWTomjfUqwShECASs
	7EpRWWOhAT0NMqef8czgu3tQURq1wSw==
X-Received: by 2002:a05:7301:9f06:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-3875212fef3mr583812eec.26.1796343533038;
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:52 -0800 (PST)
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
Subject: [PATCH 5/8] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Thu,  3 Dec 2026 16:18:43 -0800
Message-ID: <20261204001846.3801336-6-derekjohn.clark@gmail.com>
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

Four write paths upstream end with SYNC_TO_ROM, a command sent with no
timeout, so the MCU can still owe an ACK at any moment. Suspend only
cancelled work items. A store issued against the suspending interface
armed a command, waited its full 25 ms and returned -EBUSY, the same
code a missing reply used, and a profile sequence could be cut between
two reports, leaving the MCU working copy and the driver cache
describing different profiles.

Gate commands on a suspended flag. Suspend and resume take rom_mutex
along with it, so a write sequence is indivisible with respect to the
transition, and the 500 ms the driver already documents for the MCU to
come back is now enforced. Commands fail until cfg_resume_fn opens the
gate. A missing reply reports -ETIMEDOUT, since -EBUSY now means
suspended. Suspend waits out an outstanding orphan ACK so no reply
expectation is carried across the transition. That wait covers an ACK
the MCU gives straight away. A device that answers a commit only when
the flash write finishes runs past it.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 43 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 606ff7d65276..d6134ff310f3 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -344,6 +344,7 @@ struct claw_drvdata {
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 ep;
@@ -576,6 +577,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -627,7 +631,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -877,6 +881,8 @@ static ssize_t apply_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
 
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	if (ret)
@@ -948,6 +954,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (drvdata->suspended)
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1077,6 +1086,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1142,6 +1154,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1290,6 +1305,9 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 	}
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (drvdata->suspended)
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1818,6 +1836,10 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, resync;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			drvdata->suspended = false;
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2027,7 +2049,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 		smp_store_release(&drvdata->resync, true);
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2062,6 +2084,7 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
@@ -2070,6 +2093,22 @@ static int claw_suspend(struct hid_device *hdev)
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	guard(mutex)(&drvdata->rom_mutex);
+	guard(mutex)(&drvdata->cfg_mutex);
+	drvdata->suspended = true;
+
+	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+		orphaned = drvdata->orphan_ack_pending;
+
+	if (orphaned) {
+		if (!wait_for_completion_timeout(&drvdata->orphan_ack_complete,
+						 msecs_to_jiffies(25)))
+			dev_dbg(&hdev->dev, "Timed out waiting for orphan ACK\n");
+
+		scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
+			drvdata->orphan_ack_pending = false;
+	}
+
 	return 0;
 }
 
-- 
2.56.0

