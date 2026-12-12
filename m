Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069997;
	b=HmvqMPrhNgILskExAlz81yt69lQ8nckX5kDcSnYrUsGyv9/0gLxwzud8/iR7hG3l7ItL
	 dUr2FTCq7r+/k2SLYcYHH1vig5O9TSBoJbuvQvOVRMlEbhhFVArSQBHB03Gr/k4YdILVO
	 eHXfSsppWIxT2q5iquyLcxH8iqHLrIkHqIergM89sEA166nSuW54wN1T5gDKY4vD8mbw2
	 Zjk9quHaPw8XB5cxtb328PLPvZ8v/brIRxjaDjmHAehGrW7RUzfCez812XqJDqUBrX9b6
	 IER55lbKiAIIhYkdXExIMg1aM25IkFa5VP10ACV5IvTup78TxEv5aRSptvNFfxr1/4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
	b=semr91WWsogCOgkqYHUaiKgdetS6CJJtTOhDzNG0WpjVMd6rsq3eaj0dVD8HJ6ulpuo/
	 iAAZne6yz5fdqKPUI7as1CXuEhLM+kh03bm1eMnZE8LlJWKxwdDx48uy+Ifp9zA98CcOr
	 P6sQ6ytglE16JPsE33hXZ44DeiuS9A9QUmLgZ7bo3jiYiLvIqbcTMSckg5e34mtDlT+Yn
	 6zhdGNpg6zcaRD2ZaGubJuGCO9bYjJdFYoFIkRbBUw7eCCUbzTOQAB14rLpR5R2uyC5VV
	 HusPW7MSqLk2Wg7IyBmsqNPqAyLSxk0Ja7ag3LkFav7ERBC31Oj3EgyDyFFG1Qco3og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD77606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFWAl0J8
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so155408eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069996; x=1797674796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=KFWAl0J84QCjbm4m7HHUIhUq1qHESDgGyCz+wYB/Pqt3KH7sOoeuXhXy6oOA0dc02k
         zzppvNbjuU66HkZQmcQMaqalKRCmUoPSc1GEC7wBniiY4QOdXHa9JjZ5k4s7Ll3xcLzB
         jesGr36bfIZW4QXyA8ivlIoJb9JmkJR3turpb0LiSMrjLt+c40D7FIaOF44V4jyHgH5x
         2Bw32o/dyNiNQZI5eIP+7xqDJBIXEfrfSzE2/y1cy1GYnQ0Leg6mMXaksyMiP9a9S0kM
         tOWVRW7g7MYbEdQN+Z8OCggfiRwKnlh/HSvNwMAqvtyK5Y2FapjGj94iFqb3qDQY5388
         MaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069996; x=1797674796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WxXAqrtOjis1BULD65V11X/e0bGsHctYar/6VByySrI=;
        b=tH9ps3SgTfxva5uUb1C8nh/1w6HKZ6gdMUt6LPJ/194dkynEAyowE67WmBzqjIcoBS
         tzmi5baQWrme9SN/1d+GWRYf5TXtKy2+J1j5H2RKNWY11Ojcp9FIgp0ifIaLeq8hnDGJ
         dqboXjkavbyIyN3tlqrEJGr5FYftSwaG0iw/z9SffOLZheHwAFCu7lUfcGxGOvxmuv7N
         2sDNSZaZj0hFhMA/kxYRz1IrtEKYidErFL62GgoAeqKYyS7umol3M5aPbF069vZgPSHq
         nbVUQikovr8zY4q3G8FyTTtDXG11nAP7pIsPnDwrR7IARHoz/hcprqiAbHzvmbNZzT3e
         Kynw==
X-Forwarded-Encrypted: i=1; AL+hErF3YJC5Q167a6jJKCAAZ687F2b8yUPUFPw4XfdTl/BwymMaguUeSrRglfGbFOfXL8c2RE1Kesoc0Eqxmg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJfuOewJZt9TzwJLHpY7Xi/8uXXCkrsmlWBiD+vndGNLkh+vUg
	im3I9eGL8bDzRJObeKxYOqaEAnuD5K+ziDoijsJjkpEsJtn3KSnSJQOr
