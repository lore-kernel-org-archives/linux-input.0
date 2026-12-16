Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447045;
	b=xbNk08R2nDbO4N3gywnG/MmiZ6Fid5A99OYOhg5//IDi0JexSaCMgKYGNsp2wljIruDX
	 6zdcMBI05LI6HaZuFtsAi3QVtpl+pBeKyG7sL48ZBv7hsLVZlvbWV1wChiBrNv6pw0Vp5
	 CK8x3nax5Lrq3X39pfFpZzRtBejV4A3v5j/E34IlAMA0Q57EWFz81NyhcJcxV4awYcxWw
	 prNLdKw7LIBeYSeGi/jQxEjtRRMwP+La8Gua05omv1iy5ub8XOiRplC+1HhajTAkFFEaN
	 zSn1iLkVcgUSmDRRrfYb7b+txVv7nDU8gXWfJp9UZLJFhL1DA83OlHFOqMtRflxqsLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
	b=R9dB+L3kSq1pV3C7FFjmDLshVCVyA4BH2RBEbqVyhekMcX8bYBzLCGgPmwJZS4j1TfzI
	 zwmjMHIGn7lsNzCEBOqBLbsUNwdzeorz0Yyqhi3yjJg0X9w1cdn2E8wt9uc2LlkdeVmZZ
	 GcBElUwwEnO1iPhAPo2imIeE7PEIh7u27/WdytAx+BmC/DBwoP0U5VA6oznilH4icb7uK
	 yhUEZdlx/d9NMGWxFGyfWphNUnboRZpYEReBs6BW6d+E87P7VgWQ/4nIOWSLPwGiNqtq3
	 Ba2mP6cWHIO+0DFMP6bmNQvT8egnwmyGA6c/632YUdoPgpFl2iE1nOR/iXCSNlSQQpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT8w8Aor;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45345606A32F
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 18:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45345606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BT8w8Aor
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3567690eec.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 10:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447043; x=1798051843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
        b=BT8w8Aorxug8yqtGFI2aawjhlisyzkoylnCU5mnc8AZALcxDHOWsoxboFcguV5cdxj
         Yzy9awAwFDvJy4X4LP3Ugf++QxqWqHAFa2v5Yub5Hz5vuB4837x2I4oeKogTFyJ29VPM
         +O8kv/UPUUAYLya/BKNqnchEDmZ3kQrijKoapJo6LMs8jFUwQMk50+TbC+VtFjZLqJBa
         ts5xQBDf2GdnlghV76r57GLp1PcRNLc9PXkbdY/8wSHCPNsKJ3WM8HgBquZ1oK0Hs1fg
         hN9+KbOLDzm+yTNCWsCCbr6a3mea5eqnHPj+EfS98TuXEtrDYbaGaZtBxxIkWIR0pXxd
         6NXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447043; x=1798051843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z9QdGV0l0uBRjfHPm5164ugiYA99ptT9hP75rdB0rWg=;
        b=hdS+NQauYlsHZSkA42DzCkyeGrAb48dVsz+fi6wM8wgCw3kK15vGe9SWlyeiWGnHbY
         ORBDGNOLfYJEREls4t5RNRdVN2ow7mbuHOf4aJP+BEShkKhdik4/zU+MKNrdVNeBKJCf
         tsaul1tLXqwYzB/5WBTs3xiDHWFuJL9JZnpf9h0baQE9NNWgOS2LKCBV7p1JhaXNi7Ng
         q2fvZ8nncBYyLnOe3UMf+Ga+DjwrRyrJNNLd8o76An0n1ALW8vmPyrTjP/TKLQl9xG2A
         pP3/kRIQsiJCLuT8sW793Uz4pp+tg9lpsT1sNEyq7dq6sIfpu/SA0us37vTz+igx+Wcj
         yn5Q==
X-Gm-Message-State: AB4q+uH2WT6xks4qapG5bGnRRpVG/jjClGJ98jN7MR2+XBc3LxXbh9Js
	9ctdcDMvEvuUKTPh/ITGGb0hqzvuogi5h6SVOfQj/sbIF3EZeEvEAVJh
X-Gm-Gg: AZFdTZdLpc9JpOzX1sfa45h4DrobtA5mQmW3SP0ruHkxMsFg3hpLTX8z1to+U9GZAVX
	u+IKa60bmJYlUyqjqP7j41HEe9Q/MJCrUc4qviDB8HYgDTAuKrHtHEaSZaM8SuflIEeuTCY7EDp
	SZkAA6byDMGfXbXh0TSfsUySvuldETu0SsxO2Hl5xwHg8iEYMBrJXQlVL8zvb7XlpPki16guv13
	o/Jpt8lq4QPGxIXVhOsg6AUd+TidhuflWGCGVKnqnZTeoZiBsVuUd8/dKjO4vDwzwlvfQqzvQts
	DvNMWrgLurof3lm/f9h5r08sHLjaQy0lUA6HBxpVWbE9sz3nWe1zrfTH3uHrU//hO0pZXIOl05C
	UNYtCFbKvMN8eH+jBdvy0TJdDgzofcf1KfPJqhblP7LELFnNsJiXt9IMQbdOp+jdl0eUMv0UKnC
	jVzGcsAcElYr4R/routcfu3qMPwbNn/SRRu12/snzxefbzNncWoq+bpowpunAvIgyZ/py3g33xe
	o1dAn5LTsUP4Nj+NKSvF4zfI9ej8AgPa5KFoht6xnliroXfPi39FqP2w1Yg8MsvvYI88P2meCqA
	iDfPvM6y8l8YNl8vyeQgb4zGUScyHH3es14lDJKlU78mbEojaRg7wJR7OLSEpnwRDy9nc1pYGxm
	pmzqXQiVDNHlYQoXkkUwYeh1nHqYw1vEVLPePjmkw/ykaAixNe0U=
X-Received: by 2002:a05:7300:8189:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a53e6cb71mr5001937eec.1.1797447043236;
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:43 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 4/6] HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
Date: Wed, 16 Dec 2026 10:50:34 -0800
Message-ID: <20261216185036.4054918-5-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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
 drivers/hid/hid-lenovo-go-s.c | 55 ++++++++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index fae871031896..da9d89f863df 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1678,30 +1678,42 @@ static void hid_gos_cfg_remove(struct hid_device *hdev)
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
+	if (!cfg_registered(drvdata))
+		return hid_gos_cfg_resume(hdev);
 
-		return 0;
-	}
+	os_mode = drvdata->os_mode;
 
 	ret = mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
 			       FEATURE_OS_MODE, &os_mode, 1);
@@ -1796,6 +1808,20 @@ static int hid_gos_reset_resume(struct hid_device *hdev)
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
@@ -1840,6 +1866,7 @@ static struct hid_driver hid_lenovo_go_s = {
 	.probe = hid_gos_probe,
 	.remove = hid_gos_remove,
 	.raw_event = hid_gos_raw_event,
+	.resume = pm_ptr(hid_gos_resume),
 	.reset_resume = pm_ptr(hid_gos_reset_resume),
 	.suspend = pm_ptr(hid_gos_suspend),
 };
-- 
2.56.1

