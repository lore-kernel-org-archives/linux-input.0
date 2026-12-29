Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561160;
	b=xsWumctDEvmNAkasuqe5ZzJQLTWYSGuooB5A9oCpp1aXHXKOhtBE2apWl5aSrRtKCUh7
	 Bt++SgftE/26zEQYCYl8xBZWei3KhZLobB8zDYfOpsGhtx9PrFrMiRJCdUBMVi7HDEQ2P
	 ebDoKMhPxvlaSRxoWiFwZJtWutvFTwBwX3Xhn9IPXHX+svTDGc2HSySykEkLlOHIlx/G7
	 9wBOOMMBEfEiClhf0HUCXgDuraS9NPu+P0N0/Be9DlOS6iukMbEyxRgU8Gls9sS2kGOX8
	 G0Vtglr4gF9CRNvSE/NGpK0Dcmo0asxiaOfJ+xKdNSwBcYhvAsr9aDgVeJ1ZxWqoegQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561160;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qv2ThsQiD1b4pJAeCe+S1u6lDKgdGdy/h3RbUAEbcUU=;
	b=suIwlp4TUJ6wbeNNjiNpHx8S6V10IW2p8e23+McyP6YwO0dynGzRsoy51i0CaRKWlbt9
	 TWuCtpTwScS4RUofC1ljYayaoNf3affYIjei+JfI33RCxBc7MoBa+LG7R08Jyhg25q8LW
	 EZIHUkJvk7ZhrmQdajt7AvMcLiSTM5RJhr0t4OwyzonUaPGPNP8NsOoXL0WxJIe934AtZ
	 LTRTEEhBkV0IS85cYnUNwdKL/bLcLGx7S20wUVueyEsNAHsoWBcLP4iNyWPcRs7w7s1NW
	 PXvB9SFCg2gKqvgcSDgBeg7eAaRW6k3WlhC+bcObTl3XaLgLLM+DiOVINmwlqKGcu7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czZQ5vV3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3817660A3827;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czZQ5vV3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561160;
	b=kWc3VIDDLeGV4y0n0HGl62z8sPOfroFc/AuCg387f3jBknI1UTsDniSJkfRHEzF5QZXc
	 J7nJHMqkLsLsCj4YmC2A3m/dR7QgpcJlfpDBlkuwj4+0L01WZHAoRLSYn6OI/ny0mG2c9
	 Xmc7P58FwTvAwIMC+qyjgkIbx5QYpizPsDWDYDpJIE3UlNoWO7jPAO7jfOXUfYq2tmdWN
	 2BYaL5ZZxnmlcllOAsHcQFax+Rs8rphBUIokBqtmbIcoHfV1ETFzE/n2v4EBe+uvpR2cS
	 0FdPDFzvkEwQ1RdfVpnnueoMrUpj5X41VIOeVuTmJkDYNa/y77dR4o7Gz1YoP+9nidA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qv2ThsQiD1b4pJAeCe+S1u6lDKgdGdy/h3RbUAEbcUU=;
	b=psoXUTwwgAMlUvl0ESKGcolo0fSQDldFAA7ECTZ9MNPrpo+985CEywgGutfAh7xooIPj
	 mX3UdJPggQGZTmroCj9/9re0zizYSYmQv772WmP5Xvlly16tC9zqW6PvrHNguTUusnMzl
	 j4p5kC4L2KVoxiAhZyA16AqJmMgGTN2sYKAah6aSrnop45++ljMIkRMkEwJnJYGAkehZK
	 M0ZzgfpFAbpL8qSesKmraYby1mAwzBGzjevED8iWKj1t3NPhyQJA5fOCp4MesDqLoUQxb
	 aXHHN6/4YZ8QbjawHaItbjLKhyH26QPTRaa27lG+XCi/YFE6HeiYUhSluf8j/1FgQaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B6FF1F00AE8;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561160;
	bh=Qv2ThsQiD1b4pJAeCe+S1u6lDKgdGdy/h3RbUAEbcUU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=czZQ5vV32S2dE/KBcZcjeWCgAnc/BBO6eBWG7ptBe75rRQQcyP8tWvBuEFKyJ44Bw
	 A4Ne65BLy0VtCdD5ITqC6bROuYYJ5rQp0655ikja/exA0i0ZuZh6+ZqUUlXgM+uIKo
	 dlC0D+Qrsml605MMxJXHhEruzlR1T358CfqTdfzozz0Z2LArGVVgr54/9Vvuxpuh0W
	 UnU/dJUQ1B2oH24DxnympS2RZk+UbfjMam9NSxUkV9qEmcD0ufp94z+FXJVnoqswd8
	 67auQbTUJ6QYdUn+VUmtQTba5pNdPvKunNqchrtK2I3iePPnQyiOAMgcD7hbmUg9Em
	 72Zcx+XgdKoPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7D9258768;
	Tue, 29 Dec 2026 16:19:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:01 +0200
