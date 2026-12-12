Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069845;
	b=wc99O0azjcH8sOgrKa5uHPfaFYojLMGHZ9vSBCzGoLET3NanE71Je//rO3GRbfoabY/x
	 Ssi9JdFfrAc6utGLtCS4bJBX7vGLoG8AIakrgZjBt7wlgCTTExT4rh7V+UZ3ZhqeZeHNU
	 hhv9sut7iCcjY6xwADCinUEmkVrIXq1hPrGv+kLg3T1TV5Yc8Yza9XZf3pjVgsM5Dm3yq
	 cY4UtfS9X81NguZ6nxtIYPI4VntuOQJULgIMcGNhlU0n6kySmrlJPRI17wxugSF0BjmFP
	 C3fkks+tRMfi6ckZFMh/xFA/8lwEuNFD8QXOaIrD0QqMXtEPlwFTH41gS1qCTx+BuFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9Vxq2RWWYwMaz2HhB2OzTP0ocBYmKHG/h79GQurIvM=;
	b=1ov7rPEULviwwqsJohmlhZy2QY/FG/daDeIyW/vjWc6xfAxSUFGrW+FeivWvQrhw7PVF
	 kWeG0jtRd5HJYN6OKoWLE++05ojJjr4iLvAEGIBzuj7ibrRlBaLX9nnj0/VRvwffp8WOt
	 17a8NstIPXtxjVqR6i5pzRO75BZxvoh3H+lRTGFIDxTxEpojdFUkwxEliHL+dzKZAM4ba
	 Dkl6FaWb4pvd3qvTwtn5p5rVpQsMnxV/yfyhlPPT70shKPFRQPoPeKM9zCZBJR/JdygdT
	 aPYfJH+KL53ZfqoBhRgI41TgOzg/nC7BwUVlzF2Y8lNhqwDd3t1w7u5NsYgit0sEBEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSVzH1vp;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698F6606A329
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSVzH1vp
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1b56ef9fef7so149681c88.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069844; x=1797674644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Vxq2RWWYwMaz2HhB2OzTP0ocBYmKHG/h79GQurIvM=;
        b=xSVzH1vpgum06Ila+yPktsjt7En33AVORmL/9zy1QOVH76yUxoGeqgogSTlIEful+/
         e4upBlpuWFRCHv+ZHcNq2D4bJrshP6fGfWpc6cvYBPc2j/ZVPZ5ZU8hTxKbN6yJ8OGIR
         TwRkvtTwxI6DN5LtIUl+0Bb9F0QBUH4ySiAqh+WCeNqScMSNGBFjY9eYAfG5XRYishod
         Ofe3DLxrak/lwqu7SkDfHp77gsgMhNNzhPwq2N2v6Q9gwWk+ClVU5EzfT/p64Zrks+h+
         cnYWmEJDF8jvLBx8pG4TQZUexdPrGpilco+m6PjKax2fHLwMBBXGym3FgP6Z4ngFRnqL
         MvlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069844; x=1797674644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9Vxq2RWWYwMaz2HhB2OzTP0ocBYmKHG/h79GQurIvM=;
        b=oHHj4P7X7BPKx6p/BNV+meEP62KbIjc/smAaUwbntvMv56xdRkXJbt+Jz0H+W90gqP
         LyYsgUTvzKPfaSvZusXPYQbC2xy7ELAjfNc9fABVrS2ugIM8r3DKF4wUVA4Hrff1syPt
         2FS4K2CEEVI4Y0D8HJTF6ULMZYP6UGvE/NE5bjMtuGmTJQ/RwIEVYwV9QqQb1TCdTzQY
         A/WFNGckDF99hnECPOgJMO/YxMxwPWOav76u2WD45wqCzidAZyvQ15p3O7rT/acwzg9c
         Z4lHPnsoQ05YX3CrXAK/KwhwO9C0ps6LzHh7VigZrKKpZYrEkp5Yq6qBr9iiyhxXs07e
         gjHg==
