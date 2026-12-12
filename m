Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069920;
	b=2u40VCx5Y/8HniLRE1+G/ZkD9+izX6+sdfJ1W8z05qIcF1IPpv8xK5MDoUGOHtkkM7x1
	 8AkwrvmYBmZDT28aZQwqgZkEc3Y2vdlKT+Hf/QIxGhTteP9yb72l6cBHV/kRiCpffF04Q
	 3/cLYbjig4jegpA8wOkDut/hTlDiiEDT/if2kM5GuyQ6L5agl6tL1+yPOTpGfkKzHfIHv
	 lWmNoilH9uh7EDeq6MoBsZ0Qiwae9Jk00s6gB9pqDZXR1OIDf0pYm5KJkj0CfXJjuvDHq
	 8UORWrUtOSf2+HfoPfL1u+rKQFvaqZjfNDDQkqOZuXeZtBtSA/+SMSlG07zT3ELBEmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
	b=aJOpjbAKmAyn78+Y9H4jZKwf8MSil2ScOPozNyuMfISBpr8VwkPKWeR3BN5CDoZ8Kprb
	 03bW/sy6RHq4gMOsOLd1HskcstTGDqAkwTK6e4/FtJy2ceZ0q1Wsklevz5uIuLyami6M1
	 WJCGfVgZTQL0NVWLEtkoYADHOiUis0L5RFQIZ32avnqoTpq71Zm4CSPCW1hosQJH/DiiG
	 0QTtL4+A1zriGtR82MRCrY+hVXSCX01IQuH5+SyxnfFdv6RfH/IP3Rw+bfAdbdWGurjiZ
	 XyvI9BftGrjwVJF8yxpskBoLPkrxP9wXOyfALjq0isOKzHN3oRoGC9zuWFSTb2+6zCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5MvV++A;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EBB0606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EBB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z5MvV++A
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so578218eec.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:05:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069919; x=1797674719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=z5MvV++AWk51cg3jRWCDytOzfzT0mjjihLiUhn0IYe8MubEfBw2RYd8skINfyN4yaY
         pV36yK3bb2+zHf8lKCIqEPwCMEVPP0J6XdMOdBV02FmMFEJcoQ7ymqoxv0F7WZYidnZI
         in2i2va7DToUE+Tf3vaY1unHUJo996nLLCi6iyE2oEHyjdVslAeGq8mNjoTeK/S5p5y2
         uWdHf1N6YhzzvAKqqYS3A4KXzTVTekSyhgkcQEjHqnkqovFsBr8f3jPgOBPIfvgjMk4X
         xUHDF3b2fft+xyUl3wv7zIDs7H+1hDe2wGvawCED/M0UUBvxrHTORKG6aAn3XtH5F4bN
         rZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069919; x=1797674719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQSifGJ/jgQc+yQ7H1Mx9i/pfxUmSSMils5HtgLuUF8=;
        b=wBvDa91kLfuCI5uSr0aN/YxG1REacXUElSLAYibKjOkij1bU4QCzKesxa4rjGcpooY
         I++jXBNaVPrX7+Zglkfx492Yeke6ptwCG6o4RZ2Bvcjgw+KttlsZZNUMroCBtApcJNSU
         kM3KXOGU7Fs84E+2NhVqYOdf8MUnjB7h2bm+XcvUyMx3KInY8WuQByS3pzO2f9+0WiNJ
         v+h4gFouht317t4Rol1EvCKy48P5mk+NY5lUuEhiLxrAqBBD1D9PsCgMlJzfpmlpSxOI
         4fv52DKYIIFORva2XKs9MwZeH52xFrI4yih0HQ9Sz7a0HFdeio9VTT9+h/CDGSZ0q+sV
         DMKQ==
X-Forwarded-Encrypted: i=1; AL+hErHp2wQNdl3ulvY+DX8SOipl6rr4HKZSs4aXzN5Oxy8eKl7RjBcumwexDEG9tZLonRzlT+HbP4deycZurg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/PncHW/N2klkrLq3HS6JrBj1l01a4PgycgJpfXCQvET9xE1GJd
	Wa+niiEqWPdr73eMolNT4NlvYhsnA2TH6xi4arjK4aKIlsxBDOhkEqEg
