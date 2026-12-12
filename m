Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069868;
	b=Xj96NRVJMUWHBM0eWQiRJykQKX4SPANTUmnW7NVGJY1h6eSagvHesmAHefloLpfwj13Q
	 2lxv4WB1P35WIxLWbB0NtNs7isSz13RADlQ2j5ihAelysEGEENIMYdsz7Fr0rCfgHhZ+j
	 yOVbxjrs7P6FRLWIk8fZZpU2eTCKS0T9dxYetVmrL4M98+IrLfY++hijcgk5lfwUUi0BE
	 Q4lQ4Vq5z95Rftyw40Ub6/vUZqmvH4AoTiem85B+mboDF23tm+2TwJcHU2ShPAwTm+cX+
	 X67vEYkEtluLy6tSC4+FMTKAqVj8QnK0KW0EBO0JAIKKhr8+9+/HGEe5X94a4kZzgcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
	b=J6oWq9EKo4JhvRpecKFssqSNemTDOUr9n70Ot0qkNgCIEPZ84iue2UT/dwOB/aIPkinC
	 Xe4mf04uHoe79loXbA4rl0kgtTSX0/As3dIlzOOQhsncjhsev8cGkLyUq0wprWPLebUJ3
	 lAz5sdf39z3eTmhK9M4OSOceWoasS0pP1aQ6oDYERcXJhcdk29GpzHQJUyDpoT3HLNcGE
	 0zHh6+A1feAhYsjpnQhAK9m+BOmVv7b2tNVzoaBCKQ42mYl4SIUerkLocHmEeegKIx3wN
	 qEVQnuJ0KMN3Mr/J1FYJDRdlnSA4+hfQZO/Q34mnnArwN9r4sLyjJzNDbwf64wNCbQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="D+TFr/Df";
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA74606A334
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA74606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D+TFr/Df
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso817864c88.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069866; x=1797674666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
        b=D+TFr/Dfb4nwizOgu9PG2NxOYxl9TjGD7g8p55R6gsyRINDq8ZUrQboA0F2rxmFSGN
         ItJgJuYr2sJvquXQmjgmyQ9cFlW/HRqDkjFEr/Mq5I38DUTWTNakWImNoLZ5+VGNkQyx
         GM52ONlKcF2xLWxYrqAa1kwLPDxNIRaDdgl6cIPsdS4CjvaSn4ASnUqds1aeiCyCGJl9
         6xH/AM3bn3Rw9mjGzcG+R6EtVDk6FEpuoVHoXxehbJ2QXQVDdiQtod+5LncgvQYsxsZM
         YGJ3t0MRWm7fn4iNFvSGLyJBpvS2MoyiMUlF0D9YBW7+9PZowujHzF355SAsjZOc+feu
         U4yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069866; x=1797674666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6aYbOLucEvIGrX/d3iL5s/mBjF2TybPmoe0WKNew8Io=;
        b=v/EAv1Trkqvv3ikHWgW0vtipZ/87YU39vnZYAHSN0Xnfg0qnn2h9UsaEjll3OLiflF
         zurWybhP/hDcg6JEY67TIB96hfJKcpkiJQ2ERtB9uLq5JBwFx8GQSKZG9mws3dQBXJXZ
         2BKFBme4gXoXFZp4IVHicZi2p+jsVYFCHcMoGNpG8e+pYgBoRG5ZKvdogPl7y7VrmCgx
         FXBiFQ/Gg5GVhO0EqpYf3nSqviDfhHjkGQoig1s4W2qKmlw9ER5qvqdoU3X9EyjmO49p
         xJogKlsmnqDvE5iPv/e219wbLVBKIMr4BmKsmjitmE/m1/6KLSwRKgjdBkPgaXwWY6t/
         UKGw==
X-Forwarded-Encrypted: i=1; AL+hErEciZI2zqzE/GODyWTXYTjPfmu8SVXxdBOuZwA/l7ptGnLbUpaqR8kn1SczyH3zzFjEmSHKe1ZskncgUg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Go+jZ6bPVg3ot7/YuqV/7UIcWkvLFaaaK7SOy9EbFQbGPqzZl
	vbtsYh3QI1hquckWQDCOyodkY5NvpL9x6FF+nVdafsiAJ28QtG0BBd6E
