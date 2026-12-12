Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069937;
	b=TasfW8VEtF4+hTTbpUuFO6DpA1rVedVLDc5YjzgmJqN4ATz+Lnx6kTdd8im57VoaF1VI
	 0s52VvxObgh0WRDiyNwv7qVdYXOGW0pyDJpc7cgPVlZUAVN2xEMzR/dRf4S7KHxwx6uX2
	 Ffxw+OKziyC77mgmiPqAz3HREGn0Cgsn7XZwl0+qHBzBXUpE/2bTq4uPmBSZDDbtS3Nnz
	 GSNWd8GyWWUM+RBi23ooZAHnD1Yf4GyWd+ALOnfsnFuZpfXw173hqNE8swKtGMM8IToHu
	 ep8bCFMCoDkdoBT1itOgEfcPkPkRPjuzTeesMlme+wOpB2c0T6PdOX8JlPVaPveRABg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
	b=2TrvqsuoTktF9jPvPP13W+O/c0N/qInQVilOQDO86yCvcGQzh1swO4GAF43E3aXqUAZ9
	 PFIf38G0sRP9xMixDmWPjJCngeONIDdG7lKoCKiGT3kRcHNTC+j4yUqp1qlO0kjKixFPK
	 cexFanFnnzZk8fKuNWMBfmgEJOU/YGvop4/mpZzxvqZESeCUtzuqzfR9zGQTz9JT21Uoj
	 PSIaP0njlrKyudbVMDZmML4o9YHvNa4d5BbhYFUDYbvqE2SZlhc7twoeqlBsSSpldxo1v
	 zZpbYnuwqWpm/h/73u02sMNC1wCaq686a1C1HVjIn3SkJ2wv7ThG3/pSs1sdUfSE32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv;
	arc=none smtp.remote-ip=74.125.82.68
