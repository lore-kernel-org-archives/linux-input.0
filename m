Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571737;
	b=m/34UXEGvDyA0N3gaJlUQEAMWbamVvA32Frqou2Oyv01MeWUt1HLrrqncF0YBvrRzVPD
	 ghfHD1f1hCs2CPZa0Kj/G1u5bvompJoitzSL905G820+bkOvWcd1JeDK4yaXjzbzC2A2m
	 LILHJKTfNweA+tJ9Woc5ms03hJsZT4tAdA7sqB1SkblKsx7lf6nRp2gqaWk+FywQwDelZ
	 irzdBegrERHzFkzYetV0rdRr7zAdh7BjzfGWnzF5aFcG45qGE6tGGYzpZKnDbg7k4XirE
	 XFgpc2RyjIX5N9jsiUDmCGgvG/zRwnOLDHI939Z6p7u6+JvMe3ZynMQnEvkUXq/R+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
	b=5VwpHvBH/KH2/0dPQqQ+09LgCzK37UEQmAlbo/ogt8jimg3M9QxOe6qZzqxD1uAMXv/x
	 yj3otAYBRk1gHzTzHZGwwvgA2hRSaHCOrYrNqyvYJoy/WKSK8Yoyu8wEwi3s+xECSJ1zV
	 t8QQ4jKlR8hTyFXPJ4Ajuzet+GFMIUIH9Fu5EhZS41nQo+REOv3FbI/F37fuIrZT8zgqR
	 U2XY5HYeKkG7OshZ4ahLLeHw5LCjuP8q7qaIAS370tbj1DFbxX0DawZJq9Zh8ifRbR0NP
	 Vsz4Oj1acPZWB1HPDEH/SxIOFQ1ar/o7iHHrmPyUxtlidAgUmxzINADQHFIJYo/0dNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAU5Kpkh;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B431B606A337
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 05:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B431B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FAU5Kpkh
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b6202bd026so195805c88.0
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571736; x=1798176536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
        b=FAU5KpkhezmYB32tYoK9x4xaRnmsFv1CgzyJIgS38K0xepezR1bY4L3VVqCFQp9U2v
         DkJmG4T578SKKZqmHT00dAkdRg1WwXC8VwkXEjjSfkfXusltEl2mPzLPVXokeb51sn+i
         Evw7sLyoHEBo5FA43Qj5a8KiXLd9z+nugJip0Vzdt3bWW00QhnPGvqO/sQQ2WnkmVLIo
         j39hV01gsT6W8Jv/tzMX8p0cf6etGFxPD5kqrTidF2RM+Jxvy7PHrVi/cqzsL1qXVPvG
         G578Y17t8/RCDwjYxdS5qGiaWeR0thUDmH96LtnvTcTtDLKBTJJWbufW4FwnH9Dzw0uw
         IPiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571736; x=1798176536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
        b=AtbrvQf8BDAugmf8/z2Qg/25O9ghP7XZZjt9SMnstpLaTieRJ6yktBt9uzwxA324tP
         9HPhfuJKKVSN5hDNaX6v9qp4QX/T6AutvrgKDtM+6EskrVaX+ipdWKOgDcdz+AH+HCna
         QQcRjJE7emdSRo/prP7mJekCf9hxJ1rI2wcZVFspMN3Z8IwsqT/FNbHdSQ0XpsaNBJAC
         KXnVH7aHl/NVftK0zHwH3v5h7NtXCv51KNJqp9b3RNZNAB2NhnrBT7wTKCG0ShvY2Afq
         XUJOVN1krXBZ4QI1ePOUUGZPe+Crc/6CsCOMiMxUfpV6GhFF84kEvRGHNOVYVFITB8i3
         hS/w==
X-Gm-Message-State: AB4q+uGL9ttk/xD4V+KRqVYQII2hP6zxLJsY095xykJoSTc00KD2slIe
	OKmNzSSyCgd+7IR24IZUneDuTQ8+D5P2MRHyfDlg/GZkzIotc2YUmjqH
