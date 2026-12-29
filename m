Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561155;
	b=Q7tMs18qDjFvKZUXuoTtcMe4/ManGn8QF+vvRVcsULS/iDJmB8EUE2A6OtUron27uPRD
	 G2O03xPJDI4/K2bzv8ayXDA/9tqLh43jfFT3tIvai4hsX1xiUH37UbSCHe50JJOC1fgRU
	 ly7vn+vdYjafy8EL3ap1pVJ7S88OPdmo9E0hxSEv76iQibvoEVSYGgfw5cOzLOycqjlK+
	 PEF8d8CBkriD77fZUgZMtEN/bXLuTs8r/V+NRy97pKcDIrrT3XGllD6gRlxIXke6J49r/
	 nBtHQGezy6v1/bwAS2dI4LKSWHP69yfdzFJczRf135Xxd5bJdsbQJn75lbfsqkNq0bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561155;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4xUyza/IEmCQl6LCURdx/R6MXGtcNBW1MokyePSHbc0=;
	b=yRJ2p6i2ahcpT9aNDtwCUiSMjx23KyTzsVU4EGyu0b7DFIEgCWPXH3iKBIz3hXO/4PxK
	 FR/70XPtC0PIfYclQSuVeIuZLk36yrQHbXj+ayF6dDrGAcmv3bVHioPeq53ZZmzBdRuM+
	 It1g1RiY37wJzmDGcNusfKkh3nNF4UfkKX2/TUuss/jhe1LWRPH/PE6wqj1fP1wEmW8G1
	 lXukeZpiI5ulKpZFW9islH5zUU7HybwM7LZm/ui+6fwXeHKJzSxaswom4zfGoIaY8tSpK
	 228TtdDEi7kbj53ZM6felVyzU6pS4fBN2P40P032wuAbLjMCERc/Iug+9b3Mx2JLpAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+uz+FvG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0C3606A6AF;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+uz+FvG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561155;
	b=Ftzkn8IOfWSpcDz2ZfBT30eGLoWVLNlODdSUTw0Gd/5827AQjaIoR/1W4amgbV9tW/f3
	 A8UkqyV7Wx0DXCsXvhyn2I9cDR1fQCCeOf+OnVOXjxP00Ryp2jqtYhx7pQ0oawpmsCyVc
	 CNLKaGkrgqLfLqZZzty0twmvxDVJbgyNNOyK9qf1GrTR7PSWNLy5MNasB17S/degF5yRJ
	 CFXI4FSKTf9d9qGYv2wNqz/vYG8C0/bdIUnhYIl+LPoyW6SnBhR7GQZr8Ki4jJLBgyMC5
	 9fWfEB32ucyy0prxHPeB5kmmx5GLfBuRLC1eD9x+QtfJvtZ0QBzs0CKoyXFYhUttROQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561155;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4xUyza/IEmCQl6LCURdx/R6MXGtcNBW1MokyePSHbc0=;
	b=JY09yOxqwpem8AvtHPZXtf4CgoBa+XOiltBfwr5mPt0lSqca8WYCmv51KNmXZHLul/ZW
	 57O5KLOzrMxNAeDSso/yiHcdKwqPPSR532a8tUMPFmlxjdX5sIJx4h4kc6CiwaC8hfrQo
	 QtFj7Y0Bjj9iemF1E/JBHEtZmm3KKyZ3EzA0oYdfzior/KKr5FxyRJ9ym7RzqkZLAVarg
	 p6fErrKBeQFz66NLtXWnIVDPUlmrxca7aFBtGYDRldoTn+O44qIp0R8+XnLSOiuhrAKBd
	 W4/43Kk3BoZ7yyXdq42Xx7AGvQgLj4mfF/uKtxU6iziodfQhM4k/nj6yGIZW5TBayeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5153C1F000DD;
	Tue, 29 Dec 2026 16:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561154;
	bh=4xUyza/IEmCQl6LCURdx/R6MXGtcNBW1MokyePSHbc0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n+uz+FvGONF5hIck6nlfvHR3C5nmu578H6SaHbv7mV8s0QH3EFY8E/fNKs1qTOVPt
	 D82OPmQ/7sWxi1oHhNzxUHcGmOQXgME/TMZRTLRGIvbDs8bWfHqDef9yhQ107IBurT
	 aeMaEP73vSSVrn4hMCgEjP3nq3zD7d1WL3xYHdYxBV480z4oYSwhSF7rNS4qriE3gP
	 jUW5EdXVlt03VkAdDLzbtCAOKNGDhtaAdcyWxzeliZDuH+xFtpN6uwJXCgoZRv5RiY
	 U04WRejd/321NLblpMXizN8+nSP6NsKhHsc42e96zXRrjl2kMUF4KLI+Dr+ADNOw9I
	 RSgRriMGdAAxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEE3B5875C;
	Tue, 29 Dec 2026 16:19:12 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:16:58 +0200
