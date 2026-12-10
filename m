Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861856;
	b=OF4su2fnF4PvHD2sLADzgXUX6zMrS1Mg//NvEleau6MREYqnG2RvSkdg8CFe/3mPTeOV
	 neH5tSj2Z6DRGbzdq6/oTL3o62gvROgtm6Z1YoT/5/kZDtticvU8Zk3fKyGO7nPhY1O2N
	 66S5axWP1bxg0QjuL59u5qEumx0m/77LlW2ityDiGElJTlgK1nILhduLqPdwjkl9qICi7
	 HWdaU3RKxT+Ch8RBCyM6dEGu7O/vjr7AftwIV7FyoOm3Q78GW/mzV4kwmRNn7QGwrJfP/
	 O7DZUxYOHJx1RmDbZlr4W/doukFnIPYzM2dUoJm6E2P4llI3z960SUIxBgMy6Wxlw6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AwvIp9bd2LNI9TndzXj18dZNVr0eVA/+CpCN2LALTFc=;
	b=n/+mSYe1FCnywMum3tXs6+OKaCKZh3z2d2Cyr4Jmx4L+XoCKtXd0SdcVaEee2W1mhRg1
	 QafELddRVVLpcqTPs1aNhXjGG/lYPcy2uHYqhi2omarzcNTjdkDjy+3CytJoI6tlVNWJ5
	 8CxRCNHkKqj9GqMx7tppRcqfhr0sBJUdEADrtKU9Ai9893zg/JFIdx+LeraGn/zAR8H83
	 rHK6LGupbD5bOtZCn2ZH4NfPm/7YzakBKMzfvlj2xiGI9k5fWoH5nYs2/Fb0UA2pvcyg4
	 TutoORIBRzANYv5CPKb0mYClqN3C0H2X8y155JRmDuHEyxWgY8zMssBy4qID22jJgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey+J7Noa;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1CF606A681
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 00:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1CF606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ey+J7Noa
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf7625cso79716eec.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 16:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861855; x=1797466655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwvIp9bd2LNI9TndzXj18dZNVr0eVA/+CpCN2LALTFc=;
        b=Ey+J7Noa05oWI7holZO0634CpMSUTH8WjoksiAQtMRNISkhlbFl5VgR4gdSDjZ1GOr
         IR3OCYAtAlDHysDNGsjzExvmrcXEe8iXIPstRufMOiJUwnNaxIn0SHToxKzwO7kFkgKe
         mG3/ux0VvxNtbSUfPMCzmXiRTfpJ6dMUcbspyI1ghDR+QyJvnwdT+/phQMZ4TL+KRFyi
         FAErO7lnnNPBWd/psSp9HRw8s8KC1UfcRIHZrJgCLZodfn/wfdO8uo5zssRv1HQAmDmQ
         9BC3fisUO7ssQb41vM7HD/lcFzON/Rj4BB11vpwvyaJ607XuiKSCHGDH9lnWLYMDSopd
         l+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861855; x=1797466655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwvIp9bd2LNI9TndzXj18dZNVr0eVA/+CpCN2LALTFc=;
        b=FgC2sMIXKN5HyWpCRcTcUuQuJuRkm0W0x5C8A78g4eT8IHsjLjLpBlbzIagGNl3K4c
         ja6TiEBIIzgUBIzNsXqKri4Ebw9I+gccDBYM2CqMUuXMdNPXgxfTUICHVyDu0FPM66/o
         b/p4VBrkMlsTCPp+D1hQHXl2WGbrvIAJPpD0me18SK/8T0Yk2XPRv4ubCsViEzh2koLK
         ZK2ezvdwrVuLxjgcN0puVG0cIcvvbYG4ugY48hLvOyjzYsw87LH76QF5AhuVQJIacm6o
         icT4PSkKwGbLe0u7K81BqmU++Eyweg3GyeBQZCE45LZs4F/eB1QUHWpVnotChVHrHRsu
         +w4g==
X-Gm-Message-State: AB4q+uE4BBTYR18rDnUGnTRtucL8x0OmnM6DpWTbKsuaRiY7g+GUUKaI
	xW56uqDygA2gP0n2+A+PaZ9oDREY9OGZ9qOK1m5hYlc4jMgdpHS7MUZc
