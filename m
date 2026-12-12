Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069924;
	b=BuXRBV7YVZNg6UM9bbjXidiD1JffRU2q+VdXJaEI7bTWYQLVicx9T28FlkKSOa8LR00i
	 OC/6DsRSITrkHPmUAu/XpDsqv7U5MENy8Jwn/3heHgCrRhkKP5Y0a0aho9o07z/0auIZe
	 ECUGEasSCNmslutlJxDWfKI1TDDig23rJLcvZ1QWUYVJDbr+ry0ZIm+4GZpypDztONday
	 qhbFjgxAGpu66OPBJMwNA7WgknoBYIZppftaT9D0c4lSQn292wv3fmvTW4X5bgjilzLO3
	 t+koRlQR8YXV9liMb2OqPNc7y742qGrgHCLj7iKcH1P76BPAUuht5NZxq9zdGF+UE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DWXeHY9PVsm8XZ7gkopSdZ/qraCYJ5LAtaHBgk6759w=;
	b=vL5pUFc/Zt2m41HmfNKpY9nUkm4WhNzrpOshpI2BgWtrSdBxpF2O5ZqzHt+fU/w50/Pb
	 Hh11ttPRqUYQ4U0OFlzdy2fm94RjXWL/++o8+kiY23QtDzqIBXbpWQfHzWbeMfpQcPkF0
	 ymqtQB/Oc/QFI3xIGvgdPO9VH0g8hBGEYVMPz4aShj+ownDflhuSKumDpkkKVWBFlCllh
	 nGaiexMNFsn2E/9/Hnk+u4apgVjSGegfB1mjrxKnNGDRq6IgEAj8skylr8W4POQQ3FsHW
	 NdrQIc+FxXGzCuD9OKHugPxAOIS9+qmlQc3Vl/V0rYuBjwB/F6qg28On3eqSBYmtMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc3IToer;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD834606A329
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD834606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nc3IToer
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2123094eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069923; x=1797674723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DWXeHY9PVsm8XZ7gkopSdZ/qraCYJ5LAtaHBgk6759w=;
        b=nc3IToerN6eGeQtmtgMnAmv6v1IhjEQUGeFTFNJT3yhqKfC1ANu/g9Vfcr2hxlDCRd
         Qc5FBoDrbfHgjMvVT2QGAax17G5BDDSH6h4/26n5UhATVwDkRKPEds+N8OtgkLP/C14T
         iOSKiYxrM4O4rt6+8rWEzywG0LmuN0GdTnmmcc0xSl+cWGo0DkGRyC6+L1QKMdA9SHoI
         7nAdjyPpu6iDd4GMeQq/A/llkbf03CHaeiiUD187l5HCSOt2YhspJY0zN+UGZWvNNhnw
         jnnfCuk0LVDTZ4b9+FzRJN7mqdJ0phRj7GTUO4FusflsibYlTT7dmDFfNUlD6zlOjIVt
         6Rjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069923; x=1797674723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DWXeHY9PVsm8XZ7gkopSdZ/qraCYJ5LAtaHBgk6759w=;
        b=YSkrdfgowLNNz9iObcGzhMePtdFDvuM/Zzd+KdIV+eOTG0YZADwOCOsCjL8qSwK3kh
         LxAJ63WX7zCyHyGezDKsXuF3niuYMksttOsCpc9AHEabO0Gs25jjtJH6L8k0/YK7XvY0
         l3SC2k6rV5ZY7nAB5hxvlDdrEWH+CJIPPFwo374aAw4b9e8Ewi/z9mIM/xn9GVEi7Lzl
         O+lOKX+9SURFyrX2eV2eaXwdyuWGaCitNPd/lLPzWesPWJcpNYCi8frg+/zyZc+9XcwV
         OqfDlXVSWUnqC7dYcT4ik+iZTa6/+P9MSKFdWAQXhojCNXtD+1NBPWeppGfG+nZ67ZlX
         uaaA==
X-Forwarded-Encrypted: i=1; AL+hErF9ooU1zrgS4G1Yx529GnT4LyVLcWyIuPS548ZX6YMqOy+p9FBOjDyNQ3oJUuJYZsoOOqL2wgVXRuXscQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEebhfHBuSNM/s6WX3Pt/kJ0wOtddcfsrLAgo9ZU+8RrvdKODW1
	paH/d1NB9BIXH47wjRKmVFA1B4e7Y/UMq4ehVmTObv8EEegX26QSZv5R
X-Gm-Gg: AZFdTZdmHKk03jEeT00oXPP0rCf1tQfM2+WHrX82kMjGcoDjrW/QyWNUYI2PPLwVWIz
	jNoNFV3SSFFlTP5hZavYf0TqKpFcbiW3+1IXCwb46jg2l74CKtsYx4vBZI/TItwgmIf6Td4tCl1
	JR53Rzcmjxl8UvsgJ1hzKt2IAWY4AgI+0DyG5O4uXmypCFL604hHZ5IM87TvehkHeUMnm7TTVKq
	VPtLwlOYNncroOzJyXOktxGATnplw+RFHJJ+LoiHQdpvOKdijk6O9LacONsRczeM5VzHBb5pTza
	mPd3mMBrbA+W0G3UNMOx/Qb8t6XYBgiGySy9ZDOT2o7NylrT88ldzRxVj2+OFJNncXLK00lxiDB
	6WHco5+lXatoScMYRmz+cMjejlbfOmjXUAEw8OIrFer2zxuimNl97i1gpL5UHS3iEBC26vadKMk
	UQBhlXpohMzM49lhb+LOsSklKIM3dmhhj5+OKoEcVmyMjA5D7haCx/BNJNivi9NrInDR1I7OVvu
	iyYeuRgmHfDROyxxfd3S4bdvRz6hC119M5dCEaLq8LazKVqrDFpzADaGb5z2SXiMLEgV4gmzn/7
	fOi766lZ5Lcd5/4+ssvRiYoz6CS5wXtXH3/+dHHgVB1CTfuMd9cNEPi589oiP5GaLwOA/rOqP6g
	LAIXo0QQQO+hA6KAjImz5YBhmQsCGJLPPMN8+mNP96U7Ch21ISLxdBk0P2AaqVam2FzFzgL/QOg
	B1WdDQbAIUX/AvA6WPdeI=
