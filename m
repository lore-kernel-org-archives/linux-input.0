Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571741;
	b=EKwUkimPeRo15zEcUOmJrMRCKGeB7LLkv9y4jTd9c3Gmf8Kvmmqj37GoQek9rcoalE9c
	 GSLOFklBtHwZSsxCvbeV/PH5ix1MYIXQEaIl0QWbxHmZDgvX4qv5k8G/Basq2P2bYT/RU
	 J+hV5ZISPBou9nGT18Qn81DMNmqkkRT1i7ttWdnJ3ULTOZCS1uWwvJhMsxP8bLOrxx4K1
	 JOp2S6sGe3XC3PkqFPE3z44vGZfK25VNLFnwnNnoAgwno5QaphIqlAbvi1NahFwkCfJBt
	 EqtLUEPdfHBJHVAXKs5Z41usH2cep3+2t44xxeSrGFhD9Nr0Y2hAVxG6xft9cG1EvJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n1Xe2rw4tv+sWweceXCeyJihYnCWc6pe4eMw+TQgDuk=;
	b=fAOgZT99ZvIXMUVxSeQ908svgvPeio0XI9X7P4PpsFtwhr5KtfdFPl2H6mijWh/n1LZU
	 HU3n0/HwtNW0oHdaS25JAtetkORg3UjnJeG1eZwrQEOyEAy16VZEZyjW7rX6E3nJJYuGm
	 3SoyI44G/FlUertTcAAjqj46bvwc9khMp54BGX64Fwbkhp0lFOkRQeKHy5FSpt37hF6bI
	 uftS5+Pzfl1mS0iweCSQMqWRW++kL1YQdIXhgfou40odIy1EbeTeYZQ/fwlSk+qyDKUpJ
	 ewie2v84o7mDObx2bWTA2v1wuaA2Ymy7vdgKy0M15BUhPpYf3GuBhSPiA5WOX/7uYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qa/9v3Gq";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEBE606A33C
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 05:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEBE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qa/9v3Gq
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1913342c88.0
        for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 21:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571741; x=1798176541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n1Xe2rw4tv+sWweceXCeyJihYnCWc6pe4eMw+TQgDuk=;
        b=qa/9v3Gqs7JYre8BnlgUF8eKVvNMktDe0S+RwX+xFY6bSyJVwC6Nm+V1JDK3iGXTjI
         gknapKKhHLgRsUnU8NEqWygvujjNnPbHgHnqHKCKdIdR1OnTHgr+EbE6TkW+/QAWh/cY
         Ylz/N+Vofkc08LdeDlwZrMO81AJ8gdyL7sXYdjdp93ttG28fUPh/eGPZI7XXBGnH6HQt
         HSaJ1ySBExQ77k32zs8Azo1lr9siMCHSwW7uqywC3Eyk3dr9fzC5haqFI7M7tW78bK6e
         hc9Dl8T2kJpffMJFZipx92Bf6d9iCyLarIQwsE4BuqaChRpq6aLYEtihXioE+0prBTW7
         P9HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571741; x=1798176541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n1Xe2rw4tv+sWweceXCeyJihYnCWc6pe4eMw+TQgDuk=;
        b=y445fSzYzL+LOPxPLffnwRPB5kezCtVF4HPLPuTsUfkJ2ZmQja5x5tEBYCk7IIfFUZ
         VDwtGA4/pxosMcSFVazMh0wrUrj3poCHMTWY0eSGQoTw729ob4zt0EIXVx3LP/XUlSqK
         reh+6XoMunKjGJS6jpst1/3WVsd61msy9FD14qjdvP5U5BvNkegz74qanTOOOy6u3lGQ
         uuwsPhjVnApYB6JS0ArXeNVc872XgGA6rXpe5ZEKWXtqcuHk99yGr8EvGIpEvTQVtjPl
         YsIwLkejk1futI+CKvf/+LtajJDYSm+vuBx1IRvU4MBhUHeSSccol+9aE9WwTu1lCa3P
         Vd5g==
X-Gm-Message-State: AB4q+uFStrMe4/pm8Y0Xl6CR2JWrfhXL2CNkZGWccW0429Qhj3WY8MXr
	O2LL+o5WN0uBf7LJ7cApKJN68j7NaRG3gP4dOokOtJl2hEXlTezMQ/lF
