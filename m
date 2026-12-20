Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750168;
	b=b3UtuA6S4vaXUEu3YYeudpe5rl+PGE54sztvSpDrZNhwmEqFnEVJn3MWZ3q89wvFeI7a
	 ylr922X3lC26kDpSAmuND6OawWNqZ14cEkRvtL5qK7qGxDYTal4cZQxQ6JoJje5/XdD3N
	 SJ5cOJr/3c6KqgjAJFxRId6qIqZUWE+GqtH4+RH7j0aE3uqGOs92fPFVkHTjMI0Ykc6XH
	 XOkRK+qKWUtM6iCLELLjR5B3obmKTJeA2mDdbWWy1qbg4l97iIz7LxEkiod2gjQI3Uq/c
	 GmnyJ8nnwiV/nqIOT15majNAVOoM2Jueu7js0Sp//S0YOexyhTXAsLFldLPZGrQJpaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sjcw9iwHLmjyOD7OUSkv2yxWa+puFtd13GJhled0OR8=;
	b=3Z0lG3Vp6Ebxz2JnTMiI5RSlXcPc60K8yFJnp5JDuIqJ3wYnCNTTys49sGA5ri3BPWo4
	 Jaowb0I4L4KHdXYSEVThQ5yIok1U7nGPg9XKKKK5ogeZrI2IoMmK0cLyCdkgS+/LHIxE1
	 7GChc6ONzTXjYgdIxx3CIt+OFI4X3Ji2X9DniNEGulcLukPAJ9JD9S9e4AScZyszHfyaC
	 WibUCYC6sLZAc7HdD1ZXDywQGxea2Z41evxBiABq8wAXSrTuq38sz16FMWYPKLV5svjGb
	 m1OS54QQPxPaOl61v3uzRsNuV0WYeyXkskoZRldZP9Ip2G2e7msKJF6PKIetwpA0Jcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7yymWQn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452DA60A3823;
	Sun, 20 Dec 2026 07:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7yymWQn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750168;
	b=NlEiloMNG1/K6NP6Klg2W1RK70/eXEmCrKulMNX9hWQtSCEyjYVO7Gqi0C74Rryjj4NS
	 FPLV6bmM8tOANRNiqtpG6y8P5Vg8qQs967ihtPzQjSEu/7jVt27OoOFmmQbHs9s9MhC5M
	 kiHKgIiWAz9v9Jmz1VVeNRwxmST3EbRqOdDm22KHy7KK812m+QA8TlkV943VSpD4Xcvij
	 QmiJRZCJUoCKFWRQ8/77TAsK7+4D/6PYdkVYAhlW6k9iSdSm1XDopvGvk76lDGT/1jHyK
	 lzOE/DpmkX9zun7TcQw7a+zP3zPSwsbhCE3EHjL71M7Tz4/qCBToYcwA1cMq+lflCmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Sjcw9iwHLmjyOD7OUSkv2yxWa+puFtd13GJhled0OR8=;
	b=Teyjgoch0R8rXNQbKlFVbVdn4n9NFG5GTmnY2NRK+mScFQYSVMY5mIdQdVP+m78nB8ey
	 0841dZdxKAAH0fsgzC6DH8a6X/FnCwqYbuWXgyIV+ILJA28KoYLJ6rvvG3TU6jhejLKPD
	 bnRSy1PUy3U9DY/67yWj9sKwxY5kbZLT8f3xsYltywzWU83Sa+YPIm55efghCdHKWVyPI
	 OMDzF4cf7rkblflAS0yZZ1wk42h06hYu+0ezc85q/ut4+SV2oRSbpps0g+BBNJWgWqVOu
	 lFfjnUPr/5o4tsl7LkMNaKBwqHOO0zycdOXAedh7Y5lAesmCJp4PsZxRGrexfD5SVWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B684A1F00AEE;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750168;
	bh=Sjcw9iwHLmjyOD7OUSkv2yxWa+puFtd13GJhled0OR8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N7yymWQnz8R3piwzDXA3LTdPht48ROm1BdGXw282B7E1iZVcy1lAH1PxMirKBeKp6
	 5xqQFPWBuixww5gF+qziYDbhFVVkjC3kQiklay29ufdeFJxCunnTtXxK+DME7ipMma
	 /NHs5Iq5AB+9BDQ7s9X5Z8bsso1Xv6ZJNzH+G53FqXqLQwEXIl/CiXvjVFniNj2PzO
	 6YpQVbgyE8q54iJtdDQ1ExoGSCUDRfVc5vtRl0TeIMfnFx4isWjos5AGh82A1pvPt/
	 Fx6j05S592uqHvBz9oCYvuaUilbwH1accP2Ug2nR6hDEzW0RLvsvCg7UY1jIZU5X/7
	 RiolnHXE7X/uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 314D055B7F;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:40 +0900
