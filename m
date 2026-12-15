Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358377;
	b=0V/XZUm6UwhAn7vJjm/J37f4g1FJOvLGb3F0zRECFTOdkpzb0z9u312mtEbQ3n0W+zng
	 uTnMc4x1TrWqaClp+fqT6JT5aK/rpBsAHG8fmGVHJZ6LrtV34C6KoutVfaJFXVLRcXs20
	 Qve/M0F0nPh0g2a+CPStCOGiQAxNZ/8OOF1QY9K/ERHlJpnsHjYGB9JXmvbzpJiiNCcKr
	 NlIvelphhqa20J/8kinIbWPme2W4eppSuijL29wu8Jnq5Wf/oKXWNp+sg5W7jx9YkhUrI
	 kYr4MxjwWnj5RT05JkEVJz6akYHFYchkZJWHrt1Us8V84DO2m+flL8JGaHKihGs8Jew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
	b=T8mjgjgOj8M0LODbuVSsJgPkC0aDcF3IkEHi0SjwC/GOiTO6eGpyHJMswNE/Or3g5b/W
	 f17GWmSJvRuojZYQER8H37L61QDV2W6BFsw3fOKYNeG4RQ4A9z14woIMRtV0E2FfONTew
	 lRGlxW6k1ZjwGyRIMR9ir5dg66dGjToH7u2CInLh7jV6Dx+o51WZvi7TRjJeMsLW9SPUX
	 Jup75FASUFbi14V7xj/lxwAgpDxvu6TRF0KYx3sS7KSOSHuO79jnRqBJSdadx8cvxgFmv
	 ywTibtu2ifNbPkZbDpkFqGdZjHItSvY/betMPiKNjvrXgDTwLaUD2bj8BUdJ3Ka/Teg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHGc24PF;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F10606A32F
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:12:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F10606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHGc24PF
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b546061d58so2406939c88.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 10:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358375; x=1797963175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
        b=kHGc24PFQpvsFPmdzMdEWLJB03kBGieWRNCKQQWCloJtZRKjzVmDzcN+isGECyCIB5
         F5FuUuVlCmuNCl8zACBmBAV7r875jhnz7cTny1YrLjcoMfP2pqiTNGpuJxtQyzt2fiKH
         bOr/+GOPQDTN1vIPqYZeS5SiMQL/ycLoXrIiFy5da5LFNI3LJ6qU5qWb3bmxOE2TBqGn
         xCoJiS12Tslxlt7URVSkkg/OpWQp926373EzFJsXFpYbVYLxKvD4Ek2IkQipSNkc0EtC
         XpUuqSQsNyMU3YYj7dZxd7ikoSEwzHumF+8TH4snOfoMVwv7P4OfjuZ5TbWwfbuRlCps
         rfOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358375; x=1797963175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yM6peazOW+wfWKKPk5fpPPEEv7ehcPD2yF86gUP72oA=;
        b=UnIOYRzalv+PmAOAJWur6K2uGp8rUfS5JPAhIszF7cIP4tlIuj+IOLWl7KdwQTgino
         aApPUmlyYXBIOXCD3qAwrTvWLRwMR+MhAlNKEzI2Hf6RAMvtddbqkDiNKzrD0ig6Cldm
         pN5m1h9NslYN1UPx3glTVl9PyM6Jwjyx+ZyhGiznITwIgBSk47RuxAeaea07MrTdXFiG
         z0ArwHuYrxGj0F1vszmG2CL/BTeRYn9Hn9ioKi6d8Ym0E2B8/8l6BbmecbfilXp0x1Nr
         koN9WvWtRDyhResLaPZ218MAkmZhCcAaicyTnkLfF8zXF5tPyNgNu0484VbdlSHJa9GW
         TONw==
X-Gm-Message-State: AB4q+uGuc7VT/HibKOJZnObn/arskxUZUw7kitaCz+R/1TG6ork7Sl4o
	b73Way9gZ4VBKJpCbSu2cl+MoUvOgbKf8kRq/2aWt642QnGxOATv1vafQx6R++Kk
X-Gm-Gg: AZFdTZdsA7K+024e2b5Hubwsma2G6MOUftRz1NbGKbOEWhE3nQyq6BATh+gZUu2NtGW
	gp2/R4ZVEDvR1BIeiFA4DAk5STxim/gTKkrxr/rBLEWY+vP3POgGh0W8IZL+UKJnNwUq5B0HQ8n
	Q1FRrBE4RXzdKgYU2yCOFJmW33izkvsEoAclksJyWPo0H7JID6TRXR6IwJVVL8UsmLFSs0aGEt2
	yZunT1S8SgVl5qYPj2H+dSYjK5qzLXrzwud9EHExD/ET3Cw2SCogykEAo1ayYozOcjyr7W5U9Jn
	7nEOtXQ8nXZ6JPPgWQYdoLKkTJJKMW+KC8H0yr2vXBy6AlfSh5rE1n7Zw89InyIlbrnv+VUnZVS
	473fgeLu1BIitqSa1TCD4Qm0n/PEykjo9oiyTr7ZCVb1Ruww2DgOL6mB7OMmmCbRmaa7k96Druu
	gUHdrqKoD6msWu/5opDeJZTQWGff7Mjr8A9X4YgYKygJeuh9UVAgyaXGGEXhi/t8ZFr5C/6LBco
	nEH/zBqOub56TKUsYPpH4Z19u5t1YU5RdemLmMljXe6xZv3N4nKgoulGA6dUvNhMynpxWdOXf9X
	8Vt/3YRc2DtGmlBaxPY3P2jUIHX5zt0v39Bw6yF+MMP/E7XMB8WYeHP6kHTLIWiSn/oeLLEqaSD
	r/nmrcFZRKjeYkXRctQRo8umf+00cHQ==
X-Received: by 2002:a05:7022:b1a2:10b0:1b7:76c3:b094 with SMTP id a92af1059eb24-1b8522513e3mr341802c88.3.1797358374561;
        Tue, 15 Dec 2026 10:12:54 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:54 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v4 1/9] HID: hid-msi: Queue the RGB work item on system_dfl_wq
Date: Tue, 15 Dec 2026 10:12:43 -0800
Message-ID: <20261215181251.742256-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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

