Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519288;
	b=Z1qXtL5ULAMFCBZeIfiiLSYiT4VmrhI0mSkgEsWOsszd3DFuNq2CdSrJjXHnbpfE+MNS
	 iVNS5ln8+Ur0nS8HLHy2NZ8cYDvZ2TlnuvuPfvgliRKkhlLpom4+XRLdK4lhoMuW0uZYV
	 Ds1y8Ss9xNP+NxbLiG3lj9BW+w5PvLX23LazOe0so2iDNcl5Kr11v/X0jFbooUVbIOebM
	 Q8B7GbcfzZEkNSxvNsaaPCiUxEn9d0Lj+AcGW8uQxKxV4J2TznZ2fd9IR98X+3QFH/viR
	 7YoElFCz9GsI3BBO04Ovw5hg0bZyHNq5kTMkqUUXMTLlq6M3MB5sSGyx0xnc4JVHKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gx9vBeKSJ71G4x5DcR3ZKJSCy+U0xJgRiqPUT59+g7E=;
	b=zC3CqfpEvWhEpFUxC7+ppedAbMJU/kw9R5UvwjMPN4Cg/eYYE8lz1RDHHxZPumaL7wZH
	 YnG11FLJEETUBb3sF6eNeRDT0ZSgAumveY6D2TwPqk1A6++EfrrbK8ZrcSDUvIXsGlTGG
	 EsIQ+ipm0DY2GdbIx8n6AUITrNo3vR1WKoBkYoAYuqi8s/dMKOy6YCwwpmZezwz0fqJaj
	 8c8XftLDG99/u6zF9OGI6yfLy3FRqUM+xjvwy3R4pOymZlL4n2InLwpkCQoo87FeVl9KS
	 BsCvarC7LtZGl0cthIr15CILq235Zf+ce3OBZAnGk0CXdXWEziICY/hNv+p8+5LH3ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYgCD3sh;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5694B606A682
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5694B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NYgCD3sh
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a2a394335so7796850eec.1
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519287; x=1799124087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gx9vBeKSJ71G4x5DcR3ZKJSCy+U0xJgRiqPUT59+g7E=;
        b=NYgCD3shsJm/cOWybwiYOUtiWy0onaeA7ujjOHRstTJjT+u/GTUsdPUlrKS6hZIotT
         7QNhaUkVV1gz3vhTAAQqAITqGb1fN6HgekK9uysKaV5LQH5+QZ4JJTLL8QuNlB8iL7eo
         s7BxikfRU4e6GhzI0df+vGTSOQf71y1sUIWiY1+vK6wSAE+/kLbx8xGt+954nyEbTfpW
         upyrR/ekT7xT/cMMqeJ/x+c16raUUEIDKwggwF9M/7AqGrELiC/uKh/m4DXIxhGYxWbA
         fbIrdOe4KBlhvBHddxAJd+5Z5NmVJWCZASiQHxLrdUQCSeRDGp0iROufVCtEZuMB3RGJ
         qVCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519287; x=1799124087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gx9vBeKSJ71G4x5DcR3ZKJSCy+U0xJgRiqPUT59+g7E=;
        b=cMX9oDawZ+pLPuHot8aR74uSrgcSoEXHVgFBtpsc7I64GWMnwmdd50TNUAELibEyr0
         eVo+dZ1bOETlVH5PYImnawJltifSmxKcngsa4li0ECkb4Dbq9nPl8nlrGvjNPyUVqiaQ
         WAhYaNBTWkXE/ceTtMbbTp91Oo2gJIW22O6mReH5oSL1L2+qBYUwsCGlLjRlr5gO6QA3
         K56CSDeiDOkeVTp2/xbluGzJt4D2KPIp0MVGIPzNfyrnNfOpQopScJTNeHxkQeQipjgl
         hJySLpkHuPJISw1obcd0UGY1eMMsa4O8+jvxOKVfH2xqQG4uMjuoYpvFqQvLcIrymlDD
         9lSw==
X-Gm-Message-State: AB4q+uHYL+OAl8EeW2pz12OAFvHSloeqCzz0gMRztZc6co4p1caEtXvs
	0jCvUkvuIYd7ldf2DRv9lSgNUQtbX8O+i6css+m7KfP2vdczpjUkufKNZ21jKCtY
