Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958528;
	b=lYpDp+RgoyuvD050IBsbtzgBdUuMyMoD6F36D3Nv78cxE/5SHSVVwhHXvO1Rb9n9LOkR
	 LlbxYlMHmr83gOCqir0wv6hE02htGMy2aGOi/TjEIN5zZ93LO2fqxgCOp59ANRQZZ7Zu7
	 1ytRBMJOI3HJkpK2Z7wMELUU7hHEO+gX3qoVgesQe/dzjcmXGkFX9AbFedV1YY5HsG7Lc
	 gE4byaCi926x18TTDJoJjgGXAvphGdiFtqittx/9vYCNW/SF/B/bSvySuBIqmGhbyWray
	 fNKwITBuKoVEHkYOwlyWcIMhDStlFrBDoTAzBuMXkS6vGp+Zz/YgRBWRleH2MyYg4xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
	b=g7KaWfOWpGJbEIoGwsmKNhWwcFROxIfaQhQ8OgtxFS6pT/1nCmzlWzjO8QTs3KYUT2TG
	 r5kO5DHCWO3elISmZ2dxwNczrZCU5JouCV1Vsgn5pCUF06Lbn9WJ7WPqdTc5jBNBGhaFH
	 jJaqf3JE8EDaaF2rHpuY1Zjm5gfjm94OOSP40qN9GahiUbjt0ZQEx7KUqAXO9srrSXMd2
	 L483CGkIXoD5bX6WBMiQkkg4304nzAfDTx1dwkie8IPnjaNCgV4cLC3vhV2I1ksT6EM1p
	 T10lwoJby6rKVSgBOkDnRo/7V+nzg37EOGdCG2X8z5bqj24igO+Yak66Tvg3/WxZ3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXJjEvyb;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BB6606A325
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jXJjEvyb
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387609bc451so207457eec.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 19:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958527; x=1797563327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
        b=jXJjEvyb+xQpwvbeXdHTc3DyXZsjHkxgCj9E/ReyDbOAeUVY/+ZUydFoE57RCkmdN2
         ry3wUqSTqijQwA3hjUHvtoswLD67Cx4QWwHdCOOi0ZtiMnvsyY1xHUfhPnpcBz2XMLDC
         AOClwR+g+SvYV1LsrJQS5yTgCn96g1mQ7XXEe0bRVdUctSGQfMl2J1b2QLzfiezbXWss
         fhcz28GasWFRoE3f+B72CIdX0TEUhgQxKNhq9C567yTmK+jP95HwDV/n0N1NPygH0BJG
         VsWwm1h0LO5ADtpjowiecbhpLyQTXPu88d2RebjXjHHKbyF/1+nult+VhdSQqH2hDMef
         kkUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958527; x=1797563327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
        b=AXt6P5vCcAoabL42vducmkDyZsbNbMKuayoCo6or8Nxdk2y57NMHoDH7s8sCPGi7tG
         uvhvNBURXQcny4imAB+WQiHvobIke1/NXKBb9oldAXNERdtXeAyvvnI7m1+xIjO9mlk1
         jMwgdbx6V2C6NgMCMb8o5bMDOLPfJwxCcra+mxweVlmsJbwONpP2JxEfGrLqUTb8g2+V
         Ok8vFcROE5d0HBamI7rLz62w6Tkt+x0VPYXA1ZgVJ1nZMlBkrZuGGNbNWNVZv27wMdSB
         RG90py74z/yGt/4en46uy4DPJm90eyConqRGxTVHCCr6sAeZxH6sPMyZopSoWKT22pnC
         7XnQ==
X-Gm-Message-State: AB4q+uGY9oAKZp/4Vevra/eJTmFBnRXSdTQtp/mCD0MMpewWNb1k02Vr
	ubk8BasU7zlhSdE6MjKoH1J35Et1JHuqFaNoSnBlewe2KZsXIsxkhS+JqdnOMw==
X-Gm-Gg: AZFdTZesNRXqXZpVscSmQbJ5dnjbYgCh/TDHZtIGjWfw2+bX/hZGuJOTmkFSKnJLcid
	9pmNbcF9yfimx6dwwkPH4MP2d2cILXppT8a2UkxGal8wSCgRjknA30SvI3kW8A6EYd+660JwFqs
	/TUF6Wb7ujf/vob/VkR7kt03xNd+gJTci/lfG+CEpPTu+2FzHLOHe+ztriTXel/BBxzvw2Dcc85
	O/mrM4QT0TMu5nm1LCakb5KAA7dGrL3g7tqF8VJOMWZCOqP7M2M0z5xGdUjv4xv6XfN1icE+lRg
	g8OyGjBezA1xgaitE7092WnRa6GuqniU+Gzjyunfq6FsvRSlbuwZEHdPuYX1LwOhdPKMyejjCZv
	htA4zo+qnpBKw+dEsR1L//CRXelhjOLMv5NRNuCefLO1T9zezhWQNb8r//11Es3xnZDPm6cnsFk
	BIi2KzrPtAhC/MVY4MTgCjG0kgE8a9Ksjn4Sqj9g4OhnzS6016TrkAByCQ4jfPFONl6vUYGocSa
	XiL4oi1noQIf6/4EfLOqKhvBGE7Jri/k2t4o0ROPIuQrQWO0x71cI+azsM5kCJ4/rCIZIvdIpG2
	4pNaFz2tOu31c5f0BVNFos59FNAqWX5+b1dQ5oem3VkMc+iuCPD1lV+urlrdj/7OOoHB3y//5Cq
	s6Jl2z3WdGeMfrNUQTfkRlrBhU8LDsfE=
