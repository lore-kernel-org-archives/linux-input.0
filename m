Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561176;
	b=x3lSw9SLHMM+vjc5JrqXAvkgFLyVtcNbka08gkz8Pp4kKB/gv8NYeKV+7v1WbQNi9J85
	 Gk+OZTlC8GjtlwFTPlTm7wu7q+nSaFtFT/9sIlKiCKeNzT40OjEeEicE7Yr7sFkyDmZs/
	 vpWqNH8/ZuVjzFldHFOVBBqRRZyUsT/D6RKQrtwOSMXnviXTKCugDJnnYzY4zJRmx7KJj
	 vnfMpfSzAMGMsHXX3OPwi1Ax2h2rXnHCpWzCJ/Hmr599CWAb9XQzArwvPnZX3aaoPo+Jr
	 1ArP8TMwGw2AIh7fA3WYfSgKcet/1XjSUn0sc7d2mmLv+mZtL3A1jzePtZKvPq2Iw8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561176;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/x5MwrlD6cr6McCfvqJDMU0y7DAuuVB5w8gWtuE0amk=;
	b=YButaXsxqmUMs04yWzcSHcirJc1wI7xtYe/ybeTceVuOxXEnVqD3Et+WaWTpkl5OCrWH
	 mqIZrvulyWD2vYmIbaKaNNIv0zA18xaxFQnrf6Zn8t9Vn6tr+f6e+c0Nb9Dlih0WWslsa
	 3gKRPOyV1oynje+PhsEvGm75LnX8pV5Z5Y0YYU3pA+qpIsozx4ISdn8pt6SdJ5MqYZk3H
	 DVuGjm+fgvNFOma6Ca/MGzgwptzoBsAjYSe2ZDPDTZN+q0MZy6cmxOAsAUR3i34g7xyrI
	 Zt2sQ8/n2oYUGn9/HfJJN7ZVz7DX0ToG8l4BfDqFHboL6cqJoH+NUt52zssHm4n69qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEfOMEMY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 851DC606C955;
	Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEfOMEMY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561176;
	b=bvT2jFNX1+ChNKWzS2Cu7WkJHFrXft8gzkI0v27p+zY92CGb3C3BDeHB9cy+yOS9jHpb
	 JyZR1I7SCBfV5nz73f3aieIafZ1SiWU7JmFd3FUNrBgiauKSiM85sJyAWip2ZD+CapHN2
	 jHNS6f/XFD8+SRUL5+FJErrHLHtKdmdr7lMf6NeiFpLhksIFK5o0n0PetxW+p7nX0Q1AT
	 dz5WkEhOlHW65hXW9u/N5RQYvT7RdgA1d/sWVlj+biYHU3WDkwVbrDx6YHvt0L5T0LQAx
	 4gAsJi9/WvfbK9dCsMADaxaK19Ffr+Dr14ihkT0EUGktF99OscS4I9TZWH1jwLigKjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561176;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/x5MwrlD6cr6McCfvqJDMU0y7DAuuVB5w8gWtuE0amk=;
	b=aOCehBKg66FtXkoRK9ihExF5RgHgJ5idOsExTs7EPaiUvkegqq3XSb+KK+ey2bl1Rizg
	 8SfiXYPVLfrEa0kDZqEUcmTOl0v5gS07rBQbb7ZIb+dOVryQFvaIm2hMDWkZF/KkYs7tp
	 noGl4Cglhc3MUKBPRQOVvRb5AdZBiRYsxNwpJ5O/DR88j9izc7ALLs0CGauYmLux6zIHX
	 qnjOtrPjGES3vbRz5yZk19L4I6bznxws3otdfZfma+l0otzXqSXD/RTKMay1HOB4aq1UP
	 +bNlBrCQ8DltG6mBKae343A6vLuBwiUP4oQTDHq8vUEQ0Z3CDsTvwo57WMqV6S4GKaA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6B7BE1F01546;
	Tue, 29 Dec 2026 16:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561176;
	bh=/x5MwrlD6cr6McCfvqJDMU0y7DAuuVB5w8gWtuE0amk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PEfOMEMYiQ4CPu8EMGIrXgvG8zR7FMXO3sXupp9GBzNh6VidRqYDTmbK1QvtW+3cr
	 64I+b6bY1B/frJXYDETWrnQydJI72/1RsfDDWDgWbVedlTon+qvP7uQ9bddB9tXfSw
	 7GSdcqwqElRG7c2D3g4gINRCvr1qImM2LfILojWXKoSow2VRRzO/9q4zLUTpY/NpZQ
	 Ntz1O5JdFewybbkqcB747yexhN/UIWo/Rg1/sQ9THpRVnkNmclPI5POFmwESQFGkyr
	 b6DuytTIGVkzX0zLXX+p01lwzQYvhxv/dCS7UyC7AgxKOLRTjFT/xSTBwMKInJlUot
	 T+Dh77McDEG/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 95F1F587B6;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:22 +0200
