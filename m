Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561178;
	b=FHm2XQm4XO0UEKluk3qrVjL18dSLUf6hK8mHgy7vuvbYWCcHHv15s6MoipjrNUq1UNHl
	 JeMbedupwq1x4yLJnnc/2jMGmPqv2Yu/8Khi45/WIr4qHIrGxS5Nz3/1oi07ND568+yXa
	 4sh+IlfvQMHPnR3hbAGtw8PsJt8dCYabtHa9GA2DLJg1VDMIQQ8l7PqTbCzd6/GZC+Hz7
	 GeTMLa7NaPOqS8OANpmB26uVDKRFyH0oFYKhyzMOK7JsphejoPUXe8QRwdCz0Fh8C4C4Q
	 Rvq24perm3FU0Ok6ll1HkpvHwTEddzAI/oOHZ1ewaWKaHwlRbbEVcEuRYHkHBY/4ivA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561178;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SPNnkOe4qKD4W96eZL2Ko+OYfPuxFMEN7+eb/kfSCFo=;
	b=CmME0NtUgYnEep8Cmb9y637GwZnYRtzyQaAqFOiCSgFUDmeCF2xrrsAWhxUmgtWxZSUW
	 vyor4v2rI7la+ZMkg6RLvPFPtQka2/kkuT2Z734jeDNrelYKG6BOe/V4Cg/jmv7g1Yfzu
	 Uaeoj4hK8B5CO3pbGobAnmXsejxxwuRQx2XvD3uo9nGTXM3SjlQxg0s51eUzdkKXz8wcY
	 P2Crqf/KsL/XfLuPpicHluQdDlnA3R1xLrbtoeDBwU05YsP16bM6t0wboTr4MiygleGDF
	 twoAQWvbzAepPNqj15yNoOEE0w1E55WPq7UlIrJrs6CxZuLnyl/FfnyX1gtBnVuN0ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5svAJk5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8D460A261D;
	Tue, 29 Dec 2026 16:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5svAJk5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561178;
	b=2MMq+PlRrBKbCLkGocttsWqsCGCbT1qiPmqHirIFn4CgBoN2jlgV1+LHefI9EQHpX4Jj
	 SqiEKMCUhhTb+KnkjWse2cwJDqnkJFgvIQjdh4djKcoa7/yb44FL5kfMZRElYlfH8KhJl
	 J82BidfNMg5hzeT82Nf8xNiX3Sbjaqu/aDXYuHm1y3FSnC2tEl7zTN6q3jS5pnBe+ZSXE
	 4OKXhnaEnlBIsiOJhRN6T4zfNKIr/cR00pfLQ1RlKdk/0efbalx9E/OImCgoLyf9qD8LN
	 vQhA5reL01liYq+LS7vuhYHl3Soawj6L/6Vk0V64SKS4AYigYy2GzQegpV4+Fp6TuQA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SPNnkOe4qKD4W96eZL2Ko+OYfPuxFMEN7+eb/kfSCFo=;
	b=W7rIaYk9lDbZg7iyGMR5YQogyb6ZFaTr0pmYwPLbXZFn5YvO26EnCp12Ix+5jbLJDlzA
	 glIgE/S+4imgkB4yFKFN+GSCQ/vc0sTHqmnR9e6907/x8wdHMPX7C10eYop+en6T2c0u6
	 VcjLGjFPmKexvrOxv3d1fE50f5jBOf8ewcOLpr95yJqAwxe5eFvjSHJvgaI6dBsqetiQR
	 RSWLVt2gu5t7w1Rj0H7ua8MbBtFdk+v9Dnb7smh+mSDH3GaXHkBJohymbWLGpkseqnJQl
	 nCwWjLs94z+a6bk9lesBoIJ9NDXYSDbCp68Mv3ziIZz1aJir+Hvgx5QiiXHgq2MQr9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9C8521F000D9;
	Tue, 29 Dec 2026 16:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561178;
	bh=SPNnkOe4qKD4W96eZL2Ko+OYfPuxFMEN7+eb/kfSCFo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H5svAJk5B0k26aZYMqz2vMSvM0eZSI39ggX/xr8nfndU1vouOLa6xME7xwKSIHnDk
	 X9gxHx4taZoEH/iTyfjnSQTCPv8/fdKh9fcBt4hUj2Kxsb+qUGh+LrFbG+VsE2f94d
	 jq24/k6/ZJRKJ7hTa2IOv9MYfM0ruwNWNrYQDhLbK+oobh5U3wCmKBSuPDD2ZCwZMs
	 2PieJ5CgmQlpF5GCUIACFy/oUl/+zrqrAiRdg1h/LGQCrkIJnnyeEBa4Knof4ZwzRb
	 xwPy2oaAXhNJBuXMfFci/kAmK/kPc5cLR1sV+OSWfgClg5o1S4/vkoznMvDlKpY40/
	 HptEE8Pxn2Mtg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1460C587AF;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:20 +0200
