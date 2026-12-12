Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069804;
	b=p/nd23R4GcO4ZZw7ew/c80Nm8Ef+L+YbLNuuyTr1VzQT4ukn/EDyAeHrq0/lhX3QKuzQ
	 cTR4CXb/pQP9P2/AQY4CLhMzrBaKl9zweAvdHCy7TFtRg4xFL6dDtIXA/onq6WFvBgvZ/
	 kN4akSwgrf3Tx410IDra2MvpvbFII2oNwuTYIUISCcafQ6Dg2ffxGWbISPi2eBxuG3GHL
	 XJAn6xwsI/GBrZbLhNr3yIoS4digm1+mQwjIGoH/S2o+l02fZ4HcyCQyO8+80K2UQcHWW
	 yNgO9vIwO7YdDnbf99enueA1IYs8/oFUKMuQyq+9VrFsKbgHhYwHXtyX2xpsAgz1HCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eS+N1GPkBNxL1vxFwEFhEcyjzXvsgltwwB8wwvA5ISE=;
	b=0pC0oWk8iyxB49e3lk4KC94kXH1Uw0zOHpnfKqomE2z3RfG5hjTcoHmzP0i3Ts88Khye
	 W8DZ+rs7D2L45L7skAv7gE1QsZfrGeQNt3GnHwwMI4gUHvMZniZtfNNfxupJ6r4VlAJbE
	 3BU3j/Fh4PQCu7/j7kO5tY1q4p5bD5JI1ZAYoGtBZi6FOnejU6r3WXjiob+LuXGh1havj
	 QNguf0xVYqbUMRJ81s+laknDE0EEg2IXncckMrQkeKA82avPJM+M7qwq/zKAKJTtLQQsG
	 p8mkpP0aLZiLafSMMuo8qZcdasUJGPUdiSAU65VwRX9CYIbjakC1VXuC5hE/AJcnSFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DO6LkXoS;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABDD606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABDD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DO6LkXoS
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso346300c88.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069802; x=1797674602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eS+N1GPkBNxL1vxFwEFhEcyjzXvsgltwwB8wwvA5ISE=;
        b=DO6LkXoSbRCm2RUw5dtL/qRIHJEAxeRqzBOq7bEQUU1/R6zkTuJmIHAqFUEfoBuu10
         n81ip0Ky/YHdAolQ/Rf0jHHX31wVZ2V3tW8OQxOS3q1Y5nQBlzPMHgOikDe3CBI34U/M
         92HLp2NeQCH5xqQg7diUYohLIVaAl/DZEGivE0B3kS0XmRWBbfA9/7sWGroqFGHkeCMf
         BBZl8F7Y5MPEX15chuPYcD7oOTOg9Mdpvx3/iT0GpZ/8ULmXKN21Zvtzu1ZoTb54tTqD
         mBFYUr2ACg//dm5Ovku3BrsIGO3KNxRbi0bsG81FHJQFVNhkI6dcKgmctWKX7Edv6MNq
         wmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069802; x=1797674602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eS+N1GPkBNxL1vxFwEFhEcyjzXvsgltwwB8wwvA5ISE=;
        b=SG1ziT4Ig7cp8OGKmD2WCXH8FC556iJInushDzSaKL7ldNZl53MPeXFDnj5XF0temv
         Htk996HAu2frjtc75/N/nQzY5stWe9v5RaKPTBokXjysXc9EsynCR2qlyF8u4Hic+XNj
         cT/vKhukliFZPCXx+Pwn2ZVhnxEksvDpBVeDih8VjZf9uT9gpzR7VvQK55rBQsnEqG6K
         0FR1D554MvInMz2AhtSRobE18uF81gc5dVCfKFR/9nqWKCyAeO9/dh83OUqbgCIfMH8g
         scUxSXYE9+N9ZnF0aNM1Uo5azYi1QhsisbTLgQHFlcqlTlVcAhKZxNqNBF770cO4z2EF
         AWNQ==
X-Forwarded-Encrypted: i=1; AL+hErE5sV5tNyJDzKeuTw1kEXiBbXOpcG4o2pfZwDrUPVkSslaE/wwD/skoGIslVPX/xre+Bu3/tu4tDqXXAA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tFWWgivKIidO0KIyilyp005w5w5kByvbVl55Gs8pQ4EdUwE3B
	apO9/zHXjofNqAw0Ji+pgtivBL3xOcmS1Kfipd1sv4yWppc/RblW/gIV
