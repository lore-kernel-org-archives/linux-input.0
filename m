Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069799;
	b=njts0LrzBh59dAhQM0oVpc1MACHGvKTyIiA+n7tj4SDYfLZne5iQ0DllUpeEjlyMBBLM
	 QbU4VDoLKA99sf8LIxAjOfJZZ5xi8vfNDf+MB8iYH403YKDSAK9qnifEkJa3zcxZsbIO+
	 z/tom0U1llEo3ZsvLSw9+fnMch2aG50uMBwpg9PB+K73aPHr5mF+Yp8ifFz1+lRBfTUkt
	 Tm0tdV7jIxSCO0xSmtOPfp9FWw0LiYg7/t3lXXcYJrs7D5PT+W7/fOw1u0eMH5NKbunkU
	 qg4/Qz7O7s2EdwZF6W/IuifH+TwBATSA3AqCoffz9b8hhDPbKB+ggbi/etpVgne3XDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
	b=VhjDoeFh9p0PsNL1+Ptha9fyZFex+I0kh8guHvs3ivQWwfwWorXQOW1b7pUqaNkLqe4B
	 +JNs84sF8F1f/WZlvITfLH8MnkPFSK9SwdQUvIOP5uwsaORirUk3asqdwbFrAicy9+KqW
	 aMfDTDl666CMrqLdZCGuCvfsSLaFtXrT/tu0e1CbnoJzOEz1IwvyzW9nPrgsOoApaqyNw
	 AiNKGyX9O/N3+mWlVPJY26I9cRTBxRdRUqOPLt0Hbsgxo0pOKIg7WbxpWnylrpjI7AS52
	 pfotTS/yyKbMgKFeolJSyndg8CzydvTVVxty/BiUuFqm+8jzHjk75fb7SYHIOdx0Gyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6A4606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6A4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wO3dUYfU
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so525271eec.1
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069798; x=1797674598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=wO3dUYfUTBDrmti44shvnGdfoE91i9oNGU1hqKYAwAQ2iXLYtfznJ0i/bH1rGx5oVh
         zpKit5RuZBnfJBY3mpbx0Y0yV5fFiqw7D22teE0YrwgIrl/ZUlxRz/hTmmLxGmX/mVTS
         vRXjiYFvdHWyli+FwG+hrDpnLKLVocnwaAs7Tq2F6chJZefnL5mG/zjeNQLi2Okfwxpd
         uudTwmIsPz1Ys0yqXCWdAdDc1r9gJR9Y+CgRZrkHijt84dN7C4lVgVzMGWfpEeDYWjyD
         ncM/KrWA3iQqIrgzDwna9tiqcsm+1LHCLxpR3yjG3vdYEHopeBVGkCgxHaUG5DL6Jlv1
         xUXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069798; x=1797674598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJgDkvF8pwotagvLOM73owPMwZB9u4Ml/WjQ3kkMAeE=;
        b=lWNP/5mfZ4b8hk92QQjP9HWJPFHnSrvUBcJbjFlVbF6qePvLrKDQssCwWz2LaA3mJJ
         QO3TG/PbSGC2yFiSnPnmia6LB+eDLa1m0GOh37sMw4/eYFLigfviiH6K3LgCOTs2Oic7
         Qpu4iPJeWR2xXp1WIHY4lN/u095B9SspPAMDexTH9kq/rIEbChUuc04BTJehalJyZuf8
         wQtDB1+VXBSJ3Zj8HSOEG6YlS5fXURgN7XAZdCmhOStjtqUM8CHdQOr52zeqqX0RrEVd
         RWpJV2YduFvA6vnJAwEW8B/bp2CGHA1mHN1CHjh/CMOqKJMX2VewGrnDfycpCUKeBDzm
         J6HA==
X-Forwarded-Encrypted: i=1; AL+hErG8j8t7sGulVPs+kFuGqI69Pkk9yEzf+lr2WfAiQfCq2qjPOz5EoFEEryZlHwgxkJipqZ4HHpvwayYC+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2py5Tsxim3E2IU/wFjw1netK8tp1qwM9UuXgus8md6QI+PZGd
	wUNwziN17Gl/tCQCvymyz/zn0w1xgzXUuThTkKkm6zVrOrJdlTdfs5CZ
X-Gm-Gg: AZFdTZeh2yjh9E79m8glwggl6V4VLMtG8zwM64QCd+21wdCJ2okYELZFoudW0ZWEQOk
	DZXay4dBxCzQGERH3ZPsqopOYysMbo1opOmuUW7RrdfziGYz0toLZ2Qwa54fKhiuhmyoKd2fqVw
	3yEmNKYUlQXWF4UIV1o+0gPngKTMWXpIbsciiJW7g0VXnm4vB3ecWdjHhyFCUFi52FzW7zTo6gZ
	GTyjnsVbAjSfe76u4E8lUINkvd4GXcF/6tKslGpMZYZC4fuikw8DXjiLa3LSej458OBaGFSxBVC
	GtZGilVCpySTYILbG3f4279tGiTX2RDn1bHxTm7zzvEkOtSV1DVZczVRp8QMqHr3DfcWlguMur/
	GT1eDQ2zNvEYvQE1bqqb/FOaFtRlxqD8Drxsw6/EjA28+I3AJjq0AAtvqkftp1XN0adVBv4mX2E
	H4UdObe2tDO5IzZ4Q/aznyF24EPZABaHMPo19xI4ee7UKkwiXRMQIYya/wX+4+zQFNU6zy/HZhx
	3IPzr9HnO60zD4YSF4H+9PvnbUTjuenberEVFspcoxrKF2dd+Vqu1359k/0Na6sis5tyfWu6eBJ
	e+G7wv5XkC4lyiDXChHNpm+C/2JO18zyCjXNLmAG5bpq15ravOCl9Ln9ZQyHd7mWB6Xfc1EU2Ie
	+Q5diZxn1kZWJA4E7mO7mn1mVOoqDg5sN8r+xhB6oyf4kMsDA1a9dKbZfraIhprv3wQmcUsObNJ
	VOBkM+Z1Q4vJz+ekPeDiI=
X-Received: by 2002:a05:7300:3b0c:b0:389:cc57:b225 with SMTP id 5a478bee46e88-389fc9222admr514269eec.10.1797069797911;
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.03.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:03:17 -0800 (PST)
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
Subject: [PATCH 02/30] ALSA: als300: remove gameport reference in to-do list
Date: Sat, 12 Dec 2026 02:02:07 -0800
Message-ID: <20261212100235.42454-3-enelsonmoore@gmail.com>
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
it from the als300 sound driver's to-do list.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 sound/pci/als300.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/als300.c b/sound/pci/als300.c
index 5832f4d38c4e..caa77308c275 100644
--- a/sound/pci/als300.c
+++ b/sound/pci/als300.c
@@ -5,7 +5,6 @@
  *
  *  TODO
  *  4 channel playback for ALS300+
- *  gameport
  *  mpu401
  *  opl3
  *
-- 
2.43.0

