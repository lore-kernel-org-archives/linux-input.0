Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519292;
	b=so9OHGcNsiC1EsLtZLoS/0RQ7FHm+9HeH/81g5t1JnYGwZTTLxanrTk39KMn4p+QGnF6
	 5c93NTI0b4ImdQcPBd4nq0d4P/f3C2W5ZGyyplABrFh7pCg1jOODqm2Yj7o3VC9NM09Ja
	 vCFeH34Ioz5nO+BFyybgqmHolGHWxEBJHzGtzgB1OGxvIE/h22uKV1J9JFfy7HQXJR/Kr
	 TgVMRXy8yLQXKkAekNJJQYEj6JCU0wVL2AaPCoYoyaWytUcoDbzUtcgjqcegIX6DgSRSO
	 X+A+quo81KEQaxCmoZWWg6R53qYGAnfJX5uq7TQWq5timHbC3A0pzP2tKspV7aUWnPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bScShXaU+rCSv34GeqTLNVB10IG2DC5Gz65Pzp87dHg=;
	b=A5VDPXpeI+EYFzMW3mq+87bWVvUcZzEdmuxtiWhpxaEKqg4MZ2qnCK23NWGxL6tcLpL5
	 8Q6LE9ta6lb9J/1SuMWH220j5s9IuA8B2Reh4MQ1TgLfYtDlHJOyBz4kK0t/ydiAoFdAh
	 1e2FwlJKIIHeYxtjQxGwkpPENEMpZ5B3uChsNpD6//5Lm+dHNk+CuDsLcB1U/DIV9ZOAn
	 N/3xPi9bdpBDVs1Y2q5bONIjRpfaNqFgeuWaKNrtW2M0Pwfp+yknxOI0eSld6MiqqLsgK
	 eY5+FHwqBJ903q2RD2Dh37LCFNsPBx3tTFoPOy9zpH+4tqEMRFkyN9eNQL9AlR0s8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8Bgc0yh;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB9E606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8Bgc0yh
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso7218436eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519291; x=1799124091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bScShXaU+rCSv34GeqTLNVB10IG2DC5Gz65Pzp87dHg=;
        b=p8Bgc0yh3YPuDVMc8MvcnY5XxayMwQHkcan5YnPQna58VnghAZoHctzvWlPRGg3dQD
         y7Y6OFgLqNhd9hAsJSX8uxrfUd1WRSTJQ05Wj4bD8MCptFPoC2s1r/7bbQHlkTjgp7xV
         MRZSjBrCBT9yPUhsgv2rDON+9q/h6wrq7wI9Wx5/ayI+uWb+E9qhPzeygq5lqkKK27va
         uOpgreiCWa4zciSr1fCC/ETv00r9NIMWVoV8KZjDVbiMMRBJoZUpXfafK5bewC5feQ/U
         6nIZIArBJSdi8HD2ph2glixYiRaQnY8SSKUE0v6OypN5GZu5LWY7Zl1PqsNvrmwbrNvT
         64Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519291; x=1799124091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bScShXaU+rCSv34GeqTLNVB10IG2DC5Gz65Pzp87dHg=;
        b=C8DxULUsURXSyPmZHZbrK3rVfbODToAG2FxkOTSg5EK6KJC1kb37GgZj2wYGjKFkya
         Qf28mdaOXZKv31QJVMfx0B4M8DU2UFmgktR20IMLpm1QkgjvQhxGHTXGZFEYtRJenG58
         vYOt4Gw2+HCgU+1YmwtYy0RXH+hIUOlJYq1Q9ZYYe/NVl450jbVaXYFgov9nCEn0HHtB
         oIQ3JhbMz/f9P+/wW6lB+6miK9yplBV3lxmcMIQ71K4RfELq3d26cAUlt7KX57YtB0Kg
         CQoiqh9Td5t0yeef1mg9+WrfJEp9tkYlW2LjFgGb1IR/5YVXYgjVyjlAJmlaWSKp0PRd
         HG+A==
X-Gm-Message-State: AB4q+uHmfs1c/PDBiFUbl+/vV/v7wUy0nfu1VV/x1PGIEbyD2mab/J5y
	Mc9pmshOiLSMNypauJJt+uIASZz3Yx1IaQNXyFOwG6uCiMB2jpam0ugX
