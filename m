Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561192;
	b=LuDKkBDZPDoKaGAg14r2WwzloHrO2bEH+Ca9+6yMTKgCdNVyBVOrqQ7rjFESKjzCrGnM
	 P53QRA3XJMA5+KCZq2EZVbK/e78jTiCZh2TI5eza2UbL68D2Bb29l5uDwLs7VALLZiw1L
	 Ir7X7+nVUX4sivYiE26Gz7Xo5tlgJ80t2VvqBOsxYi9uUl+Cz6NorR4giQKqXkgxasHeG
	 1TUjlbfLTRHG+CiNimmowA1KxrliJgI5aMYYN+wtHjFg3UinVME71jPqWTiMa2muGGSK7
	 R7CYKSwlmNSFnohlSnbgZWIvbMR9yzJF5G5yF6OVdzh+bYmnRe8cdSGc5LmOaUUgzTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561192;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDvPLA+XjHNWXOnlbOPU7+NiwLICeolCFjnaX/YRENI=;
	b=bpcgRcmpO7SaF3nAaZlNLw2SmJgU1vwrhNKGY+X43k529N9tjR+3mCOELZvx9E/oDcRP
	 Ad28S8JB8XJQa8lQX79bi2jf/AaqdMA63HPl/lk0MQ02ewywDa0c6fY2x350rnuoQHfHT
	 jYaymXR6uCzWghOlDS1O8oQYTR4Oppz+GfZVKlvgITuAFAIdISgw2fZsZLNT/9TfA5NjO
	 LJmek09AjYvWKmOtzY77a24q40s/TEj1koMXAg2JC03MZ62V0hbEI8T9Wsn00BUxiVG3U
	 vTsOy4RA1ny+AA3k+9bV3i0pqD4ClH3uc512Cz9K+RznB9R4aOkP8YXwq2p04cby6xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1IyUWoO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E910B6070A6E;
	Tue, 29 Dec 2026 16:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1IyUWoO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561191;
	b=YX3ZqqwfRyaPqzgX5weV+p3ot/mNd5GsuVKMET3fhtmpCs3tUwF1PO5vHCN09IF7vOMm
	 lWmyvud4D6xtistQ76caM99M9wN862/C90KTYPf9373+CELhlM7m26v6BextNshOB0Dr0
	 n+YF8bTlF7Ml7g942ijqnuyeUf6UBIeoGPgz/bOoiyUjTCeskWpam/7mQdQpokVvD+q8M
	 7V8GdoUYMn2f7BM4CAY4SOUBIHoobIGHTWD3uuyHlG6xE9xVJOVAXlKSEgzoboK4Quk88
	 +cPhDRqPBMNO1+SXES3nxGToV4/CYxbjkTe88O9HPqP7Tg8VuuF7TNeY31EjS8pgguw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561191;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QDvPLA+XjHNWXOnlbOPU7+NiwLICeolCFjnaX/YRENI=;
	b=tOYT1wmR7/onRnctLmHTVenII13J5RWjZEJKEuqOSy9FNdNolkNNRXieDMiJxmoiq71S
	 1wo5KY90Imd5XpF22S4lUx84bffsvQW/c2NBabtqcFHLkWcoqe1NZXDl28hHnjwYpioHT
	 vRy6ZJTuJxdGW6oUTjmG4oJsylqbD/N5/K9jZ0Q030x5ZNWj/TZQ+4PF26agUEgZEDm5G
	 Z8nv+ACLgYZyGwXCnvcqABITm2WgqBw6HnW6oGE6yagUr+8KmAQMrA01gHc+moPtY/+4A
	 HgI6sva/1LFIID7ZRru3RwCPNlzH6TqFXBiErPCSlk2ET/cj8Z1fqjVVwG4NL4f28hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D314D1F000E8;
	Tue, 29 Dec 2026 16:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561191;
	bh=QDvPLA+XjHNWXOnlbOPU7+NiwLICeolCFjnaX/YRENI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D1IyUWoOLuobQ3kozsT7xoelrh9iPuI3/GWnMvYPguKsXPtlxI8cEF3YOBO195sO6
	 /wKkmkRTwz7hgiT8zaTSP+noHWbr7gB/hLw0dqmnTfYALtK1irDcoeIutp9RLOE+MR
	 pvDO1B/6ZiT9Bq0KBIwVUQjOjjHOLX99DMl/7o5PW1IdTIaVB/Mtasv8xShY2V1X6F
	 n+wHfWNl34A65gLbGt/Yul+RTOWTfKLUOzsUJBmNF9mrzl5eHuX3mr07QstgAoZNFT
	 0ri7CznwiR+lmR30RqBLAlMcHaDdc7+nkMv88XEJf5Vlq0IU6ia9ZZpQmLfo/O+5UQ
	 8gkLO2w8McC0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA035587D3;
	Tue, 29 Dec 2026 16:19:21 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:30 +0200