Subject: [PATCH RFC v2 05/55] pinctrl: qcom: spmi-mpp: Make direction
 changes exclusive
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-5-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3313;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Ne5IFyjewvuW3ce5EO7sf0538Pvfgou04fPHiDb5f2E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90lKlf2CZ3/C2xEwZJ3aT8a2f9Ghf4fYh0u9
 4yp67a0H1mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdJQAKCRCLPIo+Aiko
 1XsPB/40dgElgkGhbvORk5eYoRCsgGkzRXwnK++EoCttskPqGsn381hvsGoydQ06GEABBmPdQbe
 NTl4d/8ThyzGJ/jN0/UJNs2N7F3wVTWf8hVleJbgPejYr1vnNne6/u8Qs/Ulk/2r89xPobhyK6P
 fxH/AqMrrDZBUqQFxrHTLz+FQITJUh+YCPLw4C5R0Vt/QUJu7RX5paHgVYgFypzo13M/4Cxr/fM
 urf/bz6mU8qgPHDOfTEnfqww65YwA8RCDbagGx4ewCC1CqVuPHHmLScSp8KtkgFlqkVklfOS7A8
 0jhIADtz1UEIhw1EaBLFijswx3usyFp4TUVkmdqiRHlYaksQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Neither direction callback clears the opposite buffer: .direction_input()
only enables the input and .direction_output() only sets the level. As
pmic_mpp_populate() seeds input_enabled and output_enabled from
MODE_CTL, an MPP left as an output (or bidirectional) by the bootloader
or by an earlier .direction_output() ends up in the bidirectional mode
when it is switched to input, still driving the line, and an MPP left as
an input becomes bidirectional instead of an output.

Disable the output when switching to input and the input when switching
to output, so that the digital mode becomes DIGITAL_INPUT or
DIGITAL_OUTPUT, never both, and support PIN_CONFIG_OUTPUT_ENABLE for it,
like the GPIO driver does since commit 19fc4240358b ("pinctrl: qcom:
spmi-gpio: make direction changes exclusive"). Bidirectional MPPs can
still be described through pinconf.

Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index d7a0c041c169..eec1183596c0 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -372,6 +372,9 @@ static int pmic_mpp_config_get(struct pinctrl_dev *pctldev,
 			return -EINVAL;
 		arg = 1;
 		break;
+	case PIN_CONFIG_OUTPUT_ENABLE:
+		arg = pad->output_enabled;
+		break;
 	case PIN_CONFIG_LEVEL:
 		arg = pad->out_value;
 		break;
@@ -449,6 +452,9 @@ static int pmic_mpp_config_set(struct pinctrl_dev *pctldev, unsigned int pin,
 		case PIN_CONFIG_INPUT_ENABLE:
 			pad->input_enabled = arg ? true : false;
 			break;
+		case PIN_CONFIG_OUTPUT_ENABLE:
+			pad->output_enabled = arg ? true : false;
+			break;
 		case PIN_CONFIG_LEVEL:
 			pad->output_enabled = true;
 			pad->out_value = arg;
@@ -565,22 +571,26 @@ static const struct pinconf_ops pmic_mpp_pinconf_ops = {
 static int pmic_mpp_direction_input(struct gpio_chip *chip, unsigned pin)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
-	unsigned long config;
+	unsigned long configs[2];
 
-	config = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 1);
+	configs[0] = pinconf_to_config_packed(PIN_CONFIG_OUTPUT_ENABLE, 0);
+	configs[1] = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 1);
 
-	return pmic_mpp_config_set(state->ctrl, pin, &config, 1);
+	return pmic_mpp_config_set(state->ctrl, pin, configs,
+				   ARRAY_SIZE(configs));
 }
 
 static int pmic_mpp_direction_output(struct gpio_chip *chip,
 				     unsigned pin, int val)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
-	unsigned long config;
+	unsigned long configs[2];
 
-	config = pinconf_to_config_packed(PIN_CONFIG_LEVEL, val);
+	configs[0] = pinconf_to_config_packed(PIN_CONFIG_INPUT_ENABLE, 0);
+	configs[1] = pinconf_to_config_packed(PIN_CONFIG_LEVEL, val);
 
-	return pmic_mpp_config_set(state->ctrl, pin, &config, 1);
+	return pmic_mpp_config_set(state->ctrl, pin, configs,
+				   ARRAY_SIZE(configs));
 }
 
 static int pmic_mpp_get(struct gpio_chip *chip, unsigned pin)

-- 
2.47.3


