Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519295;
	b=R6nHYfrVUrsqcXOdD9Dx4WyKyishKD91b/g/I7QoBSFai7QCwXBuwoCUl14Xs59FqvKv
	 gXLZ2c0Y7r5WfCcVtqhg14cklJ8Dopnw9iSnVbPlQCdMeAEOw4LskWXk024ncFmOQLMRw
	 W5Kd+NpXYJA6pI4fjCyR7lE8iajgmwDr8fYxuEvUzZLY8oZs3hmwqa+SJgSOt3G32zk3B
	 PoL7sKZkfE55a9tpKtdBnCz/ZuIez3cNWRsXTRllYmBTFI10T6s/hQsD08MnJFqDQx05w
	 c3X+aaHt1oDjibo/JA/htYPNl6GaPdJ7wo89RkM2UMCEoQ7RkswwYMRKQuQzU96/OfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
	b=pJtM/TNtT+l0f0zX1eLysQqXwrXCFHK9AHUthdj1rIL+kND7VFCqonHil/wNiK1jIAuu
	 2UMp6ndt1vZ36fzYxyL5UtvbxSdz6IT5x0p3taN3Dq36dPw9Tt6iiFYpUtGAAsgJOKa9Z
	 tNEZWAkC2ue/nmS5+5pN5gYp8aoI0NthfUnYP49R4m+IXYDr5Js2szw0svJiCoTSF+G43
	 cJX7BfYopF6rXPkQV2qxXrnocGt6UWealupq8hgNAc/vBdD0BpUh1FFzaTpEPmnNS6+uq
	 /g3q4y+0q7kjd//T1i1Wxk5G6g4jIvOvax/OkIZuGhxHNmVGosLbdx5tOod8klvSZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APXTbYIK;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D727606A682
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D727606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APXTbYIK
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab327ff1bso3850922eec.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519294; x=1799124094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
        b=APXTbYIKrhNdaRVae98BgMUiHk5qtyOOVbgzYhdxe1zmlXvLf+Yr8OpP5fSWBsWjTh
         2XvH4QRqCd59CZ9p+SVnbgYP7TAklmnOTgCcMFi05JfsqNuXZvmgwm6bKVnN0bVGv8nb
         UqSAAC68l8F3/oMzlSmx3n5l+RJFxH2H0f6Nqvp388fq/T4/FzjzEAff1kE+CjXhCBjC
         4sglK9lG0CDa89suy6qGZJql/R+4vyngYW6jRove38d+F59CekE7r0dqEP0bdKvlZuK5
         fsORX+U+BqF2M0QAeHuXf1HufJi0sy6lF5ZBQ5rNpEuwZB3msiC/CXHuh0oPZGpDq3Dr
         Q/GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519294; x=1799124094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=djLZrS6PLJNzt6wemcTkt98x1CUyjVd0ScyA4Ibrssc=;
        b=fW2xioaW6K6Qp1TBrAJ33T9GarQK2uIFL/g+5hB7Yd+S4Ziy1U4LRNs4snVCE12+Ok
         JMT+Ij753Uk7dTtAQ4sNQW3XTln/eu+PVRD6gfg/T9b6HOvAdBzB8RIa1oj6p11S+/u+
         5fo9ZNmEk1/NFCkQiwDtC7rRwLOWW/taUueLhAbmUyn2c6tZyO3vym28licNED7bVAYO
         KomsEAyOufi9GI21HTLvqhKrlcp9h5zDPGP6SrARC2iwRn2Gg5l+4dSeoJlK9xjS1I/e
         Qi7xwv/bUd9JpiCX4dUMzg5iuuOXI767N1NOFhfwwiIhc8WriGTh24zj5VlaqPaY8wOD
         EhYw==
X-Gm-Message-State: AB4q+uHW/55C1gyVkk9gC/A+qsx1IAlwdaMR1mLPPdQm/M4JPEBdG1Xm
	D+INS2rCaHvwqj+GNp6DBCL9FMRO+1F76DeKt+V6S6Q09SOT8AB0bYyX