Subject: [PATCH RFC v2 26/55] iio: adc: qcom-spmi-vadc: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-26-93df25316059@oss.qualcomm.com>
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
 linux-sound@vger.kernel.org, 
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2046;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=txpyjPfRM5PwXX00fmPfAEiqmoUB6IKjb9DXXvxrcAM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91D1uD5BMgiLQlrp5G7cu/TcleuZUFeDWsRt
 PxrsEXeo3qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdQwAKCRCLPIo+Aiko
 1bLBB/9CqZJPfjvzO2rWySl8/eK7NerqThr64tc7oxNYXPj1e4Lp9YeRR3AyN3Y3shG8OuoHDS5
 JTLfNNVlECXqiSUVreFNfvfRWOmcB2xB2+09eB1mxGLg8a5IFHvvnulzGGjQ1SlXVB1deo8qRax
 1XG00gcXBxPHpz20niPa+1oqeS8hA1u74TLxqOY6lpIBy8wfNK+RsRXXmR3aHtXrJvqCDHEhfj8
 0jRoLop6lXlDQv6WpiQsHHtI3mqwBnEps6EwE6kvXnxcbizSeBdfi8xuwhypESGJ5Q3/rlFLIp1
 d1m2OUKGbBpkUV93QMYuvazrGnSKOMpATKMmqizh3bPEXc7h
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base. This prevents it from being used if the function is instantiated by
the PMIC driver, as such a function has no reg or compatible properties.

Use the helper which supports both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-vadc.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-vadc.c b/drivers/iio/adc/qcom-spmi-vadc.c
index ea7571c5cedf..37378c99df67 100644
--- a/drivers/iio/adc/qcom-spmi-vadc.c
+++ b/drivers/iio/adc/qcom-spmi-vadc.c
@@ -19,6 +19,8 @@
 #include <linux/slab.h>
 #include <linux/log2.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
 
 /* VADC register and bit definitions */
@@ -873,7 +875,7 @@ static int vadc_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = device_property_read_u32(dev, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0)
 		return ret;
 
@@ -934,7 +936,14 @@ static const struct of_device_id vadc_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, vadc_match_table);
 
+static const struct platform_device_id vadc_id_table[] = {
+	{ .name = "qcom-spmi-vadc" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, vadc_id_table);
+
 static struct platform_driver vadc_driver = {
+	.id_table = vadc_id_table,
 	.driver = {
 		   .name = "qcom-spmi-vadc",
 		   .of_match_table = vadc_match_table,
@@ -943,7 +952,6 @@ static struct platform_driver vadc_driver = {
 };
 module_platform_driver(vadc_driver);
 
-MODULE_ALIAS("platform:qcom-spmi-vadc");
 MODULE_DESCRIPTION("Qualcomm SPMI PMIC voltage ADC driver");
 MODULE_LICENSE("GPL v2");
 MODULE_AUTHOR("Stanimir Varbanov <svarbanov@mm-sol.com>");

-- 
2.47.3