X-Gm-Gg: AZFdTZdX486uTjYj+tKB8133/IzJnLl+KMaxR3GtxynAuanzDY8+FQ5Geurco2X3wK6
	wdKs7VQJfuvuQRYAtONYw0KzWFXPqhGMhsmWVfP+SHPX9/dbfieyDCHafV9mmBvx+jbHXUwmGQM
	T3mXv0aIgmyrE7GQ1foYj0QlrqIlwJdFyq+KJq5f6WEjWRLLEi0wF83LST6KRxirCLR7BdANasv
	X+xWXRH3vy+c8f3cUzpyGB+fhveUjWbCGnOiTSEHG+YIjrsNVrCaGu1Lp+PyqJLiZXLnqsfPzXK
	VN1e8/CHR8ERsp1D/bc5AHZsg+KdhJW5KuOEZlz5msQys7yCtBjI+D3FQ5ySlH/74Wb130Uy+rS
	/PYjYLdyGcf8okvvVTRBC5BzbLB1QG/ohiHW5Ri3DQ5RA33o4z3jpxunBk0xcpiOibFXh/geCU1
	0eTCO+49ALJNLIVXYkCzBXqOX5Em9y0YuPoZcZY1mIUw8P/IdcdAUo1gzzHXEsFhTfJh+wo1INR
	IVXCLByPMoxgnIJ7nT/Wz2kYhwB6r08fSMqn4gcHLtRmkoMsmjkvgwRFPlsZve1qiG9IJUayQU0
	Un2KvaIMdHwlPjIV8i/0nB7+hqWvWmt1igEqwoSjy4SdN7e7qB7vNQqUvZSH/XCwK2V5GlSd7hY
	1H7FCZsNvm1nbCqpTREi14tEt2gWnAMJZWflR4SmvXH1vycWMvSuSpQ==
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr36401809eec.4.1798519287402;
        Mon, 28 Dec 2026 20:41:27 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm33102586eec.6.2026.12.28.20.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:41:27 -0800 (PST)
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
	kernel test robot <lkp@intel.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 5/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Mon, 28 Dec 2026 20:40:52 -0800
Message-ID: <20261229044056.600035-6-derekjohn.clark@gmail.com>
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
update is pending, since a queued write has not reached the MCU. The
refusal while a reset re-read is running arrives with "HID: hid-msi:
Re-init on reset during resume". The replay path that clears the pending
state arrives with "HID: hid-msi: Defer RGB updates while the MCU is
suspended".

This changes how userspace interacts, though it isn't a critical
difference. Users who want the changes to persist will need to do an
additional step, but most users are using userspace tools that set the
last configured state on startup already. Every store currently reaches
the flash, causing excess wear, and the life of the chip outweighs
userspace ABI stability in this case.

Drop the update_kobjects label, whose last goto target is gone here.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261216152341.uRF5WbXf-lkp@intel.com/
Closes: https://lore.kernel.org/oe-kbuild-all/20261216210153.HjZRsIlx-lkp@intel.com/

Standard LED class stores for brightness and multi_intensity reach the MCU
through the same RGB path, so they also lose automatic flash
persistence and require a commit write.

Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 132 ++++++++++++++++++++++++++++++------------
 1 file changed, 94 insertions(+), 38 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index cf7719856a68e..2128baf5c471f 100644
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
@@ -367,6 +367,7 @@ struct claw_drvdata {
 	struct led_classdev_mc led_mc;
 	struct delayed_work rgb_queue;
 	struct rgb_zone rgb_color;
+	bool commit_registered; /* commit attr is exposed once for either interface */
 	spinlock_t frame_lock; /* Lock for RGB state read/write */
 	bool rgb_registered;
 	u8 rgb_frame_count;
@@ -862,6 +863,49 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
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
@@ -928,12 +972,6 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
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
@@ -1064,15 +1102,6 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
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
 
@@ -1138,15 +1167,6 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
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
 
@@ -1239,6 +1259,16 @@ static const struct attribute_group claw_gamepad_attr_group = {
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
@@ -1318,14 +1348,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata, u32 seq)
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
@@ -1811,6 +1834,7 @@ static void cfg_setup_fn(struct work_struct *work)
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_setup);
 	bool gamepad_ready = false, rgb_ready = false, gp_registered, rgb_registered;
+	bool commit_registered;
 	bool dirty;
 	int ret;
 
@@ -1873,7 +1897,7 @@ static void cfg_setup_fn(struct work_struct *work)
 						       &drvdata->led_mc);
 		if (ret) {
 			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret);
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		ret = device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_group);
@@ -1890,7 +1914,7 @@ static void cfg_setup_fn(struct work_struct *work)
 				/* Pairs with the smp_load_acquire readers */
 				smp_store_release(&drvdata->rgb_dirty, false);
 			}
-			goto update_kobjects;
+			goto try_commit;
 		}
 
 		scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
@@ -1900,7 +1924,29 @@ static void cfg_setup_fn(struct work_struct *work)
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
@@ -1916,15 +1962,17 @@ static void cfg_resume_fn(struct work_struct *work)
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
@@ -2070,6 +2118,7 @@ static int msi_probe(struct hid_device *hdev, const struct hid_device_id *id)
 static void claw_remove(struct hid_device *hdev)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
+	bool commit_registered;
 	bool gp_registered;
 	bool rgb_registered;
 
@@ -2088,8 +2137,15 @@ static void claw_remove(struct hid_device *hdev)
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

