Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561182;
	b=ahJBjf3w6HEfGtyjt2QqzWQ0VKnJ3c8eRashCqKHRSatS0qYLBicPQTZ5D5S5Pdv3V2u
	 rjbLnEfZZipYhsBydxjxx8u0V+sic+AwxHL73yPzWLUpJqHQB/4p7DDoF29YYr9g6G8bC
	 KsHM2H+zxsYZHKK/EKj8OUP18i+3fkWodaDR0thU0PG4w1sPKZLeRw4MKaIa8KpJ1yWxe
	 4XrxWiCmbYaXIvIW7Xc1en7j0ThkdJkxfqyQzUhQKeEK5/dxQLd1dzrSZh21Y3wzvC9PD
	 rubRse9Y5A/0xEi0ZBeUEzP5kcVFIXavTw7GsxS8bdJontyxZ/ugowhmBNF8CNBGA7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561182;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d1yAnLxIjoxeqdqCDyn5e3DNC+ZJIlz16SzGc4gn1EU=;
	b=Cw2pHHD7IsWchpP9FIInuh4oWmm6ydox6A9FqNdb8z/eSqZ3FiNumxRdYWm6H5hquxgg
	 0yrC7aDTohfmE20HHStVRW451cRbRRZjYdbkqal++gKTSJohF8dQQZc1QQ0QxQyKGJX3K
	 hMAgHa+MDsEkYxQQjs4VQECw5xqN/w/ndxu/8TaMUyKnRgeqy+ndXzTdKN6vANVl3bC4n
	 nm8sxSTwTz4RqsSyA4D5bGpkcQE41DaUcvOJda5/THIGA3AfZP7i3Q0V+7s6OYef2du4b
	 9f8m/UbKo093pt9OdjC4KDSfZg0Xq/iE09ydRIWIv0r0Fv/So6Lnr6wsJ7i87FzAGgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arl6Z067;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9226A606FC8C;
	Tue, 29 Dec 2026 16:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arl6Z067
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561182;
	b=soZp+qKlGtMGvuF32iirMxdsFZDF+n2xX3eDlOak5mlfhXYUAaZUT3vVXWeOVBkuDwSu
	 X0hyYNizYlolSBClYkY5GQ6BCl+//Wxg/ZFJwxaKP0p6WNfK6XdQmFaTh4gbw+Eb89N+Y
	 xl4QIJ9VjCyW8cOjfHjoloUolVCpixror+Drnae4N8fLE5kQtxrXVzZx0xCG4klQ65xcj
	 dVngdQuUVB9tulecjody+9+2Y4BjJriyr39LhwOfhuN/PWGq34vIH9Lo0+N8GqTtWnYQ/
	 h1XMeTJr1W+rCnJCMn+rWjsKuHQPDveiYa0FpnWbQQSEBGykUrRva7iyUsXZUTADCAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561182;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d1yAnLxIjoxeqdqCDyn5e3DNC+ZJIlz16SzGc4gn1EU=;
	b=zn/Czs82oqiTajJ2myJWMVvxqBVLiW9RXVNwba97qLLg12d4CHxCVImgvI5smLeluBpy
	 MKQ3aUYteWASXF6iyvhxMo8MNfcQd15Gx6ScDZOcSCLTC3f5cS+7D0g1oiC3pls7xhBgE
	 QoagWtHTHzvJlOMeyqxYEeHzEMqCchQpnwQHAPLv5KYpQ2IEnmzhX0XxoJa0Uzrc7+C6V
	 7kG4hCQeF/lNM1U+6lJbIbfIMFyUoTDQb/OGcTlcnNaFxDHUxbU3PDcf9f2V315szjDgq
	 EOwNeeJYMqxNB/dWst3Ijf5nJi2puETohnocXdbrcH5PEuk2LIM91wr2AiG6ci4HEpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 59E641F00936;
	Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561182;
	bh=d1yAnLxIjoxeqdqCDyn5e3DNC+ZJIlz16SzGc4gn1EU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=arl6Z067L8aN4EezWRJq7jaMSAQzkjEoON/4YX/T7qotB1QgQdDuT9tPC7ttsAj8f
	 POYHZYbPjh6J8IkmnKWvS4b3t7x9fP4pxmkfDUFC4I3qbkdlKtbe+quIb2evjDPgoc
	 io2zpptS9DLTFbVXn0dyFTrXhy7f/T31Sorn9xoEEsaHs5rBjHMJdAmrX1AUDqKoxC
	 ms6d8NtDUQ1igI315JzoWvKUuvJMGf/XtDB1YRxgXZqzZk2BqXAo6jyVcbzt+MOkrU
	 xSLac8/Ggkz/CeoBy4xauM+nLyI9oju9jGte5iFFohCo8eiA2JnOm86EeasMYx1iby
	 8kgD1pz/SC0hg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D19F587C1;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:25 +0200
