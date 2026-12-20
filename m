Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750168;
	b=BjhZ304jKShngTSa9c9MOUD34xyxJLti95X96OwL3lmHo/1hxFjal9WZXuyhgmoazGK6
	 wQeYL6JycAu2tqs3NDtwcYJCvK/N1bmAZNDiLIm6Ndf0oCls7EPorX+vZBCD0fwnrHbkl
	 yM/K/5zJ8vKJDDFyCpU44TiJkvdRk3seoMIAgomfzajOGpTIbnhX/tLqBSdR7tL8QqUen
	 3mR8jyUPmFDydGAvpJYVmXQVwW1wI1E0ptxYg03MH/sNZICuUuZVLVCIfzRKWbIjRebPj
	 byAb6HqaI53MCI1dSIWKLNp0DGiHENHiXqFOpSiOYlwXVj8uIwY+ScnOB4PngIB88Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EDoGPKELBrjjXmAt5YhWl1KjRqEHm9HW5lJDRGwefDk=;
	b=0/MDfY9Kw3rT8QTjWRBdb5ceEjbCcF/g0TRE+CdJTJ4izjvlzrVhoYxlMJKPvcPQ2S2n
	 374jH3jq88Z3BdKCKWFD5OnuURvwjpEnniPZc2rSn8rVBH72tKdScJp0IC7x7FojU7ZTo
	 3MDT6MCgNDaUKyFC7XQEsgQgO5nHscm09et3oXEIeq1UxpK9V1EFyUscgJ84FG81tfjkq
	 5UqMbpkc9PFLRQg5pl9Rc5M8KuZrkFYSN0PV9Ah8Fq4lQTC/1iniflN/4S8jVE8rDWb9R
	 xaeHB5aRpPp7b/yYPZrs72Y3kC3tWrHK1XbjQW4S1yW6rxV624EWaKpRFV68f5kyExQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUluj8tQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452A660A3822;
	Sun, 20 Dec 2026 07:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUluj8tQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750167;
	b=1EMlafYN4xbEtl4DGkjFrb7Bkn7Lbv6jk5FWAiuMaEZzH2/hzgskSaXFvqUpQmIOxV4k
	 Oec0qvoRFkyRFjLswQ4ir8d3NqCSzEMU0gAgFpoahTjQd0Hgq7PppD60Kptdi06HlMVfn
	 SmHioyYKrXdVzsDcUujWqvYAFLxIqLk6jFM1qOq8CPSJh5utEPYuej3traqHcmnBfodoR
	 2jkMw3QcBHCCbNteaNyXnzjs2XSxVKxm87/z8L1ntxC0KmpI7MQcZFNIfkgojHOdKi00f
	 dJq3Pdu+AWU3feewMFaFoQh4Ab1I8tt7urlAue9sGzX9kyghO6lEpCHnYaWNwqz3b8A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750167;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EDoGPKELBrjjXmAt5YhWl1KjRqEHm9HW5lJDRGwefDk=;
	b=kMpSvqiHEahrC6Hzjr+L9HcWUPLB19yqcm96Wn92US0e+DCKtHBSaa5kMYZRNER44xY2
	 Wq+WhCmMn3Fb6y7EpHDK0kfvAc928FQeaYed4fQR4D54+evAkpcBarcg0sz9zpBRAI4v/
	 0bsfB1pIjl92vdQ8D+niG4HodC2oOQ7Dx5VHQLOQz5rZhlA1JQuzx29ZtXOEBmqQ3ivih
	 WPMPiz2aREjiVbnB8Cl2+MBK3rh6tIGZ+ELVut9+XwrZTML9dWUznMg5xVI/ECH18ny44
	 BRhPeNZfKaSYWpD4gJFdCo82m63Gq3eCTUFiiISy75MbCYuJer+5Ac6C7J7GGGfNjaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD6A61F000DB;
	Sun, 20 Dec 2026 07:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750167;
	bh=EDoGPKELBrjjXmAt5YhWl1KjRqEHm9HW5lJDRGwefDk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bUluj8tQdDbZHCklmFinKYfU9j3/80u/7QoLC6xjgTZKTn80HxzFoxqk8AsYq4O5e
	 7g+lnb+nw93tK1yKTLPgeTm+r6rHOGn231PQfhni8Ss8BiP+jOlHHjggUaEcABxTPt
	 tpgv+qEBg237h4cmoDGgbeDgHIhdWmq1FHKdF0Q9lyQhbLg1ptNbxDc2pHCu4oYlVq
	 jb3Bz/d27ynFCSxWadNgi+lEmk/iPtl0b39bWl8eDMCrY4QAhdnx8u2I5PXSfD9ypx
	 Cmrr/WFkqL+7jipmzGiPML54CLeohD4bSlPUi6b12ow6OvR6Q0FH+TwMk7Tcl94PVk
	 3rCGK21zc5bGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E38B755B8A;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:43 +0900
