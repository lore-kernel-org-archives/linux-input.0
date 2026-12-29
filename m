Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561159;
	b=s3CSmKsx0W1JCfEysgN34teDdgpR4AqoekABocv6Aq54nSbmaeu13QEHcjzz4NVgWTPX
	 m3xIXZQMwIL2imQE+R+ePfhVTavUHe2KuepmhNgkJ+Luv9NJ70tGATKOwpicyMJDlidAr
	 08grDTUPeWRMR5BzFg8xHokWdFnr/zUMjU6L6gvszwbVHmK1ocU1L2MRR3LQQvoflis+B
	 WeNAwWIN8Jk6eW9U3G+mkUZzBIfDnIQ8PtSENz1maxDCwP/OnDr3mM6XS0m7N8BBzPAm1
	 qwEXk6zSgm+C4Bqkmk/lfpsC6uxV85ds0AESS1xWKF9ri8jnQdaCYp20qCF3ToVHmtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561159;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pZ6k+84YwjcZHLITSG2lSRhvysCo/en5BzsWwVxT0PY=;
	b=3b42qUuGeiNWlYVqKmGjD4pdsz2VbDTyD+REqliXVJOekhke7yNSOnteRydkr02tFWZK
	 xvDZbb+WD5+OPmnPQh/hT7JskSYITX+vXFWdeRAfk4xRhVOEnIuYuHofDjc2G4GfXX/VK
	 IG8WGDwvwHxkPnWdxeyZXsP4GLFcT+GXdf2h8SUGTNxjCt38ca5KJ2OcwgoyYkEYyCFhw
	 a1mqXNaApj/08Aa/qmDApKHtiihWOjb9SgysbJo23on2Ug1JOQ7tvKfYQTm6xxxTiY1U4
	 LaZjq/dAlsOsQQBEmB4iVUExLzdyoqtbro9jhlxHZqi7HGm1txxF7HTmpwfnd+7O9eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddv4AcHO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE38260A380D;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddv4AcHO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561159;
	b=VQdjER20vLoAA+dH7tVCQGv/BuMe6AcGqp8pYlOYWMf99o9xKAehHL44bIj++psnhErC
	 hQQXNw+uhCgNFl6MjLd9CHSuA80F9a35jXlGF6HIJTC+OoStZ/8G1jVBOtJqG9V7XOH5v
	 p+cEhA3qcujweweSFKM4+kudvZbvP+KLLk/27PXkTnl817fBLWKtwJsbBye0BuGsVKDqa
	 cBQHFNV0nwhfd/iAdgGpYFBV+prAiePomYNVSfK8Avw2tB2VjoWV1KznhhInpvGQFoaWW
	 RwMBk+aW28t4ailChWTyND2Ei2wIVNxEkhRL86eaaShIxXL0+UFrQ7GWTrSZCIdiujQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561159;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pZ6k+84YwjcZHLITSG2lSRhvysCo/en5BzsWwVxT0PY=;
	b=gFX12xwYIpVOPO4zQ+bPiJnZg5WM+b5gXovi7eRSRojKiGEJTzpQycYlH+rAKG3buZR9
	 eXrjC9E4fTIqwFQqahz7S24gfTMoyxTLcbOygE0OONRu0YaKG7Wevl7Jy0hixP5somtt6
	 f40dT9O8fmoywmX+YGa5n2mNVrvt5d8j2udiMc5mzAwmvIKwdvocRjfViTcpwYRieAXOM
	 idPbUOZZq0MX6XXC7f4xMOxYFudWUgEww0b+sWll2tM+0poVK4qlewgjlC1yFJ7qchzxv
	 GOrJxG2UvEtoCYutkgRplsAV0qLYgiTxwI+2KNgiM2MoYpMbfuH4L0kZbmGcyf3a4Ow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FE731F00AEB;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561159;
	bh=pZ6k+84YwjcZHLITSG2lSRhvysCo/en5BzsWwVxT0PY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ddv4AcHOUTJVfEdBY5s7gD8D6MlR/8C7+Az935AQvy8MLL3u2XVYUP6mE4MkD3BQB
	 xOEHHb9c+AmKovsgLcYbRrKe9ZLHyVIrcMV1BnVEEvw465iQi3hTTTELPlJX12Nt9L
	 1dApH/WlM0BsMF1TbGPc1SHACLCD22U0k6VRzBEB9bfWDApRn0pHkyJbjW16Ilw+/E
	 a6o3topmbAtboqZLDwoZY0sVVxSMgRM3C5N837V4P8MO4WrbyTf+TwbdKpYtNr39jh
	 jghRZQ1uqssIH5wh8+p88pNV8Nl6hi8d3t9ZyBKmjEYf8AjwlgtFX7kipU7jTn6DuM
	 KiV6HXCspYsQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EBEB95876C;
	Tue, 29 Dec 2026 16:19:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:02 +0200