X-Forwarded-Encrypted: i=1; AL+hErEGzWmq+/c2tapWE73kbJ3iu+AxH5BgxrDCfBmTsZFdAf/lld9Y5ObXXJLpAdmJEzV3rUCfOuRmPuyXxQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/SCBeckREFXghm//Lmkf3mcsPqITTE+sH/RMmh9xJmKV2JnOpT
	icJXbVJZI3+8V0iHmTV4DVy0vCWTMaIVIvpl8ujUf5J3UeXBy/8gAn+S
X-Gm-Gg: AZFdTZcWt4ae/xEqn8fScdIc1d5NOcMDE++Wz/ABzl3MT5w9vWUkqBi5us58d2FLyHE
	yr/jYHx237iX/qEm72c6sIVdGZcQVoioCA64V5Ah2jILGvuCJzTkQy8jRip5kq4RRuaPK2eB6Mk
	vsvKhXC3XITjAvqMyS6UwvkWkg8Nhg1UriyBF/lrqLN1U/ngJvNXW2KeM7Erl/hsBaZaOPLV5lM
	gAt6O1o533P0aLweLxXukoBev6QCixn882WYI3r52hBY/RTh40Q33i5153kNW8hCaDX26a6HTmS
	yjqsaG4sMU6TGY1JuB7ghoRTaIkKjF0LBBsJPPT0N84t18jvBDmIT6LCDJKABI+RbwufIjgooGi
	FfEYRH+rmxYVprjkfmRvKsgjzBIo2lr64WAj5uD0II1VRQp/u1UWsBA/h1UQfXfQO5cuKpaLiDW
	ryuF9H3c6Kyej16B7OSUqUzWjP042G/Bm8P8/+XkSZwosxdN3EeXZuzEp84R/xxwh4LYfBGSVJQ
	kUTGXPix8ExfADkZR8+O/XnIDIhxZEaMEgYNAqNbCS4jnI8F8WPWziE6OsdPVe3tX8HqPRJVNUn
	GVSszB/1FhwyGA8YEFG/FgBSI4iwfK5Wx6YOaC5sWM2c9R1QbIBH9rzdQa/0yJx6oO9toPyi8Y8
	D+m9mzYttqfOOyG7yi/h4k+GA9QSD1PlrERihdwE1kFt8YKrJb2TFeVmbRNp7qDNKnI2esYKhFx
	JPkuYOFk5Fp98+X1M3e7A=
X-Received: by 2002:a05:701b:2041:10b0:1b6:1917:4c98 with SMTP id a92af1059eb24-1b62167cbefmr1171955c88.11.1797069843515;
        Sat, 12 Dec 2026 02:04:03 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:03 -0800 (PST)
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
Subject: [PATCH 08/30] ALSA: cs4281: remove gameport support
Date: Sat, 12 Dec 2026 02:02:13 -0800
Message-ID: <20261212100235.42454-9-enelsonmoore@gmail.com>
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
it from the cs4281 sound driver.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/cs4281.c | 114 ---------------------------------------------
 1 file changed, 114 deletions(-)

diff --git a/sound/pci/cs4281.c b/sound/pci/cs4281.c
index b831f1d50750..d0fc38c169ed 100644
--- a/sound/pci/cs4281.c
+++ b/sound/pci/cs4281.c
@@ -10,7 +10,6 @@
 #include <linux/init.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
-#include <linux/gameport.h>
 #include <linux/module.h>
 #include <sound/core.h>
 #include <sound/control.h>
@@ -468,8 +467,6 @@ struct cs4281 {
 	unsigned int midcr;
 	unsigned int uartm;
 
-	struct gameport *gameport;
-
 	u32 suspend_regs[SUSPEND_REGISTERS];
 };
 
@@ -1153,120 +1150,10 @@ static void snd_cs4281_proc_init(struct cs4281 *chip)
 	}
 }
 
