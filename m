Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343782;
	b=1K4zdWbEol9+ctFR8NadPs9PC3p1KhY/gT3x90NqCN71LXWIaMK7HovSqy0SlZro/ixz
	 q3BYCMYy9zNjOqG0nmEw5XP7NHd4irMYnDcESinJM9sK4oAiQMgOlk0n3aHN24K64a0OO
	 mpbnyzt1qg9bhWZF9VAtvhBq40Av2Ou69ZtCD62c26XE5RM8KCh0WANFvMY6SiuiMRouw
	 UGyrQwDLBhcvWYj7IS30/nnHV3XBbHma0TvWrq7SpuDqWxowN7OKU0MgQ32DKC1l4g9r5
	 peGsimZDOQrttPoCjMlwsOwQ8uukQqEB4HDVrdHUsOrIqWkaoF4aFLn7sTobYbi9SPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XB1vvW97ve/mG26gUXbDW5zgEPHNjdMxrzreaRZs8RM=;
	b=HnirTy/T81otM1E9ql3h0kvbI0Erxp6c8EDKM/AQ/ETMa9jP3npSQoL6+9QVaTjy8X9N
	 xkaLsgB6ov735DWYsv7u5Wu7eFJOLrK5afcrCOtfQWhewjPxsq9taW4dgQQhZp8rxKUIC
	 37rAEJTwnp6IJVtLO3EpnNLuj69aLshTJh7gg1Uh7RDJZ62fK+3/d1I6eWjgO1jgc6FhR
	 9v5eG2H/Q64Ysyk50kEtZkTYmvW8APNqK0tnQx8HUAdKXxJBLOXsadct4EyYc6m+9gKIv
	 RoB15px9Gv4AC9owrw0BzQsFmFk/ZUgxh3YJY3FlafZFgPqi9S+dYFVxT5PNSV/nlAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YJ/lmrJ+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A95160A3824;
	Sun, 27 Dec 2026 03:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJ/lmrJ+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343782;
	b=mtxs3WlPiF906/t6jSyp0jE+yStgrln065FVW0GGx5kN/nZE2WOHtNXx+qVbzyOOTC7a
	 SJGvlh6zXa8PVSFSlvqZv7kiTVaLQOztAEKJPLaIemaswcsdbWdpnPeP0dN2Was2KndSZ
	 cvd3benlqujjJUO8O6STMaYO0QY6wyY9brW2xhU3b4LjbFeqm6M9itM7s0DooIm42EELK
	 IzK5AuZNgqZrrxfaS1ZdeWVwk+Gw3YJYhPe5jearYuBka5UhVk7aw4PQ8EVg6RFgkaZxg
	 H2hoyGIKN+MoHmm11688iPlYIfP4ib6e4nKqYSGTd9ft18CAblz2+AG0ty1e2CaQPow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XB1vvW97ve/mG26gUXbDW5zgEPHNjdMxrzreaRZs8RM=;
	b=lUupDib0HyVGw7cua3fJ+4rJHTzGdu1lLbFBnBn4fn4xjjR7m8dIsUHCNKMLLEGLGXSO
	 mv+cDKMDO6zC6d3qkZVg53s+52NpCiWZsavFm7JhUwl5zmXr6VW4dR+5FWtyEKR5L0+EX
	 RVaIHpaFkywUJS/uj+x4isEWpNNUJ6qAvwL4JPxXxCpsxNQFkwcfrQmAttd2heIn3HX0b
	 7J1PQ48XInwP7D4jCGcM4fNKhNc0kcSYjPtt1+VbDBPF2P0ZGFUZnO18qXm5Qo24Iswc7
	 6J4q7RQX4lKUo8Va4FERmnk+p01hfpRdbuuXFN2a+6CixbcEjy1XdH7y1O0kMWNTjng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B69111F00AFE;
	Sun, 27 Dec 2026 03:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343782;
	bh=XB1vvW97ve/mG26gUXbDW5zgEPHNjdMxrzreaRZs8RM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YJ/lmrJ+tdGxnnQmMvoRJKsQ2qo8VITnCjqJ/Uq+8W3Utm36ZacApwwfZ/eTAfwvp
	 1jGELfujJK33BBuY7MCgQ9XvI1LHPWLqfTTCde8xkeDoQTaMhq5o7efYLnOTPMO59Q
	 caMUZQXuQGy48NlC9u/AvGRHo2XgFBoaYIJWdDHDHJoDwOcKJO4hnUcb6EhLHAdTN+
	 orW/l5MtghQbb/Y9CSlh0nImqSg3BrP4boZJFcM0hXZ/Z9IHT+qYyr3rs2fwk4ygyI
	 ehZyKqUtHqKJSQPH8lSVNY5Aj0KeUR5ZOEmB4qdLzN2o/yemsOakRN7SvWittyFg8m
	 FIMoe4iRxc00A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9A6D57F65;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:31 +0200
Subject: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2116;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yBJY2WgKisH3KMVTqn906yiuUCAQOSnFCrFhKgPEjKY=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj9mapxtYzDlu//6TONnzqhKP5bMFbwTmLGHNu9wfI
 3sjw/VlJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmEqnK/r9miuRSV7U2/2n/
 nbbsOb6RWzspeuOJhpiPPbXm/vyaKf9TtIzvvtJ9/OhPovpO5d27VzB0lZSxhm775JMS9PtnyYQ
 iGSY5rZdpctnSC34/smiz9fIsztm85/UFm2juu8qdiv9jpGcy+DAqTJn1ISN8TvoTwa+SJ2KWZr
 dduM/2/2frZaNg32cz1Q98fya2V8i6KYpFO4PVvOIlc7vXYtOi3WvXzL0ZkslTtK7gsFvy3RrF+
 wEW3y/Hp77t7PZ7tF9Znt+97+tclcLTHqIn1x78alhewSeUybz+svQ6mQcFB9pfqj103rSaYc2F
 s5GXlMvstxh0PpZO7DjIe4n91tyOWD63AgHWyU4lsnwfAQ==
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


