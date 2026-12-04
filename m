Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343535;
	b=znWgKy8c6z/JlTsxcbBKiQP5OR+pV+iAZoCo5Js1RbUC/dZeZFehxzQVpP11hvDvR+Ls
	 HmD4TOH4YV8Rl3jznRdFfdYAG0ANTyMGg6Ge8jw7ekiyDRvN+lTGgQJhd3rpzOFc+LnQm
	 FtblbJ9hcLzFeSUG/NQ8YObH4+zbQ+BbJ+NhvNmPGYP59dmEHXtTPGrMUtf7sdn6GnwQa
	 r6Awn6uIxnBmJIt0Eb1j/LuGlU0DgvpFJYTPWybjfcf8Bjfl9jiNm7H8cGs4UcHQ1bqY1
	 83mWvRzK3i8lgizw5k7ljGNNfGQfY2O0oWrCIkAZP5z9rv4D2sgdvlNBfnjBR2PY+CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
	b=qcPkuK2S3AMUNO3U7qbjCy6koY4bBjyT7jjgj27o53/Bl0kWX8oK4uE/cCoSDmxcBkye
	 /3W5uXlt8EfPTBSmrX2VwtSFeGh5gJCNcoJWxCzCv3awdDUCySg/iuTgRRzWjfPtS7W6E
	 l+6yqYO49nN/y1eM579eXeLMJHHSzBHBZotWXJUH22qfRQ9DsD1DC/ECpyHcEP6Pk+VIq
	 qIW22b/uesmzGviRQ7Yg4lURjrkwGVr+9BUhQx5shSi/mskHPSb9SB4RiaRPJUbbq/uFU
	 eUNuDEqKNKRQdBeDvESGowLGtIosI+MbaFgF5OALksDfjTHc9dWcmcbhFG+y5+prEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brhQdMfg;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E119606A6A6
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E119606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=brhQdMfg
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5df1f13so118426c88.0
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 16:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343534; x=1796948334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
        b=brhQdMfg2D8PnhSUn6PK/kxUla53eyQA8+zfkIerVUXJMqYJSgl2EWyaxyRpsyNCmB
         z8cI4rKpet2twE80i9a8ZwhRWqJlt2zRCc8AgIfQKmdyv6eSw9YzDp5tYO0/zq4IZ0+8
         J/qeo2sEh+EQPYyk6Fw+Ay47fdcCqdquqW5aUzIFs/KrlXcjnaZ4mTdBIyh5rZFU5ijh
         nZ39aYKSFczPivioAOxwk0CStQaYqByVv1Kz3o606IpJIKNuygE2BzUNVEx1SOw5q8A0
         vVzlN1GHMkT3IgF2Do9V224a2eE+RLreBg5QL9lMzKiAd47q5x1u28smk2U76YJcTw+y
         vEGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343534; x=1796948334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHdHi0ELZkqfx35bOm5iFQQk1v+Sq2NpPLxyfkShXH8=;
        b=SpaXXGXZcrgLxqsuV4GeStOLinV0fY+1UTFVGhQGg6mccwfrgbcSRFany7P4RVKPxz
         XM5YrRUnltyQINBjbG1bJMIKvClThOydTlTzzw7cxWA9AsbI+g2fxzdNo/lSq6TyWm8U
         9ynTtUaNprPdUiUV8cUamx36Ow/pVRGkYvBhNTb/fkNVnNUMJ5WUGfnzyO7q6VD7kgfK
         cBb7NTBRHD2O4DNZGfVp7+leGyXAu2sthJrXV4Z1gjyU2FIVO3vTcnaC7LvzqC+i+dZE
         D5/AK18EgQAfxXkTbIckrtVgEYNHQhf6OOAVKEgdcazqy1HoPBw00BuJ1JayP04BVJbY
         esrw==
X-Gm-Message-State: APuU4Z8VgWzKpFhdyV8/djeU5Lr6GEqaxnkaBQc02fIowWirmoLkJvJa
	WHTmvBqhKct/DJq7bYPJYwP6MiXCn9bpZ9ZUHJq3w6wBcWdVScmjq6gy
X-Gm-Gg: AZFdTZf+GNVQYnMUmn2/i5r/CfqDKBgq2g1VQsnh0ctVajWKyrTImtstxO+DjF4J6uB
	YrXKnOSXPgvrdC9GHgwXM+nRna6Y9b3Y8HvuAPDTkRx5Q7ANcdyxPJ+urpWGCVSsuH+v8b1ULCi
	iCKsQu0zOkSi2+hr66z9MKyseda39KQml5Jk+I29FAxngVcaoCqY/rQKHXVVLTmKHhncnFdltWf
	2Sdspjhzzw1nVaQFNZJaXPHNb2EL/NLbnz8FT6Vz9XyASqsqfA74WbeLloXoYYLSKTnjXb/EGL/
	SfnYmKggifSftwbXEXLobwtx/5OY1ZACB3kFi90pwnyNvgbRj67/6+fzEUrrMlhrLG6Hp6KSuYC
	IUALupnuPtj0bsPTUP+ampJczz5PtANF/fX4axNqw+zTXVcQB1HOyBsaOl6HSe80NWxNM2Cecbi
	DkLCWESaW3Wr7/1TL0b7s71C0dv7U1O+BiEFQo21aIrJSTljmEUBkqzv9938cUYrRF7QxeJSz6P
	ctRgMlDCV/z/0PN7CShFqbMU+o70Q96P1MNsBXMhAkwbExHQpJVtJBErJYg9wPYdef8785i/2Q4
	23gxsfCmvEI3BvotNwxTx2Dpvxb/am0pwpYKUFz85xSiZhBvRuw8hm4tF7sSo/M7weh5ADZhWSh
	OSjit3YQXm9vS296es1NhXvg+9HC3fA==