X-Gm-Gg: AZFdTZd/kD+5WTnXOybEZu9FdPx5/fWhAc0idenK1RpJQK9nXosj2OGHbIuGN+1sh/R
	+IlHHCN//md+6F2giiSPwk6C/u6V0WyNN3HiSMewofoZ2IINpIcQ9grQGu88PfcDj4oyhdKOJjN
	akTV95bPMk9KYRjNEGGsuQijW+fQRXF4X0JYbTOfPwpon0UcBYJ5SDz5+mlaA1iGE8TBwn3u2xh
	b5SboDBFkcDEvIpKnhXAxJ9i5tbvdN5v2GXKOC8tk7IC/h4UFEG/iaZvO+c+DvkEe3k4RSz+DZl
	q6qAHTqMjihcuLdSGmQgpVAmuKNmufmZ8BJ5aYH498879/C+r/4Nm/YvnShdXy7E84ObwZTRDLb
	k0RorxCDA8Rf9lGljMoflNg4TMX4lXSysxOH71m0Bobp6wt1S3T9l9UQESG9Bw8/uofFfvEQmao
	FSIpnMKmwGHU/0FwFEvH11biKTrLnXu2xeG8vzCwvI1+bPvh3/OUVQMDBwRMuXSRtlmBerpZNU4
	D+9NbX4ONSwgFvFDbPU8NmQFTB7X24yYHW5Ceu45sHFyuaFd2to7OvlXGkyOpOKVBlY7vYlEgG4
	LtJT/z0VDiigK0pCUSexpviTa/pZwf0Hz6wXHHe4XOBPSfFDMv0o3/sOA31VB6sPn7A+/ihbUIW
	3RfGdima4HO7riwrEQ74uhbEdUwamtrGQ07Ip/UuKUFoxBBIU/I5Lm5nVDHO5GXWg+vu/8SVgj3
	w=
X-Received: by 2002:a05:7300:f409:b0:38b:7ca7:3a33 with SMTP id 5a478bee46e88-38b7ca7480emr23789416eec.14.1798519294346;
        Mon, 28 Dec 2026 20:41:34 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:34 -0800 (PST)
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
Subject: [PATCH v6 7/9] HID: hid-msi: Drain in-flight MCU traffic before suspend
Date: Mon, 28 Dec 2026 20:40:54 -0800
Message-ID: <20261229044056.600035-8-derekjohn.clark@gmail.com>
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

Suspend only cancelled work items, so a store could arm a command that
waited out its full reply timeout and cut a profile sequence between two
reports. Gate commands on a suspended flag held under rom_mutex, drain
the resume work before closing the gate, and report -ETIMEDOUT for a
missing reply instead of -EBUSY, which now means suspended.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 84 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 74 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 05c5b24192e04..559824f8a64bb 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -347,6 +347,7 @@ struct claw_drvdata {
 	u8 resync_retries;
 	u8 waiting_cmd;
 	int cmd_status;
+	bool suspended;
 	u16 bcd_device;
 	u32 resync_seq; /* Bumped under frame_lock on each reset, guards the resync flag */
 	bool resync; /* Re-read MCU state, set on resume after a device reset */
@@ -591,6 +592,9 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 
 	lockdep_assert_held(&drvdata->cfg_mutex);
 
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	/* If expecting an orphan ack, hold next event until MCU has time to clear it */
 	scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
 		orphaned = drvdata->orphan_ack_pending;
@@ -642,7 +646,7 @@ static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8 *data,
 								msecs_to_jiffies(timeout));
 
 		dev_dbg(&hdev->dev, "Remaining timeout: %u\n", ret);
-		ret = ret > 0 ? drvdata->cmd_status : ret ?: -EBUSY;
+		ret = ret > 0 ? drvdata->cmd_status : ret ?: -ETIMEDOUT;
 		if (ret)
 			goto err;
 	}
@@ -926,6 +930,8 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
 
 	/* Pairs with smp_store_release from claw_resume */
 	if (smp_load_acquire(&drvdata->resync))
@@ -1013,6 +1019,9 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 
 set_buttons:
 	scoped_guard(mutex, &drvdata->rom_mutex) {
+		if (READ_ONCE(drvdata->suspended))
+			return -EBUSY;
+
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
@@ -1150,6 +1159,9 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1223,6 +1235,9 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	report.intensity = val;
 
 	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 				    (u8 *)&report, sizeof(report), 25);
 	if (ret)
@@ -1389,7 +1404,10 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 		report.brightness = drvdata->rgb_brightness;
 	}
 
