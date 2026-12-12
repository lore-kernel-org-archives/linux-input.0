Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069910;
	b=Dj7ps4+i03K6QpPvCzj2YzXT3MqS/ep7CXRXZrZ1p2CIMetqBkSj14Oz/zpWuNvAvumW
	 +woMl3xxHEvkbzguaySDAkEIs8fDBzdfOmHzpsXlUTO1wc42Kaufhomk5H+kxhFBLA94u
	 svZu/11sWv7f9FTS6+P6S4FIavVhCZTl81mg4iSaLr39OaZD4wDLeYvCypGAXIM18H/x2
	 gwhzrJSI1V9IFTiOr/d35kc7uJ+13hDfI1CAHv4pWYbechp/5NA+uOBlSBcB2RSESbPmK
	 7jonZJDdk07GXcdxgJsgDnhD137cwAVGf++fgm6LWP4sHe+E7R73CMkTOdr56DD+foA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
	b=e0v/10tMAvALDEcUOBx0T5vAj//wfekEzV8Cg5Qc/nkoAC01z2JRsvGoyP30pEPQbpHt
	 fVz2QfM9DN7ncBUhAdsd/HKwnozbE3mTTXoX4RDvN1CeyZdMT2XYKREFP1EjvAUbRFyq+
	 rU/BUkO7KxE4Ije7ODGi8f4Hgo+FALeto+1RkSYbrrMeFjKk8UHRX/r9Iht89PDUfQYrX
	 5Ps1QM7f7Hsz3kEALlOiMEvJesaGcsvxdpYPIySZ8pCOd+Zw3byrlY2hDFWa7jTpyZar7
	 Vvy+cmoBVCgHMTXR4r4XonVSZ3WV1lgP5/bEgaaFOkkZxPnG5xOgxb9bkFf2vLfIkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DDB606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQZFQuX
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so604441c88.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069909; x=1797674709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=xZQZFQuXuw0rkl+FbtBhNxay00cRcyKMwPKj9eqwDfDP4GLGv7bR7R7xJN5xtU86GB
         bFLxa0b1PGu3oK9VdCPYgDcYkxnYbh1iYRT3teEJG8l5AwX8qkSdvjHCflG1C4Uye4du
         mZJPrTmhkSbK9WrZ7SAQgdgvuag8ngJ32sQhFwZgBTy7O4AQ39wX3Q1vuQSkHOG6XMvt
         0PiC1iibDFfsdjmp/6Aquvwy3JynRVw10hAU06C+6MTcC2G58tnK41xYWAEWUwmQRBPt
         CY9FqvgNYetBO6aCxOswcLnwxEGIDH4cakEXsLMiKuvQPHyvGpSH1d0SiVjpIlOiI8Iq
         iHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069909; x=1797674709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cM6bSIknsRdX/Qe43HJerprRBddWKjd9+qqWVc2v7M=;
        b=R/iqHUe0j6kPMKmUWDrTK5YgUsW1kwujFmnU04gIsE8Eyp4OaVZnDofvXnhTcjrPPj
         ZG5MUgLnhZN018W49XM5XNzMqbGk8e9ovtA95g9T+tHk7Z+RoEiU44XhNGradZl0nOgr
         Y6C+kotKDT/kbO7I8crjF6olnpcfgYidnJwQgLLap0MTO4aubaEQ/2+eethi2wiPz+Ya
         aByMxphkKuWeLaA9rq2dz+e7X7cnjDRS0u8NDRIh1apOZJpbqBCo5CTf5bmKtMVDm0n6
         eyJ79MzmCYJ7wz19kycfOId2JTXGa+nQIL+IkDDm4rZt7SqTBGgbtt2GlTYk4R9wMnXU
         cTGw==
X-Forwarded-Encrypted: i=1; AL+hErFdQkCTzxZUDIfmz3NhmD56I/9btN2i41uEByLYnP6voAoWDPyKlch3rZKARJBWvi0ond1oemb1jRdpGg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/tShA/0PCUeWHmkwXjaXIsMF1l+8uM7T/m58wA3Dbgqxlb55YM
	9mN0+j2NjNDMGmePVTZc2MM7sBDrEE3lH1uag/2+8tOKk4v46uftgzCe
X-Gm-Gg: AZFdTZcrfK9QQdHUHQqs2RyODBRewE2nGFiKHSu3FJafckCFhli8+Nc0YnUlpxW24Uh
	B7PJyh6GL9XwuRffOhpHGa3abCq5lb7gpMAjfZw4MJObtpDn/5X9/BE30UCCmimKdn1AIdeX+/7
	xWdfPkfLYl0SoOGb4NpcSMF0kpwwpyeNDk0gFrrVLTrRhj4TgCwcMaIWWy5K11TH5823Ux8hm/V
	Fxxl5Vi/5exNS7Bzu+mdz56MTuuCfFlle7rLfAx6TwWIAaEj/yyKAwhF4ZXPmOvYbxRGUVPS9V4
	0M9MThIgqNg0aZIZ5Z51gdZHgD6e8UoW8wVHf5H0PViZooc1DVgrdKEMikIAUVMCECNv3JDbfp/
	MQIXCLF3JREMMjORxaAQId2Uw65sEOin4SLe9mjK6bBhlIQ4ItdKmNIgEZWluNBxQO94gYSeM8q
	XIsAEig4m53i5DweO1KLlFaAtXRTo6Dk2qmP9dpg2yVTGp2Q6QQlVdCgf4lk1OucwO5ze/GuVe7
	/9k80j8/AISZ5ZhcnnZrtZgLXop93biyK1S1M14XuSwGEA4bnf+FBebxv8X/Sb09mmcDg47Jnx3
	OMrU0IZq4oYIPOiG9NOyiCBVenmsafg/JhLT1KBxED5Z05QzyUwCMlRjlUrBMMpLfiGIOrPIGmp
	T5uOmh1PAdRRPThgi17Ra+xeKMRBkRqEymN1cKxg74hCUuhHlnoewPbWGkQOBaz4u61qPjKVYNo
	WSYr4tqa9DhQ/E3oU3K50P/kbLNUYOhnPbpW6Rf8sO
X-Received: by 2002:a05:7023:c9c7:10b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b62529ea82mr290969c88.16.1797069908648;
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:08 -0800 (PST)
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
Subject: [PATCH 13/30] ALSA: es18xx: remove gameport support
Date: Sat, 12 Dec 2026 02:02:18 -0800
Message-ID: <20261212100235.42454-14-enelsonmoore@gmail.com>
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
it from the es18xx sound driver. The value of the joystick bit in
register 0x40 is a guess based on the es1688 driver, but very likely to
be correct given that it is the only bit set in that driver,

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es18xx.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/isa/es18xx.c b/sound/isa/es18xx.c
index 3cadbf7cf238..6a891ac63ec8 100644
--- a/sound/isa/es18xx.c
+++ b/sound/isa/es18xx.c
@@ -1458,10 +1458,9 @@ static int snd_es18xx_initialize(struct snd_es18xx *chip,
 		snd_es18xx_mixer_write(chip, 0x64, 0x06);
 		if (mpu_port > 0 && mpu_port != SNDRV_AUTO_PORT) {
 			/* MPU401 share irq with audio
-			   Joystick enabled
 			   FM enabled */
 			snd_es18xx_mixer_write(chip, 0x40,
-					       0x43 | (mpu_port & 0xf0) >> 1);
+					       0x42 | (mpu_port & 0xf0) >> 1);
 		}
 		snd_es18xx_mixer_write(chip, 0x7f, ((irqmask + 1) << 1) | 0x01);
 	}
-- 
2.43.0