X-Gm-Gg: AZFdTZddl8+jf5ZmAXC0LpPQXeWDyrOZ56EjwrblrStobLMHWogjdmHSIRP7ol3rHDG
	+dJQyi8Y/R5qH3i5ooyq2pQ1LCqvi2mgQ13pZS+rol41nbJ7o79kqMwjOFsKVpXqCEGBSp4WAVU
	nuNvE6S/QjCyqAsoxGUff6IVbPlzHtGc7xuAEvsk5d8613auppzwEPoPd5njY/Aaro9lQSvVkFv
	XczhmeYN2VhaFh6WkWy+k7QASQw2WzmYPwCwYMLN2HmbEQVwnijNqD4r6VuW8ODZECiwfyaKDIM
	xN7oRYyHRSU/0bb14DIgmyTeA1OoyH4VzSPRSGs9VL+BqUUcNcsL4OohMebl3KJgqDfwUeZ6faS
	tA0c3F6R1t91fsSHY78Qe/eO/61TAmabrhgLX/MUhh/1/ySfjiFYT+gSn9a/9bVZdzy6B83GHp8
	eS8IuwFRPA9qJ7jUoYEZBupcIsoMhwWZDPEN7Cy/8fvm+rO2T/wVKDDUAV73wxex897kabN+LjZ
	xr7yJ47jRJE7mozhlPZH1HS4CytT7ZfypXe/OSbq8uK7wPkYDSRhGOKcS9g+xOB2fxMIv0Vy+bQ
	Sul3VS7Mdrdyb/s/O3E/G2LzHEn6Zop9uCOjG350X0UrwQKxhwx2q/h0oPwjU4o6ui8c32vW67t
	+Y8w6Nu+4cdNALkQ34OowcY56ErVVicIDDfJjJnFi1r1TmD9xwty/UQ==
X-Received: by 2002:a05:7300:5b83:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38b2787add3mr30610153eec.26.1798519291302;
        Mon, 28 Dec 2026 20:41:31 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:30 -0800 (PST)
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
Subject: [PATCH v6 6/9] HID: hid-msi: Re-init on reset during resume
Date: Mon, 28 Dec 2026 20:40:53 -0800
Message-ID: <20261229044056.600035-7-derekjohn.clark@gmail.com>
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

Resume after a device reset runs .reset_resume, which hid-msi does not
implement, so cached mode, M-key mapping and RGB state describe a device
that no longer exists. Register msi_reset_resume, re-read the MCU state
on that path, and refuse stores with -EAGAIN until the re-read completes,
retrying a failed read a bounded number of times.

The sysfs reset attribute starts the same re-read, because a reset
reloads the flash profile in place and would otherwise leave the driver
describing the discarded state. Button and rumble
reads and writes return -EAGAIN
while a re-read is running, and a mode store whose command races the
start of a reset reports failure instead of reporting a mode the MCU is
not running. udev is notified only when a pass registers an interface or
finishes a re-read, so a retry that changed nothing stays quiet.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 221 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 201 insertions(+), 20 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 2128baf5c471f..05c5b24192e04 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -36,6 +36,8 @@
 
 #include "hid-ids.h"
 
+#define CLAW_RESYNC_MAX_RETRIES	3
+
 #define CLAW_OUTPUT_REPORT_ID	0x0f
 #define CLAW_INPUT_REPORT_ID	0x10
 
@@ -342,9 +344,12 @@ struct claw_drvdata {
 	struct mutex cfg_mutex; /* mutex for synchronous data */
 	struct mutex rom_mutex; /* Serialises profile writes and the ROM commit */
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
+	u8 resync_retries;
 	u8 waiting_cmd;
 	int cmd_status;
 	u16 bcd_device;
+	u32 resync_seq; /* Bumped under frame_lock on each reset, guards the resync flag */
+	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 ep;
 
 	/* Gamepad Variables */
@@ -668,10 +673,15 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	u8 data[2];
+	int ret;
 
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		switch (field) {
 		case CLAW_FIELD_GAMEPAD_MODE:
 			data[0] = val;
@@ -684,8 +694,16 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 		}
 	}
 
