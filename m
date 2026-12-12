Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069977;
	b=owFHQ4/rfTNcuzCUEFKYM0FWpHMbCxqjcRRgAOINRLc9y6DAkWoaNr5jgxTB6H7Jfs2g
	 y78TTj908L4h74nGHfgebfoIXe+uJkzldabsSWfft70LwHokhseAoJJaNagWFdZUaKBBU
	 DjkJrYqbcS4KrqeNxVxtiCaZJNfHoOHTVZE/1gZuHiQxmZZ7U0gKyiR4wPtRYat05xs1/
	 vBy/Qyb4b+SK/JS210JpPLKM97jRRGGC46xnu45qJ3hYMaU+VQ5ilaZgVEmcJ+tHq/lpW
	 whTy8WMZVqzqL+kHxUTaUeKUrnjgdpqsHVOsZpDQxuU4J6W4+WygudCMR1146DUZs0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
	b=nhV38IrFt4mpHU1UcgypD2HsbK69XTxtVHARdK+B+IbFhN9eumr2drAsB+fkU5g1TK4i
	 9Qdeo/tkeKb7Zbkcujnb/uYsnqK4BASDyUmuSqWyU5UgXDdjqB80g070hgil3TISbQzGA
	 txRXLTCoJG7vQsOJ/yKKhkhckPKAMPOce0K6dYHX21t4E1U9BHN0QYqpI3qpCtmIEKTpU
	 /1rpKmlq9zQCNHEE3EeVfjAoRNab66QAHBqeaba5NeNT6isTn/ONbK7Rqn/kcU0uqaFIQ
	 HHub/FQj3ZwGCRm12PDV8bDzVgKZFZkfPqGrfjyzWtkN8Kr8m6f1oEGSx1HFFFk7cRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz2Yr8UG;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76171606A334
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76171606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vz2Yr8UG
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so578690eec.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069977; x=1797674777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=Vz2Yr8UG4bh8TLplDfBxjmvdcxSOaB/6OFp+Bh6B52J4BMWrjkvxWDuKmLomH/ky3f
         OrD0rccOMq7GRMrqB+7ywdqpmuoDU1DCxYDU3QbNPdMn7TSe0ghJxAj3Q6SSrznZAGWi
         ExSuDA18MINlZU38lhBfo2FnD/GOJZjh64Fgh1rFNWmvkXWpPAPaxDkmogGSsTZRCmNd
         JUNs9O9DZMzS4DBpR3Z7uLUoSxgjpRp7FVL/ILYmuAZggl3lOh/UZT9jgfDJrPVbxFUa
         FPKXv2akDGTCbe+jbqCJ15PUwvIH2y+imPTYXDvCDAhZcDl7j39yhDfSqLmPy2UK133Z
         wfFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069977; x=1797674777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=57nSjYI/pYf6Byr0tNPGt9V1sDFMq13I/WwUPb7bgXQ=;
        b=F7E3g72vW8yuBXT1ug+UjPNF5GL4F69Y03kIEI9+1SIycXjeWawcc7QwyCeG3wz417
         NbTUtcDA7nrU7pilDuWkSfRK+vkHBm7oDWaxY71Ci2i/xPAFDD/sNrQN+pyQL4Z7E+TV
         ZqRVhIIkVvPOjFutOpnlzr6jcu7/s/ePXemg5RIdmdiKxbpOudzEc03Cqu2/77VakEF9
         SuEUAJ+V+RYWX39OYkS5pwvSVMibX7fvxNu2z01Uf4xYTaybXfNpg1oO874rm2ktE/yj
         7gk58iJf935qxDFZs+7TM2iBXzdOWP+ZAAv5q4obwJpqMw3YDuX07xeZYGeEoWhD8YGj
         rcRg==
X-Forwarded-Encrypted: i=1; AL+hErH0Dlik12vabnrA80PUBClbE/elo8egB5Pkp9oTTrsJW8SMflLGV5fbpRDA1MtKrpL6VHi36vLWT1kldA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8XHcB04/m3mYBOzQ0uetqEh1WNs6hUAKi6XVjORMr5mR2RU+Ps
	N2/KDL0VtNd94zAHYZpUh+ZngO4z67lU+a2rQcEk4gAR4na+59E278bq
