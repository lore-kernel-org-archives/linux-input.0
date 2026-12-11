Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958529;
	b=Ml+2h3r9/D+397pVgZConLAERo5tF0FooW8pNqjfY0+IsDif4AqFQI4DSULCtu8WnoMa
	 O2KsWAynrdlbzuyxelUOCln7V87UP15zupYc9nyloNp7yPtAluf8GkyyZPxf6T5j24YK7
	 4TZmMOgqosDTtk8itguz0PAjSQd5so6RHOrZ1KG2GKZNuu6B3yA4VUKJyEW8xgjYZVcV3
	 bf1+zjD23Nx0niTU7LLUSnBLp2XJhA7Off01P0i10oHSO7R+vBmRt/+DUIvQPOkAeQ22O
	 LHCEhKXY3wUtuPx9LJz5tcxdO4Alr567w48BJa8N5Sv3DmQwdMeq7WiFChwrpRR05Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
	b=qMjEYu2gKMyRno4xZY+oeNjbTGrn8rzACFGYTmqDgQUTkjRZx5wc5aCn41Barat3Rqo7
	 C6nrDH3e4rU6yispILUkhXfTB+riC48SMw98m43g+oAzIPZbXK26bg/ELbHJS7M06UMxU
	 2g69Qsh1wDZCRNMv7HaaWnFmE7Vpmozi6Y/0aCrcAegxyIcSOu3A3s0Jx4AOvrsqSCVc2
	 AaPJJzJmdQPhtejIiajyV8ufCotF6zxh9lPmdJEAG49tFBZlPKr17J4VIQ2ivaAB3edjQ
	 SZJVIK153W5kxt9fctvIvGlroyZTs3TSLd4Gulttzkh/tV6Y88IlpFVG8R/KsuC8jNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ekXdod/M";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A25DD606A325
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A25DD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekXdod/M
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38747f42472so687915eec.0
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958528; x=1797563328; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=ekXdod/MQ20Exd24GO0HY0BCOfgZUyMD4t+XzeeUxLDn3bP8YB8EmLNTLn1KKomRY3
         KXl+eJuHsAM2N5arbaC7LRQTMFM4/T1L2QMXVIbNnGqMh5+BEXFkPPHjwFy9IGrVQO4L
         fvybzyMB/xicqZUtXu/YUe64WibxGFjqrEbj+FY32zC/m3B5xU7ksAWooz/LnkyoMod+
         lXPln4mIc3dNTiz6nbdcDvdapt8veUrhjd/J4R+XcayEMLVbk+/RvtQlcK0aNwx0IEhU
         t75eGpF9RdMIR0pcBEXPRoZjdXPB38bdjZqTTw//vu0LLz3Wurjgh2SZO3idoSyhGogQ
         Yzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958528; x=1797563328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyvajPRu1xC0xyrEUekOKJf11JQev7zOld9lkGi2I2o=;
        b=f6QLpVR5xDFTYS9LiYrPPVcZeVfDkK/mkGP4Sk8mm9O7Y9POsM/bWvjUetqokwpL8o
         fnbcpeK9YxpuWa3BVPe8m1P53EbePGSJIoO9/jRzgEWRdz7g2k4p/iinxldorpyG7rSU
         m13T1ASeNP0kWcMb2sW6XE60xZVevTTfgr1z925LBkmPVOm+K34Idxhm+1QWpBsAPOTv
         QI+pR2GIywW6+/ExNEE9wMHuc6oRPkLJ8X1mE9+3dqi5WUw7dYQdTAHSl1VTUKa8r6AC
         t/q09nvxY8UZipVcOJ8ukhAa420k+5sVeIkSiIUx2t8N8CL1AahIb5cnanOVo971Z8/v
         E9Yg==
X-Gm-Message-State: AB4q+uH+1SwhS9ptVB6PTQzG8ZQsbxh+e9wXM4v5L0/BxBskgqY6s2eC
	UuYVEdj0BG+sgLCuQiSju8FNIs9OZMAHGNaBVecaic1Qj3mvaF/Bjdqp