-	return __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SWITCH_MODE, data,
-				       ARRAY_SIZE(data), 0);
+	ret = __claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SWITCH_MODE, data,
+				      ARRAY_SIZE(data), 0);
+	if (ret)
+		return ret;
+
+	/* A reset started mid-send can drop this command, so report failure */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
+	return 0;
 }
 
 static ssize_t gamepad_mode_store(struct device *dev, struct device_attribute *attr,
@@ -859,6 +877,21 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
 	if (ret)
 		return ret;
 
+	/* The reset discards uncommitted state, so re-read what the MCU kept */
+	guard(mutex)(&drvdata->rom_mutex);
+	scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
+		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+			drvdata->resync_retries = 0;
+			drvdata->resync_seq++;
+			/* Pairs with smp_load_acquire from cfg_resume_fn,
+			 * cfg_setup_fn and the stores
+			 */
+			smp_store_release(&drvdata->resync, true);
+		}
+
+	/* MCU can take up to 500ms to be ready after reset */
+	schedule_delayed_work(&drvdata->cfg_resume, msecs_to_jiffies(500));
+
 	return count;
 }
 static DEVICE_ATTR_WO(reset);
@@ -886,10 +919,18 @@ static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
 	if (!val)
 		return -EINVAL;
 
+	/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	flush_delayed_work(&drvdata->rgb_queue);
 
 	guard(mutex)(&drvdata->rom_mutex);
 
+	/* Pairs with smp_store_release from claw_resume */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
 	if (smp_load_acquire(&drvdata->rgb_dirty))
 		return -EAGAIN;
@@ -948,6 +989,10 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release from claw_resume, reset_store and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	raw_keys = argv_split(GFP_KERNEL, buf, &key_count);
 	if (!raw_keys)
 		return -ENOMEM;
@@ -992,6 +1037,10 @@ static int claw_mkey_show(struct device *dev, char *buf, enum claw_key_index m_k
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release from claw_resume, reset_store and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	codes = (m_key == CLAW_KEY_M1) ? drvdata->m1_codes : drvdata->m2_codes;
 
 	guard(mutex)(&drvdata->profile_mutex);
@@ -1087,6 +1136,10 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release from claw_resume, reset_store and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtou8(buf, 10, &val);
 	if (ret)
 		return ret;
@@ -1121,6 +1174,10 @@ static ssize_t rumble_intensity_left_show(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release from claw_resume, reset_store and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	guard(mutex)(&drvdata->profile_mutex);
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->profile_pending = CLAW_RUMBLE_LEFT_PENDING;
@@ -1152,6 +1209,10 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release from claw_resume, reset_store and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	ret = kstrtou8(buf, 10, &val);
 	if (ret)
 		return ret;
@@ -1186,6 +1247,10 @@ static ssize_t rumble_intensity_right_show(struct device *dev,
 			return -ENODEV;
 	}
 
+	/* Pairs with smp_store_release from claw_resume, reset_store and cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	guard(mutex)(&drvdata->profile_mutex);
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->profile_pending = CLAW_RUMBLE_RIGHT_PENDING;
@@ -1282,6 +1347,7 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 		return -ENODEV;
 
 	/* Loop through all 8 pages of RGB data */
+	guard(mutex)(&drvdata->rom_mutex);
 	guard(mutex)(&drvdata->profile_mutex);
 	for (i = 0; i < CLAW_RGB_MAX_FRAMES; i++) {
 		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
@@ -1289,8 +1355,14 @@ static int claw_read_rgb_config(struct hid_device *hdev)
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
@@ -1592,6 +1664,10 @@ static ssize_t effect_store(struct device *dev,
 		return ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_effect = ret;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1662,6 +1738,10 @@ static ssize_t enabled_store(struct device *dev,
 		return ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_enabled = val;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1725,6 +1805,10 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	speed = 20 - val;
 
 	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		/* Pairs with smp_store_release in cfg_setup_fn and claw_resume */
+		if (smp_load_acquire(&drvdata->resync))
+			return -EAGAIN;
+
 		drvdata->rgb_speed = speed;
 		claw_rgb_schedule_locked(drvdata);
 	}
@@ -1834,10 +1918,21 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool gp_new = false, rgb_new = false, resync_done = false;
+	bool clear_resync = false;
+	bool rgb_reread = false;
 	bool commit_registered;
+	bool was_resync;
+	u32 resync_seen;
 	bool dirty;
 	int ret;
 
+	/* Sample the reset generation atomically with the flag */
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+		was_resync = drvdata->resync;
+		resync_seen = drvdata->resync_seq;
+	}
+
 	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_READ_GAMEPAD_MODE,
 				    NULL, 0, 25);
 	if (ret) {
@@ -1862,9 +1957,15 @@ static void cfg_setup_fn(struct work_struct *work)
 		goto try_gamepad;
 	}
 	rgb_ready = true;
+	rgb_reread = true;
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (rgb_ready || !drvdata->rgb_addr) {
+		if (gamepad_ready)
+			clear_resync = true;
+	}
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1881,6 +1982,7 @@ static void cfg_setup_fn(struct work_struct *work)
 			/* Pairs with smp_load_acquire in attribute show/store functions */
 			smp_store_release(&drvdata->gp_registered, true);
 			gp_registered = true;
+			gp_new = true;
 		}
 	}
 