X-Gm-Gg: AZFdTZdY4VI1BWQ/G8uSTqpmMCRN/1KRl5T9qoCkY7/CdATSNJDoQEah4wvpXB43EmC
	y/H4nRMAPia+x+8/QuxXhgD+QcGe0CLnnGhnSN91yeina65zXrBU8GaW14T/VZmC8zNuPuDDbC7
	70690P/TBnaEOf7moiU0ntoe6G6fKchuRoLeM8iauEyyOWH3dDUN26+L7eMULr9m19B9UM9W5fD
	ALXIYxoYdos0KVc/8TlH8tOJ7hqO8z4XQTtObzY/0mFn5Gq+8SsgHMClfdNA208p1OP8I2BEhU8
	n81re4DNZBN4KAecTw6J4t0XGC/DS9Qas4qugLNf7WjuOhWltzKGBzzGw6S8TH8XcjSZITofRiy
	dpeW/xUGx6h+RkcxwgSy/cuA/7cf7zbi5HhDBE4Log3hhcuWHQfxWYm5V9O0KLneapxMvondEz0
	+vRhhauA20A8Ia7VKVRZ6IFvwAq48f/2aTGIKo8bZ9G4fdh+BLg4XU4z8aqXJ5oq89GvU4Oykhg
	ADFCKcR+rosVOqcC8wcKkhJVtLu61kbh3UqC02WdPPmit9zYC5mzKz1mBMrlD/7J9aG2GIOpLrZ
	IQKeNDzbW7nsMdW8K4NnKAQ9peL3KJciAkpwG5jVcEav6ASxDDKVjnPmciaL8XoBema/Mg+10uA
	t3Mt62Bi4N3fJcyVKso/ncGNPBNQXEtojzNI6kpH1fc8iWbGmXDhDPR54N/OV3EPiFp/4LtBsD1
	XxWHIzOMSUl76bCHDwrFk=
X-Received: by 2002:a05:7022:b15e:10b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b621b86ebcmr917565c88.17.1797069919154;
        Sat, 12 Dec 2026 02:05:19 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:17 -0800 (PST)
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
Subject: [PATCH 14/30] ALSA: es1938: remove gameport support
Date: Sat, 12 Dec 2026 02:02:19 -0800
Message-ID: <20261212100235.42454-15-enelsonmoore@gmail.com>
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
it from the es1938 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/es1938.c | 52 ++--------------------------------------------
 1 file changed, 2 insertions(+), 50 deletions(-)

diff --git a/sound/pci/es1938.c b/sound/pci/es1938.c
index a612368fd0b1..ec6af45102f5 100644
--- a/sound/pci/es1938.c
+++ b/sound/pci/es1938.c
@@ -36,7 +36,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
@@ -53,10 +52,6 @@ MODULE_AUTHOR("Jaromir Koutek <miri@punknet.cz>");
 MODULE_DESCRIPTION("ESS Solo-1");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -181,7 +176,6 @@ struct es1938 {
 	unsigned long sb_port;
 	unsigned long vc_port;
 	unsigned long mpu_port;
-	unsigned long game_port;
 	unsigned long ddma_port;
 
 	unsigned char irqmask;
@@ -213,9 +207,6 @@ struct es1938 {
 	spinlock_t mixer_lock;
         struct snd_info_entry *proc_entry;
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 	unsigned char saved_regs[SAVED_REG_SIZE];
 };
 
@@ -1452,40 +1443,6 @@ static int es1938_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(es1938_pm, es1938_suspend, es1938_resume);
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_es1938_create_gameport(struct es1938 *chip)
-{
-	struct gameport *gp;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ES1938");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = chip->game_port;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_es1938_free_gameport(struct es1938 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_es1938_create_gameport(struct es1938 *chip) { return -ENOSYS; }
-static inline void snd_es1938_free_gameport(struct es1938 *chip) { }
-#endif /* SUPPORT_JOYSTICK */
-
 static void snd_es1938_free(struct snd_card *card)
 {
 	struct es1938 *chip = card->private_data;
@@ -1495,8 +1452,6 @@ static void snd_es1938_free(struct snd_card *card)
 	if (chip->rmidi)
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0);
 
-	snd_es1938_free_gameport(chip);
-
 	if (chip->irq >= 0)
 		free_irq(chip->irq, chip);
 }
@@ -1530,7 +1485,6 @@ static int snd_es1938_create(struct snd_card *card,
 	chip->sb_port = pci_resource_start(pci, 1);
 	chip->vc_port = pci_resource_start(pci, 2);
 	chip->mpu_port = pci_resource_start(pci, 3);
-	chip->game_port = pci_resource_start(pci, 4);
 	/* still use non-managed irq handler as it's re-acquired at PM resume */
 	if (request_irq(pci->irq, snd_es1938_interrupt, IRQF_SHARED,
 			KBUILD_MODNAME, chip)) {
@@ -1541,8 +1495,8 @@ static int snd_es1938_create(struct snd_card *card,
 	card->sync_irq = chip->irq;
 	card->private_free = snd_es1938_free;
 	dev_dbg(card->dev,
-		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx, game: 0x%lx\n",
-		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port, chip->game_port);
+		"create: io: 0x%lx, sb: 0x%lx, vc: 0x%lx, mpu: 0x%lx\n",
+		   chip->io_port, chip->sb_port, chip->vc_port, chip->mpu_port);
 
 	chip->ddma_port = chip->vc_port + 0x00;		/* fix from Thomas Sailer */
 
@@ -1752,8 +1706,6 @@ static int snd_es1938_probe(struct pci_dev *pci,
 		snd_es1938_mixer_bits(chip, ESSSB_IREG_MPU401CONTROL, 0x40, 0x40);
 	}
 
-	snd_es1938_create_gameport(chip);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0

