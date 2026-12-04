Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343534;
	b=5Rzh0Bu10BbziRm69QawRzFauJoikYUjPZW2183ZXRAa9OJnw58DRF8HP7S/oupccp8w
	 EL1BatgVsqLY7PPqux3W6Mo7KdEfwSxn0nAOAbds1DRFoBPYvlurLhQ8AnoitKOGTkLU2
	 x7NB8SAJLnJpjefHEfHmYLX479VopzOGCj8CpaEPR5pE1Iva2YmaTlVMq3kYemnJ/5+we
	 +lFhm6gkzqASTH4bY9hYcQKjxwNL414pBRyBuBT4Sr0QUc1yP+dCfE5UFhUP/qgfIKoIa
	 DTOqwVvCePjP5HQCGt/lFNDql6uJfqtxdMdnwiqFW5LdPBDUUlbQUIVVXhldkEK3eHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
	b=oJ8ARaG+1PeGL3kpfkEXHDwPl+9M05hXnsB+sWUm9TjtuRR/N1awXdLd0UzSSyphBTPt
	 B9AU9VckFkexpnCP3vnB5LHZQFDyZzIAREDJoTIHrvFhntd8tmqTNyKcrSzAzF5eHwih+
	 1V9GP0l9J2DmYPO8496VOVNjQOg7zjBBfD6ssX/hKxSFa2cA+piSkWzAPI4Sdku3BoVQG
	 X1OBx4MnNZH978/A8vbDCAPFnS9eVn2evQD31DNJR8ysTMvxgepL3anhZ8zSSRMLgKNci
	 0qMaZ4rwRxfjOv5Qg5BgSLhDt/WsLCXBtp3EAptEtD5J6nWR4jMOgLbjrTw0QaSUuXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JGp35bE/";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8587A606A691
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8587A606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGp35bE/
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so739351eec.0
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 16:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343533; x=1796948333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
        b=JGp35bE/eXy3CWYsk71JViMyzwByOOYAczZT6KHdlsUOuvEMY1nmq8zuSc07Z7Q9kl
         traxJoV29ruHCVRdqo/XZ+TUzvpt/7i7LBWBRQeAXmaK1ritBVgpqZCnSMJtGscT425Z
         YB2oUmIXieETieTdAoBNRvi//dKSkhQ8JSgik33EuYyf0jS9wa/c4RwgnqAkk7BVzzp/
         4DuSlZgss9LTjTj84KuXtZltv4FIstX1o3n26BEkSIxiGIzvwPio4sAn6l2erQfF7Lin
         f5PukR/exDLbXVVhVzRFXDCPbvekJ9CPCjB3IMJdEOVjS+D9hHWbZuIXahjZLeU5Hn3C
         Aqrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343533; x=1796948333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z8cmOowuXk2+Nt85HwfEEASL2qPEct2l/2723etEObQ=;
        b=K9wdgwGKAnSL02JbEiwzD7vimXrd6JTyUm28/WCx/2e8NrkFq+eIUbWf2n33bUiZgj
         o5lmmkjoRviGWau/3dZxwLqpVtyBgmr/0pEKM80ONGFKiyodmF/PgVf5Nsnyn63VWG3X
         swR/KL38oklAP+9i1/9hTvCX1qYWw1lD8HTQ69ZuUVHNKVuBzodG+lGysnJWoIHREMYD
         MTl0TmJflk4nXzP7r+sCYsLtapadtvU9K7lGhWrjqjTS8aGWDD0DqqEGB95IXZKkN4XJ
         qcHt68kcPMY6k4bE4fwXTaCEsW+Rq7kLzatGrk2tcLYen112WswsqGj/ERGIfxdKeSzn
         C8Zw==
X-Gm-Message-State: APuU4Z8JqBXWz/7U+3oX/tPd8vWwaVWha9WZhJrTbL8mXycTBqZMADH0
	9h6qylL9IDCvnTloh3ZFVBwUlj1lLMwuUTavtiWW330h3o1iGJfdYuGH
