Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069989;
	b=PsAtluyllhkUtr04ZV94DRkhvAlsB3EMFg67oS1YLroCd/SndRIi2cNOzp/cRuOefZeU
	 Exp7a5hzVNqVo91HuWkcXKAD82wcVV5PjpXUZx1Uq+WI0c1yALd99mnrI/dSptgFJq30O
	 Tv/57FEPz9OJHIPMGQEqQQzNpJswLOeT3sUXfjpzNaILkZEzWgNjJhDFCA6KqUQUSt6T8
	 xvP2TgFUu1F5p3H4hxkeeRfOzWGncBaKiIyMJJMpDd0j02zRKMFtdWCkf0YaGK7jZ/IjN
	 6KAKbQha8vIWRnB07Vf1K/OqIZ/+TnYVuTKqAbDYbg/yUYoc6KrGDO06Yk2AF4aGWAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
	b=MpmdgfZR365aaIIvjkGAuFS046nrx1My9IYKYJHiMhk1ISNR3v3VARoEzhJKFKC9R7mP
	 GapxnrAR2gdZ83/9KciWH3Zm/rJWE4KUeVNYvfIWWzELyLsuGDcfPQPlFZ7FQOmm+uIEm
	 uMCQ62i3H+sIS7K6kuRmS4A4HP9H5d5QoYF+al3O7mPWPs+1U0L91oi3850vT6/GM1pau
	 5R6PnzqfWECX5LNlKlbgJ+IN2pK0Lgf590zblLP+ijcIsWdSayMJBIgDwTasDLYxStbpp
	 ze6T+vThI2i6a7KGJN0S3pcae0ScC14E8wjO1M9isUEUpz/0hteOoAChxg7EPuYpUPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAcVvYOo;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1A7606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C1A7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hAcVvYOo
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b56ef9fef7so149803c88.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069988; x=1797674788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=hAcVvYOoSEx70QVHNCcywzFYuteFmR4nhACNYwHMUtFp+OqlFV2ClFRYuSK+kkLOh/
         axJuKrVU+Y7yP9VO48Y1zTCPM0rUEhfTeuxQ3z42sLoQi8a6Jecpe6tFBykFZz/9AahN
         WyARad0kA2QnNmVwvBt/uS2a5uVg2NJ9o1aNrtZz7kQtz08SkzSJB8N8nPByiRshHmAG
         GZYFmAVjZVEdRKOzwblf9XmEVQ9TNtFpbN5B7twVEX4u18O1hR7PMYJ/hTHg39r4MEa1
         Fe4ju6m9xvO6zZs89NQHHGwMJkU5LSZs7oezyuN9RKAldciwNMW6R36Jbm7yTR9GGqCD
         PXSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069988; x=1797674788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lz14hqJuMdnv4Oc1tEBPjBPWbArVdAUiWUcZeMWtkdw=;
        b=g/us3cRbORTE0pNLElwSlmjzXBYaPy9kv6B6RJE8fiaYlIgUWxtpPQdMZUpUOnlvYo
         h+KHep8XjfUL5zfclRcLqDH2/blNRKdS3AI3zEl1aHtpcWQ1WJvGbFtcTkI6R/ohu2SS
         +PF09jouggx3GfcTwJdQXsDhEfkVlL8OEj+Avf0udrFl7GCe4/OuiUSHleZT8I9iFXNf
         w4Z/wAcNRYoNBOsl9MeUZTcKE6Gdp8EFHtvSDcnhNTH2BiLJZm5BGwtnFy7vTxIs+fbr
         OQ5Rjk3h+BAXmBvfvs0LqtXEsPfseNkKkMdn9Bqanz9JWv6lM0aBfYwCf9AqWFKdWkFH
         W1rw==
X-Forwarded-Encrypted: i=1; AL+hErEKggLN7KfjOy27K3xtphzprJnBFmoR2s50inwz8wO3v2H5Z8TGHj9/0JU2soy4wGUDqVW7YwJFOPOOYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9sWZjoV6nq+JrGTN2ql/xwUkGXJHEbJZNnEaF2rlEKjnF6aeqk
	JV48+m2eSeV4qNYn5qmkEevCSRAl4soU36+bfiRlfb/t9A2GD/Tk++gA
X-Gm-Gg: AZFdTZc2IRgpswf0fwTIKVyRW8k4nu/rzcQrjlL1OHcXYQEZHpWbaS5DvfMQ1KhRiJx
	2F9rpQHcqUIb3QHRrQqK4icNhn7roKaVz/aHCUe2kNhQ/aPnUBFvgoSajLRQ8wB/8HF7D+KjrdX
	1+/l3FTjYAdAANyUZkOfmJAQBVGeBWPFJDgbrCgt13M09wh7+7H9nz2zUgAR+vqV4K54lzT5R8s
	rZYitj8lUsrIwVhV8bYzhzNAC9jkunr7mHSxx43MSvOU1UJb47gUYFGAUqsFVmPny1keJiBsL3p
	sMDOsbsAUvNp91F0VbWfXzWjRRQXWKoL5n8KV813QuukAN2R3dOCsCRNbYhBdJyIfQrsEODIxoB
	Fn928mSlFGgGHOzsAXmGKENN3VhRC2FAdpQa7pfayVU4/CdyS3MrRSxblrgLbQvyvFSrRUg/HJR
	/9qUfp922YYrRoFa/PVi8EB1M5V7zAuZhEqIB3rTGHd0kmVXnopIe3cJDebGdFv5LznpZ0/OkYv
	6yzzdFMknVPaHCA+Z3+rbsBR4zAKFXyXNWeLULyu2lT0wW0pDGhRaY4ZKIBKlXY2FPp/XXVzMrO
	zgyHEDkCiIMOFkAWooHMLuScDXyNPwVawY9JvdZOLqmO8iVPWdMr3bGnF35cPGyAVRFwEfG9F6X
	M5rjm27Ts5gl85upvS6Uvigmk8cUn92HiAPm56OFgHA+dwubCQlspPiIfT4W8Gs0dEVloag06gI
	3Ario+qnqKVz8hkfrpjx+QvV5Gfb/yxbnotMV1TISM