X-Gm-Gg: AZFdTZfXpYUQTVjZpJGLefaVipp9Sq42/072MZipuiZS/M3MGICMmDY65y4qURMjxIY
	ewqm/fkb/MtO40wuY4BUXscD4uyr9Ukfc4Jt5RnDTB9m8nXRFDtKnl0T1MDDb1daxrEtX58BOfM
	k1GSe2Il6vJWZ21K7Htn2RytZ30YnUFFBqh32Jod7r6uhGMxHbk+XuxaMwBUZIc5k2Gw26W4zd5
	COYmp3CjJMrteEfLdWTrdFOcQyscEhU+E6gbrUqVizmQEHVBRqyuQatpZG2rKkZ0n3qcPb8wmBw
	SC1OKeK15CDMisXS5PZBMXSNOpgcHpZCzo72SnfCIUNJGXsWQWoj0dT+FVpJ++OXvba/Xoj4haJ
	EdRTkqJXHlYJRCpQgEaeLV/yuO/ow276NhINSjRcY6KymW+rgBM3lN/HYUXN0qeeuE7xGHqEbLD
	T1DJnFEo2D7mQbimQh7smuOZYiHWyxdnvxUjWcR8vwTSUGMRjN86Nws+YOa7V41eGjPsrHqgyUo
	ZLQBWMT4+y4ZzP0L027AMKQftcFaLwBAbx8oXgafHh/W+oHUSxG96x9aXHf5J6wdvlUhVmW5GJn
	lRwKaGulies6zlOKfPJ4Gu6r4E71RpI9g+EtWESzpXKznfPao5hvgoPxvwGHDMQCSGNG6TrzFQW
	PnTRum2TWifbkIFrjrSEQHqhIvZyhzA4H1ld+Ao+4SJOtLLk5juQkk4wyf89AqYkaLu6bzBWQEg
	mQ7sdOJqyCJ9YFgqhXA44/t7a4olih6B+ScR7vTa+l
X-Received: by 2002:a05:7022:b15f:20b0:1ab:aaf3:389d with SMTP id a92af1059eb24-1b621ab3a56mr951692c88.1.1797069866187;
        Sat, 12 Dec 2026 02:04:26 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:25 -0800 (PST)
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
Subject: [PATCH 11/30] ALSA: ens1370: remove gameport support
Date: Sat, 12 Dec 2026 02:02:16 -0800
Message-ID: <20261212100235.42454-12-enelsonmoore@gmail.com>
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
it from the ens1370 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |   7 --
 sound/pci/ens1370.c                        | 133 ---------------------
 2 files changed, 140 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index fede8db2dde4..2fde210284db 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -778,9 +778,6 @@ Module for Ensoniq AudioPCI ES1370 PCI sound cards.
 * SoundBlaster PCI 64
 * SoundBlaster PCI 128
     
-joystick
-    Enable joystick (default off)
-  
 This module supports multiple cards and autoprobe.
 
 The power-management is supported.
@@ -794,10 +791,6 @@ Module for Ensoniq AudioPCI ES1371 PCI sound cards.
 * SoundBlaster PCI 128
 * SoundBlaster Vibra PCI
       
-joystick_port
-    port # for joystick (0x200,0x208,0x210,0x218), 0 = disable
-    (default), 1 = auto-detect
-  
 This module supports multiple cards and autoprobe.
 
 The power-management is supported.
diff --git a/sound/pci/ens1370.c b/sound/pci/ens1370.c
index c2af7eab633c..8ad42e41b356 100644
--- a/sound/pci/ens1370.c
+++ b/sound/pci/ens1370.c
@@ -18,7 +18,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 
@@ -57,20 +56,9 @@ MODULE_DESCRIPTION("Ensoniq AudioPCI ES1370");
 MODULE_DESCRIPTION("Ensoniq/Creative AudioPCI ES1371+");
 #endif
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable switches */
-#ifdef SUPPORT_JOYSTICK
-#ifdef CHIP1371
-static int joystick_port[SNDRV_CARDS];
-#else
-static bool joystick[SNDRV_CARDS];
-#endif
-#endif
 #ifdef CHIP1371
 static int spdif[SNDRV_CARDS];
 static int lineio[SNDRV_CARDS];
@@ -82,15 +70,6 @@ module_param_array(id, charp, NULL, 0444);
 MODULE_PARM_DESC(id, "ID string for Ensoniq AudioPCI soundcard.");
 module_param_array(enable, bool, NULL, 0444);
 MODULE_PARM_DESC(enable, "Enable Ensoniq AudioPCI soundcard.");
-#ifdef SUPPORT_JOYSTICK
-#ifdef CHIP1371
-module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
-MODULE_PARM_DESC(joystick_port, "Joystick port address.");
-#else
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick.");
-#endif
-#endif /* SUPPORT_JOYSTICK */
 #ifdef CHIP1371
 module_param_array(spdif, int, NULL, 0444);
 MODULE_PARM_DESC(spdif, "S/PDIF output (-1 = none, 0 = auto, 1 = force).");
