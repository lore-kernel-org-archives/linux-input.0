Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343535;
	b=r+aaAhEyfFJej8nuSsVp6dd1XdFf5QZgy37sZ+mtb1+SUZRguZpzRXxy+LUtHD5FaqbE
	 z/Dein/9fV/xEkmu/Wn5sn9B8mP5pixjAHpmMcnWodIaahhkPjP7tTovzBaVt5DHyPtWo
	 Lwppn8eiGh6EmCDb8/KRP6hLN66n1gHeH5OrxXcznDYKp08TXdEcevCOVeZ2lw3IWBaCJ
	 ldmTbCTGBEcQAEdf7nPrsbtGTus5dRWNOswtcXjX2m7fQUD1MMDHKlGW26ZF608b1gWLP
	 PaxlJ21tBGRcyLOsP7Shon7khVM6H3kyOK6uX+d7yUC6/SIPDhpQr2VGatAg0J7VMHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=11ffnkyTGMibfOWe6zQXOb5a+A4uLPWqDPXlwfqnRmg=;
	b=TJva9QHJpa+l+T9bYfE4Dhh5GepK7oiwoIBy8jD8EaHhlVeVIt0/ixZje/0eJ8OQsOLJ
	 NxhKbabTSrxRlou9hgslj4pDE0mDcWYW9Pum/mLM/qy4TDWst+5QydBILRCUFVWc2/9GM
	 yL0P1bONnpsDqhEpRRnEfxNjjqL/FnGd+oy25i2xZmcaHcFaVsIuiwIKRwhROy99dzf+m
	 yS/W2xxr3ugVjy5ujHhNOwWX1butUv5pE9oQl1NC0Zk27mvKHUMgcX643kwwSPZo3YbtF
	 H9t7ae9TAvXtX1UR8OXffOMcV3ZzzdaV9IvzrtiYp2LGLyw9/Dx0ByT26wx/Z90JqmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxelNwYo;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B351606A687
	for <linux-input@vger.kernel.org>; Fri,  4 Dec 2026 00:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B351606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KxelNwYo
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so540193c88.0
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 16:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796343534; x=1796948334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11ffnkyTGMibfOWe6zQXOb5a+A4uLPWqDPXlwfqnRmg=;
        b=KxelNwYojEqMlr26HAUZ+DTcN3T6LVbFcG17QKmqdIU9uOG+PDN9anyBa96JAeFZaB
         K4p4VC3+VtGC6awyOz9DENHQZZvIpjA+EkgqeFRJglVs/wxRmPV6OViW68mZl7vc10v+
         +V8M+51REujjVrqHoRvK4HKgY4Ke8BUSLpJI8Ykfb413/8DdwvZlU3T75O/SPTkGiFoH
         6vt8S9Vxv3BAl2ZXFDfKSommMLSB0c5ma1t1vzt9sK101XuFMUvfWx2mY7px5Vby5agV
         W1ypwQ6/8HYNee4lB6jznFtfipRq/0hA5GXQHKgmQUx6FbSW52eJs3dfy0EQRuussVFY
         kJ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343534; x=1796948334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=11ffnkyTGMibfOWe6zQXOb5a+A4uLPWqDPXlwfqnRmg=;
        b=qVVeGrCfNwyKZcg1ThTU6eSpoJE/PQUmWZlZTnbBYtPraOpqcNSfcWJWN3jezOXb8z
         OWN9kXd7tDc0MAMfVpFGCk7a0w3I2tQGPGFcBDwMgavW6JEWU2P27H1vbfl8PBgVOdO8
         iJ5F0o2u7RWyeR2ElqAqS8KQVoYvcneTlpX3JDDNX4zlrmK2HU+nkjVTqB1GKFrF5OO3
         rc68V2vjK23EOEsLaH1wTh49oiYYJbZGYjsUt1rppKGt8FzMnH2dw/P1+gKf1/UMq5Op
         9HDW+IagJHlrqTvzOPmQ4n+17XTix6OcH2IK1HIlg+e1XqWl6L2bXn4RD3a9BLDUF2iG
         wAAQ==
X-Gm-Message-State: APuU4Z8H/MWOFF8u5fGlA7FDhPXjfpSVdReoxitmP1tFLKs3HW8qN11o
	f1MgT9HD4yPPhO5FthfGIoTjx4xL1EwU2sBl/FVawT8/wXpIH/t+oGz4