Subject: [PATCH RFC v2 29/55] Input: pm8941-pwrkey - support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-29-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3579;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=BMQg94Rj/5zqi/SOii9U7qqRhOYZg07+NuPMW5cTlaA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91I5PcAZy/DR687+5wKYd8ku37Giyo503hz8
 e+6fDBfOiKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdSAAKCRCLPIo+Aiko
 1VGHCACiG0Rl+gVOA/qU5+80ikzyhnbWH/G0hvXt4eux7mN7RG+wJbqpaAgCSBhrHXapivz6wkV
 Uj2jhotjO107cIVoO/pfI61UJrA72uJb7B+yGME6hvrh9DFynm3sWMZs2ns30yn8Ve0OVLRiyFk
 fLqYqJi8nZKovT1Yia07COenTmEy30FFQ4cvjpI0b5bptR/1XAh4FnCefcCdTMVPyOuaIAA7ySS
 J5j1j8BCg1ZCHXILfs1Cwzs2P5xXxJ4Xyh8gBEWAxdtwfmq3OmBRrqyoGWlwuIKJg7RwH6Ezdqx
 cqx+KhCnyYfgchfbarWOHRCanq+ZTopdpHUO0af/K4/1tL9f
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

Get the base addresses from the platform device resources if there are
any, use the helper which gets the match data in both cases and add a
platform device ID table, so that the driver can be matched and loaded
for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/input/misc/pm8941-pwrkey.c | 47 ++++++++++++++++++++++++++++----------
 1 file changed, 35 insertions(+), 12 deletions(-)

diff --git a/drivers/input/misc/pm8941-pwrkey.c b/drivers/input/misc/pm8941-pwrkey.c
index 034db0ccc9b3..cb9ed63b19d0 100644
--- a/drivers/input/misc/pm8941-pwrkey.c
+++ b/drivers/input/misc/pm8941-pwrkey.c
@@ -252,6 +252,7 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 	bool pull_up, wakeup;
 	struct device *parent;
 	struct device_node *regmap_node;
+	struct resource *res;
 	const __be32 *addr;
 	u32 req_delay, mask, delay_shift;
 	int error;
@@ -271,7 +272,7 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	pwrkey->dev = &pdev->dev;
-	pwrkey->data = of_device_get_match_data(&pdev->dev);
+	pwrkey->data = platform_get_match_data(pdev);
 
 	parent = pdev->dev.parent;
 	regmap_node = pdev->dev.of_node;
@@ -290,18 +291,30 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		}
 	}
 
-	addr = of_get_address(regmap_node, 0, NULL, NULL);
-	if (!addr) {
-		dev_err(&pdev->dev, "reg property missing\n");
-		return -EINVAL;
-	}
-	pwrkey->baseaddr = be32_to_cpup(addr);
+	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
+	if (res) {
+		pwrkey->baseaddr = res->start;
+
+		if (pwrkey->data->has_pon_pbs) {
+			/* PON_PBS base address is optional */
+			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
+			if (res)
+				pwrkey->pon_pbs_baseaddr = res->start;
+		}
+	} else {
+		addr = of_get_address(regmap_node, 0, NULL, NULL);
+		if (!addr) {
+			dev_err(&pdev->dev, "reg property missing\n");
+			return -EINVAL;
+		}
+		pwrkey->baseaddr = be32_to_cpup(addr);
 
-	if (pwrkey->data->has_pon_pbs) {
-		/* PON_PBS base address is optional */
-		addr = of_get_address(regmap_node, 1, NULL, NULL);
-		if (addr)
-			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		if (pwrkey->data->has_pon_pbs) {
+			/* PON_PBS base address is optional */
+			addr = of_get_address(regmap_node, 1, NULL, NULL);
+			if (addr)
+				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		}
 	}
 
 	pwrkey->irq = platform_get_irq(pdev, 0);
@@ -474,7 +487,17 @@ static const struct of_device_id pm8941_pwr_key_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8941_pwr_key_id_table);
 
+static const struct platform_device_id pm8941_pwrkey_platform_id_table[] = {
+	{ .name = "pm8941-pwrkey", .driver_data = (kernel_ulong_t)&pwrkey_data },
+	{ .name = "pm8941-resin", .driver_data = (kernel_ulong_t)&resin_data },
+	{ .name = "pmk8350-pwrkey", .driver_data = (kernel_ulong_t)&pon_gen3_pwrkey_data },
+	{ .name = "pmk8350-resin", .driver_data = (kernel_ulong_t)&pon_gen3_resin_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8941_pwrkey_platform_id_table);
+
 static struct platform_driver pm8941_pwrkey_driver = {
+	.id_table = pm8941_pwrkey_platform_id_table,
 	.probe = pm8941_pwrkey_probe,
 	.remove = pm8941_pwrkey_remove,
 	.driver = {

-- 
2.47.3


