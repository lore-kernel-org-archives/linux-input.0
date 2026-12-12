Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069903;
	b=zd+nxYfe9Of6ZgCSq291pX+aBc7wwULRUtS7qS364OLT7B6LEcOojV7pykNLOvfJIFqV
	 8qXqRdY1HppgzDKjmljwNEQn00JN/7Occ7B0N7Fx1iOXCBPDM2LmhX3eqFyZFZuxr5l+i
	 N9M/7LsivS3nn3j8yNjg2EORLQxDNrUNZUd1iA/n1yT5QjI28dcMB6b6Rd7TUe0P2Q7Zl
	 /CMD3d390xvw7lG1s3vzBcnIdKtJRj8ECboPGTpxZbTC8Cz0CqzaUpPwy8fEVUuw9p995
	 QSC2HAVXA4B2dl1g3GTXTDh8f25bF+KGHuxuYdv++NX5EdTabUZx+Eoe2YRt6/V+RlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
	b=s99su4fB9NwF16vr3cKoknauy0lTyAt0v441LfvUQdBuTxdyN2H+HE2N6JwRJ4elWTiv
	 PEK1wN8GFOCDf8e8N4q3g1UeWakxCxon8+pH9QpwxYxyww1CjwFO1s523rhJx4sDCK5mq
	 VJMqbSMrYvVfS1ApMunEupMxdAaUBF/8M5JRF8uhJHWUn268kqKuEDcs9PbPI7wQ64mFH
	 5A6d0cum11VyfAS8PDWUdwyWeWPmfjH52rhQ9jMjIk91qR4pbwfCnFlcoEtlTfW9t97bz
	 QwTxTpsW3nvY2X6p9vdZ4ArAPFjqIGrK0f07s/ZRXJoFH0XJhJ7p8C27GVnpNOUjU7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/iR4rg";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66337606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66337606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/iR4rg
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38753d0732aso604561eec.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069902; x=1797674702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=bT/iR4rgJWIA+lk7n7VrqJFnyhdHDAwlFJC6BwFBcPHi7K9IeBvJKpw05M+BMGpYMW
         oSq/I48ZXmKcbvcSCJ6tkIOeokKQeZzCozObdiWifZXxmZgaDwy9RzeSQdkqsel+lhMr
         UyKKS9zq3/yXUR1jN1x3++Y7Ob7mu5QBptJ5PH81tYxN4ht2uE8gb67DNhsZqsT3WQvQ
         aiJIgoorxOQd7z6Jt23v//XhKcl8pnoow0C0m/cxW7dezos8//yjtCMI/1tmeyyharCJ
         QjWyp563p9SJDzmqkZMgSrIdJwYK96nyI5LPraWfDxFtPjomh2w6mfRtNlAfsEMBUwUO
         +1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069902; x=1797674702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jxrmeNpyHlfGm9hbjRMpBTP4GfXP4e4YUQ/Bg2N70=;
        b=HLYBWiGRJUR6TkkaCH6ckSLsI8BqenkPg4VdgrZubBFKu7lMvhNESwPMD6ZUe++kPu
         9V7TFESOYy6yTyTY3bfXYDs4lUaHrIbT4Q6RthgD9bu+zXwNoCiaIQzcSvcc9+hWG9iQ
         qwKoPgZe+Y0bnruQjM9y1i4YWpNmRjfC480/yviicBKlYvONxXBpWXqWgRrpzBz3vkgm
         6idOTm0QZ1cnWag5NhEMEjtYAGCNSmjYihEajaGkQG/nxRMwL1VXxG3kOLIVPquKVLo7
         TOlP/dmtb2G2Bxs45A+wLgXmRqJHLKbBdYBPbz71bx31AIsVOZ/yvrGmtfK5dySJuog5
         vWyQ==
X-Forwarded-Encrypted: i=1; AL+hErF3ABxS13atoFAc2TSmts/pGLffV9xIbU7Rwf7MzGOHEKh9h3FE0venT7T/kOe4nQCTR5Gsw//1Ukjztw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8gXoiyuXbjRZha0dGaqmQlXav1rfyQvzRQnCwKHPNNXH3lxNvq
	GlCJZ9HuDdlsqVY5bdkveOaugt2z4v/wxCBNWweinzfFNfVRVaLZErGM