X-Gm-Gg: AZFdTZfmrdSmF6gUaXtb8WIPG3bba0oHWayq+ly6sSn9a6JMh1UfNjGIl6lsrkxoDfv
	q47tlUitVhLDr2iqRZmKO1yAOytHVF1QVFl0O0riSgNjcAUM0tWiElOCiKtTYudH0yQEi4p6WeQ
	1FCeIVHdBuh3whADBqyORFJ0ELacMEeDLwDwvTa4rr+bB0qH14WEhg57kpq21DANLR29B5w8lAo
	Ks3R9iZhJKlHHd17QoAs3V6BXa2yX7Hlj8We/p4LLsEgoyGACj+sJKoE0GMwUyVuAntQfm61at6
	WkOJCFlVmyNu/TM3wXlR4ZswID3dpSZdNd5AYEY3rAw5wl/jFIRIrav/Xh+8k4aJwuvT51+1Pe4
	rwmXnagG95sNV0TB2FUTHx2o+vfaie2x4m5QB3NgVPnxhYpZRAISJoV2GYnQyvWJIHnpDY8/Hao
	/amfmJMbrXxk1yxf5rdKCMyQA3LBQRyMYRiA2YyvfNteQdFUOknvCMbk7A7rGKgoldK1HHdtncc
	Eb5omYvcz0oFniQ0zYeBxUb9aYiC0ROZX3Y7e5OZ9dLNyTk6gonEn1JA/JEz1qft8Bon9iXZ2zV
	NC8ED+akYxuzijOE0gp0JfyG5kFSLEgPnwQkIkdWqG4mtZkmdrQxOoZOuw779okQ5op6BkGO5Wm
	Nx+L0LEe5mWvWzppGoLu1A+Y6kZGHjDBlaenbFGureJOztwIzgdw=
X-Received: by 2002:a05:701a:698c:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1bc0b6773d6mr4149628c88.19.1797571740225;
        Thu, 17 Dec 2026 21:29:00 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:59 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	kernel test robot <lkp@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 5/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Thu, 17 Dec 2026 21:28:46 -0800
Message-ID: <20261218052854.3224704-5-derekjohn.clark@gmail.com>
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

Four write paths end with SYNC_TO_ROM, the command that copies the MCU
working copy to its internal flash: the M-key store behind button_m1
and button_m2, rumble_intensity_left/right, and the RGB state write
behind effect, speed and enabled.

Changes without SYNC_TO_ROM survive until the MCU is power cycled, so a
write on every change adds unnecessary wear on the internal flash. Add a
write-only attribute, commit, that issues SYNC_TO_ROM on demand and drop
it from those four paths. The name matches the write-only commit
attributes documented upstream, qat_svn/commit in 7.1 and
/sys/bus/cxl/devices/regionZ/commit in v6.0. The attribute lives in its
own group so a device whose gamepad interface never comes up can still
flush RGB settings to flash, and it refuses with -EAGAIN while an RGB
update or a resync is pending, since a queued write has not reached the
MCU. The replay path that clears the pending state arrives with
"HID: hid-msi: Defer RGB updates while the MCU is suspended".

This changes how userspace interacts, though it isn't a critical
difference. Users who want the changes to persist will need to do an
additional step, but most users are using userspace tools that set the
last configured state on startup already. Every store currently reaches
the flash, causing excess wear, and the life of the chip outweighs
userspace ABI stability in this case.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261216152341.uRF5WbXf-lkp@intel.com/
Closes: https://lore.kernel.org/oe-kbuild-all/20261216210153.HjZRsIlx-lkp@intel.com/

Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 132 ++++++++++++++++++++++++++++++------------
 1 file changed, 94 insertions(+), 38 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index c2f3f7242489..8c26ac5d08d4 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -340,7 +340,7 @@ struct claw_drvdata {
 	struct hid_device *hdev;
 	bool orphan_ack_pending;
 	struct mutex cfg_mutex; /* mutex for synchronous data */
-	struct mutex rom_mutex; /* mutex for SYNC_TO_ROM calls */
+	struct mutex rom_mutex; /* Serialises profile writes and the ROM commit */
 	spinlock_t cmd_lock; /* Lock for cmd data read/write */
 	u8 waiting_cmd;
 	int cmd_status;
@@ -370,6 +370,7 @@ struct claw_drvdata {
 	struct delayed_work rgb_queue;
 	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
+	bool commit_registered; /* commit attr is exposed once for either interface */
 	u8 rgb_frame_count;
 	bool rgb_enabled;
 	u32 rgb_seq; /* Bumped on every queued update, guards rgb_dirty */
@@ -860,6 +861,49 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
 }
 static DEVICE_ATTR_WO(reset);
 
+static ssize_t commit_store(struct device *dev, struct device_attribute *attr,
+			    const char *buf, size_t count)
+{
+	struct hid_device *hdev = to_hid_device(dev);
+	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool val;
+	int ret;
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		if (!smp_load_acquire(&drvdata->gp_registered) &&
+		    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		    !smp_load_acquire(&drvdata->rgb_registered))
+			return -ENODEV;
+	}
+
+	ret = kstrtobool(buf, &val);
+	if (ret)
+		return ret;
+
+	if (!val)
+		return -EINVAL;
+
+	flush_delayed_work(&drvdata->rgb_queue);
+
+	guard(mutex)(&drvdata->rom_mutex);
+
+	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		return -EAGAIN;
+
+	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
+	if (ret)
+		return ret;
+
+	/* A store racing this sync misses the flash copy; make the caller retry. */
+	if (smp_load_acquire(&drvdata->rgb_dirty))
+		return -EAGAIN;
+
+	return count;
+}
+static DEVICE_ATTR_WO(commit);
+
 static int mkey_mapping_name_to_code(const char *name)
 {
 	int i;
@@ -926,12 +970,6 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 					    (u8 *)&report, sizeof(report), 25);
 		if (ret)
 			return ret;