-	guard(mutex)(&drvdata->rom_mutex);
+	/* Pairs with smp_store_release from claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EBUSY;
+
 	/* Loop through (up to) 8 pages of RGB data */
 	for (f = 0; f < drvdata->rgb_frame_count; f++) {
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
@@ -1583,6 +1601,10 @@ static int claw_apply_rgb_state(struct claw_drvdata *drvdata)
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		seq = drvdata->rgb_seq;
 
+	guard(mutex)(&drvdata->rom_mutex);
+	if (READ_ONCE(drvdata->suspended))
+		return -EBUSY;
+
 	claw_rgb_snapshot_color(drvdata);
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
@@ -1626,6 +1648,8 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
+	if (ret == -EBUSY)
+		return; /* claw_resume_fn re-arms the queue on resume */
 	if (ret)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 
@@ -1936,8 +1960,10 @@ static void cfg_setup_fn(struct work_struct *work)
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
-		dev_err(&drvdata->hdev->dev,
-			"Failed to read gamepad mode: %d\n", ret);
+		/* A suspend race returns EBUSY and is not a device fault */
+		if (ret != -EBUSY)
+			dev_err(&drvdata->hdev->dev,
+				"Failed to read gamepad mode: %d\n", ret);
 		goto prep_rgb;
 	}
 	gamepad_ready = true;
@@ -1952,8 +1978,9 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	ret = claw_read_rgb_config(drvdata->hdev);
 	if (ret) {
-		dev_err(&drvdata->hdev->dev,
-			"Failed to read RGB config: %d\n", ret);
+		if (ret != -EBUSY)
+			dev_err(&drvdata->hdev->dev,
+				"Failed to read RGB config: %d\n", ret);
 		goto try_gamepad;
 	}
 	rgb_ready = true;
@@ -1962,8 +1989,14 @@ static void cfg_setup_fn(struct work_struct *work)
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
 	if (rgb_ready || !drvdata->rgb_addr) {
-		if (gamepad_ready)
+		if (gamepad_ready) {
+			if (was_resync) {
+				/* Profile ACKs die with the MCU reset */
+				scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
+					drvdata->profile_pending = CLAW_NO_PENDING;
+			}
 			clear_resync = true;
+		}
 	}
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
@@ -2056,6 +2089,9 @@ static void cfg_setup_fn(struct work_struct *work)
 	    READ_ONCE(drvdata->resync_seq) != resync_seen) {
 		bool retry;
 
+		if (READ_ONCE(drvdata->suspended))
+			return;
+
 		/* frame_lock pairs with the budget reset in claw_resume */
 		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
 			retry = drvdata->resync_retries <
@@ -2116,6 +2152,11 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 	bool gp_registered, rgb_registered, commit_registered, resync, rgb_dirty;
 
+	scoped_guard(mutex, &drvdata->rom_mutex)
+		scoped_guard(mutex, &drvdata->cfg_mutex)
+			/* Pairs with the READ_ONCE readers */
+			WRITE_ONCE(drvdata->suspended, false);
+
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
@@ -2278,8 +2319,8 @@ static void claw_remove(struct hid_device *hdev)
 	if (!drvdata)
 		return;
 
-	cancel_delayed_work_sync(&drvdata->cfg_resume);
-	cancel_delayed_work_sync(&drvdata->cfg_setup);
+	disable_delayed_work_sync(&drvdata->cfg_resume);
+	disable_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
@@ -2355,7 +2396,7 @@ static int claw_resume(struct hid_device *hdev, bool resync)
 			}
 	}
 
-	/* MCU can take up to 500ms to be ready after resume */
+	/* Give the MCU time to come back, cfg_resume_fn clears the gate */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
@@ -2390,14 +2431,37 @@ static int msi_reset_resume(struct hid_device *hdev)
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool orphaned;
 
 	if (!drvdata)
 		return -ENODEV;
 
 	cancel_delayed_work_sync(&drvdata->cfg_resume);
+
+	{
+		guard(mutex)(&drvdata->rom_mutex);
+		guard(mutex)(&drvdata->cfg_mutex);
+		WRITE_ONCE(drvdata->suspended, true);
+	}
+
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 	cancel_delayed_work_sync(&drvdata->rgb_queue);
 
+	guard(mutex)(&drvdata->rom_mutex);
+	guard(mutex)(&drvdata->cfg_mutex);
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
2.56.1