X-Gm-Gg: AZFdTZeiDoB4h4E6OQBI7rbS5iJnMH3UWQNxQ7GeQqvwUGoBOIeUYhO4BliDptTXxCm
	eqafJaxc3vrXdBS8nWhUswgy5Yzk/zh8ZiT6zBK4qkpxyY0ComiZBMDkK3gzGw4kcSaY/XRUEzy
	p3oqpr1Y+JTIbzSxUChBGxN1tvnLEkkjOBcQWtY3V7WCTJXkPl2M5mJ2EGtYgNmVyQ2uAq/C1r/
	BTMMoSiKFN11yytDZSyzIBlZqs4aAaNJjoeaQrf4CNpXVm1JjBYwhdZkgR3C1jiWGtTT6uKNEZR
	0qDqeQB24e5WzPqFR1lt+IhWOGVVzk9OlRcB2FNKYDVemJgHm9rqmc9D3H4otyfwE5V+rdCOZAg
	Nx3D4/BBgBDs/KieRb2cb3xSuDzlPBN+bfHXKltwVU5CBy0mmlYgtX49pLYwI3uwGZcld5LxbYJ
	jckrU+43D+dK6ZYzNpmKtDublE9i30I7OaVRb9OvRw54cBSMm2euvxMAxqN4eV2ZrATAgrNQBvB
	qV+3O1wusK8t2S3oMFcCx2sZS+Tr5wE32u7YS8NOQsdpxCt1dNj7Jbw5HfatdTwhz3oGZwW8EbJ
	LUMddZfpOkMxEWrjg6upzsX+PtVYNWMVfH7SDHNENPa4aJ8F/Sy1Mnftw4jS1bVjUpccqn29ulA
	loJU2YCVSep6Vc+uubh85kH8q+35Cdg==
X-Received: by 2002:a05:7301:1623:b0:387:422c:fe14 with SMTP id 5a478bee46e88-389bc5ec474mr4625331eec.40.1796861854769;
        Wed, 09 Dec 2026 16:17:34 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:34 -0800 (PST)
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
Subject: [PATCH v2 5/9] HID: hid-msi: Re-init on reset during resume
Date: Wed,  9 Dec 2026 16:17:24 -0800
Message-ID: <9b467620b32272c95a6c06076ec10f8612994b79.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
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

A resume that resets the device goes to .reset_resume, which hid-msi
does not currently implement. The driver keeps its pre-suspend view of
the MCU, so gamepad_mode reports a mode the MCU is not in and the next
write pushes the stale mkeys_function back to it.

Register msi_reset_resume and mark that resume as a resync so cfg_setup
re-reads the gamepad mode and the RGB profile. The flag clears only once
both reads complete, so a re-read cut short by another suspend is
retried. A re-read that fails is retried a bounded number of times, then
reported and cleared so the attributes keep working against the last
known state.

A reset reloads the RGB profile from ROM. rgb_enabled has no matching
field in the MCU, so a resync restores the driver default instead of
keeping a value that no longer describes the hardware.

A mode write sends both halves of the report at once, combining the
requested value with the cached value of the other half. Refuse mode
writes with -EAGAIN while a resync is pending. claw_read_rgb_config()
takes rom_mutex so a re-read cannot interleave with an RGB write.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 78 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 69 insertions(+), 9 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index ad558d14416d..ecfb179e05f4 100644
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
@@ -660,6 +664,10 @@ static int claw_switch_mode(struct hid_device *hdev, enum claw_mode_field field,
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 	u8 data[2];
 
+	/* Pairs with smp_store_release in cfg_setup_fn */
+	if (smp_load_acquire(&drvdata->resync))
+		return -EAGAIN;
+
 	guard(mutex)(&drvdata->cfg_mutex);
 
 	scoped_guard(spinlock_irqsave, &drvdata->mode_lock) {
@@ -1254,7 +1262,8 @@ static int claw_read_rgb_config(struct hid_device *hdev)
 	if (!drvdata->rgb_addr)
 		return -ENODEV;
 
-	/* Loop through all 8 pages of RGB data */
+	/* rom_mutex keeps a concurrent commit from interleaving with these reads */
+	guard(mutex)(&drvdata->rom_mutex);
 	guard(mutex)(&drvdata->profile_mutex);
 	for (i = 0; i < CLAW_RGB_MAX_FRAMES; i++) {
 		scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
@@ -1786,6 +1795,21 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr)) {
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		if (smp_load_acquire(&drvdata->resync)) {
+			/* The MCU reloaded its ROM profile on reset. The enable flag is
+			 * driver side only, so restore the default here.
+			 */
+			scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+				drvdata->rgb_enabled = true;
+			drvdata->resync_attempts = 0;
+		}
+
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, false);
+	}
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1840,18 +1864,37 @@ static void cfg_setup_fn(struct work_struct *work)
 		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
 	if (rgb_registered)
 		kobject_uevent(&drvdata->led_mc.led_cdev.dev->kobj, KOBJ_CHANGE);
+
+	/* Pairs with smp_store_release from cfg_resume_fn */
+	if (smp_load_acquire(&drvdata->resync)) {
+		if (drvdata->resync_attempts < CLAW_RESYNC_MAX_ATTEMPTS) {
+			drvdata->resync_attempts++;
+			schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(1000));
+		} else {
+			dev_err(&drvdata->hdev->dev, "Giving up on MCU state re-sync\n");
+			/* Pairs with smp_load_acquire from cfg_resume_fn */
+			smp_store_release(&drvdata->resync, false);
+		}
+	}
 }
 
 static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, resync;
+
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	}
+
+	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
 
@@ -2040,19 +2083,25 @@ static void msi_remove(struct hid_device *hdev)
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
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, true);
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
@@ -2064,11 +2113,21 @@ static int msi_resume(struct hid_device *hdev)
 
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
@@ -2116,6 +2175,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.1