X-Gm-Gg: AZFdTZeXTSvvbKEzqZtF5uLtlPh/80GAf9YpAsOzMfO4N4OevMZNAaxf/Nye7Lto9iv
	jWhZiyUP1P1L6mN/FtEFbXNhGp0+MCndE/wyAYm7KYR3Q0CH3XqjUKR4pu2mWPjJB9w9D88h3E5
	dkfS6c02tC7+/IK6VseCh9b9w6ooOwXuXrgLQT2w/tEmg8oXezuxTsXplxCCHwmxDvGXmOjc3do
	+DOhzBdu6UinAzzEalEt9CjO4xJH4/MvQ1SAHXuOjDX7E980JFGFllD5uzTo4QNYESeJ6+CogN1
	ZBCOeXIYeTvVggG4VULrvZvEWYcMqcN5QrBQpMtBCCBwBx2B2J4Uz5ux/K8XTzeubp1Y0ETSrvV
	pvTdTO8o0NI5ST2t59EKiSwp4k8p77grO0BGcq2k/W8MVmWcw2kAXHSgRThsjrTWnfisUHhtxpG
	vz5DeEKk8KIwZMuQi8S7De4UAVdXTn+2mOAzE45I6QLgDDkePmVYs+AnY8rkZa3bHuvXRsH+NH/
	Ux6nB0+AMxln/NxwhobS7BgCl1eUf01xXGgYjZqZVOESmdl908GHu4772V/1u9F1XTcEBoyHJMz
	5zOygeVxjuwLw2XtlvB7td36pWVhc5RRxaqzJH79gTplXS5ZGd7H7tXZJGohH7a+xF6CcIy8yAc
	bRSu4m7/WSN/lDVS9c5wbMFFBRQjcEKzjMU96HZwCSaEc0RzM6e6jXQaNVD56ey5UrxNot9Ly6/
	epvgkMzpC6vFaaFPO5UugM
X-Received: by 2002:a05:701a:cc62:20b0:1b5:3819:f8f with SMTP id a92af1059eb24-1b621bdc3damr880395c88.36.1797069976574;
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:16 -0800 (PST)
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
Subject: [PATCH 21/30] ALSA: sc6000: remove gameport support
Date: Sat, 12 Dec 2026 02:02:26 -0800
Message-ID: <20261212100235.42454-22-enelsonmoore@gmail.com>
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
it from the sc6000 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 --
 sound/isa/sc6000.c                         | 10 +++-------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 9290b8c451fc..a18f496a782f 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1998,8 +1998,6 @@ mpu_irq
     MPU-401 IRQ # (5,7,9,10) ,0 - no MPU-401 irq
 dma
     DMA # (1,3,0)
-joystick
-    Enable gameport - 0 = disable (default), 1 = enable
 
 This module supports multiple cards.
 
diff --git a/sound/isa/sc6000.c b/sound/isa/sc6000.c
index f75533fe03a4..7075ac2aad41 100644
--- a/sound/isa/sc6000.c
+++ b/sound/isa/sc6000.c
@@ -40,7 +40,6 @@ static long mpu_port[SNDRV_CARDS] = SNDRV_DEFAULT_PORT;
 						/* 0x300, 0x310, 0x320, 0x330 */
 static int mpu_irq[SNDRV_CARDS] = SNDRV_DEFAULT_IRQ;	/* 5, 7, 9, 10, 0 */
 static int dma[SNDRV_CARDS] = SNDRV_DEFAULT_DMA;	/* 0, 1, 3 */
-static bool joystick[SNDRV_CARDS] = { [0 ... (SNDRV_CARDS-1)] = false };
 
 module_param_array(index, int, NULL, 0444);
 MODULE_PARM_DESC(index, "Index value for sc-6000 based soundcard.");
@@ -60,8 +59,6 @@ module_param_hw_array(mpu_irq, int, irq, NULL, 0444);
 MODULE_PARM_DESC(mpu_irq, "MPU-401 IRQ # for sc-6000 driver.");
 module_param_hw_array(dma, int, dma, NULL, 0444);
 MODULE_PARM_DESC(dma, "DMA # for sc-6000 driver.");
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable gameport.");
 
 /*
  * Commands of SC6000's DSP (SBPRO+special).
@@ -365,7 +362,7 @@ static int sc6000_init_mss(struct device *devptr,
 
 static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 				 long xport, long xmpu,
-				 long xmss_port, int joystick)
+				 long xmss_port)
 {
 	cfg[0] = 0;
 	cfg[1] = 0;
@@ -378,8 +375,7 @@ static void sc6000_hw_cfg_encode(struct device *devptr, u8 *cfg,
 	if (xmss_port == 0xe80)
 		cfg[0] |= 0x10;
 	cfg[0] |= 0x40;		/* always set */
-	if (!joystick)
-		cfg[0] |= 0x02;
+	cfg[0] |= 0x02;		/* disable gameport */
 	cfg[1] |= 0x80;		/* enable WSS system */
 	cfg[1] &= ~0x40;	/* disable IDE */
 	dev_dbg(devptr, "hw cfg %x, %x\n", cfg[0], cfg[1]);
@@ -394,7 +390,7 @@ static void sc6000_prepare_board(struct device *devptr,
 	sc6000->config = sc6000->mss_config |
 			 sc6000_mpu_irq_to_softcfg(mpu_irq[dev]);
 	sc6000_hw_cfg_encode(devptr, sc6000->hw_cfg, port[dev], mpu_port[dev],
-			     mss_port[dev], joystick[dev]);
+			     mss_port[dev]);
 }
 
 static void sc6000_detect_old_dsp(struct device *devptr,
-- 
2.43.0

