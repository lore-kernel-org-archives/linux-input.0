Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069857;
	b=1bRYBz2Obb2320UyLZU9cD4//gHlScQNF1g3W6Bvju2FRYjzMCu7Zvf05ROqcq6nFrbM
	 5mzHQiOlah198Qrg4J8ykvp0FpfazKQqV9reRC5o0crZCL726Br+ezgAwoi2Kxmxy0MHi
	 mjn7avuFDC5bq8PdzPwSfzILXB7GUjabPHJ/sV/dIgJBeOZxLWG88arEtfAyAh/WLSgJx
	 NXqvweAwj4QXskNkTh6WLBLr70uWSV7eMHpFmvAT/a9wisXCMcXSXXS5AUl6lwxlq1Bem
	 TdXqDWbDKSZuK3FDcjE6xRG+RUPy4t+E3SXpFHAmfMVjmeZ0lJobavt7PlL6A9yNQ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
	b=XwpjtMPurXR5izc9jd9cIvrXd3JpMfkySMyblo1FUtvgzfSx5svtfeR3vcmlktxEVum4
	 oUfVk+vTiuoI3PEshJCPdUJrCft8PU8H9mLlqpxFiHXifYe7MhmhtBVzbM8qz4yxVUPJO
	 mhQ8QLJicEbTn3DgaSsqNN4sra+mPq9D1ygGei1i0qNNvlHc04w7xiuvR8BITBiqYVgO1
	 V7Lngi70EU9/Sg/KVsFa8kv0A7bOtnjG9nDPRz1LHmV2fvDJVtrIhC8k25k0exn/QeO/J
	 63pqpRLPSC2/ZFLaZiPB3Ds5YM0OtoMbkH/oTZb+6YkG9xKQ1CkMaZa0WwVXpGdWZEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP48QaUX;
	arc=none smtp.remote-ip=74.125.229.137
