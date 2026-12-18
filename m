Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571742;
	b=KvUFPFkJEgYbHnkqCYRZhTwTKDpRaRzZHUD3JNvROC5rAONY+4m+7ap9KRYEYW5siqF0
	 oe0Um0ZcWo7V169d7yK5UholHsw8QrHxgW/w16QBRnbWcQinIhsTJMzP4k95y7a8DdDHe
	 siV2PNjni+svz5nBqjmiY2v2s8GAWKiBhBFUMXWIDzy7liP5FQamJyytkkOEtfLvdVz9P
	 q4G3fHQ7njoyaB67NLPB3diPLtr4BT8OZsWRxagc3homQ4nblBNX2opzQExamNsacSj1v
	 xKK7Q9ulSZW+oaoQDZI3niBS1moJw8if6pzxXMf47Ew/J1AbPFU7dn0+Ij24FsaMi7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=scqYMv9Cbqjk8C3unBt1FL2MI3+hjEv+EU5/HEGzj90=;
	b=geqN338elr7kW4V0VNyjhddKDho83FL9oNST2Afz7RAukpsUx7XaBWFgTkg9ahA/Valb
	 M4PC3acccfmWkEy7mT0ls5P4kB6ICvY8bQwMI64yYdLvWYQr9yGwB1VU3o+4gnfACNcL+
	 CUFI2WdSjfbAVRTK2qtVJO3Rt3tAXGUQWyEm3767sMnUuyLWbEQoYSruEWIPAhs7+srDp
	 lWZelcewcsJ8Po2EkX3QV4VfhTJbT2B0lUkAbRuXKGfpJA4ZWr7EYy87EtHk/ONxxK6qB
	 26d38NR/1ETolFpoZtE962wYe+UQYn3kj1KVLVdQwHwsx3ZnIKONZJoeGRNvPlScabA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd2Q+aZd;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD8A606A682
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 05:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD8A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jd2Q+aZd
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1913374c88.0
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:29:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571741; x=1798176541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scqYMv9Cbqjk8C3unBt1FL2MI3+hjEv+EU5/HEGzj90=;
        b=Jd2Q+aZd/PN11svKHcpqZLbI/aGL7uKYA0MhLrGnNTe3WwiJJ+AYcknbgGLqH48eFw
         GIuXUBn4dv+Bl/UivSsmqYs/vHKudl5LqYZbE4WCI0vfgzn8n/AWfuSqw2WdYp4aeFv0
         iAPOF0SKMgJkFswackyOdhiWBu6lwGEDJuLBbZAYyoeAhkmzFEvF0iPOqenWszBQjliZ
         G+pawH0VlUx1/TlAisqxF6IGP0g96miH6k3V/mst3SSJvE64sBCua35Urbw9pnLGeHfj
         wQW4M7nPMORewKdvw49kdAOHm9kGASKEUWUYLnYesFywzz1qtPcuzsIEaUfbeR9Zn7Ol
         hQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571741; x=1798176541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scqYMv9Cbqjk8C3unBt1FL2MI3+hjEv+EU5/HEGzj90=;
        b=d6GIdT5ASg1ee3bi4eGtJPdDxeIOl0088wW7EbjJYjVWQy8MSxptLxLWulyAOuRdRG
         XZdKwiH1nrVmP1l3m/4s7gSpGk0MsRykhgZxLD0AhfFpRqJeMFjHeQIQCP8Zc1BplmRy
         7kl7J/HOCvTuJCCTgJIvR/R9NnD+Le6Ji2xPthZSVBoLMWAD21c2B4cAKqGN192j7JId
         /iKVJSaKXYujUeByih/fsDdxzGqrMOP113TAKpxRVFZlFwdxSohZUvOAsmjCjAnuZrNJ
         FJnVosQkogTScizzZe+FMWPIhtbHzlbsisoEAcq4ndU9wpHHbezKHe+uO7Ec9anGI7Bq
         FKWQ==
X-Gm-Message-State: AB4q+uHJrhAYzFZKNMjfXz63cKj9J1+3f6eKuaYd4BWAZbm8k2N21cGk
	yNNaW2DgrxnXMVUzhpz/dQmf03K7L52z7gBwLHOIreaTPX6NzJqCOCu1