-/*
- * joystick support
- */
-
-#if IS_REACHABLE(CONFIG_GAMEPORT)
-
-static void snd_cs4281_gameport_trigger(struct gameport *gameport)
-{
-	struct cs4281 *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return;
-	snd_cs4281_pokeBA0(chip, BA0_JSPT, 0xff);
-}
-
-static unsigned char snd_cs4281_gameport_read(struct gameport *gameport)
-{
-	struct cs4281 *chip = gameport_get_port_data(gameport);
-
-	if (snd_BUG_ON(!chip))
-		return 0;
-	return snd_cs4281_peekBA0(chip, BA0_JSPT);
-}
-
-#ifdef COOKED_MODE
-static int snd_cs4281_gameport_cooked_read(struct gameport *gameport,
-					   int *axes, int *buttons)
-{
-	struct cs4281 *chip = gameport_get_port_data(gameport);
-	unsigned js1, js2, jst;
-	
-	if (snd_BUG_ON(!chip))
-		return 0;
-
-	js1 = snd_cs4281_peekBA0(chip, BA0_JSC1);
-	js2 = snd_cs4281_peekBA0(chip, BA0_JSC2);
-	jst = snd_cs4281_peekBA0(chip, BA0_JSPT);
-	
-	*buttons = (~jst >> 4) & 0x0F; 
-	
-	axes[0] = ((js1 & JSC1_Y1V_MASK) >> JSC1_Y1V_SHIFT) & 0xFFFF;
-	axes[1] = ((js1 & JSC1_X1V_MASK) >> JSC1_X1V_SHIFT) & 0xFFFF;
-	axes[2] = ((js2 & JSC2_Y2V_MASK) >> JSC2_Y2V_SHIFT) & 0xFFFF;
-	axes[3] = ((js2 & JSC2_X2V_MASK) >> JSC2_X2V_SHIFT) & 0xFFFF;
-
-	for (jst = 0; jst < 4; ++jst)
-		if (axes[jst] == 0xFFFF) axes[jst] = -1;
-	return 0;
-}
-#else
-#define snd_cs4281_gameport_cooked_read	NULL
-#endif
-
-static int snd_cs4281_gameport_open(struct gameport *gameport, int mode)
-{
-	switch (mode) {
-#ifdef COOKED_MODE
-	case GAMEPORT_MODE_COOKED:
-		return 0;
-#endif
-	case GAMEPORT_MODE_RAW:
-		return 0;
-	default:
-		return -1;
-	}
-	return 0;
-}
-
-static int snd_cs4281_create_gameport(struct cs4281 *chip)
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
-	gameport_set_name(gp, "CS4281 Gameport");
-	gameport_set_phys(gp, "pci%s/gameport0", pci_name(chip->pci));
-	gameport_set_dev_parent(gp, &chip->pci->dev);
-	gp->open = snd_cs4281_gameport_open;
-	gp->read = snd_cs4281_gameport_read;
-	gp->trigger = snd_cs4281_gameport_trigger;
-	gp->cooked_read = snd_cs4281_gameport_cooked_read;
-	gameport_set_port_data(gp, chip);
-
-	snd_cs4281_pokeBA0(chip, BA0_JSIO, 0xFF); // ?
-	snd_cs4281_pokeBA0(chip, BA0_JSCTL, JSCTL_SP_MEDIUM_SLOW);
-
-	gameport_register_port(gp);
-
-	return 0;
-}
-
-static void snd_cs4281_free_gameport(struct cs4281 *chip)
-{
-	if (chip->gameport) {
-		gameport_unregister_port(chip->gameport);
-		chip->gameport = NULL;
-	}
-}
-#else
-static inline int snd_cs4281_create_gameport(struct cs4281 *chip) { return -ENOSYS; }
-static inline void snd_cs4281_free_gameport(struct cs4281 *chip) { }
-#endif /* IS_REACHABLE(CONFIG_GAMEPORT) */
-
 static void snd_cs4281_free(struct snd_card *card)
 {
 	struct cs4281 *chip = card->private_data;
 
-	snd_cs4281_free_gameport(chip);
-
 	/* Mask interrupts */
 	snd_cs4281_pokeBA0(chip, BA0_HIMR, 0x7fffffff);
 	/* Stop the DLL Clock logic. */
@@ -1855,7 +1742,6 @@ static int snd_cs4281_probe(struct pci_dev *pci,
 	err = snd_opl3_hwdep_new(opl3, 0, 1, NULL);
 	if (err < 0)
 		return err;
-	snd_cs4281_create_gameport(chip);
 	strscpy(card->driver, "CS4281");
 	strscpy(card->shortname, "Cirrus Logic CS4281");
 	sprintf(card->longname, "%s at 0x%lx, irq %d",
-- 
2.43.0

