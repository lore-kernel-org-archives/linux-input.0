Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343781;
	b=Oguz788i3PP5AD6LN+6ENAZYloo9Hri/ztdet9+MkNx4vozKSgRR2p85Tns4ODC2x4bi
	 ulKveSp92B3JdFq2XgyLY576auJekAKomuZvzaLT4ikl8q3PqAGPRiOTs/x1hn2gm77j4
	 zViD+p1dfFWNLHsd6fcsn7jpKu8RQOXfpcAqNp36ETSMNmCmNuFM8Wnlpq/NR552Cbymi
	 Gu/w0coyOd2NYny/Bl0eB5LtH/kaaBA00NZN85/Z9/eV6vU7/xsf7QIsXVaFSaY57nHSF
	 hfsX0ZoS2kaoKJl+l/Wdy1E6vVGRf8SDZs2G836nPI2p4aOWBF1OqlWaQ6zxtr2nO9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fK5dEYeVTHxEz4C5sgOFC+/+7gnR06gXc4MKJKceAHI=;
	b=z7/1HlGe73VO+5SRUEAhID7QcIxe8YCUGS6pLUv1pWLg8DCPMQTybJCzuMli5RozOKEd
	 h2McL45lFym7Joq8lhyVXdGILLHG9Z4Xvv3hWS+Q7C1DqtF+2rf95dcIsoMej01LBlR75
	 +KWcLnOcHHUB0EGOUKVagF5M6FVK8YRCEBd+KP+nzYHs1HVS9joHjBMT+LnpX3czhgRqu
	 PZ1908wGjzVqF7EXl+0tE9fbjIOSvNpcrDTBE2wMj34uImhTDXNltnNz79AGfMqmFFFVb
	 2fZFCYZsesW55Fm5YzpQZmTn+4vV2mjEUX8kVXEg9TN7hkkUOzsQlpxxAnRn+QIUCXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK6taFuM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18891606C1BB;
	Sun, 27 Dec 2026 03:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JK6taFuM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343780;
	b=B0MWtp9tslGIFEOdaOsUrSBG2kkpHO417ppBY+dXGZf0M5+eiXHcmuoVy/8uYvFOX0nU
	 k7PJu+uFm2Nnc3+qqLUvoc57pwIeEsoJowkqiG8gML+xMl0HUP2W6wI/7jCprfrD7hF2p
	 3fVTscNZ0p3Fax24P+LGn8yR1YEMQGiaLqRn74k5xg04z35eWODhZTZPL6hAO2z+S+W8a
	 JjH2K8oUySCHzc+kXwHdHIwYEtd+wkcyLYBlLfUNcaSSbRW+KPcPLjp91sjwp08lTZ+YB
	 T8A2Eu+zn5h1jpgbBS72hxDBeNAhW6A7NwGuELGHrOvvzCwoDEWQE4x6dwgC0ImnvQw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fK5dEYeVTHxEz4C5sgOFC+/+7gnR06gXc4MKJKceAHI=;
	b=bZjnsan3KXtcKQVyLbTfT1G+Bb5QviIPRkNhlav6XedvYdCdBGHTv8uhu1JRqjs/5DLS
	 bZRSx0X+NUaNVMTtO2bvbqB41Rmscb+lBpCm0/L8eYKklL3cbM32xnj+pS6vfgf+itxPx
	 CQsD1ndwtt68FnmV8wOZSXNerCL+cFpfbxOQq8Qx3oqdIid3uI6aP1M+Y08ddAgIBaEjF
	 MQqC7e4Dy4NKNCRD7hMkmcjfcwhYZFOFXU5HpEAS9hOdXO3NGIzVy3fxSR6AJey3uAU5V
	 CXRI+DhJyGC8rGJLIVaMK1sn3zQ3s48V5vQhtdT7xobzWIf7crWAKYficc6qND+cR8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 846411F01834;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343780;
	bh=fK5dEYeVTHxEz4C5sgOFC+/+7gnR06gXc4MKJKceAHI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JK6taFuM6KH5u023I382X70FFMLDHD5+q8yHsLx3UlXNWOxmBQmXt5SkshInzmo3w
	 LFaTFP9t9IEdVyImR1uNlCHArMYj1CgoU/AEbae7PpvCrkum0oOeXrC5HChRFroQ64
	 15Jt2OZi6kc7KVSN+KQlbCOg2drgP0DJfYn8ps+xMsFnGvPvuKKnT+iNtYVFJlQX9I
	 fw3jue/lldzBhwF5PHWoI6D4OlrHBmy+tZt4F+jwT4n4ORx0mQL4PAEU0byUSxV+U0
	 mmEtUmJ0kOBqZygBIDVzuBEZzvZaeFLJGZsfphp7F5d/gwHBXD/TEj9DErcqeTIZEn
	 FEpdAxTwEGlxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4C7457F38;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:19 +0200