X-Gm-Gg: AZFdTZfk85KjK7hmkJb9ttBqtLp8k7q3whaAZVWsD7jsAwClTZBczcxTdnDJ9hipiCf
	CKWSG5b2GbyiDNXnznCGR35rReC5BVDMHQ94vLzMVNjevF2oob0TWlbaTCUCnEyElY/xPiIAuzI
	nc3nQIlys5WsCQauV4kHH1AHAFa8eLaSoOXwJHKZHEKqNaKxNFD7gWEQC+9HSqGFzoVrANyX/bA
	RHLbNWh7c3iSTPksoORjrLp32bO0whwZT10EXk/X2jt3ueQFSSqTQq4e5e7Cj0bZGr7ggsvv9d3
	VFDfdOgZhPfJD7d+mqxZmlzx0RBt+ePC6RzzANgj3kFLpgirbjdpO+iq+P1FXPKTkhUVZDpFkB1
	b3TkUgmv7vpdf+CDZUQblqki4NEMeuOYPav14B9CFXxv4cIj/2VQdcCQtdZkr56io/lG5W5JD36
	xmGLgz2wRRTa05imMe0HEZEAGS8pECnhr8iKdRIGQW+g68RcAAHRXl3pnTb2IvQ1bpv+jVKbuN/
	s97FErn/a88c6rauHZC5h1p7+5nvw8Y+UqI7wKSe4Kn0MDyZiu1LvJNiXKR3HOSICwvouT3v+ph
	Y67DSmAMsN9qsrZSg8ivz/DXzFIn6iREbAComsiO++rKZc5EixKFuSs86Gf/W/dMLQUTVwdIEjC
	9SvXdc1C0aFKWlOk8AUrkUwS7ConyEQ==
X-Received: by 2002:a05:693c:8857:b0:386:aaac:7017 with SMTP id 5a478bee46e88-387521d5939mr388446eec.26.1796343534160;
        Thu, 03 Dec 2026 16:18:54 -0800 (PST)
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
	derekjohn.clark@gmail.com
Subject: [PATCH 7/8] HID: hid-msi: Switch the RGB LED to brightness_set_blocking
Date: Thu,  3 Dec 2026 16:18:45 -0800
Message-ID: <20261204001846.3801336-8-derekjohn.clark@gmail.com>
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

brightness_set must not sleep, so led-core may call it from the blink
timer or a trigger's hardirq. The work this handler queues is an HID
transaction, so register brightness_set_blocking instead, like
hid-playstation does for the DualSense lightbar.

No path that led-core uses to reach this handler sleeps, so this is an
interface correction rather than a bug fix.

Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index d2cd0d7397aa..f4b592c7d297 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -1716,8 +1716,8 @@ static ssize_t speed_range_show(struct device *dev,
 }
 static DEVICE_ATTR_RO(speed_range);
 
-static void claw_led_brightness_set(struct led_classdev *led_cdev,
-				    enum led_brightness _brightness)
+static int claw_led_brightness_set_blocking(struct led_classdev *led_cdev,
+					    enum led_brightness brightness)
 {
 	struct led_classdev_mc *led_mc = container_of(led_cdev, struct led_classdev_mc, led_cdev);
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
@@ -1725,10 +1725,16 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
 		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
-			return;
+			return 0;
 	}
 
+	scoped_guard(spinlock_irqsave, &drvdata->frame_lock)
+		led_cdev->brightness = min_t(unsigned int, brightness,
+					     led_cdev->max_brightness);
+
 	claw_rgb_schedule(drvdata);
+
+	return 0;
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1946,7 +1952,7 @@ static int claw_probe(struct hid_device *hdev, u8 ep)
 	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
-	drvdata->led_mc.led_cdev.brightness_set = claw_led_brightness_set;
+	drvdata->led_mc.led_cdev.brightness_set_blocking = claw_led_brightness_set_blocking;
 	drvdata->led_mc.num_colors = 3;
 	drvdata->led_mc.subled_info = devm_kmemdup(&hdev->dev, claw_rgb_subled_info,
 						   sizeof(claw_rgb_subled_info), GFP_KERNEL);
-- 
2.56.0