X-Received: by 2002:a05:7300:ce0c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-389e7a76d6amr237209eec.6.1796958526894;
        Thu, 10 Dec 2026 19:08:46 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:46 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 1/9] HID: hid-msi: Queue the RGB work item on system_dfl_wq
Date: Thu, 10 Dec 2026 19:08:36 -0800
Message-ID: <20261211030844.1379480-2-derekjohn.clark@gmail.com>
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

system_wq is deprecated. Queuing work on it warns:

workqueue: work func claw_rgb_queue_fn [hid_msi] enqueued on deprecated
workqueue. Use system_{percpu|dfl}_wq instead.

The RGB work item writes up to eight HID reports to the MCU and blocks
waiting for each reply, so move it to system_dfl_wq. That is the unbound
system workqueue, and other HID drivers queue comparable MCU transactions
there.

The ordering comments name system_wq as the workqueue the paired stores
run on. The configuration work is queued with schedule_delayed_work(),
which now uses system_percpu_wq, so rename the workqueue to the one those
pairs now run on.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 54 +++++++++++++++++++++----------------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 23d731f700c9..d4128955e463 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -685,7 +685,7 @@ static ssize_t gamepad_mode_store(struct device *dev, struct device_attribute *a
 	int i, ret = -EINVAL;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -714,7 +714,7 @@ static ssize_t gamepad_mode_show(struct device *dev,
 	int ret, i;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -760,7 +760,7 @@ static ssize_t mkeys_function_store(struct device *dev, struct device_attribute
 	int i, ret = -EINVAL;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -789,7 +789,7 @@ static ssize_t mkeys_function_show(struct device *dev, struct device_attribute *
 	int ret, i;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -832,7 +832,7 @@ static ssize_t reset_store(struct device *dev, struct device_attribute *attr,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -889,7 +889,7 @@ static int claw_mkey_store(struct device *dev, const char *buf, u8 mkey)
 	int ret, key_count, i;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -939,7 +939,7 @@ static int claw_mkey_show(struct device *dev, char *buf, enum claw_key_index m_k
 	u8 *codes;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1034,7 +1034,7 @@ static ssize_t rumble_intensity_left_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1077,7 +1077,7 @@ static ssize_t rumble_intensity_left_show(struct device *dev,
 	u8 val;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1108,7 +1108,7 @@ static ssize_t rumble_intensity_right_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1151,7 +1151,7 @@ static ssize_t rumble_intensity_right_show(struct device *dev,
 	u8 val;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->gp_registered))
 			return -ENODEV;
 	}
@@ -1472,7 +1472,7 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 		return;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return;
 	}
@@ -1492,7 +1492,7 @@ static ssize_t effect_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1504,7 +1504,7 @@ static ssize_t effect_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->rgb_effect = ret;
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
 	return count;
 }
@@ -1517,7 +1517,7 @@ static ssize_t effect_show(struct device *dev,
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1556,7 +1556,7 @@ static ssize_t enabled_store(struct device *dev,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1568,7 +1568,7 @@ static ssize_t enabled_store(struct device *dev,
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->rgb_enabled = val;
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
 	return count;
 }
@@ -1581,7 +1581,7 @@ static ssize_t enabled_show(struct device *dev,
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1607,7 +1607,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1625,7 +1625,7 @@ static ssize_t speed_store(struct device *dev, struct device_attribute *attr,
 	scoped_guard(spinlock_irqsave, &drvdata->profile_lock)
 		drvdata->rgb_speed = speed;
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 
 	return count;
 }
@@ -1639,7 +1639,7 @@ static ssize_t speed_show(struct device *dev, struct device_attribute *attr,
 	u8 speed = 20 - drvdata->rgb_speed;
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return -ENODEV;
 	}
@@ -1662,12 +1662,12 @@ static void claw_led_brightness_set(struct led_classdev *led_cdev,
 	struct claw_drvdata *drvdata = container_of(led_mc, struct claw_drvdata, led_mc);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		if (!smp_load_acquire(&drvdata->rgb_registered))
 			return;
 	}
 
-	mod_delayed_work(system_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
+	mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue, msecs_to_jiffies(50));
 }
 
 static struct attribute *claw_rgb_attrs[] = {
@@ -1786,9 +1786,9 @@ static void cfg_resume_fn(struct work_struct *work)
 	struct claw_drvdata *drvdata = container_of(dwork, struct claw_drvdata, cfg_resume);
 
 	guard(spinlock_irqsave)(&drvdata->registration_lock);
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	if (!smp_load_acquire(&drvdata->gp_registered) ||
-	    /* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+	    /* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 	    !smp_load_acquire(&drvdata->rgb_registered))
 		schedule_delayed_work(&drvdata->cfg_setup, msecs_to_jiffies(500));
 }
@@ -1936,11 +1936,11 @@ static void claw_remove(struct hid_device *hdev)
 	cancel_delayed_work_sync(&drvdata->cfg_setup);
 
 	scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		gp_registered = smp_load_acquire(&drvdata->gp_registered);
 		/* Pairs with smp_load_acquire in attribute show/store functions */
 		smp_store_release(&drvdata->gp_registered, false);
-		/* Pairs with smp_store_release from cfg_setup_fn in system_wq context */
+		/* Pairs with smp_store_release from cfg_setup_fn in system_percpu_wq context */
 		rgb_registered = smp_load_acquire(&drvdata->rgb_registered);
 		/* Pairs with smp_load_acquire in attribute show/store functions */
 		smp_store_release(&drvdata->rgb_registered, false);
-- 
2.56.1

