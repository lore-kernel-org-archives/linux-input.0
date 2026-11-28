Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795908330;
	b=Y7NVV0FFTwjIEuEnDNzUAfvWzBGYN2X9wzer/6uUv6Zq8ea2BOeu5H4zUsB93QM7pg9N
	 ONezvLdzRdSuXIO7P76p9Qvi6fzXoq1/7Mz/8trk5Z3f7zSqPP4orEdEScCseA5X8V4L/
	 9NG5VrHSXJg+Zodit+k5NFKknXCCYc4LY7LusQ3vxeeK4PEXb4C3jFO61tE/Mt1OokhPe
	 9gd8MkJ4mMPhKcYYzwQTHLtwaA+2flEIs7xdNwqhVD+9NSLDGAK85Xf8inkGTpGvZVKL9
	 oLXA0W/w778ZgT4aJhgOLv1SZBf1I7h+bxAJd41YLj8pHTuSasNPcyXI690aTKeTMFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
	b=eB25Q40u28ixBs6A8/8Gtrl32/AmH0zc8SLgVv2tIv7FN8JJ6b0XYM3NnE1ATuFNGPOa
	 HvoEEcE8s6WhUkG6ADbgXq0lwKoA2dGAeUS5Irfm/AG73g8TqZ31H0ea48xOCGWxl0yuL
	 V5kymYrGSEBqTuZ/7f0z45VRtOVuNWcDdOEoRgBC6X2j9ihmOKGy2Be7hbdIzuQXeirrM
	 ZsswZWQoKkMvYrInrtE2jZpMYIugr3iKdbhR5ejPObPcnj/Ty+mKQpLUWBr8tM+xbmOD7
	 FYtwqBYYcisGD43Yq0935WGVy9rfPeKxTSh2CNrQYzFdS1TAuHfqX1040/T9WX+qe3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmd4N2qA;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54095606A321
	for <linux-input@vger.kernel.org>; Sat, 28 Nov 2026 23:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54095606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jmd4N2qA
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-14394530ec6so3591176c88.1
        for <linux-input@vger.kernel.org>; Sat, 28 Nov 2026 15:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908329; x=1796513129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=jmd4N2qAqtn39Iqg7Hu7ugX/hoH3rkAGGS7Y1ULsxgTlNP6C2xcgh4cQsjzbkh11t6
         4P8CZuc+OT1jKBOZqodOnspLiX8fnl7eMNj40nNf8tGTNQHaZfCI35xg+0YheQ2wTk1m
         ElR9H+wPJFo8QTgNPbCNFARhbzWuH3HRYLkW+CFXO1+4ILM2VKw/engxNuDtY/sApq66
         MqGBXxdc9j+kEEIFdCcCiWIVjckuULTJpnqQHsW1JNotuta1ED0S84mO/lEZjJHVnlGJ
         /tEdm1ZWXbF7k60V13DriW0uUZtWJOGUOrcC9HI5yACU7PQlQ8O9xDA1Dc0otLXzNKCT
         jdsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908329; x=1796513129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OaHiVX5GbX80MznGFoAM1EQ7Tj1gEPGMH1RCsSNRz0o=;
        b=l0bz1kQU6ge901BCivxBUh0U/5M2K9RBFxsnbQHEfxq5zjmxfXr61FQhGK7ChbG+rR
         EZlTUqN7IY1ia1BTIG0PNowzhKSX9GUrc9mS7jup++hwUHmP8+mxTWFL7/R2HoxVcCie
         PDg9FGMItHhAU6XYLjVK8JkktwovSVsEHbUUyLMIxdTAmhwG9waULjr/SXVLp/KAeDP8
         io1atYTOa3RwjqAkdBl06dZXVSK9/9y7aM1oM/u3NcxXWkGi4q3T1/l1Fh+psTIAxamn
         oF00nxjnlcxkZlJtRe5rJTUPXLYc8D04NRYcw1T+nlKSPvqif0v3NtWb6GhT5TMu+UON
         0UQA==
X-Forwarded-Encrypted: i=1; AL+hErFHGi3C7pFJgSZNs++86jxLNIN1xA7WXb6EyxRYGH4u/0YzQg93fHdKqlozraOwZYuK/4YYU4dJ69qrbg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9FH4c2DiSeOeiI7j8vcQQ0XiEHelzhdBxoXr8WY56FrQHaNW37
	T0DTu7RNzWyL358X3SPwuO/FdxDa0881WQbKHO6tzFa3jPUHU69JN+zZ
