Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070043;
	b=2RIID4dwxSVqc/aJZC//lDRzpz3DRUZat0LfCRQvpNeAp2aWk4Xqn/sTiJ7r4tjrt+JU
	 6vwG4zBizXulBM7FUytOajNUq7UtrBXRopeb0M0HA15EcdlWRAm8nDvn839e5JEahnufY
	 /vn8ktP6b+Ewh3OMT2smclz/ba51HcR5XI4WDAOsN4/gs3Yc6NfR4b5rbsbGRWMlxGms4
	 tcNJRXOGCNwHeCoaxMmp5NldCNVxE7xRydCnkwu1XkVJe8YoBpSdX9OnQJlBqmyKB3SVx
	 NkZPx28DHqxHgQSPljaYXztWYLtGW5BhyfIwUVouqJKMZaL5mHA3eWQA5zR+4V9f9Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
	b=lRop6LAa1xc8a3ijrMZiEgzjHQ5mRJfZdFag96x7kEzPzozNsP9sGf9cHQdptnzRUArA
	 5wtQlZcp0PD6uvy9Bu7r5B5zQ6bfx+ghxpaMwyxbsyvEiS5UBG+j1TDn1UCiAnpMOajV+
	 2Kgdcjaw5tfiz4+AGERCm1Vi0Miy4EKYS4pZyTy29NpNM6eenWgLLFcXWmdIK1/KLAPFk
	 kcRlBpWKar2STENn/45ODJFdy2txXVsw0Noq83P0u17NcNCddH2ndswBNopBfl25sgKwz
	 vSQpoyQ3Wz237nUB0BvNFY6gJixMu8Mdz9zVqkUAhQsGej9kxvtCJ1JBML4Yi4+u1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91C3606A338
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91C3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7cBdYTq
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso2125217eec.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070042; x=1797674842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=B7cBdYTq/AQjMGgjt+g2L4lhm7Y3Ji+NS0Qg9+hszz3YpnHvsoZNsaPGOG9B4rgrIv
         DDDyMjxBZZsP6eeEKLPpA8RGweT+CkBz9b8RGaqkRT9kcLZT6mPj+DkHb7HiHXqEz7jy
         COtOCIXa/UGjam711aC7rz+t0pog/iiRd7FPSOCLOgWmJ4xexbUzJNccro4b8Dt2qAis
         E21ZPdSmi97dBlL4iJgU9v45ZcOkPRIMznJ3q1EFB6MVA96cQoT5TGCLdHpf1zF9AImb
         qCZdOWNjuRpCsUb/YvcIn73J+cvbjAxKz3ZUyGr5ChonoNE+DSWu+G1aHqSwgHEnvEdb
         vyRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070042; x=1797674842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kx0PzVFcfc2S1nLwtE4U5J0mY8V6kIDlUtK48C14WrY=;
        b=YuYPW5Gww9judSFu2lA19ALzow73SiLFJaiiM/kc7sM5UVmi5It0M+u/zHvuCp3KjH
         IdAtZ7L4h2L7VKb2/yNgMvqbz9PKd7URh+9Janm+F1T+c2sIJn4fR0scfbtSoWk1mLeb
         HU1F8tA8lg/VRxAAP2MfN3xpP32hRmbRyrsuVZXw4q12Eq3y47tXNWTYlf2/CILISEpr
         gXA5+MroySCVdMAtrlwu86CwjewwK2Fs8o9iAcxhgA839QMucxAxij/fCGlSo4ckJPLZ
         t9EuOcqBlL7aGONuJ/7uaG73zY0beU7B7l0tiQzcMQz0UfXZ94iTb8ibk2dQXQNR/Fsb
         j/Ag==
X-Forwarded-Encrypted: i=1; AL+hErFnHHvFxWq/9qsN5DQLnAeT82VfE7GXEEfkbnRotg44JK4mBQ6VgOUIHzn7w2E0v7ViM5PaWYit9YD5OQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/00y/xcb5zwbuG6bOxDJXqZsswdOtlSy+3nxoiMl6Tdf6VGKGW
	/1ZWo80IbqlDaiJi4LDZHMWkqCvYMPJhGrKaYbsnD1aKcxkUPDsH4CTu
X-Gm-Gg: AZFdTZeLfgu/Z/p5peF6uvDVnnnUi9TpH8lmxfgJapnwn2jwRefI63xiNsqU0zhxCpF
	18eawZe1ygv/Ju92J4W2OZ62vM5aR7EvBESXzV4BgZaYNFDGE++HWt2BUABhgzzg/wORVcAsGSk
	5YsN52Fh3OM/wJbnDhARy2fd/HrpmocdRQTs6vHE4osXkkRjT423DUS+MHP9fuYQWA8tsqtVOzK
	3F4G8DKDXpcSD3i0Dck2F1H6FB6a339LxEAZSl1GHj1KENdPkSWKTA5yJW/n2GOIjkXy6QudzV4
	7otcGTmjBAaSAZOct1PeQGRLZeDyXr693/KA54YCKn1aY937CeqeyQZs1VCPmMJV9KsbUO+yS23
	p4ZlhYZf/l9ll2eZrgLU5nWDMpSwTP/nFmHy6hUy1Qc685ODUeCQWCjFChwzJXZftvrz2HferFC
	4+3Vj+icbCbIsLpezJjlSuMuCjwPrVve3wGlmdWMtlSVxDEUi4Tms6CxSogh0DP/l/mzVWKxL8G
	NjkWCoEEMoY/NHO7rxUydAdWDQCMiqGr02vECnuuGLA+JDiMdEzChvUO1d13YDyd/I4o3cv0XOt
	tkSJQoI0hg3Zs3u4cJFbHhir3VJmtz0rPKk2uWwrthNWdCWpnPPlZPwM6hz2kRNnx08eOeMU2Rz
	L+RZut2LeXlglejq75p7PbdZ4FBbRnrFVJ3X8xkeUatS6Dm5IuYKbuUX20hT6bTlvGBHR7/ZvN3
	teCKPgn0eDrJRrbYmBwiw=
X-Received: by 2002:a05:7022:299:10b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b62532bce7mr312512c88.24.1797070041813;
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:07:21 -0800 (PST)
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
Subject: [PATCH 27/30] ALSA: remove gameport-related code from <sound/core.h>
Date: Sat, 12 Dec 2026 02:02:32 -0800
Message-ID: <20261212100235.42454-28-enelsonmoore@gmail.com>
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

Now that gameport support has been removed from all ALSA drivers,
remove all gameport-related code from <sound/core.h>.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 include/sound/core.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/sound/core.h b/include/sound/core.h
index d6584967fd49..05ece5b91f52 100644
--- a/include/sound/core.h
+++ b/include/sound/core.h
@@ -411,13 +411,6 @@ void release_and_free_resource(struct resource *res);
 
 #define SNDRV_OSS_VERSION         ((3<<16)|(8<<8)|(1<<4)|(0))	/* 3.8.1a */
 
-/* for easier backward-porting */
-#if IS_ENABLED(CONFIG_GAMEPORT)
-#define gameport_set_dev_parent(gp,xdev) ((gp)->dev.parent = (xdev))
-#define gameport_set_port_data(gp,r) ((gp)->port_data = (r))
-#define gameport_get_port_data(gp) (gp)->port_data
-#endif
-
 /* PCI quirk list helper */
 struct snd_pci_quirk {
 	unsigned short subvendor;	/* PCI subvendor ID */
-- 
2.43.0

