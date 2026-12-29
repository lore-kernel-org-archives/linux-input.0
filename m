Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561172;
	b=zTVSaaxUy5XWl6sO3GaFEaPadVhLymN4POxw6HALsFA3ZgHFX5lWF+u5aS6/wLQ4oCTP
	 i13cLOdMCwt4kv1S+v+RAxvGnE6s+/xB/rs9KBrtPFP3XvyN7d/7bZ73VqtZGEuXWG2ad
	 RgAqPnMUeMK1CGD7WAgng3g2sz+7s0PBM8Q5ZhqeVlsJJSRLop9l8usen5EutjJX1xrXF
	 Yn0buQSOV4elI41g9SvACDfJ/Xs9wA8cNYdtUGHWUAue1XF1+f/S8RoheMK0VIbY6fKTl
	 Ymmuq9TVGoNJ8y0LOySCBRP5ah9YMni4lQ981QwadpX1oBnlp12LZ3N6F+jg9iZTwIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iW8LCTC/BROPLzlAhnirPXn1NQoOaBpaKdQoc/SuD8w=;
	b=gm5VqwjTW3mLfh7TuAKiPaWcbjDVP9UQu50V3mnjWjbKEm8hFiLol0uZ1bqSDOslPi+o
	 WbqjhoMHjQizOcsktZJkdYhonNWloJRTd5eXiTHoNFRAd7PwMkDVFO0IfDxXd1VPvTBgY
	 1AVDN5Mu6sYZG2bhF4RPdkrxg8JzMoCq0pzNdrDbbbhSERsitnUBYYj40DXJ9Y4GWuJ3+
	 oH1v/IGDyjTYY1j1Go2RsgeJRhHYyaLWDoUBHFyo5LllgHBm4aCKRu2HQ9jE0jkm3L/PW
	 JTdCymW4hr50BsOQK1uD1YMvvVJ4C/Uh/hoy+Gc/9TnplOMFNHJA80ub7FtF1uWKM9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kR7o/d2W";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B85606B228;
	Tue, 29 Dec 2026 16:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR7o/d2W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561172;
	b=DvUewev+alCzJ5MT73nJjoo3YzQz0fXhLHuLzJ9L28LxPsi08MPdd20POz6AioRouuP9
	 cUUklmWOBhx9rXasfG6e0XLBeCVjfxgjw1QjfDcvCSP4uIvCW7SKV6AEf7AmS7M6wG/tw
	 +PdWFfkkKl246j49Y2OZsICtFtlpPyDoXl+cPh+LZ5e2/yKA8UeJEr11AQz8ecbxMRvrS
	 vjJjqueAkvXeqOxbNHFZu6/VtgbXOGjo/Rj5ww00RW1+g6HOsLlMgoT3Yg3aHBr9XMfLj
	 dQ6ebtbImivyvLsaN7EfirdCxPhJFoWPeuc0sC69CNBy9H8RznOTfeWMtPZXwIhap+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iW8LCTC/BROPLzlAhnirPXn1NQoOaBpaKdQoc/SuD8w=;
	b=YOEFE7LNBxhhIdiRdFYXf6dzUYRi5EKrMV+WcGnni4ik8glOn3MPQPWgdQiAkBzqDT7t
	 WuAiDIJaee40spl1ZvS/98SipDFpJPkSfswK64+CWfjG0hKCL+7MAKeReVzJqGRkjr5Ln
	 Ag6nv6iJq9ZPUoRN3FpBKr5BkqDh6NKZicmBLp1sq+3HOaIlteDUbm0z5YuME2xW+Y4Uh
	 fdboOyYzlYtvCJ8IZ2Rau/1I+ZJ0yzp3lQi0n1nVEO7sa3NXgB4XuXbwP8tQe+yPvLuEb
	 +hQQZvhpD2aa0XsonGxVIhJVquzT2DJmlifWnGI1NuApfg2Sitl9XTBHd0cPryGi51w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 105711F01D45;
	Tue, 29 Dec 2026 16:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561172;
	bh=iW8LCTC/BROPLzlAhnirPXn1NQoOaBpaKdQoc/SuD8w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kR7o/d2WAJm/41RL7zCXuGALDn6wiO+hd1/Z6Nj7n7Vzp16snKct8Uf5eMqvhXzxu
	 1yii/XojD09wtqGa7OOe19UT2MivHnOC0QvuI8T6A+CrfbrL7z362gFOZ4iwUReNk2
	 xCtfY/w4t8Y6UR61mpQle73g5BkBzxrIRVBEpCUbGF+HcqXL5YCG7Hc4rMr/ZRyubi
	 6wye7GhQNcXIhle6AtaLNXrP3Bf6HsYVR6DZEgB+aDNXAkUtYsnaJnndRTQN1A1EoL
	 mV/4QwkryWxS/PKjpBFM+sjQbJmjT3nwUv+EORUPfmtfGIVR3zwLe4RbenoCEW2hv8
	 lVS/tmIsgbqHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1EEF5879B;
	Tue, 29 Dec 2026 16:19:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:15 +0200
