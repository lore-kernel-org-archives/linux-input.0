Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343775;
	b=FNYQNp6NVJQZ2Xy7EDYaO4cUjH6mcb6T7KyHFEbuqaNplMLHmcgGooM9SzVZv+lqxkkx
	 3+vXosR8CZg2OXVdR8Y7b5ttnFrMVpFO0c1A7XOfVkrF47++3uUZoek57maKyKDIH8LR5
	 U7o0CRVfV6sLVNtu1Jeu5gVUEBr6jA/e21AdByFKS6ccp3DXv3UQG4geZMjObxMjpV2D8
	 m0ctqYgr9HD+Js14zKzeKLlCZY6a2OrrHBAsAH/Yid5DyxF8sn1oKKFqtbpW6Rp0/n7bt
	 /V3M8/VFWh4sNbrsaTplSglkp0btFWgg45hflTKm9Eg6IsEi2QUnHDxGOb39JxyAQ2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XomYmNRRpRmdJsLVE1BbCjt+foxQ4pRBkRqIX2BY0iM=;
	b=Wy+B6onzujTZhNy9P80+I/T3fCSD1QQTh+qiMC3praoZgtroeONBcvVSWhTZam+gleDi
	 yn/xAQW3kZ4XVnrVAa6JwuwPgOjMULGLZ4EmXuvGFpQxkPsJo5FfIUHLKszN9bwLwDUNl
	 Z/WoqluFWTB+x14wTPbu1XBhRMuatM/qqbzS/YyWDlNaUiaIAO/Hingn2FtOkVvQv8vQi
	 SNAZJogyFpRU1TDRWprDhOhlxnAxiPooD+sGF2Him6haiAlNom9B6OTIiZVVZK8VCKwev
	 6RpoajM2RPwl0yFhLc5F+fCQOW9lY4dWy0LReAYamlFnxZFZLeX460P0BxedZcvBSxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SX/Y7dU2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96742606A697;
	Sun, 27 Dec 2026 03:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SX/Y7dU2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343775;
	b=LVl0qD02NDWIL2YfDiidut1zjOzHr8NNwM7Oe3PdlZwyvmFUmgMrMMc1vcDfXnH7REs1
	 QwCCXMpzWB7KxljZG6rOOZPCI7KtenCeGOGjZ3zWDcv2bLxrFy4aB5i8G6JGI2MdBzWoI
	 lXPFMGdEZR/3fXOJYyEFLBoVIQLA9R3REjfQAH72jZHNV1cJH4XHHvCWTulHFIeLguYrS
	 J0gCWQyQ8n1XQ0qij1Xfts7m2dS+xuPOpInRbvzkjMy87N2sXhxd9jVE1ohSOdVe3ebBo
	 jprjUQ9+iVi86ERq1hfILaJ0ZtVAlA+0hWp9zR34zIDY3oBJkkcSk9jnh6BG51C6yyA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XomYmNRRpRmdJsLVE1BbCjt+foxQ4pRBkRqIX2BY0iM=;
	b=r5c7WtWDG6bkNrAteaknTgmOGDW8rZoyreBbdvze6tf/gWPYGzYkDVtL3PzNhcXkxGe/
	 fzvdQ6zOVZq1cHaqGYYCKXzAsVOuHALYJjIcCuNx0ta6wP2363ADiaBJhNXm8KKdyRGuZ
	 +7oqBodgZNNtVWDlBp6w2uDQgX49JAZ17mXmN4egbXsWzwNnRhYBNy6lF/1UGWT5nyrUT
	 x4oPDxrrzTXwn+fcsiXgJlHrB81VGXWRPa+rG0E4kFdmErOBEmVs76bbeWMIHGCKYR6ew
	 Z0NLMFaytOb67LFQ6vDDMQGRgfxqKoQwWcXULRV2etPAFXuEbIC8RktsWq770PqoFQA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8F2201F02838;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343775;
	bh=XomYmNRRpRmdJsLVE1BbCjt+foxQ4pRBkRqIX2BY0iM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SX/Y7dU2gSzySQwn5nLpBhcIGkbrKHS/3VvtcW1edffx2pzxN5jDTJU7RSqytwe1q
	 C9pdUKl35XGHRzS++zgpnfTZP6qFs0+sblo7XQFXaXpAxPKZgxl4iK+jRRC6QHEj+4
	 fEcHUjOBoFPC/6eVyeGjEoqe7fGr0X4/DmOt4Fl5znCc/pl7P8SHEgCernAxdeDWsE
	 koIir0pgj4V02qnHowB0J4L6w35aIvP55wgvwO+rcw/jUbXGXwvs6fZ2Zggw8O/UZv
	 QMJMqbbPsuCCMc6rsMLy5q0JLZNqiHjdrql8C4WXgEufaQJyOd8WldG5DfClnOHYjM
	 ciaT4aO1OaVhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3AD357F3B;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:20 +0200