Subject: [PATCH RFC v2 02/55] pinctrl: qcom: spmi-mpp: Use the USID of the
 PMIC for the interrupts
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-2-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3023;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ETbyhXIkHsuZg8q8SSyqz5rFZpL73ixZwLjnj7XEvZw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90gnF7ECYssWKukwUV7T05pCdcVLJqrMYc4f
 llEK73E/geJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdIAAKCRCLPIo+Aiko
 1a74B/9bLwiFVwjssP10Qy1sK4sp9NOVOBjWmCQ0NJKv540pjZix5AHXCUx/Vp59AbYJQiK5Imr
 ykp+267vU67Gji68aYbE4+yEcJVgklxbAyVkpPPet9c4lJL91wooTZXXavTF9arXfRjcaE+iSc/
 oIBxEjfbfIzDpg2SQundpFFhrBy7ShNr7PTvEbbc7BDIerZBApri9JGaZOf5nDf5FDlAlr69Aie
 /NRkgnloHpcV8502zWBZo/jWog7FGmDdTHr9KzKI2lRMkTMSkVx0pxpnJrVWoNq+Ltj3vuxoeB8
 T9Udzg52HBJi/Ti89YXB8eHe3CayVHmyaeR2DyP8fSEu0vCB
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The parent interrupts of the MPPs are described with the generic
four-cell helper, which always uses the SPMI slave ID 0. The MPPs of
PMICs at other slave IDs, like PM8841 (SID 4), PMI8950 and PMI8994
(SID 2), therefore get the interrupts of the peripherals of the PMIC at
SID 0 (or none, if there are no such peripherals).

Use the user ID of the parent PMIC, like the GPIO driver does since
commit d36a97736b2c ("pinctrl: qcom: spmi-gpio: correct parent irqspec
translation"), which fixed the same issue there.

Fixes: afe6777f2ebc ("pinctrl: qcom: spmi-mpp: add support for hierarchical IRQ chip")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 1d1130d38c21..e27f107839ba 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -11,6 +11,7 @@
 #include <linux/regmap.h>
 #include <linux/seq_file.h>
 #include <linux/slab.h>
+#include <linux/spmi.h>
 #include <linux/string_choices.h>
 #include <linux/types.h>
 
@@ -144,6 +145,7 @@ struct pmic_mpp_state {
 	struct regmap	*map;
 	struct pinctrl_dev *ctrl;
 	struct gpio_chip chip;
+	u8 usid;
 };
 
 static const struct pinconf_generic_params pmic_mpp_bindings[] = {
@@ -823,6 +825,25 @@ static int pmic_mpp_child_to_parent_hwirq(struct gpio_chip *chip,
 	return 0;
 }
 
+static int pmic_mpp_populate_parent_fwspec(struct gpio_chip *chip,
+					   union gpio_irq_fwspec *gfwspec,
+					   unsigned int parent_hwirq,
+					   unsigned int parent_type)
+{
+	struct pmic_mpp_state *state = gpiochip_get_data(chip);
+	struct irq_fwspec *fwspec = &gfwspec->fwspec;
+
+	fwspec->fwnode = chip->irq.parent_domain->fwnode;
+
+	fwspec->param_count = 4;
+	fwspec->param[0] = state->usid;
+	fwspec->param[1] = parent_hwirq;
+	/* param[2] must be left as 0 */
+	fwspec->param[3] = parent_type;
+
+	return 0;
+}
+
 static void pmic_mpp_irq_mask(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -881,6 +902,7 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 
 	state->dev = &pdev->dev;
 	state->map = dev_get_regmap(dev->parent, NULL);
+	state->usid = to_spmi_device(dev->parent)->usid;
 
 	pindesc = devm_kzalloc_objs(dev, *pindesc, npins);
 	if (!pindesc)
@@ -949,7 +971,7 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 	girq->fwnode = dev_fwnode(state->dev);
 	girq->parent_domain = parent_domain;
 	girq->child_to_parent_hwirq = pmic_mpp_child_to_parent_hwirq;
-	girq->populate_parent_alloc_arg = gpiochip_populate_parent_fwspec_fourcell;
+	girq->populate_parent_alloc_arg = pmic_mpp_populate_parent_fwspec;
 	girq->child_offset_to_irq = pmic_mpp_child_offset_to_irq;
 	girq->child_irq_domain_ops.translate = pmic_mpp_domain_translate;
 

-- 
2.47.3