X-Gm-Gg: AZFdTZfQFCH581Sh6R4ohJvc8wKw6newdlRtyccuYshRb8vSwbUOI1TEVcM5sNvVrCy
	FsQEkVgZSjdyOUSWWaqGBYQqiOLd5KOfSWA6jUf8jF7QAZD43RSw24Z1UHXhoxZSBUjaOs6HZN/
	FSgabGm/9TFkowjb3FGoCohX0FAhyVglxgcNuIz/VQLwLk9g7otc9aOdyyNXUja5XoXPu/Ibu6D
	JkNYjpBI1+Us2wInggpM5Vo02GJsVVU6yfy+YoLTG3OCF4+tOa2dAEKOuRkewPkRHaX/bELBaB5
	59pFoW39lPGJiY/TI0gI2LNPs3KO5Q//0qNxYBkavFPsQ2JCEAUmfxMF7T2qB2KrRMdzhVE2yy5
	9ghu9RfGObd4OuSgT+ivOwIi1X6+V2FsWMUT9Kns0ukejj/vRKGOSsBqPbE1BcumjMukAuHMhwA
	HbuCgyIDJQxRK2i5YckwnwAVmi++AslLpa/kJtEHnq0beK6tzirOk9GKOOHv0AlD70eLRSdRc+S
	nL9wbdAcQyY/QorBBwa16dCyEzah57vRQfAc1CNkHNGW43M11eOOyv+zLGITUsq8gIhAl9EvOlC
	I1cKXFJMBu+qvyRO/QeD57Qw4Q+4SAFJ2fPM7Oj05cklpdosRbtzqlGH457kmGPWRx2N5gPkOz8
	ZIwYHZG89ojhHB39lIwpojtqHX3PtuHFQZd8UURI4QQV4I6PYTMyR
X-Received: by 2002:a05:701b:60:20b0:1b7:7bb5:2d6 with SMTP id a92af1059eb24-1bc05ab9039mr4345897c88.3.1797571741339;
        Thu, 17 Dec 2026 21:29:01 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:29:01 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v5 6/9] HID: hid-msi: Re-init on reset during resume
Date: Thu, 17 Dec 2026 21:28:47 -0800
Message-ID: <20261218052854.3224704-6-derekjohn.clark@gmail.com>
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

Resume after a device reset runs .reset_resume, which hid-msi does not
implement, so cached mode, M-key mapping and RGB state describe a device
that no longer exists. Register msi_reset_resume, re-read the MCU state
on that path, and refuse stores with -EAGAIN until the re-read completes,
retrying a failed read a bounded number of times.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 129 ++++++++++++++++++++++++++++++++++++------
 1 file changed, 112 insertions(+), 17 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 8c26ac5d08d4..2de8488ca723 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -36,6 +36,8 @@
 
 #include "hid-ids.h"
 
+#define CLAW_RESYNC_MAX_ATTEMPTS	3
+
 #define CLAW_OUTPUT_REPORT_ID	0x0f
 #define CLAW_INPUT_REPORT_ID	0x10
 