Subject: [PATCH RFC 15/48] thermal: qcom: adc-tm5: Support devices created
 by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-15-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2171;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oVntUr5fZpy2s4WrOJF903FmOqIET/C+lDAqxkVTpXQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwqPwY/GdHbmc4D5D24QqrkUyvme8mqxB0oV
 tAP6vGgFxqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMKgAKCRCLPIo+Aiko
 1bWPB/sEWLyWr3qgLR0bs08xbluc7mzQBSzED70aMVJrCW89geyv1AOLdVFTceMXoFmb89tGtfn
 5dPUiBKymdxWRx+mtKdbv2sgnE2YlPNMEQyfprfo5EUXypFhN4mXiTBBUqQVVu1BtH2WvUHSCmx
 tATdEMPqrBtE1tdLoYjzRfZaTew/PONqCxhQCzKE6s5DgMwzgTTMCImcuFfvBTCDsemr+iJSPfS
 RQ0qQC5j5ITxcI6NtUDU3MlYdp+K422LlNvLa9yAooS3CYwfyhMENzoDuuy0aqkz6jiLDyX3xuM
 Uhze24WofVFLRDr/J9u7fz72gbmgSw9NO5PLqjZeDRA5pbt0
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
 drivers/thermal/qcom/qcom-spmi-adc-tm5.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
index 12d30affcc5d..939c4fbc2546 100644
--- a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
+++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
@@ -20,6 +20,8 @@
 
 #include <linux/unaligned.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "../thermal_hwmon.h"
 
 /*
@@ -950,7 +952,7 @@ static int adc_tm5_get_dt_data(struct adc_tm5_chip *adc_tm, struct device_node *
 
 	channels = adc_tm->channels;
 
-	adc_tm->data = of_device_get_match_data(dev);
+	adc_tm->data = platform_get_match_data(to_platform_device(dev));
 	if (!adc_tm->data)
 		adc_tm->data = &adc_tm5_data_pmic;
 
@@ -1002,7 +1004,7 @@ static int adc_tm5_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = of_property_read_u32(node, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret)
 		return ret;
 
@@ -1055,7 +1057,18 @@ static const struct of_device_id adc_tm5_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, adc_tm5_match_table);
 
+static const struct platform_device_id adc_tm5_id_table[] = {
+	{ .name = "qcom-spmi-adc-tm5", .driver_data = (kernel_ulong_t)&adc_tm5_data_pmic },
+	{
+		.name = "qcom-spmi-adc-tm5-gen2",
+		.driver_data = (kernel_ulong_t)&adc_tm5_gen2_data_pmic,
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, adc_tm5_id_table);
+
 static struct platform_driver adc_tm5_driver = {
+	.id_table = adc_tm5_id_table,
 	.driver = {
 		.name = "qcom-spmi-adc-tm5",
 		.of_match_table = adc_tm5_match_table,

-- 
2.47.3


