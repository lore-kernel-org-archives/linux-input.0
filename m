Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561175;
	b=iFto2B57BVJDT+O8OFdUHu6SvW4PGKK2PTVKf5pIo47zb35QBwHa8iRPaacL4VBbzRqH
	 ULqbO0nz8FR0gnz3z+CtX6Ch/JypUzKg665+Ys4PL2yVOdKg8yfKcmZa9B2nWBC5r/17R
	 U5KXPxLFc+R4Rp9Mbk/OC26qXWlfEeqFgGRy9ZTeiCyQpQNwXBSC4Jj1d7Z/pdk+lJZEg
	 LufJku1jX6MQxCmutSFUHLH/hp4H/esaqAb8hmnvi6qccnSZ5tBqbGWdT79XBXacE7W0b
	 YOxyam4LZbHPwUzFINGrMW3XVfSsUb0ypBqlS7op6K4nHXt1jLSTCDQFVZHolqieYoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561175;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	b=SazLjt2/Gm/CenbOZS9BznsirgyV112zZKMgJy2aIZDACRoCIyegEa27VX/Hc7fQ0Gst
	 ZVJ786CVIosTr3pS6vfuBzNX4UTXc1f0dnwkquuW7CwwgQZC1+bBX5ky0dVC5wkr7Rphi
	 tMJUiElPDl/k34kAUL1je3hPgllF/4EgL9vkRlVDFaYJu1ymOR0j5UHxQz1UDXsmeZRiZ
	 hfmTnXFPxdpfPzEP82JFJIZuL1XntBtbI1mmg4yoV6YLWiUx8pUJ1gmKW61PJMpmhVIdv
	 51ifsb2jkWFTRLOGhLIZ1xpd+MME1u8GFI0S+qIeGcssl9TMR43lmIzBNV4Xstqi/HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0B7q8el;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A32B606A68D;
	Tue, 29 Dec 2026 16:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L0B7q8el
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561175;
	b=NajjXwdSXWMw6Wlx9bQaEl34vw1LACgm1B9sC2rWbg5ni8GpNBuZ2HR2ft7DfugBG2dk
	 XRm8YvQQghNm6qrvHi9j69BAtWoZKohDzC5OrARZ/Uwwb3DNz0hB3QBH/dahyqS9UYNGb
	 y4WVgLmD7lUToMGHhQShtI82PhWiv0ZKbCypkNIrpYXrVP7cLTO2zxZkRfA6ARWWdZRnh
	 w0tD6j4u+pKuDaAQ1gZcY1mITlkaSY7tcofZen4VnSvOoOCbqFtTr5tNdR1cgk6xRRW6R
	 KVQKrA60TT/ZcB7zq3Zd320HgTB0xzQauFneAub7inY2AFuNtcFkR4nJb0Ek2d1pPCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561175;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	b=QXlBWRrK0Q3HQpSmMVB0j3dTdkxS00phXwCwbbinn5GDAWC8ya23pgLUTAv5K3jDSGfj
	 EQl0QEOXwddDWf/b525FxbCGwR8AB9KLgSPkRodaBxtOIuSrL4FI5hNYuNjpt3o+gzeen
	 Ff+XVXbSw4Qqk6SEQMVB7rFljsHBGGIe+QorqRXwVy/7OZwGPWxSV3kL3XXdlUbxYfsZv
	 HLa64eUIHfYuHdvZXMyyofQEAwnTyBOo5bOIm4qx0CiZSAp6OxdmOdWFJRhX9diBrB1Ra
	 XcwXY0kylY3qxwK/bASsYnzFjqZ40/v6IvNdnyAcoUJPuRWZDOwm0btgO9A07rGKnJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB0B61F0181B;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561175;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L0B7q8elIh9nyXgqf1BLDoFtIG+tNGHnNyuLePP4BryyWzo9Fnvc2Y11ZqIxpdOdU
	 i/nbvVfMZk1ybkX2bPwTSlVqmfkpkMpn2dPXqVofw2RUAP7onJ93aRbsBSxUe/nRg5
	 iV9ekecTrtLsiMbwFg+dxQcR8Si3ZbLElwKWQmYfuunAoloChPibP7yEpW445Y3yI3
	 b8MuLaxG5OeC+gvxY8ClwXIBEb2bvRuBoZowMVTq+Zzhn44Jimh49NG49ofweEmPfN
	 HjjIK5T4N1y07huES9//Q7wnxaPz1aqXyCFJN+MlowvGG+Lm+QYv42LF0tZFYfBS7+
	 YRVBLTyo9NBHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D4ED58794;
	Tue, 29 Dec 2026 16:19:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:13 +0200
Subject: [PATCH RFC v2 17/55] soc: qcom: pbs: Support devices created by
 the PMIC driver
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-17-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1775;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oUHDbpA1TaOyOeAfY81HRt8Wys5pcNhS26K4okBMpr8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bxXbMN27/vnu2k7ntQ7Z5unsiGP43lvYlNxuJTX/7lm
 ZbbXGDSyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJLOVm/8PhoSjDvMGxzvLh
 l4c8rApPOhWYWhhZLjTVnZ7Letkl4r1qxeeXSwxvy06czSzvM/n8V82CJulrXLwGKRVWKQYy/H9
 XyOX1Ht2gKSedt2hJfyhHqUSD995dzu01pp+MAtOn/f56cqfK7aL7T42Sc999WHST6fS/7hIWm7
 Yc29CNR97+DuNZ6lOdFZCZwnKK8e/WdvHzQoHtAVdWhHjlra3S/ZGwLn/hvMK/PO9408zKVftmX
 JK8pnjnnqDaCobVnuczJkbM+6vZWtUq2X9S72XVweWLo6+2JEot/sZ44/+0P1L+SU1/cjsO5W7x
 v3uJ0zvROftcwXRHybVfQvkmuhsbXeKq++MT31Xf/8QGAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register base
and matches only by the compatible. This prevents it from being used if the
function is instantiated by the PMIC driver, as such a function has no reg
or compatible properties.

Use the helper which supports both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-pbs.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom-pbs.c b/drivers/soc/qcom/qcom-pbs.c
index e71c91b551f4..878f1704b148 100644
--- a/drivers/soc/qcom/qcom-pbs.c
+++ b/drivers/soc/qcom/qcom-pbs.c
@@ -13,6 +13,7 @@
 #include <linux/regmap.h>
 #include <linux/spmi.h>
 #include <linux/soc/qcom/qcom-pbs.h>
+#include <soc/qcom/qcom-spmi-pmic.h>
 
 #define PBS_CLIENT_TRIG_CTL		0x42
 #define PBS_CLIENT_SW_TRIG_BIT		BIT(7)
@@ -201,7 +202,7 @@ static int qcom_pbs_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	ret = device_property_read_u32(pbs->dev, "reg", &val);
+	ret = qcom_pmic_get_base(pdev, 0, &val);
 	if (ret < 0) {
 		dev_err(pbs->dev, "Couldn't find reg, ret = %d\n", ret);
 		return ret;
@@ -220,7 +221,14 @@ static const struct of_device_id qcom_pbs_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_pbs_match_table);
 
+static const struct platform_device_id qcom_pbs_id_table[] = {
+	{ .name = "pmi632-pbs" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_pbs_id_table);
+
 static struct platform_driver qcom_pbs_driver = {
+	.id_table = qcom_pbs_id_table,
 	.driver = {
 		.name		= "qcom-pbs",
 		.of_match_table	= qcom_pbs_match_table,

-- 
2.47.3


