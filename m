Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069792;
	b=fe/Y37CHUMBgSQI/3eoV6NwY3GWypGvXmpeffk6wIMzkBXYxDjPmMN5p7OKSZeQSKxdt
	 +ViIc3s6TNmgKD2kI3Q45wQ5CriY7+Vjt1RMTsGQ4MsmA8vOdhY5ghBPOGDyu7TaJqDlW
	 XG4YFr1bVfIyQGSGWoIzx3gvkfDjtUYNBfogxf+rW5oPr4dYylSaSSaXKHE1YyCTsXDkq
	 b3IR4lxDCAq7huqTCcI9tuhMbCmeOi9UuECd/4YFIwXtnGEG3EmqEsLEsV9M/g1/6CG7h
	 wWE78I+h+ZMvwwIh7PTO7GKOIQyNQ3nPQo+spmQKLghdqy3Sq+242WgNZ8kODhTcWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
	b=G7iaj2rNx5WrMa+juCKbBMUwZxjLJKJ7iIUvu8bhGtVlZYKxR5AiDALam36EgkqcG3du
	 tw4HHLlslLFKJXytSSDZvRzWKR5SytlDgylDZHczTKqBeXVTHvhrlw+W4BS0dIlrtWRxr
	 7XRuCMVGCjnm0wrUuyvjNxAmN2pOLapnGNo3spVnB98qyo9rFN+vZVY6ruTu3Q7CXOuKR
	 Hi/MAjoidjZ+2L57Op+cimEa2AiMnETHdQpMeQfsgj3rmSVm6VFZq+CTToRCa4n+AoBr/
	 dTfxQS4gfKHkim75xdnRwBV/uFITV3kCy9Q0q9cOBK3lkts2YRs2dNKbMxzxEH/AQRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs;
	arc=none smtp.remote-ip=74.125.82.66
Received: from mail-dl1-f66.google.com (mail-dl1-f66.google.com [74.125.82.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A018606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A018606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t86tdxVs
Received: by mail-dl1-f66.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079443c88.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069790; x=1797674590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=t86tdxVsUDjf3rMxe4p5UISHW6DyDQ0mFv8x6CuNKAXoKK83Jp0g3lGFcSZwihb2kP
         H9nZx3gqzkG5N6i3M1C/QVXvIFdxicU3zp2sLcavpuMYO5h5RXST4EHWTwgk/MW7SLov
         hgldU+51ZHWU/4DZgG+wSgCgqyXkEWel7GAfKEPxdlzpMH9BxV413h+wuYQjwTLYxFt0
         0t6OpdXBsOjjEBOfK5d84vc12PbqeZviU60SAyXzxaPsETiL3i9aj0tFLvlz44NMbWCn
         KfxxqEGF0FOVcJnguLcPJQ4N1CeGQNZSFnZaDgFQcAfu+4dBlD0UIeAZLR+bKVQEw9zI
         8D/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069790; x=1797674590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOruQeYrhX/4tbw8N880Ao6RoEEsoanGCAWoASCVwjg=;
        b=sAB49zS3tLDBIO7Y3M0xWrkl93ppMYAB1+vuxd6Pvd8oO2pE+CRDE6xxtwE74Hf0C7
         tn2IEQGZzxmOPvwldvxVZXeLNiu9BN3wpQALExBoeErDnOKYLxxxKYabuhDEFzCrUxMp
         7bDX43wLxTSlBajwBmu8JOQDO8zuoRH2lrydkD1zTN66KCM9r46Pptsr8CCu/xUi1sui
         fcSc6OaYr+l5oTJ6b6xo1mamXq0gRX+3eOTQFdTmUKHclFXhCaVcHbIpp6CEyPHFf8N7
         J/rpbAQt805q2Hr23wh/0altidFFcl/tWhzhDk46+VeO3HGBe5qEJvCCfsoozAwm2gog
         B5FQ==
X-Forwarded-Encrypted: i=1; AL+hErGPPyPktk5WmwboYS+UXRg8cVDqPye8Pn6Q8rVrmfXpjAPlcEAiDBO8FJ7EtYNA5X1vzhtWS+GmYnatXA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/HDoPSJes4EbrB1RUpw01pJFQLUadDjhqwa5Hr3Z+Dw0yRDsW
	vYTtY/DhAvJXaWOpc6Jpwh334bjgCP8kv9sHGtnrr0BlYIYBZ9/mLfn7
X-Gm-Gg: AZFdTZeqYUs5+FKUfjJHUZsilhyjJv1FWVESrF7RNj67zrMctA0QJ5bhMooSemUXZe7
	1P00B8gZIwHj6FwZtnDit7zUXh4horymuW+zx9xcag+XSsKIAg5K6f+9IpFWFfEwf3oFqN/Ic+7
	FixB5BaVq1GJcSHjRkCgKLcqNCmi71DfplePGcNkLhgoZ6kC2ygMSK+32NP63WJowo02Vf1v+vA
	5bbhyeJ5qyvXGqXG2ComEhOBAVNiAq9/FYiIAaHoXdyDs2Pl0CH5sHT1Ar6aP3qm/iWpm3HD9h5
	XOiRcVQ6Xq2kdaQEwjxJknkCiiOU5bU1qZyMLDlBqubtnnLaiPy21SmtMoiHd+8xohczZ0l44Rc
	WFkISy7Km+nPFToGN3SvFhSK7+3R7SC95x1bN5EQhr009I9Vap1AjIR/eGc4UxfJvcdJltMbY1c
	odwPRKIlOvohDzReDbW1oPWpbkNVbNwiOyzjraMXwe0L02r7jQEryQPoLxkcUd8jfXmL/lg+PeK
	ywT0y+c1Pqyxonsy7XMG6TeyEKkdEDhN8RneILwvN5coWncUZjhRmYuYuy6fLL7B+t8EEvTqWXi
	702XDhKQo2KAAavfBUL1FIHZnHxs3U2KTANVO4ns5fR4ebWdiggx4N5Ek77+wLWgVduLoMXVNTv
	wUKFSII0QK+EK2zydGC7RzmJF7ccYu6J9ZPYPnEKw4uiokIgPnfT8YlTUZS+smiEacmbaBG+tZ2
	qxQwt0FeHN4sDiAzlqwxs=
X-Received: by 2002:a05:701b:42c9:10b0:1b6:161f:b010 with SMTP id a92af1059eb24-1b621130870mr1194710c88.12.1797069790241;
        Sat, 12 Dec 2026 02:03:10 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:09 -0800 (PST)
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
Subject: [PATCH 01/30] ALSA: ad1889: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:06 -0800
Message-ID: <20261212100235.42454-2-enelsonmoore@gmail.com>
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
it from the ad1889 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/ad1889.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/ad1889.c b/sound/pci/ad1889.c
index 42a8fa3f4fdc..6a68eca01f3f 100644
--- a/sound/pci/ad1889.c
+++ b/sound/pci/ad1889.c
@@ -16,7 +16,6 @@
  *	Better AC97 support (VSR...)?
  *	PM support
  *	MIDI support
- *	Game Port support
  *	SG DMA support (this will need *a lot* of work)
  */
 
-- 
2.43.0