Subject: [PATCH RFC v2 19/55] thermal: qcom: temp-alarm: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-19-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4109;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UxUExNMZsDYWhoMLKglo1gJfuPFZK+6Vgi1eSg+NNH8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM905cmfxsPS3M/2510rZwjv4+Aql9r9fvLjIa
 WPy4HvTCuyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdOQAKCRCLPIo+Aiko
 1esmB/9pVdAIRVj23oWxp4WaF5YUebHXvsNBx77+KQcaLOfXBWtErb45jxJN5dgWzKrXq89EMc1
 cL+2THFjSHjSeOMCjj4IADFSSQ9Y9IotfsXb/zWvj3pO34N7vOYtGc5kk/Yk5uob+74Ju+QJdeb
 14D5kOqsqzthnMeTwRbgrMCldO1p/qpKU1fskeAQgyIQTaqm2//9s9VE3IRy4kWooT3wrxg4rpH
 0H0WKHZaP9e3Bnc6e+CqAWezkNJ3wEXT8ijmbBMTZVvrFIbJS9FefRcsO7cxzQtBtGdQM8Eiahj
 +XBUYkG4Ue8RE+whTHTNRCKeg3aSwY7667Xk2WzBsqpMmx/L
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base and the interrupt. This prevents it from being used by the PMICs
which describe all their functions with a single device node, like
PM8008. The temperature alarm is created by the PMIC driver there and
has neither reg nor compatible properties.

Use the helper which gets the base from the platform device resource if
there is one, and replace the module alias with a platform device ID
table.

The interrupt is named after the device node, which now can be the PMIC
itself. Use a fixed name, matching the node name required by the
bindings.

PM8008 is an I2C device, so let the driver be built without SPMI if the
PM8008 driver is enabled. The driver uses the regmap of its parent and
doesn't need REGMAP_SPMI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/thermal/qcom/Kconfig                |  4 ++--
 drivers/thermal/qcom/qcom-spmi-temp-alarm.c | 21 ++++++++++++---------
 2 files changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/qcom/Kconfig b/drivers/thermal/qcom/Kconfig
index 2b9a7bd164bb..926ed12ad6f2 100644
--- a/drivers/thermal/qcom/Kconfig
+++ b/drivers/thermal/qcom/Kconfig
@@ -47,8 +47,8 @@ config QCOM_SPMI_ADC_TM5_GEN3
 
 config QCOM_SPMI_TEMP_ALARM
 	tristate "Qualcomm SPMI PMIC Temperature Alarm"
-	depends on OF && SPMI && IIO
-	select REGMAP_SPMI
+	depends on OF && IIO
+	depends on SPMI || MFD_QCOM_PM8008
 	help
 	  This enables a thermal sysfs driver for Qualcomm plug-and-play (QPNP)
 	  PMIC devices. It shows up in sysfs as a thermal sensor with multiple
diff --git a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c b/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
index 9fb63fa36fa7..556656d7f8a8 100644
--- a/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
+++ b/drivers/thermal/qcom/qcom-spmi-temp-alarm.c
@@ -16,6 +16,8 @@
 #include <linux/regmap.h>
 #include <linux/thermal.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "../thermal_hwmon.h"
 
 #define QPNP_TM_REG_DIG_MINOR		0x00
@@ -758,13 +760,10 @@ static int qpnp_tm_init(struct qpnp_tm_chip *chip)
 static int qpnp_tm_probe(struct platform_device *pdev)
 {
 	struct qpnp_tm_chip *chip;
-	struct device_node *node;
 	u8 type, subtype, dig_major, dig_minor;
-	u32 res, dig_revision;
+	u32 dig_revision;
 	int ret, irq;
 
-	node = pdev->dev.of_node;
-
 	chip = devm_kzalloc_obj(&pdev->dev, *chip);
 	if (!chip)
 		return -ENOMEM;
@@ -777,7 +776,7 @@ static int qpnp_tm_probe(struct platform_device *pdev)
 	if (!chip->map)
 		return -ENXIO;
 
-	ret = of_property_read_u32(node, "reg", &res);
+	ret = qcom_pmic_get_base(pdev, 0, &chip->base);
 	if (ret < 0)
 		return ret;
 
@@ -794,8 +793,6 @@ static int qpnp_tm_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	chip->base = res;
-
 	ret = qpnp_tm_read(chip, QPNP_TM_REG_TYPE, &type);
 	if (ret < 0)
 		return dev_err_probe(&pdev->dev, ret,
@@ -877,7 +874,7 @@ static int qpnp_tm_probe(struct platform_device *pdev)
 	devm_thermal_add_hwmon_sysfs(&pdev->dev, chip->tz_dev);
 
 	ret = devm_request_threaded_irq(&pdev->dev, irq, NULL, qpnp_tm_isr,
-					IRQF_ONESHOT, node->name, chip);
+					IRQF_ONESHOT, "temp-alarm", chip);
 	if (ret < 0)
 		return ret;
 
@@ -892,7 +889,14 @@ static const struct of_device_id qpnp_tm_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qpnp_tm_match_table);
 
+static const struct platform_device_id qpnp_tm_id_table[] = {
+	{ .name = "spmi-temp-alarm" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qpnp_tm_id_table);
+
 static struct platform_driver qpnp_tm_driver = {
+	.id_table = qpnp_tm_id_table,
 	.driver = {
 		.name = "spmi-temp-alarm",
 		.of_match_table = qpnp_tm_match_table,
@@ -901,7 +905,6 @@ static struct platform_driver qpnp_tm_driver = {
 };
 module_platform_driver(qpnp_tm_driver);
 
-MODULE_ALIAS("platform:spmi-temp-alarm");
 MODULE_DESCRIPTION("QPNP PMIC Temperature Alarm driver");
 MODULE_LICENSE("GPL v2");
 MODULE_IMPORT_NS("IIO_CONSUMER");

-- 
2.47.3