X-Gm-Gg: AZFdTZdZD13eMIHePqmb4opsuB3t2LQoLQl9Dbh74IhaahTPVKqolCXS7a0DYsAFMoX
	rsDKEmWug4Ntcdmygl+DmuI5F4c3x5ByZWyCuKQJFb0gIqn+PUewx/vireO4MwSA5ioo4G6E/9v
	OncOvFBgb1FnN+PPdumD6InRgURhTGB68QaSqqY2iJHM9q/M0kCJnJXAPITVOgoHxxtE1pDHSpH
	rUUYC6Y58KtPlC0zgV9hf+HmyttBhbjHMNngzMCfCVxqnyd+/EqHV1UTkYAYJ/FBZK3vMVgqrBz
	VuNQBoI+F5JzErd2WyHT3P4f5v75Bc93dyMgAWl3cTXLSv+wfM4BSf3GXmEMT9w2EFxWROLfUjU
	Ek5PGBeHUxMnZfRaPmnwP5wzi3PmkP63yZlwD2pku4kjtDDjdtHNlyLMw+XG1/pS60a4FcRH8EC
	ZX2uOEhuiP7xeJTffQNBB17OoV9ozUzCVzpis0NRIoBa37lNB+yNZ9R6OkY3B8JC9hXx7EgMCsQ
	jSbrS72p0v/xzCc+k1XHxhMb+zCkkmyUfGz/zY+t1SwXBSMLn+eAxIPOMC2ItkTx20b2oNfftgU
	5nUr977uIZ0IFRIeq0Eglqb6pD48Wn2LcFw3lBhklDlAzG7Rx2o/HHPUgNyvsJz75SqBbpF5gTy
	tx4VMwGT3WZ1zKFViCQKRYk8WikXKNw==
X-Received: by 2002:a05:7300:6c84:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389e361240amr1185382eec.15.1796958527498;
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:47 -0800 (PST)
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
Subject: [PATCH v3 2/9] HID: hid-msi: Add a commit attribute for MCU settings
Date: Thu, 10 Dec 2026 19:08:37 -0800
Message-ID: <20261211030844.1379480-3-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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
working copy to its internal flash. They are the M-key store behind
button_m1 and button_m2, rumble_intensity_left/right and the RGB state
write behind effect, speed and enabled.

Changes to settings without SYNC_TO_ROM survive until the MCU is power
cycled, so a write on every change adds unnecessary wear on the internal
flash. Add a write-only attribute, commit, that issues SYNC_TO_ROM on
demand and drop it from those four paths. The name matches the write-only
commit attributes documented upstream, qat_svn/commit in 7.1 and
/sys/bus/cxl/devices/regionZ/commit in v6.0.

This changes how userspace interacts, though it isn't a critical
difference. Users who want the changes to persist will need to do an
additional step, but most users are using userspace tools that set the
last configured state on startup already. Every store currently reaches
the flash, causing excess wear, and the life of the chip outweighs
userspace ABI stability in this case.

Fixes: 93ff13ed1c4b ("HID: hid-msi: Add M-key mapping attributes")
Fixes: 95547c53f1c6 ("HID: hid-msi: Add Rumble Intensity Attributes")
Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 72 +++++++++++++++++++++++--------------------
 1 file changed, 38 insertions(+), 34 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d4128955e463..48ce986a056e 100644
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
@@ -852,6 +852,39 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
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
+		if (!smp_load_acquire(&drvdata->gp_registered))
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
+	ret = claw_hw_output_report(hdev, CLAW_COMMAND_TYPE_SYNC_TO_ROM, NULL, 0, 0);
+	if (ret)
+		return ret;
+
+	return count;
+}
+static DEVICE_ATTR_WO(commit);
+
 static int mkey_mapping_name_to_code(const char *name)
 {
 	int i;
@@ -918,12 +951,6 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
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
@@ -1054,15 +1081,6 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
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
 
@@ -1128,15 +1146,6 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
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
 
@@ -1196,7 +1205,8 @@ static umode_t claw_gamepad_attr_is_visible(struct kobject *kobj, struct attribu
 	    attr == &dev_attr_gamepad_mode_index.attr ||
 	    attr == &dev_attr_mkeys_function.attr ||
 	    attr == &dev_attr_mkeys_function_index.attr ||
-	    attr == &dev_attr_reset.attr)
+	    attr == &dev_attr_reset.attr ||
+	    attr == &dev_attr_commit.attr)
 		return attr->mode;
 
 	/* Hide rumble attrs if not supported */
@@ -1218,6 +1228,7 @@ static struct attribute *claw_gamepad_attrs[] = {
 	&dev_attr_mkeys_function.attr,
 	&dev_attr_mkeys_function_index.attr,
 	&dev_attr_reset.attr,
+	&dev_attr_commit.attr,
 	&dev_attr_rumble_intensity_left.attr,
 	&dev_attr_rumble_intensity_right.attr,
 	&dev_attr_rumble_intensity_range.attr,
@@ -1292,14 +1303,7 @@ static int claw_write_rgb_state(struct claw_drvdata *drvdata)
 		write_addr += CLAW_RGB_FRAME_OFFSET;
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
-- 
2.56.1