X-Gm-Gg: AZFdTZeQVsjfx1VxSYM52Lsyynl0/ataKgGTsVasCz2GPkWVaOveun5baHi/vRAXwMC
	HclBjsTf7I9zHG+MUutIbaZCUEimUvBiqlwczPUE9gTAA9Snam20JIs7n/alKmQQWMIUPeTBC73
	mIyYoyxerxsvvxPnRbZvPrJrHLhpu4ECVv35GSUWIM4Uzsb500k/ycHL73hKyLF4ci0a5JKjS80
	rda5iWrEzKq39rbIkjevkm4PVS0g4fnl+7LR/SuFH+K6Puw606hSaWVh1rfKSsWomx9FLfynOhn
	aYWD9lM6TcezmzscDOb0DJaSfI/S45mttYMh7yeInvk+ttOzgXgm5rfkpBAwDLHSToCM/Q6K665
	PnnG1jlyl/A+8uizGRN+iMgjRaeY/i6UHqajsvE0AjJkXBPNdtT5GEFYD3z18s+IqbsRpgrAOLx
	+l5v+LwuAAcD9gqyLguBLVIHhHfceatGq2Vu6QgFOms7pAP7v0qseUipeaUn6RqbJ76EcXjlhHj
	ER++lSolRoIv7uQGwoD0FLWGM/r8mvySk17Fuq+I2FfOEx5LJcoWy+uyvY0vUVskE5Xr7du2ZlF
	qs1WChk+iVWMyFFNKT7muh2NaCkI/dCpGwBYisKaKx37vJohTPPGWfLL/eCHfuQpnUAha3yqyw0
	4CgSLH/ITIYe+XDJezVEHyN4pVIYa2A==
X-Received: by 2002:a05:693c:26c9:b0:386:c990:c5a with SMTP id 5a478bee46e88-387521b159emr401391eec.40.1796343532440;
        Thu, 03 Dec 2026 16:18:52 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm1130836eec.12.2026.12.03.16.18.51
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
Subject: [PATCH 4/8] HID: hid-msi: Re-init on reset during resume
Date: Thu,  3 Dec 2026 16:18:42 -0800
Message-ID: <20261204001846.3801336-5-derekjohn.clark@gmail.com>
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

A resume that resets the device goes to .reset_resume, which hid-msi
does not currently implement. The driver keeps its pre-suspend view of
the MCU, so gamepad_mode reports a mode the MCU is not in and the next
write pushes the stale mkeys_function back to it.

Register msi_reset_resume and mark that resume as a resync so cfg_setup
re-reads the gamepad mode and the RGB profile. The flag clears only once
both reads complete, so a re-read cut short by another suspend is
retried.

The RGB re-read also makes claw_profile_event() a runtime writer of
rgb_speed and led_cdev.brightness. Before it, that handler reached those
fields only during probe.

Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 44 +++++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index c7b7399ef930..606ff7d65276 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -345,6 +345,7 @@ struct claw_drvdata {
 	u8 waiting_cmd;
 	int cmd_status;
 	u16 bcd_device;
+	bool resync; /* Re-read MCU state, set on resume after a device reset */
 	u8 ep;
 
 	/* Gamepad Variables */
@@ -1753,6 +1754,10 @@ static void cfg_setup_fn(struct work_struct *work)
 
 	/* Add sysfs attributes after we get the device state */
 try_gamepad:
+	if (gamepad_ready && (rgb_ready || !drvdata->rgb_addr))
+		/* Pairs with smp_load_acquire from cfg_resume_fn in system_percpu_wq context */
+		smp_store_release(&drvdata->resync, false);
+
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
 		/* Pairs with smp_store_release from below */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
@@ -1811,12 +1816,19 @@ static void cfg_resume_fn(struct work_struct *work)
 {
 	struct delayed_work *dwork = container_of(work, struct delayed_work, work);
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
+	bool gp_registered, rgb_registered, resync;
+
+	/* Pairs with smp_store_release from claw_resume in process context */
+	resync = smp_load_acquire(&drvdata->resync);
+
+	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		gp_registered = smp_load_acquire(&drvdata->gp_registered);
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
+		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
+	}
 
-	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
-	    !smp_load_acquire(&drvdata->rgb_registered))
+	if (resync || !gp_registered || !rgb_registered)
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
 
@@ -2003,19 +2015,24 @@ static void msi_remove(struct hid_device *hdev)
 	hid_hw_stop(hdev);
 }
 
-static int claw_resume(struct hid_device *hdev)
+static int claw_resume(struct hid_device *hdev, bool resync)
 {
 	struct claw_drvdata *drvdata = hid_get_drvdata(hdev);
 
 	if (!drvdata)
 		return -ENODEV;
 
+	if (resync) {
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
@@ -2027,11 +2044,21 @@ static int msi_resume(struct hid_device *hdev)
 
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
@@ -2079,6 +2106,7 @@ static struct hid_driver msi_driver = {
 	.probe		= msi_probe,
 	.remove		= msi_remove,
 	.resume		= pm_ptr(msi_resume),
+	.reset_resume	= pm_ptr(msi_reset_resume),
 	.suspend	= pm_ptr(msi_suspend),
 };
 module_hid_driver(msi_driver);
-- 
2.56.0