Subject: [PATCH RFC 16/48] pinctrl: qcom: spmi-gpio: Support devices
 created by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-16-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2742;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=U428SVXOXRRGLmvglWyGOK96N+prI/QurzY3xosliGE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwrzxOp86QLgCmKcrleizfeV3/uQ3V84aGpI
 pdnWQfI2ZOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMKwAKCRCLPIo+Aiko
 1fKWB/9e+5tbPYyIDKGyy5YHAEsB0bsR4ACoFoIkZB87rSGlH9W6uHjSro5VoDtiEC83mWGUxk+
 weuYXADTy6rJO2QArKRmDTmieXqynJpDKOmeaB9GhDoX3aQstT7X/1fwyAPwEdhFdFXwVv15IIh
 DkBSg6VeLqSiTs5hTD5Z1CLxNBt9HFuPVWEJRSHkR72jg2P6Cekp0h4O+O22vIf7jpRIpBVjoaJ
 3XhQKQwcCaMnHVOi1oWF59Nm/vBA9SWbPZLxpRyQAnjM9djGUYISjSASTEfKpzlj8peasY5mvut
 Lylw1jKObe7mxsddjCyNSJaThMPV2xKjF+A2+Yef+vszv//m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base and the match data. This prevents it from being used if the
function is instantiated by the PMIC driver, as such a function has no
reg or compatible properties.

Use the helpers which support both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-gpio.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
index 7c4266efaa27..0d845255ae67 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-gpio.c
@@ -23,6 +23,8 @@
 
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "../core.h"
 #include "../pinctrl-utils.h"
 
@@ -1110,13 +1112,13 @@ static int pmic_gpio_probe(struct platform_device *pdev)
 	int ret, npins, i;
 	u32 reg;
 
-	ret = of_property_read_u32(dev->of_node, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0) {
 		dev_err(dev, "missing base address");
 		return ret;
 	}
 
-	npins = (uintptr_t) device_get_match_data(&pdev->dev);
+	npins = (uintptr_t) platform_get_match_data(pdev);
 
 	state = devm_kzalloc_obj(dev, *state);
 	if (!state)
@@ -1321,7 +1323,24 @@ static const struct of_device_id pmic_gpio_of_match[] = {
 
 MODULE_DEVICE_TABLE(of, pmic_gpio_of_match);
 
+static const struct platform_device_id pmic_gpio_id_table[] = {
+	{ .name = "pm6125-gpio", .driver_data = 9 },
+	{ .name = "pm7250b-gpio", .driver_data = 12 },
+	{ .name = "pm7325-gpio", .driver_data = 10 },
+	{ .name = "pm8150-gpio", .driver_data = 10 },
+	{ .name = "pm8150b-gpio", .driver_data = 12 },
+	{ .name = "pm8150c-gpio", .driver_data = 12 },
+	{ .name = "pm8150l-gpio", .driver_data = 12 },
+	{ .name = "pm8350c-gpio", .driver_data = 9 },
+	{ .name = "pm8916-gpio", .driver_data = 4 },
+	{ .name = "pmi632-gpio", .driver_data = 8 },
+	{ .name = "pmk8350-gpio", .driver_data = 4 },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pmic_gpio_id_table);
+
 static struct platform_driver pmic_gpio_driver = {
+	.id_table = pmic_gpio_id_table,
 	.driver = {
 		   .name = "qcom-spmi-gpio",
 		   .of_match_table = pmic_gpio_of_match,
@@ -1334,5 +1353,4 @@ module_platform_driver(pmic_gpio_driver);
 
 MODULE_AUTHOR("Ivan T. Ivanov <iivanov@mm-sol.com>");
 MODULE_DESCRIPTION("Qualcomm SPMI PMIC GPIO pin control driver");
-MODULE_ALIAS("platform:qcom-spmi-gpio");
 MODULE_LICENSE("GPL v2");

-- 
2.47.3