Subject: [PATCH RFC v2 24/55] pinctrl: qcom: spmi: Support devices with
 both GPIOs and MPPs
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-24-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5418;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tBSYgDD2E8dVlIHX2Z4UpuHvdxjw5onmO5YxB8+xfWE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91ARZRmOio6W39ksnZws8WBNRAolYLVaJa1m
 4pGdC3Pi5uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdQAAKCRCLPIo+Aiko
 1e50B/4qwr5gP3vHKrSPI8qp0i8FJ18xMaz5HGOUEfVUM7yJidzCy55gdSbDL9V7TPsak0VLZFq
 mjkSrDdHYuFrtz/O8Xoy8X7WyH3xHMFCHkj6q6oXg1li8w1b2KNC0z+kPZ3pg2ekkiujYmRnfql
 AK8hUNr94lliio5eGcZaIOmaDAJa+ooBs97SgFEOU6NikwGcJ2RGOGfyKB0KOWBnHvMoEJMwneg
 gGhdh4uoBqRXA4bZS4ynpk5I7V5nFEzYizuD5zcmqfiJkXaeoDuOeadhauUETiMuDRuhGWsVJws
 SlAZQL2J9zoljvEGLe2GBPYk/E4bZ2tsb2LK7joDd4g4s9Da
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

PMICs described by a single device node provide all their pins through
one pin controller and one GPIO controller, the PMIC node itself. On
PMICs having both GPIOs and MPPs, like PM8916, these must cover both
kinds of pins. Two pin controllers sharing a node would not work: the
pinctrl core resolves a pin state to the controller of the node it is
found under, so the states of one of them would always be looked up
with the other one.