X-Gm-Gg: AZFdTZfLvDyFl1EmsWCAWWm8iEfrKzLYFKxrvyho6BxHU69t8+1Xx5pj8Y2emngWwaM
	BpL/F7Q7AH8gOCMH8G8EEsJcSK+02cvq7uyRa2/8OL2gl2LXm2uXgmPo1dPbs+cYFR78CXYCYVx
	dSIBx8HT0QZTxIpTeNJrFCOipcC+tdu0KgcEAkQP9C2rucd6R5GJJYx8dYotPkgYfnfnJxYDdTL
	lyzc4RgEa526cCYgQeSdae7d8IlFrg3913ubpcZVpQdY4M2FHzsT7FIf1QQCnYwRNELAbQQUDDw
	OmYRz1f+T4HUEZFHUvxQXEemau+OKqbWjCP1VZprSujP3uL77+X898ii+U1OOQSRtgWh6k5ssKc
	YTGf30W9hawfHYVF8+X8aQwRyC1bLljCntrxBxwGVkzINpYlORaUcXf0Rotpj1pSYFF6O1LDNfN
	twrQ2YMB21H1J3RwaplZQt5asKg1rGpUumLpW3Gbzl7G5OoZcM8WYlOx/C9DQ4O4rFFBbYRFSr1
	kndqGxng/DwuHHkMBCHU0HviPxOStx8e/E9iAtCfp2YasXEvBDEBVP8ODPp7aUxdJqvZ+Bw4Qv7
	jOh8uZoWtRcmmAfbjH7excK/2mwuaTm+R32XSimILz9EexJP9l9L9rCEunnvCsRfAtiWeS7YJpl
	XLQSagGT1K0LAjqpO3bZD9njvuj7vPLvH1dvSSIloHf+i8FYfbRg=
X-Received: by 2002:a05:701a:cca2:20b0:1b7:7a07:a1d0 with SMTP id a92af1059eb24-1bc0b48208amr4041783c88.15.1797571735297;
        Thu, 17 Dec 2026 21:28:55 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:55 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v5 1/9] HID: hid-msi: Queue the RGB work item on system_dfl_wq
Date: Thu, 17 Dec 2026 21:28:42 -0800
Message-ID: <20261218052854.3224704-1-derekjohn.clark@gmail.com>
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

system_wq is deprecated. Queuing work on it warns:

workqueue: work func claw_rgb_queue_fn [hid_msi] enqueued on deprecated
workqueue. Use system_{percpu|dfl}_wq instead.

The RGB work item writes up to eight HID reports to the MCU and blocks
waiting for each reply, so move it to system_dfl_wq. That is the unbound
system workqueue, and other HID drivers queue comparable MCU transactions
there.

The ordering comments name system_wq as the workqueue the paired stores
run on. The configuration work is queued with schedule_delayed_work(),
which now uses system_percpu_wq, so rename the workqueue to the one those
pairs now run on.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 54 +++++++++++++++++++++----------------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 23d731f700c9..d4128955e463 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -685,7 +685,7 @@ static ssize_t gamepad_mode_store(struct device *dev, struct device_attribute *a
 	int i, ret = -EINVAL;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -714,7 +714,7 @@ static ssize_t gamepad_mode_show(struct device *dev,
 	int ret, i;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -760,7 +760,7 @@ static ssize_t mkeys_function_store(struct device *dev, struct device_attribute
 	int i, ret = -EINVAL;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -789,7 +789,7 @@ static ssize_t mkeys_function_show(struct device *dev, struct device_attribute *
 	int ret, i;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -832,7 +832,7 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -889,7 +889,7 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 	int ret, key_count, i;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -939,7 +939,7 @@ static int claw_mkey_show(struct device *dev, char *buf, enum claw_key_index m_k
 	u8 *codes;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1034,7 +1034,7 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1077,7 +1077,7 @@ static ssize_t rumble_intensity_left_show(struct device *dev,
 	u8 val;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1108,7 +1108,7 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1151,7 +1151,7 @@ static ssize_t rumble_intensity_right_show(struct device *dev,
 	u8 val;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1472,7 +1472,7 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 		return;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return;
 	}
@@ -1492,7 +1492,7 @@ static ssize_t effect_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1504,7 +1504,7 @@ static ssize_t effect_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->rgb_effect = ret;
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
 	return count;
 }
@@ -1517,7 +1517,7 @@ static ssize_t effect_show(struct device *dev,
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1556,7 +1556,7 @@ static ssize_t enabled_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1568,7 +1568,7 @@ static ssize_t enabled_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->rgb_enabled = val;
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
 	return count;
 }
@@ -1581,7 +1581,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1607,7 +1607,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1625,7 +1625,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->rgb_speed = speed;
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
 	return count;
 }
@@ -1639,7 +1639,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	u8 speed = 20 - drvdata->rgb_speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1662,12 +1662,12 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return;
 	}
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1786,9 +1786,9 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 
 	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	    !smp_load_acquire(&drvdata->rgb_registered))
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
@@ -1936,11 +1936,11 @@ static void claw_remove(struct hid_device *hdev)
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
 		/* Pairs with smp_load_acquire in attribute show/store functions */
 		smp_store_release(&drvdata->gp_registered, false);
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 		/* Pairs with smp_load_acquire in attribute show/store functions */
 		smp_store_release(&drvdata->rgb_registered, false);
-- 
2.56.1