X-Received: by 2002:a05:7301:578b:b0:387:48ee:d9e with SMTP id 5a478bee46e88-389fc912a83mr453459eec.6.1797069922859;
        Sat, 12 Dec 2026 02:05:22 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:22 -0800 (PST)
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
Subject: [PATCH 15/30] ALSA: es1968: remove gameport support
Date: Sat, 12 Dec 2026 02:02:20 -0800
Message-ID: <20261212100235.42454-16-enelsonmoore@gmail.com>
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
it from the es1968 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst |  2 -
 sound/pci/es1968.c                         | 68 ----------------------
 2 files changed, 70 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index 2fde210284db..b651f3c7318f 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -876,8 +876,6 @@ use_pm
     support the power-management (0 = off, 1 = on, 2 = auto (default))
 enable_mpu
     enable MPU401 (0 = off, 1 = on, 2 = auto (default))
-joystick
-    enable joystick (default off)       
 
 This module supports multiple cards and autoprobe.
 
diff --git a/sound/pci/es1968.c b/sound/pci/es1968.c
index b0abbea2a992..bb0a842d8e18 100644
--- a/sound/pci/es1968.c
+++ b/sound/pci/es1968.c
@@ -87,7 +87,6 @@
 #include <linux/pci.h>
 #include <linux/dma-mapping.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/input.h>
@@ -108,10 +107,6 @@
 MODULE_DESCRIPTION("ESS Maestro");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 1-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -121,9 +116,6 @@ static int pcm_substreams_c[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 1 };
 static int clock[SNDRV_CARDS];
 static int use_pm[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
 static int enable_mpu[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = 2};
-#ifdef SUPPORT_JOYSTICK
-static bool joystick[SNDRV_CARDS];
-#endif
 static int radio_nr[SNDRV_CARDS] = {[0 ... (SNDRV_CARDS - 1)] = -1};
 
 module_param_array(index, int, NULL, 0444);
@@ -144,10 +136,6 @@ module_param_array(use_pm, int, NULL, 0444);
 MODULE_PARM_DESC(use_pm, "Toggle power-management.  (0 = off, 1 = on, 2 = auto)");
 module_param_array(enable_mpu, int, NULL, 0444);
 MODULE_PARM_DESC(enable_mpu, "Enable MPU401.  (0 = off, 1 = on, 2 = auto)");
-#ifdef SUPPORT_JOYSTICK
-module_param_array(joystick, bool, NULL, 0444);
-MODULE_PARM_DESC(joystick, "Enable joystick.");
-#endif
 module_param_array(radio_nr, int, NULL, 0444);
 MODULE_PARM_DESC(radio_nr, "Radio device numbers");
 
@@ -526,10 +514,6 @@ struct es1968 {
 
 	u16 apu_map[NR_APUS][NR_APU_REGS];
 
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
-
 #ifdef CONFIG_SND_ES1968_INPUT
 	struct input_dev *input_dev;
 	char phys[64];			/* physical device path */
@@ -2382,54 +2366,6 @@ static int es1968_resume(struct device *dev)
 
 static DEFINE_SIMPLE_DEV_PM_OPS(es1968_pm, es1968_suspend, es1968_resume);
 
-#ifdef SUPPORT_JOYSTICK
-#define JOYSTICK_ADDR	0x200
-static int snd_es1968_create_gameport(struct es1968 *chip, int dev)
-{
-	struct gameport *gp;
-	struct resource *r;
-	u16 val;
-
-	if (!joystick[dev])
-		return -ENODEV;
-
-	r = devm_request_region(&chip->pci->dev, JOYSTICK_ADDR, 8,
-				"ES1968 gameport");
-	if (!r)
-		return -EBUSY;
-
-	chip->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(chip->card->dev,
-			"cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	pci_read_config_word(chip->pci, ESM_LEGACY_AUDIO_CONTROL, &val);
-	pci_write_config_word(chip->pci, ESM_LEGACY_AUDIO_CONTROL, val | 0x04);
-
-	gameport_set_name(gp, "ES1968 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->io = JOYSTICK_ADDR;
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_es1968_free_gameport(struct es1968 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_es1968_create_gameport(struct es1968 *chip, int dev) { return -ENOSYS; }
-static inline void snd_es1968_free_gameport(struct es1968 *chip) { }
-#endif
-
 #ifdef CONFIG_SND_ES1968_INPUT
 static int snd_es1968_input_register(struct es1968 *chip)
 {
@@ -2556,8 +2492,6 @@ static void snd_es1968_free(struct snd_card *card)
 	snd_tea575x_exit(&chip->tea);
 	v4l2_device_unregister(&chip->v4l2_dev);
 #endif
-
-	snd_es1968_free_gameport(chip);
 }
 
 struct ess_device_list {
@@ -2773,8 +2707,6 @@ static int snd_es1968_probe(struct pci_dev *pci,
 			dev_warn(card->dev, "skipping MPU-401 MIDI support..\n");
 	}
 
-	snd_es1968_create_gameport(chip, dev);
-
 #ifdef CONFIG_SND_ES1968_INPUT
 	err = snd_es1968_input_register(chip);
 	if (err)
-- 
2.43.0

