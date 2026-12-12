Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069958;
	b=2aR6vkxC/BWdWOamTYTe2OMubeKjskzsqcNFVbzq1QfQtA15xkZOBE6m6715jraPgvf8
	 n701Ra6sbqD5EtjmmPGC0YaBoLjLmDGdGuApAAz/Qxbwctc5vTddRp2wUe2frM+Yifgpe
	 rFiFYKWMV8rOEq6vXBfChHzlLUfG2LU6AWAw2wHezP0jdgRvwUbuH/3Ls8q7JWvTCOQFr
	 SbGxWeOPSmvWaf3Nsn8XQ4SQPFVzMZbe82NIRb8wQr8T7JoWc1vvxNjA208p7h1GObARd
	 SNBbuPVrHY8MGDPHrpKOjuOIOfN9hd6RnlKLqHg4MQWsmFXDVJk/5tNzl/tbr5Gdg8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
	b=Og7GahE0TzyVm4Pd5LSz8dUTkcQoV8C03ZKcW2l9prlqpQN55Sn679Zw9JaSNB6/8oip
	 QvcIftblgudIwt+uxOgqEbe/j1MGFegZTyPb94hEaL5GhljIqd1mNX7wqjKnOZOkyuFGA
	 4SJvEAvowH0IWlHmy56CeZrZXbAXPcg7pRdMbLY9K1dNCKk4d78fW+zGkTXVtxLmLwmkT
	 nn63ih8k7/1CuB+YG99Rrl7yxLl0BGrlitDKYkI2MhvW72I+lStjXc4DHB9B0NxBvdxRe
	 R62thrMMXadbhXsMU5rqtrcvqaD3f9lOiNSoZNgZoyxkhllTbD5cdy2wJwLIySMOvAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D63606A325
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 10:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9D63606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVAH0Spp
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b5e3f5d33eso818842c88.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069957; x=1797674757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=bVAH0SppFhamwpwob5UTcD52zi6C9+5ZI8+w/giQdo8zH9RxeMurApquUcxbb3iXcO
         BNtzAp33hJ/biZ6XGF6celAR/k/+2xOSvdzJqbzVrl1W6vZO68gITDhL8rpOeDo5gAYp
         L0Q6Qj4adIHRoeqawoFyuPb5eD0SKkkg2fQTknToysUOEFtfz5pVlCT2j2d65bM/rxcY
         jSkQfjNgkunrcaj4Df3QMygx+b8s8B34r/Mk0Jfc48fOa1dMCimXWOsabhHkQdYFszak
         nKkuYUVZud2kWGl1YIf1S3fsO8EujoPYYmgjbBUkJZzcHdzd6JmyZUwKkM47gpMHVQUN
         Uhcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069957; x=1797674757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+bTuGc8Geuc/JqQaPq/y/bmJa5/r5faCjAXgEjpUU0=;
        b=KQqPmreB0pQJ1DLVk79exXUMkV0hFSlT20WLlMQHIqCkRq19DJ7SeQ7PyVRVsMQ5NN
         UTuV0T9IYhwozeqy4Qmz32sV8ef9ZZSpPdq1BNwJvvJxRXYrlNY7IbD4YMOUOwuWxEcX
         /hsDESWmUFGKlm1ZFP4qcyWKmnuVMEEf1xiV2f3ATTDDpgO2HDpCMFOcqG1mwRhBYpaC
         f6M4dR5JOiLUL9Bgd4f0mNbotq8lFfE3rG41IyKPzvarZVF5913s4uQALctdw/1hKqi6
         15TsPY673ViFwLw1pNBf/zEhE9OJxC+x5tE7H6sx1F5loyDzltbs3TO2m6t+85PF5H2w
         W0yw==
X-Forwarded-Encrypted: i=1; AL+hErFooXy1sfVwYPbhGLrr8tS5atK32oIMuO610gTXMTWn5ZsziuEvVS7EyderploYwTXyjYE/SA/y85Bkcw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+7UFutkU37ENuS0ISG8WRyO1PZBwxq2FkxRNcFtVn3+5U0amrO
	bKQb0d3yhSgRkn5ss6Hnv2lpPVaUYrISDUpfZQ+d51yqSxgcuNcT+RQ2
X-Gm-Gg: AZFdTZeju6K15LCAl8MSNP0f9upcDvezlQBFg4rhtv7SKK+E1voLw8+uT5AwlUNxOKC
	QYVME1kxHkLSDlmqW96hI0EYL+BavWQVWsT3srR6P53XDiPoqBMH34Z4H+2q8BWrYxEEwkZy8g3
	WBBimKWH5EJaoOPEH+9qojpnyUN0S3BqtbWf6ckKWE0FHya+fD92Ne4e2oWMe4/m49w0V9HuzXE
	Fvj8jbGHM6ovWUNThcHABq2NrBa1fMzmOK0t8WQBBXt+d8dtSBYYzzKwnyF+hDsFVLp95jH6oKZ
	7ndh3FKvG1o8+OEfEZ8NJkKUYp/mQywWncOD6LMlZQ1SPT0mcpb44IxIQgiNaRnnZf72VuZ4vLt
	uAUEOIyWeB4NGYOkSnZDScqUumwS4YbZOq6JW3NSDirvPCR/55A5y5p7Aeuf81zMgObUaGj/yp/
	IXnX90uyc2Nk7GtsN6xXm9GCWQTVOrYON4VRzhM+0kr9kQw7aFG2WmEoQac45jN9lh3v1EPMVyz
	0X63Vaqxp1uFlUwFhq+gxUUExAsgsvy75xpb5mNzVfhO7jM6/wdoZwpbvP+X2FRpctnQRLxQlUJ
	oe/d7s6apocZPSHA2SW/gviow+wrzJ9n6ueSxkZFPxn0tmAIOwSqPgKnU/mSxnQav7uZADp76Eq
	CHqKWbLzJ31oAgUxREmZydfOBBLh1jJ786C9rYfIcscdhFkLB+AWojb8UeILzNRDCpMXsn5E3Ja
	h3nRopZnDcb5bsXWTPa9YYL97tnPprt6/YSAapYAYXtA==
X-Received: by 2002:a05:701b:2214:b0:1b3:a22c:7f37 with SMTP id a92af1059eb24-1b621c0cf14mr934350c88.39.1797069956947;
        Sat, 12 Dec 2026 02:05:56 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068289sm4555744c88.1.2026.12.12.02.05.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:05:55 -0800 (PST)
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
Subject: [PATCH 18/30] ALSA: intel8x0: remove gameport reference from documentation
Date: Sat, 12 Dec 2026 02:02:23 -0800
Message-ID: <20261212100235.42454-19-enelsonmoore@gmail.com>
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
a reference to it from the intel8x0 sound driver's documentation.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/sound/alsa-configuration.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/sound/alsa-configuration.rst b/Documentation/sound/alsa-configuration.rst
index b4636e5199f4..1c075b89c208 100644
--- a/Documentation/sound/alsa-configuration.rst
+++ b/Documentation/sound/alsa-configuration.rst
@@ -1300,9 +1300,8 @@ Note: the latest driver supports auto-detection of chip clock.
 if you still encounter too fast playback, specify the clock
 explicitly via the module option ``ac97_clock=41194``.
 
-Joystick/MIDI ports are not supported by this driver.  If your
-motherboard has these devices, use the ns558 or snd-mpu401
-modules, respectively.
+MIDI ports are not supported by this driver.  If your
+motherboard has one, use the snd-mpu401 module.
 
 The power-management is supported.
 
-- 
2.43.0