@@ -345,6 +347,8 @@ struct claw_drvdata {
 	u8 waiting_cmd;
 	int cmd_status;
 	u16 bcd_device;
+	bool resync; /* Re-read MCU state, set on resume after a device reset */
+	u8 resync_attempts;
 	u8 ep;
 
 	/* Gamepad Variables */
@@ -670,6 +674,10 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		switch (field) {
 		case CLAW_FIELD_GAMEPAD_MODE:
 			data[0] = val;
@@ -884,6 +892,10 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	if (!val)
 		return -EINVAL;
 
+	/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
@@ -1279,7 +1291,8 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 	if (!drvdata->rgb_addr)
 		return -ENODEV;
 
-	/* Loop through all 8 pages of RGB data */
+	/* rom_mutex keeps a concurrent commit from interleaving with these reads */
+	guard(mutex)(&drvdata->rom_mutex);
 	guard(mutex)(&drvdata->profile_mutex);
 	for (i = 0; i < CLAW_RGB_MAX_FRAMES; i++) {
 		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
@@ -1287,8 +1300,14 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 		data[1] = (read_addr >> 8) & 0xff;
 		data[2] = read_addr & 0x00ff;
 		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_READ_PROFILE, data, len, 25);
-		if (ret)
+		if (ret) {
+			guard(spinlock_irqsave)(&drvdata->cmd_lock);
+			scoped_guard(spinlock_irqsave, &drvdata->profile_lock) {
+				if (drvdata->profile_pending == CLAW_RGB_PENDING)
+					drvdata->profile_pending = CLAW_NO_PENDING;
+			}
 			return ret;
+		}
 
 		read_addr += CLAW_RGB_FRAME_OFFSET;
 	}
@@ -1587,6 +1606,10 @@ static ssize_t effect_store(struct device *dev,
 		return ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_effect = ret;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1657,6 +1680,10 @@ static ssize_t enabled_store(struct device *dev,
 		return ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_enabled = val;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1720,6 +1747,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	speed = 20 - val;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_speed = speed;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1824,9 +1855,14 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
 	bool commit_registered;
+	bool was_resync;
+	bool clear_resync = false;
 	bool dirty;
 	int ret;
 
+	/* Pairs with smp_store_release from claw_resume */
+	was_resync = smp_load_acquire(&drvdata->resync);
+
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
@@ -1854,6 +1890,21 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (rgb_ready || !drvdata->rgb_addr) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		if (smp_load_acquire(&drvdata->resync)) {
+			if (!dirty) {
+				scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+					drvdata->rgb_enabled = true;
+					drvdata->rgb_effect = CLAW_RGB_EFFECT_MONOCOLOR;
+				}
+			}
+		}
+
+		if (gamepad_ready)
+			clear_resync = true;
+	}
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1926,6 +1977,27 @@ static void cfg_setup_fn(struct work_struct *work)
 		}
 	}
 
+	/* Pairs with smp_store_release from cfg_resume_fn */
+	if (smp_load_acquire(&drvdata->resync) && !clear_resync) {
+		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
+			drvdata->resync_attempts++;
+			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
+			return;
+		}
+		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
+		clear_resync = true;
+	}
+
+	if (was_resync && rgb_ready && rgb_registered) {
+		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+		claw_rgb_publish(drvdata);
+	}
+
+	if (clear_resync)
+		/* Pairs with smp_load_acquire from the stores and claw_resume */
+		smp_store_release(&drvdata->resync, false);
+
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
@@ -1941,25 +2013,26 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, commit_registered, rgb_dirty;
+	bool gp_registered, rgb_registered, commit_registered, resync, rgb_dirty;
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
-	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	commit_registered = smp_load_acquire(&drvdata->commit_registered);
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
 
-	if (!gp_registered || !rgb_registered || !commit_registered) {
-		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
-		return;
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		commit_registered = smp_load_acquire(&drvdata->commit_registered);
 	}
 
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
 
-	if (rgb_dirty)
+	if (resync || !gp_registered || !rgb_registered || !commit_registered)
+		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
 		queue_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
 				   msecs_to_jiffies(50));
 }
@@ -2157,19 +2230,30 @@ static void msi_remove(struct hid_device *hdev)
 	hid_hw_stop(hdev);
 }
 
-static int claw_resume(struct hid_device *hdev)
+static int claw_resume(struct hid_device *hdev, bool resync)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	if (!drvdata)
 		return -ENODEV;
 
+	if (resync) {
+		drvdata->resync_attempts = 0;
+		scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+				/* Pairs with smp_load_acquire from cfg_resume_fn,
+				 * cfg_setup_fn and the stores
+				 */
+				smp_store_release(&drvdata->resync, true);
+			}
+	}
+
 	/* MCU can take up to 500ms to be ready after resume */
 	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
 	return 0;
 }
 
-static int msi_resume(struct hid_device *hdev)
+static int msi_resume_common(struct hid_device *hdev, bool resync)
 {
 	int ret;
 	u8 ep;
@@ -2181,11 +2265,21 @@ static int msi_resume(struct hid_device *hdev)
 
 	ep = ret;
 	if (ep == CLAW_XINPUT_CFG_INTF_IN || ep == CLAW_DINPUT_CFG_INTF_IN)
-		return claw_resume(hdev);
+		return claw_resume(hdev, resync);
 
 	return 0;
 }
 
+static int msi_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, false);
+}
+
+static int msi_reset_resume(struct hid_device *hdev)
+{
+	return msi_resume_common(hdev, true);
+}
+
 static int claw_suspend(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -2233,6 +2327,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.1