@@ -1921,6 +2023,7 @@ static void cfg_setup_fn(struct work_struct *work)
 			/* Pairs with smp_load_acquire in attribute show/store functions */
 			smp_store_release(&drvdata->rgb_registered, true);
 			rgb_registered = true;
+			rgb_new = true;
 		}
 	}
 
@@ -1947,9 +2050,58 @@ static void cfg_setup_fn(struct work_struct *work)
 		}
 	}
 
-	if (gp_registered)
+	/* Pairs with smp_store_release from cfg_resume_fn */
+	/* A new reset bumps resync_seq, so start the re-read again instead of clearing */
+	if ((smp_load_acquire(&drvdata->resync) && !clear_resync) ||
+	    READ_ONCE(drvdata->resync_seq) != resync_seen) {
+		bool retry;
+
+		/* frame_lock pairs with the budget reset in claw_resume */
+		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+			retry = drvdata->resync_retries <
+				CLAW_RESYNC_MAX_RETRIES;
+			if (retry)
+				drvdata->resync_retries++;
+		}
+
+		if (retry) {
+			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
+			return;
+		}
+
+		dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
+		clear_resync = true;
+	}
+
+	/* Publish the driver's copy of the RGB state after a partial read failure */
+	if ((was_resync || rgb_reread) && rgb_registered) {
+		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+			claw_rgb_publish_locked(drvdata);
+			/* The reload drops enabled state; push it */
+			if (was_resync && !drvdata->rgb_enabled) {
+				/* Pairs with the smp_load_acquire readers */
+				smp_store_release(&drvdata->rgb_dirty, true);
+			}
+		}
+	}
+
+	if (clear_resync) {
+		/* A fresh resync stays for cfg_resume_fn */
+		scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+			if (drvdata->resync_seq == resync_seen) {
+				/* Pairs with smp_load_acquire in the callers */
+				smp_store_release(&drvdata->resync, false);
+				resync_done = true;
+			}
+		}
+	}
+
+	/* Notify udev only when this pass registered an interface or finished a re-sync */
+	if (gp_registered && (gp_new || resync_done))
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
-	if (rgb_registered)
+	if (rgb_registered && (rgb_new || resync_done))
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
 
 	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
@@ -1962,25 +2114,26 @@ static void cfg_resume_fn(struct work_struct *work)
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
@@ -2178,19 +2331,36 @@ static void msi_remove(struct hid_device *hdev)
 	hid_hw_stop(hdev);
 }
 
-static int claw_resume(struct hid_device *hdev)
+static int claw_resume(struct hid_device *hdev, bool resync)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	if (!drvdata)
 		return -ENODEV;
 
+	if (resync) {
+		/*
+		 * rom_mutex pins the re-check in the commit store: a sync
+		 * already past that check cannot be interrupted by this reset.
+		 */
+		guard(mutex)(&drvdata->rom_mutex);
+		scoped_guard(spinlock_irqsave, &drvdata->mode_lock)
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock) {
+				drvdata->resync_retries = 0;
+				drvdata->resync_seq++;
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
@@ -2202,11 +2372,21 @@ static int msi_resume(struct hid_device *hdev)
 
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
@@ -2254,6 +2434,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.1