X-Received: by 2002:a05:701a:ccd8:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b5d72690e6mr429131c88.36.1796343533614;
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:18:53 -0800 (PST)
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
Subject: [PATCH 6/8] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Thu,  3 Dec 2026 16:18:44 -0800
Message-ID: <20261204001846.3801336-7-derekjohn.clark@gmail.com>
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

An RGB update while the MCU is suspended, or still coming back after
resume, is rejected with -EBUSY and lost. The sysfs store has already
committed the new value, so it reports a setting the MCU never got.

Mark the RGB state dirty when an update is scheduled and clear it once
claw_write_rgb_state has written every frame. Clearing it while the
report is composed loses the update. The suspend gate sits after
composition, so the state is marked clean and then never sent. A dirty
state is replayed on resume. claw_rgb_schedule takes no mutex, so the
LED path stays non-blocking. cfg_setup_fn skips the RGB read-back while
state is pending, since the read would overwrite a newer change.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 49 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d6134ff310f3..d2cd0d7397aa 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -372,6 +372,7 @@ struct claw_drvdata {
 	bool rgb_registered;
 	u8 rgb_frame_count;
 	bool rgb_enabled;
+	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -1319,13 +1320,19 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		/* Serialize the rgb_report and write it to MCU */
 		ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA,
 					    (u8 *)&report, sizeof(report), 25);
-		if (ret)
+		if (ret) {
+			/* Pairs with smp_load_acquire from cfg_resume_fn. */
+			smp_store_release(&drvdata->rgb_dirty, true);
 			return ret;
+		}
 
 		/* Increment the write addr by the offset for the next frame */
 		write_addr += CLAW_RGB_FRAME_OFFSET;
 	}
 
+	/* Pairs with smp_load_acquire from cfg_resume_fn */
+	smp_store_release(&drvdata->rgb_dirty, false);
+
 	return 0;
 }
 
@@ -1513,10 +1520,18 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret)
+	if (ret && ret != -EBUSY)
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 }
 
+static void claw_rgb_schedule(struct claw_drvdata *drvdata)
+{
+	/* Pairs with the loads in cfg_resume_fn and cfg_setup_fn */
+	smp_store_release(&drvdata->rgb_dirty, true);
+
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+}
+
 static ssize_t effect_store(struct device *dev,
 			    struct device_attribute *attr,
 			    const char *buf, size_t count)
@@ -1539,7 +1554,7 @@ static ssize_t effect_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_effect = ret;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1607,7 +1622,7 @@ static ssize_t enabled_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_enabled = val;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1668,7 +1683,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
 		drvdata->rgb_speed = speed;
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 
 	return count;
 }
@@ -1713,7 +1728,7 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 			return;
 	}
 
-	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	claw_rgb_schedule(drvdata);
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1750,6 +1765,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool dirty;
 	int ret;
 
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
@@ -1762,6 +1778,13 @@ static void cfg_setup_fn(struct work_struct *work)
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
@@ -1828,13 +1851,20 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	if (rgb_ready) {
+		/* Pairs with smp_store_release from claw_rgb_schedule */
+		dirty = smp_load_acquire(&drvdata->rgb_dirty);
+		if (dirty)
+			claw_rgb_schedule(drvdata);
+	}
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, resync;
+	bool gp_registered, rgb_registered, resync, rgb_dirty;
 
 	scoped_guard(mutex, &drvdata->rom_mutex)
 		scoped_guard(mutex, &drvdata->cfg_mutex)
@@ -1843,6 +1873,9 @@ static void cfg_resume_fn(struct work_struct *work)
 	/* Pairs with smp_store_release from claw_resume in process context */
 	resync = smp_load_acquire(&drvdata->resync);
 
+	/* Pairs with smp_store_release from claw_rgb_schedule. */
+	rgb_dirty = smp_load_acquire(&drvdata->rgb_dirty);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1852,6 +1885,8 @@ static void cfg_resume_fn(struct work_struct *work)
 
 	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
+	else if (rgb_dirty)
+		claw_rgb_schedule(drvdata);
 }
 
 static void claw_features_supported(struct claw_drvdata *drvdata)
-- 
2.56.0