Support devices with both GPIOs and MPPs, starting with PM8916. The pins
are the GPIOs, followed by the MPPs, so on PM8916 GPIO n is line n - 1
of the GPIO chip and MPP n is line 4 + n - 1. The DT line and interrupt
numbers are one-based as before, so MPP n is described as 4 + n. The
first register range of such a device is the base of the GPIO block, the
second one the base of the MPP block. As the pins of the two types share
the pin controller, its custom parameters are the union of the GPIO and
MPP ones, with the MPP ones renumbered to follow the GPIO ones.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c | 79 ++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 19 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
index efac4ded3375..0859fe854928 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
@@ -230,11 +230,11 @@ enum pmic_gpio_func_index {
 
 #define PMIC_MPP_PHYSICAL_OFFSET		1
 
-/* Qualcomm specific MPP pin configurations */
-#define PMIC_MPP_CONF_AMUX_ROUTE		(PIN_CONFIG_END + 1)
-#define PMIC_MPP_CONF_ANALOG_LEVEL		(PIN_CONFIG_END + 2)
-#define PMIC_MPP_CONF_DTEST_SELECTOR		(PIN_CONFIG_END + 3)
-#define PMIC_MPP_CONF_PAIRED			(PIN_CONFIG_END + 4)
+/* Qualcomm specific MPP pin configurations, distinct from the GPIO ones */
+#define PMIC_MPP_CONF_AMUX_ROUTE		(PIN_CONFIG_END + 6)
+#define PMIC_MPP_CONF_ANALOG_LEVEL		(PIN_CONFIG_END + 7)
+#define PMIC_MPP_CONF_DTEST_SELECTOR		(PIN_CONFIG_END + 8)
+#define PMIC_MPP_CONF_PAIRED			(PIN_CONFIG_END + 9)
 
 /**
  * struct pmic_gpio_pad - keep current GPIO or MPP settings
@@ -1791,6 +1791,38 @@ static const struct irq_chip spmi_mpp_irq_chip = {
 	GPIOCHIP_IRQ_RESOURCE_HELPERS,
 };
 
+static int pmic_pin_set_custom_params(struct pmic_gpio_state *state,
+				      struct pinctrl_desc *pctrldesc)
+{
+	struct pinconf_generic_params *params;
+	struct pin_config_item __maybe_unused *items;
+	unsigned int ngpio = state->ngpios ? ARRAY_SIZE(pmic_gpio_bindings) : 0;
+	unsigned int nmpp = state->nmpps ? ARRAY_SIZE(pmic_mpp_bindings) : 0;
+
+	params = devm_kzalloc_objs(state->dev, *params, ngpio + nmpp);
+	if (!params)
+		return -ENOMEM;
+
+	memcpy(params, pmic_gpio_bindings, ngpio * sizeof(*params));
+	memcpy(params + ngpio, pmic_mpp_bindings, nmpp * sizeof(*params));
+
+	pctrldesc->num_custom_params = ngpio + nmpp;
+	pctrldesc->custom_params = params;
+
+#ifdef CONFIG_DEBUG_FS
+	items = devm_kzalloc_objs(state->dev, *items, ngpio + nmpp);
+	if (!items)
+		return -ENOMEM;
+
+	memcpy(items, pmic_conf_items, ngpio * sizeof(*items));
+	memcpy(items + ngpio, pmic_mpp_conf_items, nmpp * sizeof(*items));
+
+	pctrldesc->custom_conf_items = items;
+#endif
+
+	return 0;
+}
+
 static int pmic_gpio_probe(struct platform_device *pdev)
 {
 	struct irq_domain *parent_domain;
@@ -1850,23 +1882,31 @@ static int pmic_gpio_probe(struct platform_device *pdev)
 	pctrldesc->name = dev_name(dev);
 	pctrldesc->pins = pindesc;
 	pctrldesc->npins = npins;
+	ret = pmic_pin_set_custom_params(state, pctrldesc);
+	if (ret)
+		return ret;
+
 	if (state->ngpios) {
-		pctrldesc->num_custom_params = ARRAY_SIZE(pmic_gpio_bindings);
-		pctrldesc->custom_params = pmic_gpio_bindings;
-#ifdef CONFIG_DEBUG_FS
-		pctrldesc->custom_conf_items = pmic_conf_items;
-#endif
 		ret = pmic_gpio_add_pins(state, reg, pindesc, pads);
-	} else {
-		pctrldesc->num_custom_params = ARRAY_SIZE(pmic_mpp_bindings);
-		pctrldesc->custom_params = pmic_mpp_bindings;
-#ifdef CONFIG_DEBUG_FS
-		pctrldesc->custom_conf_items = pmic_mpp_conf_items;
-#endif
-		ret = pmic_mpp_add_pins(state, reg, pindesc, pads);
+		if (ret < 0)
+			return ret;
+	}
+
+	if (state->nmpps) {
+		/* The MPP block is the second register range of a mixed device */
+		if (state->ngpios) {
+			ret = qcom_pmic_get_base(pdev, 1, &reg);
+			if (ret < 0) {
+				dev_err(dev, "missing MPP base address");
+				return ret;
+			}
+		}
+
+		ret = pmic_mpp_add_pins(state, reg, pindesc + state->ngpios,
+					pads + state->ngpios);
+		if (ret < 0)
+			return ret;
 	}
-	if (ret < 0)
-		return ret;
 
 	state->chip = pmic_gpio_gpio_template;
 	state->chip.parent = dev;
@@ -2042,6 +2082,7 @@ static const struct platform_device_id pmic_gpio_id_table[] = {
 	{ .name = "pm8150c-gpio", .driver_data = (kernel_ulong_t)PMIC_GPIOS(12) },
 	{ .name = "pm8150l-gpio", .driver_data = (kernel_ulong_t)PMIC_GPIOS(12) },
 	{ .name = "pm8350c-gpio", .driver_data = (kernel_ulong_t)PMIC_GPIOS(9) },
+	{ .name = "pm8916-gpio-mpp", .driver_data = (kernel_ulong_t)PMIC_GPIOS_MPPS(4, 4) },
 	{ .name = "pmi632-gpio", .driver_data = (kernel_ulong_t)PMIC_GPIOS(8) },
 	{ .name = "pmk8350-gpio", .driver_data = (kernel_ulong_t)PMIC_GPIOS(4) },
 	{ }

-- 
2.47.3