Subject: [PATCH RFC v4 10/13] mmc: sdhci-at550: add SiRF AT550
 programmed-I/O host driver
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
Message-Id: <20261220-at550-rfc-v1-v4-10-15a6f2a10d4e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=3834;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=zfvarRMhfSrGXHVKOBpY9UGjM88z4bcRmFj3ZMK6nbY=;
 b=IHWhV13SlAAgJxrSRVUyJTD2Bjmitt3u2Zs/zgdDo03/KLB/fDu9U3B+2wvbtGpAaM4qJcJ00
 +cKaG1Fa/pRAuZ+k9Bkfur98l2vIq1hUCd6aSYSvcisAo+3j8e8msJy
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Add a platform SDHCI host driver for the SiRF AT550.

The addresses at which the controller sees system memory have not been
verified yet, so DMA and ADMA are disabled and the driver uses PIO only.

Everything else is board specific and comes from the device tree through
mmc_of_parse() and sdhci_get_property(): bus width, maximum frequency,
card types, and whether the I/O lines support 1.8 V signalling
("no-1-8-v").

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 MAINTAINERS                    |  1 +
 drivers/mmc/host/Kconfig       | 10 ++++++++
 drivers/mmc/host/Makefile      |  2 ++
 drivers/mmc/host/sdhci-at550.c | 54 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 67 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1164152dc..9d02a79a2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25858,6 +25858,7 @@ F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
 F:	drivers/clocksource/timer-at550.c
 F:	drivers/input/touchscreen/at550-ts.c
 F:	drivers/irqchip/irq-at550.c
+F:	drivers/mmc/host/sdhci-at550.c
 
 SIS 190 ETHERNET DRIVER
 M:	Francois Romieu <romieu@fr.zoreil.com>
diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
index 79bfc425e..72e7c279a 100644
--- a/drivers/mmc/host/Kconfig
+++ b/drivers/mmc/host/Kconfig
@@ -1125,3 +1125,13 @@ config MMC_LITEX
 	  module will be called litex_mmc.
 
 	  If unsure, say N.
+
+config MMC_SDHCI_AT550
+	tristate "SiRF AT550 SDHCI host"
+	depends on MMC_SDHCI_PLTFM && OF
+	help
+	  Say Y to enable the AT550 removable SD host using programmed I/O.
+	  Firmware must configure the peripheral clock and pin multiplexing.
+	  DMA address translation is not supported by this initial driver.
+	  Card discovery and bus frequency are configured by the device tree.
+	  To build as a module, choose M; it will be called sdhci-at550.
diff --git a/drivers/mmc/host/Makefile b/drivers/mmc/host/Makefile
index fd043afab..6f7b0dd14 100644
--- a/drivers/mmc/host/Makefile
+++ b/drivers/mmc/host/Makefile
@@ -115,3 +115,5 @@ endif
 
 obj-$(CONFIG_MMC_SDHCI_XENON)	+= sdhci-xenon-driver.o
 sdhci-xenon-driver-y		+= sdhci-xenon.o sdhci-xenon-phy.o
+
+obj-$(CONFIG_MMC_SDHCI_AT550) += sdhci-at550.o
diff --git a/drivers/mmc/host/sdhci-at550.c b/drivers/mmc/host/sdhci-at550.c
new file mode 100644
index 000000000..a8cad9888
--- /dev/null
+++ b/drivers/mmc/host/sdhci-at550.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * SiRF AT550 SDHCI host
+ *
+ * The addresses at which the controller sees system memory have not been
+ * verified yet, so the driver uses PIO only.
+ */
+#include <linux/mmc/host.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "sdhci-pltfm.h"
+
+static const struct sdhci_pltfm_data at550_sdhci_data = {
+	.quirks = SDHCI_QUIRK_BROKEN_DMA | SDHCI_QUIRK_BROKEN_ADMA,
+};
+
+static int at550_sdhci_probe(struct platform_device *pdev)
+{
+	struct sdhci_host *host;
+	int ret;
+
+	host = sdhci_pltfm_init(pdev, &at550_sdhci_data, 0);
+	if (IS_ERR(host))
+		return PTR_ERR(host);
+
+	ret = mmc_of_parse(host->mmc);
+	if (ret)
+		return ret;
+
+	sdhci_get_property(pdev);
+
+	return sdhci_add_host(host);
+}
+
+static const struct of_device_id at550_sdhci_of_match[] = {
+	{ .compatible = "sirf,at550-sdhci" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, at550_sdhci_of_match);
+
+static struct platform_driver at550_sdhci_driver = {
+	.probe = at550_sdhci_probe,
+	.remove = sdhci_pltfm_remove,
+	.driver = {
+		.name = "sdhci-at550",
+		.of_match_table = at550_sdhci_of_match,
+		.pm = &sdhci_pltfm_pmops,
+	},
+};
+module_platform_driver(at550_sdhci_driver);
+
+MODULE_DESCRIPTION("SiRF AT550 SDHCI PIO host");
+MODULE_LICENSE("GPL");

-- 
2.56.1


