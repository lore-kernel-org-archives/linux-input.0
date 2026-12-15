Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377803;
	b=lPDqx9YSD9dbsGQaWE/Nlq4EFm5GQ8G0VCwWzFwkmUUOqob6hUTZ0UAEPnvs1oR+NN5D
	 L3ifV9ZfLB16Sxkoz/O+aSVyVtXMXXB147suCE4ckQfyNjxLcWRuonBrFc93sBYlMerIH
	 32BcTlWj6yp7ISA8Ax9YzYE7Vb8UhFGrUOhoyTEKZhxv3uEXmNpXhS/7ysMdtkeiGSxmj
	 Tke7Fl63UJ+IPENDC/SnNBi4Xqch6XtaHNuIqmkEFt2fYtrwzUZ391QTj3s5Sq5n8xZPt
	 7OlLDMGQsbqnmVuCjoE6LwUFBtCHAjgoBkm/sFp0rXHS5Lqb7V/KKzcmOPEQN9CWAJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Zf01xJyzQ54JKNt5farPT0r8cPdf7/ypHHmVGareC4=;
	b=vbJdx/IHj7DeVYSxH9so72GyTa98MdkIyHxOD+ELmGqnUqn9TjPdr6Ft8YJdmrs4hNmK
	 AjmDIiE4HVxDSvonAbpJDeuJ796nL8Buaw6tWb9GTRCma/rj6olXjeCbAw26MxcLGcuBK
	 ZCCQoREXgwoSvr4vy9lKaRVd7wAc9pQMmDTBNO52EnGUSpvPX9snLzoedVCGWK/rL6Gv0
	 g7uxqyclQIFyRw4hkdHulerHIVEpPT4xqg/MSvy1OonZlqmT+GZsJyc2Papcc/MmiSG4C
	 bLkV6VdftzHHGQgXaFk6czENEH8uansZ54Vt+PUFmG2u2jT3degvrcQVsaEz2zFRpaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2EF0Lnd;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4807B606A324
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 23:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4807B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n2EF0Lnd
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b589050416so1737394c88.0
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 15:36:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377802; x=1797982602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Zf01xJyzQ54JKNt5farPT0r8cPdf7/ypHHmVGareC4=;
        b=n2EF0LndL+3XZsY8kPPrIRjxsCyI+J3HwySP/SiZgeJdv7tPAnveNvRnSxnjQVk4Ii
         367WKLqGxgyoulurRCUQI55EfqL1LCJQJ2J7Ll42BYmJ++fOtpyogSp57b9sOhGOpbcN
         LycYqvykwEc154STljRKtVUX0diH4+vJxzECdq0jul1rMR6ZGyiE0oqwtbYYuZdHoI9p
         mTNA4lSvfjuyJCn0jgKq+ubdq2SUMs96k2IxILeZdENBB496n9B5vYTDgLc1mJJ98wAL
         n8c2CHTQu3qDx8/x+Z09I7OMJKCnVB/HAEP553MUSMEPAem/pFRntItsalvhM2a1+bX9
         PFNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377802; x=1797982602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Zf01xJyzQ54JKNt5farPT0r8cPdf7/ypHHmVGareC4=;
        b=t2cCByLFlT3hxQzvZFKf49YybMvlJDB5NLWFXq3JLDL9wYnWEPtVGi0X+WVpdzqLhB
         2lliM2zPZxRXj7YsDnW7q21O25c7XigcEcGGjF0tdQ7kI3M389hMKYNVjEynMpaLCVmZ
         UzYoxuw2ryZgnhepk6quZR0xrpSe4MJ+JBhGWWHLh+K15JXFFYM5EIoJww41dEtudD/b
         7xL0A7zNT99tNgDj0I8biW4DRLwlRj2x7n2kRgAr8Y7Zlrsshb19aIcS3Wx59hwLpYnj
         +4Bt9orh1CGS0/0EVlQJkS/GuESofbSC/ng77i9ZZmuH1EPxzz9W+z/FBbZVSZ8UtYKH
         v12A==
X-Gm-Message-State: AB4q+uG9HvMHRUE2SzoSME/IMPLGMH6TLWKObV6kUtW65kdi48O9xSpn
	kq3HjJReGtMAf3Z49QEEoDcB1+9mbTCNzW+33NDW1oKPVLKdPjoaun2K