Subject: [PATCH RFC v4 13/13] ARM: configs: add at550_defconfig
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-at550-rfc-v1-v4-13-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
In-Reply-To: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
To: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev, 
 Yuugo Yoneda <yogo.0917.sabu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=2043;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=pMke0imoJchV0ULfBw7Dw5Vuko1MgRapuxPRcWPCC48=;
 b=erdiTGjaN1mTpNDmMtpJU8LQbOAduTICiD+x+EpB99S59eHbP4lpAr3ILrr4x32bN0UkpVc8w
 mHuNlOqjMBwAoX1q2rugTXzW4nY/QeavXTUYrfexjCtIndRveX3zSXJ
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Add a minimal defconfig for the SiRF AT550 / YPL514si enabling
ARCH_MULTI_V6, ARCH_AT550, FB_SIMPLE, TOUCHSCREEN_AT550,
MMC_SDHCI_AT550, and VFAT/initramfs support while disabling
ARCH_MULTI_V7 and unvalidated SUSPEND.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 MAINTAINERS                      |  1 +
 arch/arm/configs/at550_defconfig | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c6f0f3fb6..d5a7e78ff 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25857,6 +25857,7 @@ F:	Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
 F:	Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml
 F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
 F:	arch/arm/boot/dts/sirf/at550*
+F:	arch/arm/configs/at550_defconfig
 F:	arch/arm/mach-at550/
 F:	drivers/clocksource/timer-at550.c
 F:	drivers/input/touchscreen/at550-ts.c
diff --git a/arch/arm/configs/at550_defconfig b/arch/arm/configs/at550_defconfig
new file mode 100644
index 000000000..95d32f2c9
--- /dev/null
+++ b/arch/arm/configs/at550_defconfig
@@ -0,0 +1,35 @@
+# CONFIG_LOCALVERSION_AUTO is not set
+CONFIG_SYSVIPC=y
+CONFIG_NO_HZ_IDLE=y
+CONFIG_HIGH_RES_TIMERS=y
+CONFIG_BLK_DEV_INITRD=y
+CONFIG_ARCH_MULTI_V6=y
+# CONFIG_ARCH_MULTI_V7 is not set
+CONFIG_ARCH_AT550=y
+# CONFIG_SUSPEND is not set
+CONFIG_MODULES=y
+CONFIG_MODULE_UNLOAD=y
+CONFIG_PARTITION_ADVANCED=y
+CONFIG_NET=y
+CONFIG_UNIX=y
+CONFIG_DEVTMPFS=y
+CONFIG_DEVTMPFS_MOUNT=y
+CONFIG_INPUT_EVDEV=y
+# CONFIG_INPUT_KEYBOARD is not set
+# CONFIG_INPUT_MOUSE is not set
+CONFIG_INPUT_TOUCHSCREEN=y
+CONFIG_TOUCHSCREEN_AT550=y
+CONFIG_FB=y
+CONFIG_FB_SIMPLE=y
+CONFIG_FRAMEBUFFER_CONSOLE=y
+CONFIG_MMC=y
+CONFIG_MMC_SDHCI=y
+CONFIG_MMC_SDHCI_PLTFM=y
+CONFIG_MMC_SDHCI_AT550=y
+CONFIG_VFAT_FS=y
+CONFIG_TMPFS=y
+CONFIG_NLS_CODEPAGE_437=y
+CONFIG_NLS_ISO8859_1=y
+CONFIG_NLS_UTF8=y
+CONFIG_FONTS=y
+CONFIG_FONT_8x8=y

-- 
2.56.1