X-Gm-Gg: AZFdTZeDah37+q7rc5js+ZH2y9WYdtSvuvq6RuJZZy00qQ0ZhYHw0ewC1mkZcbb2BCw
	78syngsV47fitik1xw//C/0MvJ+BPmH897Ip8VOC4e6IR6VTlty/3PVgIW6GtQ1lpbWzIes5C0Z
	GrzMiJ3ltxfsp+7SDwzOhc5CehIW+PpDDNo94HcVQQpzRKxs8MUyoaP26FxXrTGJhq2pZb3u/5y
	SwkBZyoUYvhjwF95XySBi4Ot2Ha8QgzH+LsYlq+UJ6wPjpGSo9bTsbfhNEWmi7PHg3j/QGLP3Vq
	lA3HJaARoT3CRd3HCuK+rBwGqf7YLFANmybJY9m5VfVwNcs2+LkBGTLcQf9i4MMuZURzCKkFj5e
	Z/WCY5UAmhayabDXsoVl9z1bnmKJ8kBTpCIXzDJGJvdcdyJxodP8vwghSaGqWFQPPsa1qDb79sr
	9RTbd2g6ZMtRDFvuq0BJRxvSLbImvXggfCZcKsxoto1TT5BTxI1Ut4byRl5T9YjR2WWYoKjkj/D
	D9y7MNcYnyd6rDvDdUFdg6BlHISZdLB7oTXolRnIU6rfQEn8ZCQKg5ZgJWiJUE8jlNOzV5b1Wdm
	lyDr+O5jQPDCXRV4mTxVVaCnc5dN+wpQ5giV+8S5LobNdHR34TGGObZ6JOmtxkUO
X-Received: by 2002:a05:7023:b18:b0:168:3243:c937 with SMTP id a92af1059eb24-1b5568bcb9amr34237563c88.16.1795908329304;
        Sat, 28 Nov 2026 15:25:29 -0800 (PST)
Received: from prasanth.alps.lineo.co.jp (vpn1.lineo.co.jp. [203.141.200.204])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm77413157c88.6.2026.11.28.15.25.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:25:28 -0800 (PST)
From: Prasanth R <ragaprasanth@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Frank Li <Frank.Li@nxp.com>,
	Marco Felsch <m.felsch@pengutronix.de>,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Prasanth R <ragaprasanth@gmail.com>
Subject: [PATCH] PM: wakeirq: Clear driver wake IRQs on unbind
Date: Sun, 29 Nov 2026 08:25:09 +0900
Message-Id: <20261128232509.3175087-1-ragaprasanth@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
References: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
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

A wake IRQ set up by a driver with dev_pm_set_wake_irq() or
dev_pm_set_dedicated_wake_irq() stays attached to the device after the
driver is unbound, unless the driver or its bus clears it. Many drivers
don't, and unlike the I2C core, the platform and SPI buses don't either.
When the driver is bound again, dev_pm_set_wake_irq() warns "wake irq
already initialized" and returns -EEXIST. The same happens when probe
fails after setting the wake IRQ, for example with -EPROBE_DEFER.

Mark a wake IRQ that is set while a driver is bound, and clear it in
device_unbind_cleanup(), which runs on unbind and after a failed probe.
Wake IRQs set up without a driver, like the PCI WAKE# IRQ set when the
device is registered, stay in place.

Drivers and buses that already clear the wake IRQ, directly or with
devm_pm_set_wake_irq(), are not affected: it is gone by then.

Tested on an i.MX6Q SABRE-SD: the snvs RTC and power key drivers can be
unbound and bound again through sysfs without changes to the drivers.

Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp
Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
---
Dmitry suggested doing this in the driver core instead of in each
driver [1].

- It fixes rebinding of the platform and SPI drivers in [1], for
  example rtc-snvs and snvs_pwrkey, which I tested.
- Only wake IRQs set while a driver is bound are cleared. The PCI
  WAKE# IRQ, set in pci_device_add(), is kept.
- I checked all 64 callers of the wake IRQ setters. None sets a wake
  IRQ on another device that has its own driver.
- Wakeup sources from device_init_wakeup() are not changed. Drivers
  that check its return value, like rtc-atcrtc100, still need
  devm_device_init_wakeup() to bind again.

I'm holding v2 of [1] until this is decided.

[1] https://lore.kernel.org/r/20261125072026.2997493-1-prasanth.r@lineo.co.jp