X-Gm-Gg: AZFdTZeEupyWw1PjQd4z8689wGvxwGw8RqT/v9FF6K9+pWvBBU6b2eTXJKnFAfJp3sO
	xxvIPyoFUIEqB+l5YS3nxL67uR6TpDf0oT9rVPmAk5lz8OolmoZOsu28+FnjSJv8h8Wic0kJtmA
	r54KF/nZz0QFevcLSrOV8Tbid73N+hvFLYqVbX8f05DTf8fT/hfUzYSQdOnXYhrRDy2bk53jnJ8
	MEObl7228iiKCxIrSbfbdeXuByedqi/Eq/7b0dP4SUZeS8Gi0ThSklBESQDCl59vI86joTYOxmP
	9b0eAtrrez3bFQMWyhn0gnItN6aMqr+5ZEvOD+W+JKKogaSfaD0YkQqhqP61G8Hfxj7mkqygvDk
	D7ikgJwvZ39iflBqZRqOuNKrDiP7OP/fGVV4Ekbx70wyB/MTB8YGOCJrdGrIalTosFl5YalavoW
	HkTDr0/Shc9OCd3xTmbXhT1tnZIpfo8RDW0IzwDl7VW/e6dXziU/5hIUp5TzIWDzpq30u1QG6+M
	kDNeRtI+oVYtUuhCXZy5tJJSA8idRxyC8xQpYGkVXm4ImSG8bSjaRpHTlRJOo0VgREsPIYuUVcI
	LvGBdOWRB5lPrGKvqKOSRvOghCo89QpLwia9EilZSqF0oxZYL8y/Zn+wdZ9QoTFzLJjpDZI/pl7
	MAViLVA3KjiCYHRhTU9Bw/FFFoBKTF+o7kn1mDjMKADUG6ESd4Dk=
X-Received: by 2002:a05:701a:6951:10b0:1b7:8093:dd17 with SMTP id a92af1059eb24-1b8e7632a94mr343046c88.1.1797377801983;
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:41 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Tue, 15 Dec 2026 15:36:32 -0800
Message-ID: <20261215233634.1433248-5-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

The driver cancels gos_cfg_setup in .suspend but has no .resume
callback. gos_cfg_setup is only re-queued from
hid_gos_cfg_reset_resume(), and USB calls .reset_resume only when the
interface was reset while resuming. On a suspend that keeps the bus
powered, which includes s2idle and runtime autosuspend, the work item
stays cancelled.

A device that suspends before cfg_setup() finished then never completes
registration. The gamepad configuration attributes and the RGB LED stay
absent until the next reset or reconnect.

Add a resume callback that re-queues gos_cfg_setup when either
registration flag is still clear. When registration completed, the
callback sends nothing to the MCU. A resume without a reset leaves the
MCU configured, so restoring the OS mode remains a job for
.reset_resume.

hid_gos_cfg_reset_resume() opens with the same decision as
hid_gos_cfg_resume(). A second check after queueing could see a setup
that finished in between and restore the OS mode from a stale value,
so the flag is checked once. The registration check moves to
cfg_registered() because both paths need it.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 56 ++++++++++++++++++++++++++---------
 1 file changed, 42 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 53974522783c..3692d6d5d23b 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1678,30 +1678,43 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
 	hid_set_drvdata(hdev, NULL);
 }
 
+static bool cfg_registered(struct gos_cfg_drvdata *drvdata)
+{
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	if (!smp_load_acquire(&drvdata->gp_registered))
+		return false;
+	/* Pairs with smp_store_release from gos_cfg_setup */
+	return smp_load_acquire(&drvdata->rgb_registered);
+}
+
+static int hid_gos_cfg_resume(struct hid_device *hdev)
+{
+	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
+
+	if (!drvdata)
+		return -ENODEV;
+
+	if (cfg_registered(drvdata))
+		return 0;
+
+	schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
+	return 0;
+}
+
 static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
-	bool gp_registered, rgb_registered;
 	u8 os_mode;
 	int ret;
 
 	if (!drvdata)
 		return -ENODEV;
 
-	os_mode = drvdata->os_mode;
-/* Pairs with smp_store_release from gos_cfg_setup */
-	gp_registered = smp_load_acquire(&drvdata->gp_registered);
-/* Pairs with smp_store_release from gos_cfg_setup */
-	rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
-	if (!gp_registered || !rgb_registered) {
-		ret = schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
-		if (!ret) {
-			dev_err(&hdev->dev, "Failed to schedule startup delayed work\n");
-			return -ENODEV;
-		}
+	/* An unconfigured device gets a setup re-queue and nothing else. */
+	if (!cfg_registered(drvdata))
+		return hid_gos_cfg_resume(hdev);
 
-		return 0;
-	}
+	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
@@ -1796,6 +1809,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
 	return 0;
 }
 
+static int hid_gos_resume(struct hid_device *hdev)
+{
+	int ep = get_endpoint_address(hdev);
+
+	switch (ep) {
+	case GO_S_CFG_INTF_IN:
+		return hid_gos_cfg_resume(hdev);
+	default:
+		break;
+	}
+
+	return 0;
+}
+
 static int hid_gos_cfg_suspend(struct hid_device *hdev)
 {
 	struct gos_cfg_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1840,6 +1867,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