X-Gm-Gg: AZFdTZdGD19WrRWcv5K+skM1o0g5oibR3HjPV2C+AaiB91UdNt30l1GNagGz7b4yEms
	0v4frRKtmPj2qQ9KsHQx/qWOctuRGz/REELTtfnSGVDznu4gams6Icw+gkNTWWYBrIGe+FT6eQj
	qn7X9IO9G3VR6Kn4uF8WWgmqrJUCliMY4vvEBQ6SotbawCKo24kQgC5xN2FK1ipycHcFrkXQllD
	lV26hm3o25KERi4vQbbicLV24pWAnbhrd7NCuA75/OshbopEaZnW9mlXYpuNchyV3Hd/mYVxKrA
	AUJ4GIIPowT+St7o0LwcdbZvQkClsIldJdpG3VLl595za7iE4NyB/gRz3dzA6OtWtl+WMCjTfHv
	FjPvtUD6CFISqBMEP9nvTwyFcIN/gpJN3O1Q4Bn2lD7Ddvax5x81EZm8Rfrtdveboe98YyHkz+x
	npf89QGLLFk4hsKo5R4A695BJ3nOUcDzqXVinMUY5CzYqaDGErmqsDCgWPBQ9NFjmi7hz2AeRuf
	EcWdjor/5Jy13sVD+7XnkwxTBxiNL8MQwvKBfqdhjjIjga8BWTzrOB4DiOQf2xAD7sbHDP+qBjw
	4IzbeEJ10StJuth1B9H4hZB+8bB+xmx7VnWklf0lvJNVXoVVXO7EgXePspTACegtcq7iGhkTL3m
	Y3RfuHh2vAXXB0at3gNBugjRehguwpbfHEqf+sUWAPfkMXW2B9/wCGHRIREH1lk/hy46x4ayQFR
	nwRI+IkVuB7+UGDaE+MlhO
X-Received: by 2002:a05:701b:424c:20b0:1b2:4f97:27d7 with SMTP id a92af1059eb24-1b62538f03fmr313242c88.36.1797069901511;
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:01 -0800 (PST)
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
Subject: [PATCH 12/30] ALSA: es1688: remove gameport support
Date: Sat, 12 Dec 2026 02:02:17 -0800
Message-ID: <20261212100235.42454-13-enelsonmoore@gmail.com>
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
it from the es1688 sound driver. The meaning of the bit in register 0x40
is a guess, but very likely to be correct given that it is the only bit
set.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/es1688/es1688_lib.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/sound/isa/es1688/es1688_lib.c b/sound/isa/es1688/es1688_lib.c
index 59987dbc9ae9..a63ec0282e20 100644
--- a/sound/isa/es1688/es1688_lib.c
+++ b/sound/isa/es1688/es1688_lib.c
@@ -170,9 +170,9 @@ static int snd_es1688_probe(struct snd_es1688 *chip)
 		snd_es1688_write(chip, 0xb2, 0x00);	/* disable DMA */
 	}
 
-	/* enable joystick, but disable OPL3 */
+	/* disable joystick and OPL3 */
 	scoped_guard(spinlock_irqsave, &chip->mixer_lock) {
-		snd_es1688_mixer_write(chip, 0x40, 0x01);
+		snd_es1688_mixer_write(chip, 0x40, 0x00);
 	}
 
 	return 0;
@@ -183,8 +183,8 @@ static int snd_es1688_init(struct snd_es1688 * chip, int enable)
 	static const int irqs[16] = {-1, -1, 0, -1, -1, 1, -1, 2, -1, 0, 3, -1, -1, -1, -1, -1};
 	int cfg, irq_bits, dma, dma_bits, tmp, tmp1;
 
-	/* ok.. setup MPU-401 port and joystick and OPL3 */
-	cfg = 0x01;		/* enable joystick, but disable OPL3 */
+	/* ok.. setup MPU-401 port and OPL3 */
+	cfg = 0x00;		/* disable joystick and OPL3 */
 	if (enable && chip->mpu_port >= 0x300 && chip->mpu_irq > 0 && chip->hardware != ES1688_HW_688) {
 		tmp = (chip->mpu_port & 0x0f0) >> 4;
 		if (tmp <= 3) {
-- 
2.43.0