Subject: [PATCH RFC v2 06/55] pinctrl: qcom: spmi-mpp: Report the direction
 of MPPs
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-6-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2055;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=L7V3cXlmaM1Fr9CL8HOoU5n2c69wT+iku3XH+Lg/JzQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90mQuGM5T10hl9kvS8HMYy82+Dv8tnFrsIEk
 Ijh5O/m+lqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdJgAKCRCLPIo+Aiko
 1a+mB/wPwyu6nJkcIkB6QWNlO52O7XGMcxUOjC/E9psPfDrF9ocDVTde9kFf4zboJMP1xJRW+Z0
 DVLY/WNC/A9AaT6Q0aEuDxYW4ZFugAXuWLhis+3i7o6aGf2Y6hG1N8uA6FrTXi0D4+1jHhowCRM
 hr6BlEioNfJJglPddivOAyoAm31YGGxNkuj/QM3GjbM/L3ag3zPcPHWVVRmI1JKeACs10rnOrbq
 mRBB058zlHC2Yv2WEciLYs4Y+Fs7HJT8Z8X9vCP0fc0c3vDktsMAPg8F2WTxx7wr7+/15KHRwxS
 T3IkPxlrf6PUbXn4NWD7JjrvPie2bT49WCF53FSBRAa8R44S
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The MPP driver doesn't implement the get_direction callback, so gpiolib
and its users, like libgpiod, can't tell whether an MPP line is an input
or an output, while the lines of the GPIO blocks of the same PMICs
report their direction.

Implement get_direction. An MPP in one of the digital modes is an output
if its output is enabled and an input otherwise: since the direction
changes became exclusive, a GPIO direction change leaves the MPP either
in the digital input or in the digital output mode. A disabled MPP, or
one in an analog or in the current sink mode, has no GPIO direction.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index eec1183596c0..c30d1d960b77 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -593,6 +593,20 @@ static int pmic_mpp_direction_output(struct gpio_chip *chip,
 				   ARRAY_SIZE(configs));
 }
 
+static int pmic_mpp_get_direction(struct gpio_chip *chip, unsigned int pin)
+{
+	struct pmic_mpp_state *state = gpiochip_get_data(chip);
+	struct pmic_mpp_pad *pad;
+
+	pad = state->ctrl->desc->pins[pin].drv_data;
+
+	if (!pad->is_enabled || pad->function != PMIC_MPP_DIGITAL ||
+	    (!pad->input_enabled && !pad->output_enabled))
+		return -EINVAL;
+
+	return pad->output_enabled ? GPIO_LINE_DIRECTION_OUT : GPIO_LINE_DIRECTION_IN;
+}
+
 static int pmic_mpp_get(struct gpio_chip *chip, unsigned pin)
 {
 	struct pmic_mpp_state *state = gpiochip_get_data(chip);
@@ -650,6 +664,7 @@ static void pmic_mpp_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 }
 
 static const struct gpio_chip pmic_mpp_gpio_template = {
+	.get_direction		= pmic_mpp_get_direction,
 	.direction_input	= pmic_mpp_direction_input,
 	.direction_output	= pmic_mpp_direction_output,
 	.get			= pmic_mpp_get,

-- 
2.47.3