@@ -416,10 +395,6 @@ struct ensoniq {
 #ifdef CHIP1370
 	struct snd_dma_buffer *dma_bug;
 #endif
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static irqreturn_t snd_audiopci_interrupt(int irq, void *dev_id);
@@ -1715,111 +1690,6 @@ static int snd_ensoniq_1370_mixer(struct ensoniq *ensoniq)
 
 #endif /* CHIP1370 */
 
-#ifdef SUPPORT_JOYSTICK
-
-#ifdef CHIP1371
-static int snd_ensoniq_get_joystick_port(struct ensoniq *ensoniq, int dev)
-{
-	switch (joystick_port[dev]) {
-	case 0: /* disabled */
-	case 1: /* auto-detect */
-	case 0x200:
-	case 0x208:
-	case 0x210:
-	case 0x218:
-		return joystick_port[dev];
-
-	default:
-		dev_err(ensoniq->card->dev,
-			"invalid joystick port %#x", joystick_port[dev]);
-		return 0;
-	}
-}
-#else
-static int snd_ensoniq_get_joystick_port(struct ensoniq *ensoniq, int dev)
-{
-	return joystick[dev] ? 0x200 : 0;
-}
-#endif
-
-static int snd_ensoniq_create_gameport(struct ensoniq *ensoniq, int dev)
-{
-	struct gameport *gp;
-	int io_port;
-
-	io_port = snd_ensoniq_get_joystick_port(ensoniq, dev);
-
-	switch (io_port) {
-	case 0:
-		return -ENOSYS;
-
-	case 1: /* auto_detect */
-		for (io_port = 0x200; io_port <= 0x218; io_port += 8)
-			if (request_region(io_port, 8, "ens137x: gameport"))
-				break;
-		if (io_port > 0x218) {
-			dev_warn(ensoniq->card->dev,
-				 "no gameport ports available\n");
-			return -EBUSY;
-		}
-		break;
-
-	default:
-		if (!request_region(io_port, 8, "ens137x: gameport")) {
-			dev_warn(ensoniq->card->dev,
-				 "gameport io port %#x in use\n",
-			       io_port);
-			return -EBUSY;
-		}
-		break;
-	}
-
-	ensoniq->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(ensoniq->card->dev,
-			"cannot allocate memory for gameport\n");
-		release_region(io_port, 8);
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "ES137x");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(ensoniq->pci));
-	gameport_set_dev_parent(gp, &ensoniq->pci->dev);
-	gp->io = io_port;
-
-	ensoniq->ctrl |= ES_JYSTK_EN;
-#ifdef CHIP1371
-	ensoniq->ctrl &= ~ES_1371_JOY_ASELM;
-	ensoniq->ctrl |= ES_1371_JOY_ASEL((io_port - 0x200) / 8);
-#endif
-	outl(ensoniq->ctrl, ES_REG(ensoniq, CONTROL));
-
-	gameport_register_port(ensoniq->gameport);
-
-	return 0;
-}
-
-static void snd_ensoniq_free_gameport(struct ensoniq *ensoniq)
-{
-	if (ensoniq->gameport) {
-		int port = ensoniq->gameport->io;
-
-		gameport_unregister_port(ensoniq->gameport);
-		ensoniq->gameport = NULL;
-		ensoniq->ctrl &= ~ES_JYSTK_EN;
-		outl(ensoniq->ctrl, ES_REG(ensoniq, CONTROL));
-		release_region(port, 8);
-	}
-}
-#else
-static inline int snd_ensoniq_create_gameport(struct ensoniq *ensoniq, long port) { return -ENOSYS; }
-static inline void snd_ensoniq_free_gameport(struct ensoniq *ensoniq) { }
-#endif /* SUPPORT_JOYSTICK */
-
-/*
-
- */
-
 static void snd_ensoniq_proc_read(struct snd_info_entry *entry, 
 				  struct snd_info_buffer *buffer)
 {
@@ -1853,7 +1723,6 @@ static void snd_ensoniq_free(struct snd_card *card)
 {
 	struct ensoniq *ensoniq = card->private_data;
 
-	snd_ensoniq_free_gameport(ensoniq);
 #ifdef CHIP1370
 	outl(ES_1370_SERR_DISABLE, ES_REG(ensoniq, CONTROL));	/* switch everything off */
 	outl(0, ES_REG(ensoniq, SERIAL));	/* clear serial interface */
@@ -2312,8 +2181,6 @@ static int snd_audiopci_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	snd_ensoniq_create_gameport(ensoniq, dev);
-
 	strscpy(card->driver, DRIVER_NAME);
 
 	strscpy(card->shortname, "Ensoniq AudioPCI");
-- 
2.43.0