I used an AI assistant (Claude) to find this and write the change.

 drivers/base/dd.c            |  1 +
 drivers/base/power/power.h   |  3 +++
 drivers/base/power/wakeirq.c | 22 +++++++++++++++++++++-
 3 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/base/dd.c b/drivers/base/dd.c
index 521232519..06ebe7ee8 100644
--- a/drivers/base/dd.c
+++ b/drivers/base/dd.c
@@ -596,6 +596,7 @@ static void device_unbind_cleanup(struct device *dev)
 	if (dev->driver->p_cb.post_unbind_rust)
 		dev->driver->p_cb.post_unbind_rust(dev);
 	devres_release_all(dev);
+	dev_pm_clear_driver_wake_irq(dev);
 	arch_teardown_dma_ops(dev);
 	kfree(dev->dma_range_map);
 	dev->dma_range_map = NULL;
diff --git a/drivers/base/power/power.h b/drivers/base/power/power.h
index 8823aceea..e8b7611ec 100644
--- a/drivers/base/power/power.h
+++ b/drivers/base/power/power.h
@@ -30,6 +30,7 @@ extern u64 pm_runtime_active_time(struct device *dev);
 					 WAKE_IRQ_DEDICATED_MANAGED | \
 					 WAKE_IRQ_DEDICATED_REVERSE)
 #define WAKE_IRQ_DEDICATED_ENABLED	BIT(3)
+#define WAKE_IRQ_DRIVER_BOUND		BIT(4)
 
 struct wake_irq {
 	struct device *dev;
@@ -44,6 +45,7 @@ extern void dev_pm_enable_wake_irq_check(struct device *dev,
 					 bool can_change_status);
 extern void dev_pm_disable_wake_irq_check(struct device *dev, bool cond_disable);
 extern void dev_pm_enable_wake_irq_complete(struct device *dev);
+void dev_pm_clear_driver_wake_irq(struct device *dev);
 
 #ifdef CONFIG_PM_SLEEP
 
@@ -90,6 +92,7 @@ static inline void pm_runtime_early_init(struct device *dev)
 static inline void pm_runtime_init(struct device *dev) {}
 static inline void pm_runtime_reinit(struct device *dev) {}
 static inline void pm_runtime_remove(struct device *dev) {}
+static inline void dev_pm_clear_driver_wake_irq(struct device *dev) {}
 
 static inline int dpm_sysfs_add(struct device *dev) { return 0; }
 static inline void dpm_sysfs_remove(struct device *dev) {}
diff --git a/drivers/base/power/wakeirq.c b/drivers/base/power/wakeirq.c
index ad23f0fa5..6280c007c 100644
--- a/drivers/base/power/wakeirq.c
+++ b/drivers/base/power/wakeirq.c
@@ -30,6 +30,10 @@ static int dev_pm_attach_wake_irq(struct device *dev, struct wake_irq *wirq)
 		return -EEXIST;
 	}
 
+	/* The driver core clears this wake IRQ when the driver goes away */
+	if (dev->driver)
+		wirq->status |= WAKE_IRQ_DRIVER_BOUND;
+
 	dev->power.wakeirq = wirq;
 	device_wakeup_attach_irq(dev, wirq);
 
@@ -106,6 +110,22 @@ void dev_pm_clear_wake_irq(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(dev_pm_clear_wake_irq);
 
+/**
+ * dev_pm_clear_driver_wake_irq - Clear a wake IRQ set while a driver was bound
+ * @dev: Device entry
+ *
+ * Called by the driver core after a driver is unbound or fails to probe.
+ * Wake IRQs set up without a driver, for example by the bus when the device
+ * is registered, stay in place.
+ */
+void dev_pm_clear_driver_wake_irq(struct device *dev)
+{
+	struct wake_irq *wirq = dev->power.wakeirq;
+
+	if (wirq && (wirq->status & WAKE_IRQ_DRIVER_BOUND))
+		dev_pm_clear_wake_irq(dev);
+}
+
 static void devm_pm_clear_wake_irq(void *dev)
 {
 	dev_pm_clear_wake_irq(dev);
@@ -209,7 +229,7 @@ static int __dev_pm_set_dedicated_wake_irq(struct device *dev, int irq, unsigned
 	if (err)
 		goto err_free_irq;
 
-	wirq->status = WAKE_IRQ_DEDICATED_ALLOCATED | flag;
+	wirq->status |= WAKE_IRQ_DEDICATED_ALLOCATED | flag;
 
 	return err;
 
-- 
2.43.0

