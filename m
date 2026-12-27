Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343774;
	b=b6Y42c7mK2j5NS7chdp4JJDY4ebzUbQwl6VrQV8I8xxcvoboE/2j4XEkIZMw5u4/7Gp2
	 vBUffoqzQIZh/vZsgIORGhzpI7G4vYY++HjrOiPajw0K6r0re1gvcRXiqs/jg4O/84PAD
	 pM2OgODS5+ZurqCww6rdvJbfW5jy4mWKrFg/EQZUiZC8kxYYR9MPY5NO1HNT3/oZq9sAw
	 bou5F+JZSvzBA2dNP739uU6c79IGUdAbNELWzQtUgVDKeJHmihQftqpqFHLZhWOPhFCgJ
	 Z8AX+oI8RiHeskv0Gozf+0Msx7BV0I+t17cJnJOFfaOh+QOnuNj6dKlt6wZzoMun7QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343774;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	b=s0kJ/LQa/8uc1XpBMKB30Fz9cIWha14UVssGW2LFXzR3plK/2B1cwznwTd9kK/jgsfKT
	 0XhiSMEN2Pkdjtd2AhHWv8XQlSY9SzYf/cltGbv7w4VbHNvykK60ob/4CHMaqKFKilB4o
	 +9ib9TRSxKglAwh1cXYmAcRv64GDfg8FY5jajK3NRvYl4IovodXLk/qOVS61zx7OpfoYb
	 ce21ht7fuvKrZVgQTeGaHCaEIYZK9N3W1IBHGwQNAxWiOktt+dblQXK7ZzkaLwQb7uiKw
	 B5qafMfUUUfzDwYi6fS3YgYFWuQU8ssZNyCLv7GbWSK3dUpeHQ0XAPsGVcLS2uhNSJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i59i9f5l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FD3160A5BE8;
	Sun, 27 Dec 2026 03:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i59i9f5l
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343774;
	b=16JyeUJesItAREAHaxwhwWuRznvXKQb9dY42fgIlpflQa+l8q0KLEtrrkF3JoVcRPzlq
	 w4ZJ6Buh5//msPLVDPl3F0OxFEc3a5Sg/Yd0P1l/isr9CsNVOJ4PuKDXZ3+YrrxzjkdIt
	 TMTnkZWNVILZDU3pFEhQ+VBrA8vZltu/yCVDUGA1CJYkbWr6xAYEgkmj6kYMr0DYGad/8
	 JOHN7ARWxTzEVTMQCPLrrqa+Tb+nTDPsRKnWHIfbd/Ron8Jhy6gROXppXY7Ew+KbQLKi4
	 6af56zyaYbJ2baslE0QExac7mQ8Uh/hw/h1Qd/9CHc79GjTq7UeXO/EO80Z7Eew4e6A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343774;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	b=KwbL5P7dokFNzwuTrtVJuxHKyvenDPZsnIKtmmQWBiNUN6DXlF2y+Wkrx1pL5d+axbJf
	 rDdgNp7oY9vAYuxWXHFBGTmslO00OEpgC5l5MVP4aKZtk8cmD4PRDtgYeZUnLVYF8o3m/
	 F8TrS5jNOuLyx+vBo9NwN/rrOrs84Ze21pfTxZakSBXq8KWyJkcJBZgwldC9j9dEMHN1l
	 8PEGdCD9nuzcgiAJXQ4Yx3JpOf+lt7jYb+q6DKXFILAcQLAUPprWHyhriYeyUmYyJudGp
	 FZlBvjZlIdW6K2L5s0/2fgv1FNxpgNVk2EUtLf+Mng2tT/rlaa7492pnJ2oG2QqwYyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5EA41F01550;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343774;
	bh=iaudbl/U1nxWG7axlEoB4DY3S6fNJhi0mJpJ2BmzALU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i59i9f5lYRZGMzzVY8O9w1aLYppKzgBCHyzmyFvPFvNHYHoxvpwxJd4E6yhw6BfAk
	 j4YKE/x6L5JSy4SaTjhL1v8hAhJ+m7vhJHLOwaJUiXQCOAByRmlrtGaOSLmZIExoPH
	 x+wInek4hKOzZVxqzZ443HlybC3fSYtERFXSDfMJw6vyJkcDJulL779ziOzmVAqNsr
	 yJVYbo5L9JX0zUS0yrBag+zsAY/0cpza4YjLk8W59+XEHJHNKLHSGzj9UTS9gwxQvd
	 c0gKOawPAxgE/6UQgzsNDMQqm7g9K+RVUb63AYN5/x7Ta4q3O+q4cJfKMNzidoV7+E
	 X5HNvqa/btFEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DAC1F57F2D;
	Sun, 27 Dec 2026 03:56:01 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:16 +0200
Subject: [PATCH RFC 12/48] soc: qcom: pbs: Support devices created by the
 PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-12-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1775;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oUHDbpA1TaOyOeAfY81HRt8Wys5pcNhS26K4okBMpr8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwnpKxVwPBGhLsaIKQEQFonTjQ0rDZG076Cc
 1AGyyDi2yWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMJwAKCRCLPIo+Aiko
 1e7fCACpmfN5c12daXtNOa+WQHQsdDVHk5S+c7nk3f0/Y3d8brMotFx7R5snsvI80h9VViqiI2f
 zaiZx9qEyDO8iaE55pBVuZj5/EEvmsNwllHSJlNvQFHV6JfeHw91rmMnk96Ms2Ay7A69dxFnv7B
 VEXxqB8KFg42TIAVRcxl+BA/YSn5NrSghtN8VNiid91+1+MtVB3ZeQlDnRTnrOAyuc/KYSURxwE
 zEI0Fg53sx3KaRLnediQtWVsxOeK+hDo9BGHyoTvIvlhOR6AsyJYlNijFNNyE7CV7yx5qxpDG3H
 1AMQOQG8tfHArBpYuJWlat+vZ0e8b6ElaQC9o3cMrcI+q3rt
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