-		/* MCU will not send ACK until the USB transaction completes. ACK is sent
-		 * immediately after and will hit the stale state machine, before the next
-		 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-		 * for ACK that ill never come.
-		 */
-		ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
 	}
 
 	return ret;
@@ -1062,15 +1100,6 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1136,15 +1165,6 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	if (ret)
 		return ret;
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-	if (ret)
-		return ret;
-
 	return count;
 }
 
@@ -1237,6 +1257,16 @@ static const struct attribute_group claw_gamepad_attr_group = {
 	.is_visible = claw_gamepad_attr_is_visible,
 };
 
+/* Commit works with either interface, so it gets a group of its own */
+static struct attribute *claw_commit_attrs[] = {
+	&dev_attr_commit.attr,
+	NULL,
+};
+
+static const struct attribute_group claw_commit_attr_group = {
+	.attrs = claw_commit_attrs,
+};
+
 /* Read RGB config from device */
 static int claw_read_rgb_config(struct hid_device *hdev)
 {
@@ -1313,14 +1343,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
 			smp_store_release(&drvdata->rgb_dirty, false);
 	}
 
-	/* MCU will not send ACK until the USB transaction completes. ACK is sent
-	 * immediately after and will hit the stale state machine, before the next
-	 * command re-arms the state machine. Timeout 0 ensures no deadlock waiting
-	 * for ACK that ill never come.
-	 */
-	ret = claw_hw_output_report(drvdata->hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
-
-	return ret;
+	return 0;
 }
 
 /* Fill all zones with the same color */
@@ -1800,6 +1823,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool commit_registered;
 	bool dirty;
 	int ret;
 
@@ -1862,14 +1886,14 @@ static void cfg_setup_fn(struct work_struct *work)
 						       &drvdata->led_mc);
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret);
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		ret = device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
 			led_classdev_multicolor_unregister(&drvdata->led_mc);
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
@@ -1879,7 +1903,29 @@ static void cfg_setup_fn(struct work_struct *work)
 		}
 	}
 
-update_kobjects:
+	/* The commit attribute serves whichever interface registered */
+try_commit:
+	if (gp_registered || rgb_registered) {
+		scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
+			/* Pairs with smp_store_release from below */
+			commit_registered = smp_load_acquire(&drvdata->commit_registered);
+
+		if (!commit_registered) {
+			ret = device_add_group(&drvdata->hdev->dev, &claw_commit_attr_group);
+			if (ret) {
+				dev_err(&drvdata->hdev->dev,
+					"Failed to create commit attr: %d\n", ret);
+			} else {
+				scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+					/* Pairs with the loads in cfg_setup_fn and claw_remove */
+					smp_store_release(&drvdata->commit_registered, true);
+				}
+				if (!gp_registered)
+					kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
+			}
+		}
+	}
+
 	if (gp_registered)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
@@ -1895,15 +1941,17 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
-	bool gp_registered, rgb_registered, rgb_dirty;
+	bool gp_registered, rgb_registered, commit_registered, rgb_dirty;
 
 	guard(spinlock_irqsave)(&drvdata->registration_lock);
 	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	gp_registered = smp_load_acquire(&drvdata->gp_registered);
 	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+	commit_registered = smp_load_acquire(&drvdata->commit_registered);
 
-	if (!gp_registered || !rgb_registered) {
+	if (!gp_registered || !rgb_registered || !commit_registered) {
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 		return;
 	}
@@ -2051,6 +2099,7 @@ static void claw_remove(struct hid_device *hdev)
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	bool gp_registered;
 	bool rgb_registered;
+	bool commit_registered;
 
 	if (!drvdata)
 		return;
@@ -2067,8 +2116,15 @@ static void claw_remove(struct hid_device *hdev)
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 		/* Pairs with smp_load_acquire in attribute show/store functions */
 		smp_store_release(&drvdata->rgb_registered, false);
+		/* Pairs with smp_store_release from cfg_setup_fn */
+		commit_registered = smp_load_acquire(&drvdata->commit_registered);
+		/* Pairs with the load in cfg_setup_fn above */
+		smp_store_release(&drvdata->commit_registered, false);
 	}
 
+	if (commit_registered)
+		device_remove_group(&hdev->dev, &claw_commit_attr_group);
+
 	if (gp_registered)
 		device_remove_group(&hdev->dev, &claw_gamepad_attr_group);
 
-- 
2.56.1