Received: from mail-dl1-f68.google.com (mail-dl1-f68.google.com [74.125.82.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2C7606A329
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2C7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yL1y9zxv
Received: by mail-dl1-f68.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1080742c88.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069936; x=1797674736; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=yL1y9zxvhrUKHtrrnBTAyQa6Xjo1UvhP8uxIObTbH8ZqJl+s6sSjSpo015CljHNHMc
         RuI7tw9VcXTM9jy5tUsjLVaf9QlQfXGDYlmbNvi97SzfxSi66JhkFqvj9DC7rfIDt/5T
         hQj3XcIrdr7BM0u/vMSaR7EEzWh84Nib2fwlIyL6SQjiDVWsJUbSp1psH8cXqpDqY9Bl
         iRH0p6MmwgW3g5bODQ0i7oe56xbTbrn95bmHfufPOCfY4XrzkGQGUFM1FoafpmO3CO7a
         ycskFAayQUBFuMUCtEeYFO2n5MOz3Pvfl49P+3l6P7kte+bhEVv7yXOWcGPF8VDpPTNZ
         aFSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069936; x=1797674736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsC2gKoqLS4ayxf7yy5waVee/F2Zdiy4mhfKgC6iuD4=;
        b=Sfj0F6mURKD+HLDEaNydZ52spfpdoYO9kLuqfPHjpY6X13kJmyRz5hoXjpDLX6ciDa
         9lQdD+WLVm0Ug9ORlq+U8UyFkzSHwq/sO/aJd2fnHI81JIHPfSC2XP1ysb3zMiBnD5ok
         NbJS3r9s7MiOdSZpFutptX+n36D69Dk/JHYWxDWVy4lK8e2W/wKBLwu7vyVGjLZbmE/6
         zZkdtJ6zy/FJBHcTB91Rr0o3sQcY2kqx8fYJMu36CsbaiKqDB3gfXJUs+YCq4U+ldkgK
         4lbWkmtXsdoouo9ufcE/Xk4dHq6/MfG3qzsYEaOK7dDrJh+RM6J6VVJwAJQ15KD9jkdu
         x4tQ==
X-Forwarded-Encrypted: i=1; AL+hErEe8+HOrIIWkVuNatMgpRa6XAAPoLJz3uzJ1tnWklpvcmHucDdz/N5Jvm8jAcQ8O412TGeLDqucIsFUCg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/n5qb/Y9jN1zwR8mT2boFShWDrK8jNcTQ/GBWrwbDS3F5nrp4l
	CHuS8B7Y3zCXqmwaSEIzMD7TdbsPtVjNZoIocUvpOCwb2vA7EHq4TLGF
X-Gm-Gg: AZFdTZepXDOmA56m83VG1mvJ9WY1U+dIyI4KD9rzfosXqHkri1zCp0BPASftGW86F+i
	Rdnw8DrgQoFNew+JeYcbGr1G5rkmoKvnf9zoGpije5GHduwrYnIhVJRfbs0BGbf/x4mESy64Q9M
	2jGMGMwx1jcpV8acrdRjdQVmbQV/30SeTLYxhGiyXcwDFG5AQt7bdGsn5TqS10V1ID3rptS/kLW
	vscNqU6UsemzAydXfrhQfWmuVKSc6teENUGlRC/xkQg53Gt4WLX0C/KGSGyk9uGOctwwtuLNRMY
	xDf/AtUCUdXBHaiwMNlYKCccg6h49Edk87gIXcxku140Txmac6DFnNYberDIMtCPz10QKpbpz09
	TW57qjUYyr0Ro3B3ABzj6Aih/3F1oTVDSatj7Bnwny7Zgz/QKFea5Vq8SQY/Z2XZY+O41gClNO9
	0vC/rQziRaV2yiuJipM9rYqG7gpoFvOokOHicMc0URikSneNtrG0Zw3wgWkQFITxkkm1M3pg54n
	4y7iusinlo8SH2PQqJLDXslM0QMQmtjCb+WMwexqBtx2n6KeX5CVJbontCWa5Dd7oLP0S7pTGvZ
	9+bryEAY7hTbzNVElbeAPEDg3mUIYejHz/1mvGTr9XY5rgvJsqRhKkR7qd6J3OxmHWVuPF8PxI1
	D/CqgwtgBF9QvEbEGswiII8jNgPeH0fhVUtcUNt0dJ9uG7y0JQny7/StTQocuFSgfzjBi+yl9uA
	CTaxbHYMOYr0ohZdEYZ1s=
X-Received: by 2002:a05:7022:318:b0:1b6:f9b:bdf9 with SMTP id a92af1059eb24-1b621119c5emr1983751c88.11.1797069935790;
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:35 -0800 (PST)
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
Subject: [PATCH 16/30] ALSA: galaxy: explain retained gameport-related code
Date: Sat, 12 Dec 2026 02:02:21 -0800
Message-ID: <20261212100235.42454-17-enelsonmoore@gmail.com>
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

Gameport support is being removed from the kernel. The galaxy sound
driver unconditionally sets a register bit that seems to enable the
gameport. Since it could possibly also affect other functionality and I
am not able to test on hardware, retain it and add a comment explaining
why.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/isa/galaxy/galaxy.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/isa/galaxy/galaxy.c b/sound/isa/galaxy/galaxy.c
index aa31744ed582..3a715dd97d87 100644
--- a/sound/isa/galaxy/galaxy.c
+++ b/sound/isa/galaxy/galaxy.c
@@ -365,6 +365,12 @@ static int snd_galaxy_match(struct device *dev, unsigned int n)
 		return 0;
 	}
 
+	/*
+	 * This is a remnant of gameport support. Removing it would probably
+	 * work, but since it could possibly also affect other functionality,
+	 * keeping it is the safer option without access to this hardware to
+	 * test the change.
+	 */
 	config[n] |= GALAXY_CONFIG_GAME_ENABLE;
 	return 1;
 }
-- 
2.43.0