X-Gm-Gg: AZFdTZcoo1mSh9Y8/VJkOTSTB3d/vYRs5Hxtoj0tPGfMk4Vac585mpfoU5lr2Ld2o0G
	FKu+w+oFnoKRuj8Sfc3AD0QXCyz0+eXMfWtBKw1fW3ZqR9XtpSBYS7bbOBYw2lOd1L2jETdLnsp
	6nNPkWuVOOF1OdWCTYFv9/5jm9wowbU8InGtWkFZDTaW49AFGUt1MH13JjxcaTJZeeVYvhEFV+U
	i0beu0igXfo2q1JTV+bX2I6S+ORMvRcK2WSQLVmXyNv62gtF6l0icmlBCh3q/ym9skjK5TwFYn9
	WhjseRYfBcZ/0wJS9ywcHCQiUK+HMQrF1PT+9Bc7FUByUWZ+iF/utHbaamYSUPJWq9kmzo7te7e
	4JDKSYUwxDEbzARuMkXF/UVPNnNNVZYZ8+Daa8+zCcP5B1S5xDbhCCgitb6q8OMXcQSiBYUg0YA
	ze18gRlPWtS9IgQy5BDblGYWhfECtkIx2DtIHcNnOYIAZb+BxQNCw896aSNcrKpgtUbv4a0bmKR
	TibRprGefeon7ZkY8NMRxtTJ1RVu/i5Vd3SOnD+hQK/A6iWZW0G67yhXJiWn1DZ+5FpYKACMjlo
	h5YBmIkT8VkXAaGbScCZzTNdvdo7hV0onoweGFq2rRmPXaNbgjkXT3iTC/YK/pbFOT+XvudP5eS
	g6g4tdKckIt+aTHWYeZBAUePxUiTZNJkk9tU27cn9yUHTG/mwplsNp8kwQS7jsov1gVuFXOuDyc
	s6P/y18C/PFAq6cwfe9+6opMu68xWAyKwdv8xQUX1z
X-Received: by 2002:a05:7022:b15f:20b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1b621a3958bmr886286c88.1.1797069802298;
        Sat, 12 Dec 2026 02:03:22 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:21 -0800 (PST)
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
Subject: [PATCH 03/30] ALSA: als4000: remove gameport support
Date: Sat, 12 Dec 2026 02:02:08 -0800
Message-ID: <20261212100235.42454-4-enelsonmoore@gmail.com>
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
it from the als4000 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  4 -
 sound/pci/als4000.c                        | 93 +---------------------
 2 files changed, 2 insertions(+), 95 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 6a0af5423e40..bcc93e77c696 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -256,10 +256,6 @@ Module snd-als4000
 
 Module for sound cards based on Avance Logic ALS4000 PCI chip.
 
-joystick_port
-    port # for legacy joystick support;
-    0 = disabled (default), 1 = auto-detect
-    
 This module supports multiple cards, autoprobe and PnP.
 
 The power-management is supported.
diff --git a/sound/pci/als4000.c b/sound/pci/als4000.c
index 12bb868fb9ce..6d3c5d75fe70 100644
--- a/sound/pci/als4000.c
+++ b/sound/pci/als4000.c
@@ -47,14 +47,12 @@
  * - value -> some port 0x0c0d
  *
  * ToDo:
- * - by default, don't enable legacy game and use PCI game I/O
  * - power management? (card can do voice wakeup according to datasheet!!)
  */
 
 #include <linux/io.h>
 #include <linux/init.h>
 #include <linux/pci.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <sound/core.h>
@@ -69,16 +67,9 @@ MODULE_AUTHOR("Bart Hartgers <bart@etpmod.phys.tue.nl>, Andreas Mohr");
 MODULE_DESCRIPTION("Avance Logic ALS4000");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
-#ifdef SUPPORT_JOYSTICK
-static int joystick_port[SNDRV_CARDS];
-#endif
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for ALS4000 soundcard.");
@@ -86,19 +77,12 @@ module_param_array(id, charp, NULL, 0444);
 MODULE_PARM_DESC(id, "ID string for ALS4000 soundcard.");
 module_param_array(enable, bool, NULL, 0444);
 MODULE_PARM_DESC(enable, "Enable ALS4000 soundcard.");
