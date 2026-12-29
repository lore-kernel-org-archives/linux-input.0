Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561183;
	b=kn095YOaSb/xh3qYPfeuJ7ohzqqIPf4XuatDPH4G/IXTtak2UiI2kNNFRLm/uJJrUNmw
	 ZaMa07Mzqo70ZKAssC5QyqdKrZ2TkHvvNus9KCKH4PgIcd4nrMzDh3Ffimzs1K0F4SecG
	 WmLruRcqK/H/EMCBZhH9Jwjtw3fbeCLiBDnfpFFn+fLavxLjN5etdOnyUN9KniVfv1ZFN
	 G49CNe5AB12FMpSluPtdiCvi/e0zJtNcVDawzPmE/ObYoWBDHrne7h/T+NN8pkHFmFnR1
	 1gJJH5MTmDx+YAzYCnqK3B+JGnb1r6A44b3AAxpOGXb35THZC/vIJSoH++HdUftxNjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561183;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hiAnvbYcKCjxt+/LrsxUAM4Lrh8JP82tuWVmUaqjMKk=;
	b=hQlOgh8Rj/rpZLyW+tFv3wR1mMOrhOKTSi/qTDoXNBmN9ANlkcKBRikR9VB9XkcrUjHX
	 zjA4QOZlARokEBhXGtjilXko5XlDJObNnzAd18GRCwavh5psuVZ0A/tHmfNALivja+OVn
	 Qeg7NTN1371vKTt5ZrpvwADDMwFTILHhUubrUoCx7JBy0vbInHFcmlH+oWyzymm62FGNa
	 8keATwlf0Cf/bH8//YPvsXdPGROZ1Jw1GHXaC1/9Y7HsdOiGOFK4JtQVri//bXs5TCwc5
	 gz/tC8qBTBLDLIrX+YJvSKpL/aCrL5oWkM7KM2J4GxPdoQj3jGxwbJcVbimcB9+br9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik2YtcVg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BFD606FCB2;
	Tue, 29 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ik2YtcVg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561183;
	b=FzGgIfc/zYdZwLBRrAeklaFXprkYZWQOPdS/TYV157q8sKovC1XnRMwz+0ekxmwCJGxf
	 iK1JD8BwkMyNSnQ27Mv1TTk4QE4sPrSpyj12i33RHRroEvA8ZYn6f1CuqH8bumaI0F8l8
	 WhwuXD5yXB+1fCdu7nTYwRVmau8iGe7F8oj5GuwP9/eibmbrCsJkGW5wJ6yX/L7lQLVeh
	 uR4Y+kjfmFGGON3qHhZuGdAvyFqezwxWlZYrQyJEl5dessxfpY3EE0odpYKXizI7FtrcY
	 T7WcX1ZsNHzRvnk3dRqOalpcsOgho6wFzsxYMDxJXXSJFmlMF6nD5DebfdAPUvWExYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561183;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hiAnvbYcKCjxt+/LrsxUAM4Lrh8JP82tuWVmUaqjMKk=;
	b=ibI2sSj6S1cSb0j0rFeCixyOs51JeMzPouzheFoOfJ7Vu4J+TQkJbTswHuc5rfkBSwNb
	 ai8m1l59oai9yLF4lebvi9t2Uzrv9bXV3aSB+WpWHPqd/MFn1Apw0mYOUyo3L+py8h/fu
	 in8Rqy4tt1qyiNyiLD3oZIJY0d0sQsNe8Z3Y3TvdNBOFJr50jay8D2EInWaKUsDCuOKjh
	 PQ80/7BxbNcBjpMEZgZZkao/j8DZj4KAmy+6XnH14/UbpZ++g4LpyKKGNjJH4JDQcPPop
	 OP5MQHefgFT74gefS6Gaox3tXFuJ0SHRuqztyfllZPk17gRzFyz/XvG+BExFeIMRXcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F22F01F00AED;
	Tue, 29 Dec 2026 16:19:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561183;
	bh=hiAnvbYcKCjxt+/LrsxUAM4Lrh8JP82tuWVmUaqjMKk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ik2YtcVgdhWj9vF5jeyeznHGvRSz8mJw2e2hfc/i/Fi1Wa4z8r0w3lVePg3yYj1+w
	 5elG5DhS0ysIwiI/q4uu9sSt3y83f0Z0dtWZEhpquEOoHzTfAcNmbwn9wM8eT8Il+/
	 rJUsvmLBQJFWE7DI6zVdkd0UCEdT3b29ar2UBImyQApk1TB8fv4ge0M+HBxUIKCYam
	 EQ51DdIblYF/8inp3SMV90hKmmow0r++PEY0sK1W/vTmodaF96Tvp7D2rQ/ByXiSWv
	 tS1JJG1YpBa83HDwNZbkYGeZfXBBvekggqLxXCuiaFf+gbwdTVBcnEwEOKf1oFHvwy
	 TKT2V7w6uMsxA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0AE49587D7;
	Tue, 29 Dec 2026 16:19:22 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:31 +0200
