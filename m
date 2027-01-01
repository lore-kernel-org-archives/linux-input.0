Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792839;
	b=sKSLVeHI/ANOcg76lig2E/S4B6TW/cO1/BHCS+lLVecDNxEMsEoaOkjrRxzJwFfLP7j0
	 VfL9UJDa8SW+kN3d0qPBBXAGjpionPT2OXC/yIZZAdO8A5+FLmX0awnrUaIXf0dMgFcwu
	 1Fh4Eni/HJztSrgqNSqGi1j8jOGgbaZYymmMLBsdk1PzNZS0/JX0lnxHazcL8inns0ohN
	 OU5fQQb4K7PguCPa4667r64kI4Vdqw5u2NGFu+o6ojm7kxH4zmTBnbZXt6EyqEW2jawsf
	 1UNZmVXt75j5azP6NqiK9+jnR/GmYbCDxVQsCuJ91e5ezz3XIRpzSpLU8BqNzhbh8ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
	b=qyZZdgGJ7R6SHA+oMuCKAhFNopFxB0au7nqcLFyMD6nwKvKs4DEhO6gqEG0prnyCdktZ
	 5ruH1D0LFC7JAk9GZKt0Pxcrjz8cuOtOM0aljAOuAdgIYgN4ztc1TuSh00PIhKwHHPBaP
	 7bV+1K3h6a7rFxXaSBfm/e2mCrbYyExhVTBUd09ICI+a2Ax11c9CuNnybXFRlP8Om9Ekm
	 kRNgWl+HCHOTinzYmCiL8pXPSqcxk1AsBtASKCUPPlo5v4W+PeAvq+6w6JdWH9a49yFUu
	 W3wdWMOeg/ojH6YOA9UV6cu2cx9zqnef35xweJs1CxXQrcpOTKm5c9ifoltIMXRaRGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUfsV5bD;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141BE606A696
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 141BE606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUfsV5bD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so2034516eec.1
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792838; x=1799397638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
        b=KUfsV5bDV98Z2aHthU0fm+Qm6d236yVivpid5wug/iwAJufD+f1+xO6N3CO/Hz1Chd
         HcFg1Qfi/tpB+ya8QtSOuC1Eu18hFGN/4sVTVcmy7+Zlb9dAX4gOLQLvuuCIVQqIhzJ+
         LRycdSk450Qd6aG4trEkKXxmGPIvSfXXW5vrreprGDikJ3/wQg4Ju8mRGQyAjhdp/TeY
         v4UOW9jrPhyV31aTBSUahxUa6f0OOBuKzfllVVAb2bol+LIq8gZ7CnaKWdbihT6aIvgY
         1KRdfisoDjUVzuZpFFF+Ty6psnqG2poT6xK5U6euJJ5R0soH5TgnkNcBgOxYdm+Xcm8B
         qrYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792838; x=1799397638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
        b=nNe5M7jojertKSVXZJvB7C1Bbkzh/n1+2rIffeuez9XkL5SZc1WhDYT4sCqfSogdHe
         noIy+iTOnOgJbyD+wzkfj+TH3CSPZI3ph2OEn3ytLTHsBHsQYuTaEF0/hOCdD+7zHWDx
         S/z4vW/2Pdiyf5X7FDrePgkSo1JYLn59q7vXg245Jw6papQxvj3flgiCUHwxfhFlkLEZ
         JgLWHKXxUy693TX2yBKFmFkow2zBpUoJjdDWXMoa7pAJO+lgUY6sTPMebXLm00BWtF0W
         0noKqm8xTrUW6eFyLaAB4faDoJRYyKEDeThzTo5+24BbCwOl0gcXj/Hor36IW3kdQmVk
         cpzA==
X-Gm-Message-State: AB4q+uHxvnrqZ7t508Ji+zCNi51XPVUTD4zjqkDsN6+JCgOQDUu1nKdc
	l02YdgpBDngzr+zEY5lx7AdMT94zYzzHM00xS76OopmklH5jutRx5Noe
X-Gm-Gg: AZFdTZeKv06eljbKAXIxF2oKMzEbOfYy+0ggFOzH901soa8+z2AY+bW+TNIFTYcsOsJ
	myaJNmj1SbV5MD45PelK4zfKJrVDt3KhqLl0lLZvrskCnDkVc3UWlrO9Tuwr7vAq9kltbg6+jEb
	e7UOgZ1pRPyME8MfHiYxduWm+xvCaTaV7bSPxOriIPaAWNiaRvYi0IAPU60hwZAlnhk0yk3P3Km
	+30Z+X3Ofsn9lMHgocComJKvD9Ys2qkvkBIgnQtVBGiL8UXRQo2DLt4NFlrrkuGt8N6pubmvRb1
	UEx+SDr77NRotNRoGvQdhparJjg9sUeGAS7Y+guhG1LMRaews3IAlMYdRk/TPgOug5WeavEBGoA
	Pbwx5U5uyDEqUhnQHjXiaeNTJuhrwyQ3BC2GrSWRigbMkak3louP4fPQ/5DQAjejFICGde3kDHs
	5dA15ekOpqTyB5blx5fuSY6C+3lY8rhCk+Wv6wNKNSvcYbIq4d1YqPxu6v9OWzJvTVaD3Gl2IRJ
	7/D6zuSTs+SrkqtCUZiIyD7xsjjhrkXIHUG9bdxy3GYeAZ3eqiW2lQvNDYMAJrPJQvZAThVTkT6
	JBZ0xXTiL4ZXeEiJ7X3w3VGgxn8IJpa6+0gK7A0HdEwS+ptglYNssO+V9CgSJDcTypJtfRYoqRm
	qLDD3WV07cZ4BeBmePk9kqWXZD8xhuk/hjMo0YVQ2Bmwm1MmkDm97GA==
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id 5a478bee46e88-38b148088dbmr53584806eec.4.1798792838221;
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:37 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 3/8] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Fri,  1 Jan 2027 00:40:27 -0800
Message-ID: <20270101084032.2345285-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
and the driver never re-enables it. Every later attempt to queue the
work item fails, so hid_gos_cfg_reset_resume() fails the resume with
-ENODEV when setup had not finished before a suspend, and the
configuration attributes and the RGB LED never come back.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

A re-queued setup can reach the RGB path with the classdev already
registered and the attribute group missing. It would register the
classdev a second time, corrupting the led list and re-initializing
live locks. Unregister the classdev when devm_device_add_group() fails
so the next attempt registers fresh.

led_classdev_unregister() leaves brightness at 0 and sets
LED_UNREGISTERING, and nothing resets either on a re-registration. The
cached brightness feeds multi_intensity writes, so a freshly
re-registered LED stays dark. Initialize the default brightness just
before registration and clear the flag.

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 612f994d9ecdc..fae871031896c 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1594,6 +1594,9 @@ static void cfg_setup(struct work_struct *work)
 	if (rgb_registered)
 		goto update_kobjects;
 
+	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->led_mc.led_cdev.flags &= ~LED_UNREGISTERING;
+
 	ret = devm_led_classdev_multicolor_register(&drvdata->hdev->dev, &drvdata->led_mc);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1605,6 +1608,8 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to create RGB configuration attributes: %i\n", ret);
+		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
+							&drvdata->led_mc);
 		goto update_kobjects;
 	}
 
@@ -1637,7 +1642,6 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "go_s:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
@@ -1799,7 +1803,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