Subject: [PATCH RFC v2 34/55] regulator: qcom_usb_vbus: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-34-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2219;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9MqVl2c3vXbuNwbsLh9arGQtKJy/mG8zHvmrpG759bg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91QuwnOMCBnIp3pfUGB1EmZx9o7SCnHG4f26
 idzdzUjarKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdUAAKCRCLPIo+Aiko
 1UBHCACJAcEynFvn5V2qZLeFuuhPHJHGeZTLAJOIDvnRPSyst/zc1eY7D+9elfPvBCNa3Pyotmw
 MjGaVh+AsybJhmu0lHE1vARXJircMqbBMGGbbaDgAQVl/HNgIB17KlImBZltUwpm5zze6MtPgrO
 pTQXyUN7cEccFd68gdJ4mFLZwEDwC42OASoMHBw0h1cuSb6era8P0M1GeuwWX6/OsUGnbR8ZvgB
 D7JDPRD5p632KnR15WNnHF4pisjR9IOL5WS2ejdAlmk6pP65i0ubh6EkDnZTYcMUm6tvDIer+ai
 17ozNyw4DOIPRv3wi2asz3Hd9ZNPPBzOiXR8Y0CIuGTLbgD9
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

Acked-by: Mark Brown <broonie@kernel.org>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom_usb_vbus-regulator.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom_usb_vbus-regulator.c b/drivers/regulator/qcom_usb_vbus-regulator.c
index 6ead9820d7cc..056d2002ec1b 100644
--- a/drivers/regulator/qcom_usb_vbus-regulator.c
+++ b/drivers/regulator/qcom_usb_vbus-regulator.c
@@ -13,6 +13,8 @@
 #include <linux/regulator/of_regulator.h>
 #include <linux/regmap.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #define CMD_OTG				0x40
 #define OTG_EN				BIT(0)
 #define OTG_CURRENT_LIMIT_CFG		0x52
@@ -136,13 +138,13 @@ static int qcom_usb_vbus_regulator_probe(struct platform_device *pdev)
 	int ret;
 	u32 base;
 
-	ret = of_property_read_u32(dev->of_node, "reg", &base);
+	ret = qcom_pmic_get_base(pdev, 0, &base);
 	if (ret < 0) {
 		dev_err(dev, "no base address found\n");
 		return ret;
 	}
 
-	data = of_device_get_match_data(dev);
+	data = platform_get_match_data(pdev);
 	if (!data)
 		return -EINVAL;
 
@@ -207,7 +209,14 @@ static const struct of_device_id qcom_usb_vbus_regulator_match[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_usb_vbus_regulator_match);
 
+static const struct platform_device_id qcom_usb_vbus_regulator_id_table[] = {
+	{ .name = "pm8150b-vbus-reg", .driver_data = (kernel_ulong_t)&pm8150b_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_usb_vbus_regulator_id_table);
+
 static struct platform_driver qcom_usb_vbus_regulator_driver = {
+	.id_table = qcom_usb_vbus_regulator_id_table,
 	.driver		= {
 		.name	= "qcom-usb-vbus-regulator",
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,

-- 
2.47.3