Received: from mail-dl2-f9.google.com (mail-dl2-f9.google.com [74.125.229.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E34606A334
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E34606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lP48QaUX
Received: by mail-dl2-f9.google.com with SMTP id a92af1059eb24-1397ad3d891so782363c88.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069855; x=1797674655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
        b=lP48QaUXAS3eYL8pBWAn/wrPMBgqALv/mNz+1Q95nVHScVIkpg6JJcGIKocUDPRcEN
         +jhAoeWHT998n0tBbACuxddQMGlxOSYsW0FVsu96FVhl6qQdYwBWPhk5fML8g4l5reCb
         efEhMq0IJ+n29mL4YFRHIElo8khf573TypuAVL57SkvRSwldOC4tS6OJyV1rtCpnuHJJ
         dWmy6J5Yl3Ism09KTTwnAzmgtzyPrDm3HM0DyTZw7acfE9ORdhTIXSHEWyldj8w6S0/M
         mTSsCxQCjKBvCwga0ZsytkrM60DqP2LqnFGQXqwHdvD4lsDkuid9MbkiGNObccING17j
         kPNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069855; x=1797674655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qIbCgKg9ZUMkVbunY6YQZLrp3znsIGU9sVgHTbX9IFk=;
        b=vPbPd9m1xXtaAUYyqm43eqs0AEjdzmo9KmV1BW/kWbIL/Fuwcn+mYZWsafwz6paJMB
         R2UokYPfgiwtY7zCOL6j5ZYaUuLyoPv4ISZPvCMU1jTHJYMW5ocOPIyire1jotOuUzQQ
         1mmMX9cjektuKLUyPmmGGu5rIrcBXuyZqSYiF9xduNtn3QLFhV4hXLhnAjetdjLppa0l
         8tJbb0wGkQN0DFlGrOtiP2AD9zkNXo5unsN5g0+6+Ny5yjeBO174thtcBa5QvmigrUNT
         R5Jd35sBmMCniLajyxVCLEcgjaCTpLeyUKVJrdN5P7YKdPY30OOsu/OT/gx1/pxe956q
         8Uiw==
X-Forwarded-Encrypted: i=1; AL+hErGAQRxzRhZGOcx2PeW5aTerg7UrGo/PuV0lelZQos1QOj+EgL8dw8iJrIU9O9QNkzI5UP3+YkDEp3rbTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/fJ9DDcDjJ2RjCibgnjo8mtyI7N8kYEVlzOzwv+K/LgXIBwj0T
	XoNqZgoQe3OHPuxXH5eJ5O+daUPr7+eRFfhxetMR/Pu30UFcCpix2uKq
X-Gm-Gg: AZFdTZeOmatN+dUYVMYjGSc/Zv7hlodiTuCVgRVs+++HUBVsCRXcFYJg61TgybTr3om
	a5/4MRz8fQFY7QC8qty32u13+U9o9yU1hlfgvUu//jmx5CwrtKCuRupJq3ONXuZ+6ujcZJBGfkW
	DtOy37AUVUSGhhAis3O8dgOcFMZq1Ei61G5iuVcqcgmwbFVY7+fAYq0X2BAJq0ig/OS/bVcTMYz
	ZGUXKInRxwrguD2NJu8YX5F+8HJ2kzmQvZ0nIRNKm7eq1sN//GI0pOtYOgbT6O7jxOH3abu/HbP
	NpRTzIeKQyShUM4P2TRnlKpSI2bwj8bUnzsm5uCo3wrYlGqSKGDtD8FXzcBxmx2qdFISORhtfNL
	LJ8LL8r8x/BYsdADEVKxdwyRR83P7pPvMqXD1TI7mcBf1TU3dYRDTgL0HVEx876ZLf+d3mzCwR6
	/6dguy+bx4nmgNaux/rvuZdmJInIHWz3Ng+BUt8u+Xr7Ox/ggrrpbmd4tnLVVI0ZKQf+qEhxegt
	gyqpbFfOHwZmzP2hQXq/5tqNNztYx7PmRmBg3NTP+WJMaQBNhwBOiun0Svb9kdWJFYa1COnUxqt
	gVxbz3QWXa92GRrncUmo3Aukqrtrx3frN9XILJeHPNrSQk/Vnsh6Alt6O66IjCtiDl/Jxq40qZs
	B2rKdJtHzU+TZzlYshxb3ZHGGY6Y43m4TV5JMuUWbJFuK+p1WBQ52KW62N10ZLDnVF/c96Vjvel
	DnWO7W5vZ/M7ilsYfUmGU=
X-Received: by 2002:a05:701a:cc46:20b0:168:3243:c937 with SMTP id a92af1059eb24-1b621b2a0bdmr883119c88.16.1797069854949;
        Sat, 12 Dec 2026 02:04:14 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:14 -0800 (PST)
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
Subject: [PATCH 10/30] ALSA: emu10k1: remove gameport support
Date: Sat, 12 Dec 2026 02:02:15 -0800
Message-ID: <20261212100235.42454-11-enelsonmoore@gmail.com>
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
it from the emu10k1 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/input/gameport/Kconfig        |  10 ---
 drivers/input/gameport/Makefile       |   1 -
 drivers/input/gameport/emu10k1-gp.c   | 108 --------------------------
 sound/pci/emu10k1/emu10k1_main.c      |  14 +---
 6 files changed, 4 insertions(+), 131 deletions(-)
 delete mode 100644 drivers/input/gameport/emu10k1-gp.c

diff --git a/arch/mips/configs/mtx1_defconfig b/arch/mips/configs/mtx1_defconfig
index 095176c3dbee..4866786baf91 100644
--- a/arch/mips/configs/mtx1_defconfig
+++ b/arch/mips/configs/mtx1_defconfig
@@ -321,7 +321,6 @@ CONFIG_SERIO_RAW=m
 CONFIG_GAMEPORT=m
 CONFIG_GAMEPORT_NS558=m
 CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_EMU10K1=m
 CONFIG_GAMEPORT_FM801=m
 CONFIG_VT_HW_CONSOLE_BINDING=y
 CONFIG_SERIAL_8250=m
diff --git a/arch/powerpc/configs/ppc6xx_defconfig b/arch/powerpc/configs/ppc6xx_defconfig
index 8aab229fb909..a5997562cee1 100644
--- a/arch/powerpc/configs/ppc6xx_defconfig
+++ b/arch/powerpc/configs/ppc6xx_defconfig
@@ -543,7 +543,6 @@ CONFIG_INPUT_UINPUT=m
 CONFIG_SERIO_RAW=m
 CONFIG_GAMEPORT_NS558=m
 CONFIG_GAMEPORT_L4=m
-CONFIG_GAMEPORT_EMU10K1=m
 CONFIG_GAMEPORT_FM801=m
 # CONFIG_LEGACY_PTYS is not set
 CONFIG_SERIAL_NONSTANDARD=y
diff --git a/drivers/input/gameport/Kconfig b/drivers/input/gameport/Kconfig
index fe73b26e647a..009a168485f4 100644
--- a/drivers/input/gameport/Kconfig
+++ b/drivers/input/gameport/Kconfig
@@ -43,16 +43,6 @@ config GAMEPORT_L4
 	  To compile this driver as a module, choose M here: the
 	  module will be called lightning.
 
-config GAMEPORT_EMU10K1
-	tristate "SB Live and Audigy gameport support"
-	depends on PCI
-	help
-	  Say Y here if you have a SoundBlaster Live! or SoundBlaster
-	  Audigy card and want to use its gameport.
-
-	  To compile this driver as a module, choose M here: the
-	  module will be called emu10k1-gp.
-
 config GAMEPORT_FM801
 	tristate "ForteMedia FM801 gameport support"
 	depends on PCI && HAS_IOPORT
diff --git a/drivers/input/gameport/Makefile b/drivers/input/gameport/Makefile
index 73ad8fe4db79..475f59c79e08 100644
--- a/drivers/input/gameport/Makefile
+++ b/drivers/input/gameport/Makefile
@@ -6,7 +6,6 @@
 # Each configuration option enables a list of files.
 
 obj-$(CONFIG_GAMEPORT)		+= gameport.o
-obj-$(CONFIG_GAMEPORT_EMU10K1)	+= emu10k1-gp.o
 obj-$(CONFIG_GAMEPORT_FM801)	+= fm801-gp.o
 obj-$(CONFIG_GAMEPORT_L4)	+= lightning.o
 obj-$(CONFIG_GAMEPORT_NS558)	+= ns558.o
diff --git a/drivers/input/gameport/emu10k1-gp.c b/drivers/input/gameport/emu10k1-gp.c
deleted file mode 100644
index ee97621df59d..000000000000
--- a/drivers/input/gameport/emu10k1-gp.c
+++ /dev/null
@@ -1,108 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-or-later
-/*
- *  Copyright (c) 2001 Vojtech Pavlik
- */
-
-/*
- * EMU10k1 - SB Live / Audigy - gameport driver for Linux
- */
-
-#include <asm/io.h>
-
-#include <linux/module.h>
-#include <linux/ioport.h>
-#include <linux/gameport.h>
-#include <linux/slab.h>
-#include <linux/pci.h>
-
-MODULE_AUTHOR("Vojtech Pavlik <vojtech@ucw.cz>");
-MODULE_DESCRIPTION("EMU10k1 gameport driver");
-MODULE_LICENSE("GPL");
-
-struct emu {
-	struct pci_dev *dev;
-	struct gameport *gameport;
-	int io;
-	int size;
-};
-
-static const struct pci_device_id emu_tbl[] = {
-
-	{ 0x1102, 0x7002, PCI_ANY_ID, PCI_ANY_ID }, /* SB Live gameport */
-	{ 0x1102, 0x7003, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy gameport */
-	{ 0x1102, 0x7004, PCI_ANY_ID, PCI_ANY_ID }, /* Dell SB Live */
-	{ 0x1102, 0x7005, PCI_ANY_ID, PCI_ANY_ID }, /* Audigy LS gameport */
-	{ 0, }
-};
-
-MODULE_DEVICE_TABLE(pci, emu_tbl);
-
-static int emu_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
-{
-	struct emu *emu;
-	struct gameport *port;
-	int error;
-
-	emu = kzalloc_obj(*emu);
-	port = gameport_allocate_port();
-	if (!emu || !port) {
-		printk(KERN_ERR "emu10k1-gp: Memory allocation failed\n");
-		error = -ENOMEM;
-		goto err_out_free;
-	}
-
-	error = pci_enable_device(pdev);
-	if (error)
-		goto err_out_free;
-
-	emu->io = pci_resource_start(pdev, 0);
-	emu->size = pci_resource_len(pdev, 0);
-
-	emu->dev = pdev;
-	emu->gameport = port;
-
-	gameport_set_name(port, "EMU10K1");
-	gameport_set_phys(port, "pci%s/gameport0", pci_name(pdev));
-	port->dev.parent = &pdev->dev;
-	port->io = emu->io;
-
-	if (!request_region(emu->io, emu->size, "emu10k1-gp")) {
-		printk(KERN_ERR "emu10k1-gp: unable to grab region 0x%x-0x%x\n",
-			emu->io, emu->io + emu->size - 1);
-		error = -EBUSY;
-		goto err_out_disable_dev;
-	}
-
-	pci_set_drvdata(pdev, emu);
-
-	gameport_register_port(port);
-
-	return 0;
-
- err_out_disable_dev:
-	pci_disable_device(pdev);
- err_out_free:
-	gameport_free_port(port);
-	kfree(emu);
-	return error;
-}
-
-static void emu_remove(struct pci_dev *pdev)
-{
-	struct emu *emu = pci_get_drvdata(pdev);
-
-	gameport_unregister_port(emu->gameport);
-	release_region(emu->io, emu->size);
-	kfree(emu);
-
-	pci_disable_device(pdev);
-}
-
-static struct pci_driver emu_driver = {
-        .name =         "Emu10k1_gameport",
-        .id_table =     emu_tbl,
-        .probe =        emu_probe,
-	.remove =	emu_remove,
-};
-
-module_pci_driver(emu_driver);
diff --git a/sound/pci/emu10k1/emu10k1_main.c b/sound/pci/emu10k1/emu10k1_main.c
index b2fe2d164ba8..5c05ec16ffb1 100644
--- a/sound/pci/emu10k1/emu10k1_main.c
+++ b/sound/pci/emu10k1/emu10k1_main.c
@@ -284,18 +284,12 @@ static int snd_emu10k1_init(struct snd_emu10k1 *emu, int enable_ir)
 			outl(HCFG_AUDIOENABLE |
 			     HCFG_AC3ENABLE_CDSPDIF |
 			     HCFG_AC3ENABLE_GPSPDIF |
-			     HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
+			     HCFG_AUTOMUTE, emu->port + HCFG);
 		else
-			outl(HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
-	/* FIXME: Remove all these emu->model and replace it with a card recognition parameter,
-	 * e.g. card_capabilities->joystick */
-	} else if (emu->model == 0x20 ||
-	    emu->model == 0xc400 ||
-	    (emu->model == 0x21 && emu->revision < 6))
+			outl(HCFG_AUTOMUTE, emu->port + HCFG);
+	} else {
 		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE, emu->port + HCFG);
-	else
-		/* With on-chip joystick */
-		outl(HCFG_LOCKTANKCACHE_MASK | HCFG_AUTOMUTE | HCFG_JOYENABLE, emu->port + HCFG);
+	}
 
 	if (enable_ir) {	/* enable IR for SB Live */
 		if (emu->card_capabilities->emu_model) {
-- 
2.43.0