X-Received: by 2002:a05:701b:2041:10b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1b62167cbefmr1175344c88.11.1797069988210;
        Sat, 12 Dec 2026 02:06:28 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:06:27 -0800 (PST)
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
Subject: [PATCH 22/30] ALSA: sonicvibes: remove gameport support
Date: Sat, 12 Dec 2026 02:02:27 -0800
Message-ID: <20261212100235.42454-23-enelsonmoore@gmail.com>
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
it from the sonicvibes sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/sonicvibes.c | 58 ------------------------------------------
 1 file changed, 58 deletions(-)

diff --git a/sound/pci/sonicvibes.c b/sound/pci/sonicvibes.c
index b5bb20440c6e..0af96dd242ea 100644
--- a/sound/pci/sonicvibes.c
+++ b/sound/pci/sonicvibes.c
@@ -13,7 +13,6 @@
 #include <linux/interrupt.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <linux/dma-mapping.h>
 #include <linux/io.h>
@@ -30,10 +29,6 @@ MODULE_AUTHOR("Jaroslav Kysela <perex@perex.cz>");
 MODULE_DESCRIPTION("S3 SonicVibes PCI");
 MODULE_LICENSE("GPL");
 
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-#define SUPPORT_JOYSTICK 1
-#endif
-
 static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;	/* Index 0-MAX */
 static char *id[SNDRV_CARDS] = SNDRV_DEFAULT_STR;	/* ID for this card */
 static bool enable[SNDRV_CARDS] = SNDRV_DEFAULT_ENABLE_PNP;	/* Enable this card */
@@ -188,7 +183,6 @@ struct sonicvibes {
 	unsigned long enh_port;
 	unsigned long synth_port;
 	unsigned long midi_port;
-	unsigned long game_port;
 	unsigned int dmaa_port;
 	struct resource *res_dmaa;
 	unsigned int dmac_port;
@@ -220,10 +214,6 @@ struct sonicvibes {
 
 	struct snd_kcontrol *master_mute;
 	struct snd_kcontrol *master_volume;
-
-#ifdef SUPPORT_JOYSTICK
-	struct gameport *gameport;
-#endif
 };
 
 static const struct pci_device_id snd_sonic_ids[] = {
@@ -1125,54 +1115,11 @@ static void snd_sonicvibes_proc_init(struct sonicvibes *sonic)
 
  */
 
-#ifdef SUPPORT_JOYSTICK
-static const struct snd_kcontrol_new snd_sonicvibes_game_control =
-SONICVIBES_SINGLE("Joystick Speed", 0, SV_IREG_GAME_PORT, 1, 15, 0);
-
-static int snd_sonicvibes_create_gameport(struct sonicvibes *sonic)
-{
-	struct gameport *gp;
-	int err;
-
-	sonic->gameport = gp = gameport_allocate_port();
-	if (!gp) {
-		dev_err(sonic->card->dev,
-			"sonicvibes: cannot allocate memory for gameport\n");
-		return -ENOMEM;
-	}
-
-	gameport_set_name(gp, "SonicVibes Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(sonic->pci));
-	gameport_set_dev_parent(gp, &sonic->pci->dev);
-	gp->io = sonic->game_port;
-
-	gameport_register_port(gp);
-
-	err = snd_ctl_add(sonic->card,
-		snd_ctl_new1(&snd_sonicvibes_game_control, sonic));
-	if (err < 0)
-		return err;
-
-	return 0;
-}
-
-static void snd_sonicvibes_free_gameport(struct sonicvibes *sonic)
-{
-	if (sonic->gameport) {
-		gameport_unregister_port(sonic->gameport);
-		sonic->gameport = NULL;
-	}
-}
-#else
-static inline int snd_sonicvibes_create_gameport(struct sonicvibes *sonic) { return -ENOSYS; }
-static inline void snd_sonicvibes_free_gameport(struct sonicvibes *sonic) { }
-#endif
 
 static void snd_sonicvibes_free(struct snd_card *card)
 {
 	struct sonicvibes *sonic = card->private_data;
 
-	snd_sonicvibes_free_gameport(sonic);
 	pci_write_config_dword(sonic->pci, 0x40, sonic->dmaa_port);
 	pci_write_config_dword(sonic->pci, 0x48, sonic->dmac_port);
 }
@@ -1210,7 +1157,6 @@ static int snd_sonicvibes_create(struct snd_card *card,
 	sonic->enh_port = pci_resource_start(pci, 1);
 	sonic->synth_port = pci_resource_start(pci, 2);
 	sonic->midi_port = pci_resource_start(pci, 3);
-	sonic->game_port = pci_resource_start(pci, 4);
 
 	if (devm_request_irq(&pci->dev, pci->irq, snd_sonicvibes_interrupt,
 			     IRQF_SHARED, KBUILD_MODNAME, sonic)) {
@@ -1421,10 +1367,6 @@ static int snd_sonic_probe(struct pci_dev *pci,
 	if (err < 0)
 		return err;
 
-	err = snd_sonicvibes_create_gameport(sonic);
-	if (err < 0)
-		return err;
-
 	err = snd_card_register(card);
 	if (err < 0)
 		return err;
-- 
2.43.0