-#ifdef SUPPORT_JOYSTICK
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address for ALS4000 soundcard. (0 = disabled)");
-#endif
 
 struct snd_card_als4000 {
 	/* most frequent access first */
 	unsigned long iobase;
 	struct pci_dev *pci;
 	struct snd_sb *chip;
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_als4000_ids[] = {
@@ -678,8 +662,7 @@ static int snd_als4000_pcm(struct snd_sb *chip, int device)
 static void snd_als4000_set_addr(unsigned long iobase,
 					unsigned int sb_io,
 					unsigned int mpu_io,
-					unsigned int opl_io,
-					unsigned int game_io)
+					unsigned int opl_io)
 {
 	u32 cfg1 = 0;
 	u32 cfg2 = 0;
@@ -688,8 +671,6 @@ static void snd_als4000_set_addr(unsigned long iobase,
 		cfg2 |= (mpu_io | 1) << 16;
 	if (sb_io > 0)
 		cfg2 |= (sb_io | 1);
-	if (game_io > 0)
-		cfg1 |= (game_io | 1) << 16;
 	if (opl_io > 0)
 		cfg1 |= (opl_io | 1);
 	snd_als4k_gcr_write_addr(iobase, ALS4K_GCRA8_LEGACY_CFG1, cfg1);
@@ -726,67 +707,6 @@ static void snd_als4000_configure(struct snd_sb *chip)
 		(snd_als4k_gcr_read(chip, ALS4K_GCR99_DMA_EMULATION_CTRL) & ~0x07) | 0x04);
 }
 
-#ifdef SUPPORT_JOYSTICK
-static int snd_als4000_create_gameport(struct snd_card_als4000 *acard, int dev)
-{
-	struct gameport *gp;
-	struct resource *r;
-	int io_port;
-
-	if (joystick_port[dev] == 0)
-		return -ENODEV;
-
-	if (joystick_port[dev] == 1) { /* auto-detect */
-		for (io_port = 0x200; io_port <= 0x218; io_port += 8) {
-			r = devm_request_region(&acard->pci->dev, io_port, 8,
-						"ALS4000 gameport");
-			if (r)
-				break;
-		}
-	} else {
-		io_port = joystick_port[dev];
-		r = devm_request_region(&acard->pci->dev, io_port, 8,
-					"ALS4000 gameport");
-	}
-
-	if (!r) {
-		dev_warn(&acard->pci->dev, "cannot reserve joystick ports\n");
-		return -EBUSY;
-	}
-
-	acard->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(&acard->pci->dev, "cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ALS4000 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(acard->pci));
-	gameport_set_dev_parent(gp, &acard->pci->dev);
-	gp->io = io_port;
-
-	/* Enable legacy joystick port */
-	snd_als4000_set_addr(acard->iobase, 0, 0, 0, 1);
-
-	gameport_register_port(acard->gameport);
-
-	return 0;
-}
-
-static void snd_als4000_free_gameport(struct snd_card_als4000 *acard)
-{
-	if (acard->gameport) {
-		gameport_unregister_port(acard->gameport);
-		acard->gameport = NULL;
-
-		/* disable joystick */
-		snd_als4000_set_addr(acard->iobase, 0, 0, 0, 0);
-	}
-}
-#else
-static inline int snd_als4000_create_gameport(struct snd_card_als4000 *acard, int dev) { return -ENOSYS; }
-static inline void snd_als4000_free_gameport(struct snd_card_als4000 *acard) { }
-#endif
 
 static void snd_card_als4000_free( struct snd_card *card )
 {
@@ -794,8 +714,6 @@ static void snd_card_als4000_free( struct snd_card *card )
 
 	/* make sure that interrupts are disabled */
 	snd_als4k_gcr_write_addr(acard->iobase, ALS4K_GCR8C_MISC_CTRL, 0);
-	/* free resources */
-	snd_als4000_free_gameport(acard);
 }
 
 static int snd_card_als4000_probe(struct pci_dev *pci,
@@ -849,7 +767,7 @@ static int snd_card_als4000_probe(struct pci_dev *pci,
 	card->private_free = snd_card_als4000_free;
 
 	/* disable all legacy ISA stuff */
-	snd_als4000_set_addr(acard->iobase, 0, 0, 0, 0);
+	snd_als4000_set_addr(acard->iobase, 0, 0, 0);
 
 	err = snd_sbdsp_create(card,
 			       iobase + ALS4K_IOB_10_ADLIB_ADDR0,
@@ -911,8 +829,6 @@ static int snd_card_als4000_probe(struct pci_dev *pci,
 			return err;
 	}
 
-	snd_als4000_create_gameport(acard, dev);
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
@@ -945,11 +861,6 @@ static int snd_als4000_resume(struct device *dev)
 	snd_sbdsp_reset(chip);
 	snd_sbmixer_resume(chip);
 
-#ifdef SUPPORT_JOYSTICK
-	if (acard->gameport)
-		snd_als4000_set_addr(acard->iobase, 0, 0, 0, 1);
-#endif
-
 	snd_power_change_state(card, SNDRV_CTL_POWER_D0);
 	return 0;
 }
-- 
2.43.0