Subject: [PATCH RFC v2 35/55] usb: typec: qcom-pmic-typec: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-35-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2720;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RMXOedHKDOtwnMNlcRcxlEN3JVh4e53ae5oeYoU2w3Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91SmVzOBH6F2zh8fg7kf+eZI7+x7cEsLOaDM
 cib62Gr+yuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdUgAKCRCLPIo+Aiko
 1cG+B/4xCWTzirEQ/s5ctEtE4FeiPHAH2LCPhP3qlfyldt10CC1BYuthi5X0U5TuXIW9xSf7ZDD
 rtyYS95dJyM6OIJG2L0vREnKs3gGN7pMPDsyn7E4MU3NBXJPk1oJuYxuSq3REcTGkO36+1rRN7a
 kuccRePfDWVPPBDGdyFz+vukfoMUxWRMBW+ESuo+oHVemZn0tY3NXBMhFHpibYCgzM+5qop442o
 EwACrdAZL78yar7ZYE5+IsCc6Y3u1P5Q88ufRzY25kQPk7uyf3lVQ1oh+gf+opT02c6b1MfRexE
 xdXgdetkgb5mzx2OMBqkQdMl5++7QX8r+ZDR2gHwLfeQGP0z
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

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae637..7ca2d5fecaf2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -14,6 +14,8 @@
 
 #include <drm/bridge/aux-bridge.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "qcom_pmic_typec.h"
 #include "qcom_pmic_typec_pdphy.h"
 #include "qcom_pmic_typec_port.h"
@@ -32,14 +34,13 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm;
 	struct device *dev = &pdev->dev;
-	struct device_node *np = dev->of_node;
 	const struct pmic_typec_resources *res;
 	struct regmap *regmap;
 	struct auxiliary_device *bridge_dev;
 	u32 base;
 	int ret;
 
-	res = of_device_get_match_data(dev);
+	res = platform_get_match_data(pdev);
 	if (!res)
 		return -ENODEV;
 
@@ -56,7 +57,7 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	ret = of_property_read_u32_index(np, "reg", 0, &base);
+	ret = qcom_pmic_get_base(pdev, 0, &base);
 	if (ret)
 		return ret;
 
@@ -66,7 +67,7 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		return ret;
 
 	if (res->pdphy_res) {
-		ret = of_property_read_u32_index(np, "reg", 1, &base);
+		ret = qcom_pmic_get_base(pdev, 1, &base);
 		if (ret)
 			return ret;
 
@@ -151,7 +152,15 @@ static const struct of_device_id qcom_pmic_typec_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_pmic_typec_table);
 
+static const struct platform_device_id qcom_pmic_typec_id_table[] = {
+	{ .name = "pm8150b-typec", .driver_data = (kernel_ulong_t)&pm8150b_typec_res },
+	{ .name = "pmi632-typec", .driver_data = (kernel_ulong_t)&pmi632_typec_res },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_pmic_typec_id_table);
+
 static struct platform_driver qcom_pmic_typec_driver = {
+	.id_table = qcom_pmic_typec_id_table,
 	.driver = {
 		.name = "qcom,pmic-typec",
 		.of_match_table = qcom_pmic_typec_table,

-- 
2.47.3