X-Gm-Gg: AZFdTZd2LwRQdWY0HIVykfMshswrMhs77lP0piCQiNgl7bKJIMdWCwrdEaZQr58lhGz
	XPTHn7FoTtk9Vr4T37MObl93YchZ9E5ZktYSgZADTnH3KjjJ4SC8mA9vEiWiuZU3MYPMi/oortc
	Ykq4c2DEnR5yPewc6OE8EAQnNmIjM8aaphRDTIS8UtK+VQD1V79HQbfLXiSfFt2yGeovjvVR2mf
	HBMt78lGkhofBVnetT3GQ3cBAQcX5PJ7IWhz6Q5h17E/23Eybo0KZWg4w/O1BimXoOgsDUU0lRK
	NJqw72/LRzLInpEG693Ltj8ls+/ypvPkuMIXqgAC23/UDG1HBuluy+i88XJ3S2VPc1nWBwWm5Ac
	CexHap3u3MRqMbeWT+zHTwhnGL8UQnDL08LQrF2BzpgteiGN5XtD7sH6bzfeNFft2cnj1kWntWU
	zcqgTpeWzkXerLXRRavCrFgpyC2TtrQLT7nmVh6AyvXVUZSnVna9Q5uzqEmARaNKd9FJ+Wmm2/0
	q+H4yUk7EsJ1t/7kxaT/JWd09qsjbWKcnXq+yvFwG2ABSt1cvQjDq3UF+MT3wzX1OIpnkTOv87N
	WphHOsNoDdOgIMi7Z5mh2cACML5KSph2MZERrMX6jBtYrEvx2tZKaGi4h/0Z6k9nqE2Ey56Uq1M
	Qv66RG2wjXmMfuNF8Aa4/1dhoN9VO3ZE81bq5CvLqAecVUzRM1bU1jKooOPErdEvWDxJETidD5s
	l6pPklzSRgXDLhAjWbraQ=
X-Received: by 2002:a05:7300:b584:b0:386:c6f9:b56d with SMTP id 5a478bee46e88-389f6341b3bmr1525547eec.16.1797069995806;
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:35 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	=?UTF-8?q?C=C3=A1ssio=20Gabriel?= <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr,
	linux-parisc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>,
	Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 23/30] ALSA: sscape: remove gameport support
Date: Sat, 12 Dec 2026 02:02:28 -0800
Message-ID: <20261212100235.42454-24-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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

The gameport is an ISA-era analog controller/joystick port which last
appeared on sound cards in the early 2000s. Its analog nature causes
issues with accuracy and calibration which were bothersome even in its
heyday, and it is unlikely that many people are choosing to use it over
a modern controller. Furthermore, gameport to USB adapters are
available which do not require specialized drivers.

As part of removing gameport support entirely from the kernel, remove
it from the sscape sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sscape.c                         | 10 +---------
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index a18f496a782f..920443d1cf2b 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -2020,8 +2020,6 @@ dma
     DMA # (PnP setup)
 dma2
     2nd DMA # (PnP setup, -1 to disable)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sscape.c b/sound/isa/sscape.c
index 9b615b588cdf..500e1eecf9fb 100644
--- a/sound/isa/sscape.c
+++ b/sound/isa/sscape.c
@@ -41,7 +41,6 @@ static int irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
 static int dma2[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;
-static bool joystick[SNDRV_CARDS];
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index number for SoundScape soundcard");
@@ -67,9 +66,6 @@ MODULE_PARM_DESC(dma, "DMA # for SoundScape driver.");
 module_param_hw_array(dma2, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma2, "DMA2 # for SoundScape driver.");
 
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
-
 #ifdef CONFIG_PNP
 static int isa_registered __ro_after_init;
 static int pnp_registered __ro_after_init;
@@ -143,7 +139,6 @@ struct soundscape {
 	struct snd_wss *chip;
 
 	unsigned char midi_vol;
-	bool joystick;
 	bool midi_enabled;
 	struct device *dev;
 };
@@ -168,7 +163,6 @@ static void sscape_store_settings(struct soundscape *sscape, int dev)
 	sscape->mpu_irq = mpu_irq[dev];
 	sscape->dma1 = dma[dev];
 	sscape->dma2 = dma2[dev];
-	sscape->joystick = joystick[dev];
 }
 
 /*
@@ -706,7 +700,7 @@ static unsigned get_irq_config(int sscape_type, int irq)
 
 /*
  * Program the SoundScape's board-specific routing and enable the
- * codec path using the resolved IRQ, DMA and joystick settings.
+ * codec path using the resolved IRQ and DMA settings.
  */
 static int sscape_configure_board(struct soundscape *sscape)
 {
@@ -740,8 +734,6 @@ static int sscape_configure_board(struct soundscape *sscape)
 
 		mpu_irq_cfg |= mpu_irq_cfg << 2;
 		val = sscape_read_unsafe(sscape->io_base, GA_HMCTL_REG) & 0xf7;
-		if (sscape->joystick)
-			val |= 0x08;
 		sscape_write_unsafe(sscape->io_base, GA_HMCTL_REG, val | 0xd0);
 		sscape_write_unsafe(sscape->io_base, GA_INTCFG_REG,
 				    0xf0 | mpu_irq_cfg);
-- 
2.43.0

