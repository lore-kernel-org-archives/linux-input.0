Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343782;
	b=AGQo8TYH1wFSMPB5M3PiitWRCq/zUNVHvEUYNFNu18u0LVIhabfMOcuZrHeKbG661A3N
	 jH1Ep1XxGu6vptQn1WWc5TjgWYVrzU72eKtJ6OEsbrZ4o/Wl91uBeKV2e6q+Udzzz6k3J
	 UJiOfxYh99J0i/SnHrr1vHG1C14fDPasGA1shdoK4HQDuh70/tUdvpqUTqru40P+Y6gZm
	 83XkRYm223+rpCFvKeYEmD7VaZw6Tpl74y7at5bIw+g8Z18ec15asTAvIfpzVFUyQVjTd
	 oyJ83Z+y1bf+yOuR+l14pxVp0CxAsoguY7EmO7G5HVkFDmXwv/7beRNw2FyUapCHJwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	b=BoAJJWw6AQt+F5KF8ojRNa3fpVJh1KTtFYMq5QBv14pbNst/iOrp+WM3YLMVAWnRqjM4
	 KZppe5lrzY0cWXGkanqIvntrlOtItV+MPBY7W+xsO8lS6UxQr1j0ejFQNhULDFe4a+543
	 vv03zOX0qb8cGIfGuZinXAoVur+uEJCnKMruOY0hHN44JGVXXyAl9PXF1fVFwOgixrmSt
	 qMZoLysYBmQTgQHw9yIvBD5o1BnBfEgEQuit8ZuZaUlMLR+7jQ5S0+02fUQvxo0qIrYot
	 XsVnaA+385KzN3al2x3bCCRE7hIla36JXLMsVXtPC8fDZQ9dWldJS0auhI2sMVzznaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGfwsFwW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B690B606D6C1;
	Sun, 27 Dec 2026 03:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGfwsFwW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343782;
	b=Wvyvdz/zJOpg+rsNsJ/HIejrMmiVNDdek2hpWswWoRO4axkX8yb8KE6c+pjuSstCJfw8
	 BEiMYNkKB0Tkr4BrlJj28MeH3RTlIVpDJZm/nlqc4K+Lhj7utW6wDlnnNTflG/kiC49ZR
	 XWtHdzm7Wr4CQNImrTpdV/KJ+ZSWXqOs/2bcgo3rjH+/3StwtLTAF2JpuBD0Z8L+pEGDD
	 w/SAWdrT29r+iq1ZSqZ6++nnPreAUF/mEUH0fBjaGjiCV4KlT8PlZd5sNOZBH+CgXumBB
	 IGdcbrX7Uq/JYvtY0xk3LzXmtFVpoUojbqq8GCR0zkyFvB8vqdFomCFTqctK1P0s+gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	b=ls/sI0rV3ZqFdQ3NyJy7jGel4o6wz0shma5r/faXcGF56tDMDnahu9Pn51bHGbUOZSfx
	 g17t3RJi+cSRCjvlOZpvkc3eWEFp4DeRjWVNvvsLbYYBgPL2/xK9/2J2Sv6qI1mBlGwdf
	 kMjN2KqXvFk6HoxKD3aC2haRrGXDH2mVF4orL0dbpQKvEQsUGF+pDRicueI/PcJMKDFo8
	 XamKS3USlbpwO97Q5uRXUUsWpR7vj+uUR4Jm/GlUeBvk5W5fwuwsi2CPYly1Hykw2HYbY
	 E3+BGQApCMAB+dK/n6Cc5IKi0Yg68aa1aN1pXCTJQiKeaArMeoJjwSO0Q//ejuW/MDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D5E5D1F01541;
	Sun, 27 Dec 2026 03:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343782;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JGfwsFwWucsErIYroaprHt9VXND0S5oelQHhyjK8ymwP6MzAClm/7yuh0y9tpIn2J
	 q8GYhRG51oF3xolfgjrRoYZBPrpKZU+8EeVf0C40MTmkvK7vQfIooePRWrChKdHVMQ
	 sziIpvbofbF/9KyviX/0YBhwAppl5Ogzl4K6CI0z4t/ZUPHoBFBgIG8ZaZ52b8wbma
	 zFCXI5hz7Dol3XaJo3GVmlixLOy7F1s+RztsBGe3QSxHs2MDkkbFftOYGU/IuZaDIT
	 nsonscQ0YKsmphEkuId39geARcUkLpB4HdY+Wfpz/+0v60kLOMTwXe9OZZPXUp2wol
	 eeFrzsYx4lvGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5228D57F4E;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:25 +0200
Subject: [PATCH RFC 21/48] power: reset: qcom-pon: Support devices created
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-21-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2568;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=s2Pr5WvPswMisHE9ER9WTB9DwhmFfCQD7/AyNCypCwE=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj4FQgcCvy7zCYhZs2efchV+qvnH57sZSdP+2jqTqS
 asZR+d0MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAil/zZ/0qtiSsqnbp/y64A
 vY6wla8EmcM1qypSXglYdXhyeObJ/wxfsaRj6c/TH/gOMd/Lt+UXyz0/qbUnxWBxwm6bB60Wm5R
 +ljdkrzuq5VZndC5x5f0ffZavVs46tEjoCv+OTz+kAkxtu3t++LB55j3Zq/Y8g312mOvHvwczdv
 mHuIofmDf3+f9umehLdcX3tb5UH7CZ5pvHOiuyUtdqibnPsceGgt95vz/KiVvAWvEhlfNRbtZvk
 3l8HmqlTQlcr0XaGxIsqjfq3GFrtOFrVkh4yeXD9HfTu2gbl4rAA1VHbod0uJ73ruvVWunmmd18
 eO/f/MSF8U7f2HyMfinm1rX3n7xv3TCxYauUc9au7D0A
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

The device node might be shared with the PMIC, so don't try to populate
its children in this case. The PMIC driver creates power key devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/power/reset/qcom-pon.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/power/reset/qcom-pon.c b/drivers/power/reset/qcom-pon.c
index 112d1bcefedf..600d08a9f6b5 100644
--- a/drivers/power/reset/qcom-pon.c
+++ b/drivers/power/reset/qcom-pon.c
@@ -12,6 +12,7 @@
 #include <linux/reboot-mode.h>
 #include <linux/regmap.h>
 #include <linux/spmi.h>
+#include <soc/qcom/qcom-spmi-pmic.h>
 
 #define PON_SOFT_RB_SPARE		0x8f
 
@@ -73,7 +74,7 @@ static int qcom_pon_probe(struct platform_device *pdev)
 	if (IS_ERR(sub_sdev))
 		return PTR_ERR(sub_sdev);
 
-	error = device_property_read_u32(dev, "reg", &qcom_pon_regmap_config.reg_base);
+	error = qcom_pmic_get_base(pdev, 0, &qcom_pon_regmap_config.reg_base);
 	if (error)
 		return error;
 
@@ -81,7 +82,7 @@ static int qcom_pon_probe(struct platform_device *pdev)
 	if (IS_ERR(pon->regmap))
 		return PTR_ERR(pon->regmap);
 
-	reason_shift = (long)of_device_get_match_data(&pdev->dev);
+	reason_shift = (long)platform_get_match_data(pdev);
 
 	if (reason_shift != NO_REASON_SHIFT) {
 		pon->reboot_mode.dev = &pdev->dev;
@@ -96,6 +97,9 @@ static int qcom_pon_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pon);
 
+	if (dev_of_node_reused(dev))
+		return 0;
+
 	return devm_of_platform_populate(&pdev->dev);
 }
 
@@ -109,7 +113,15 @@ static const struct of_device_id qcom_pon_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_pon_id_table);
 
+static const struct platform_device_id qcom_pon_platform_id_table[] = {
+	{ .name = "pm8916-pon", .driver_data = GEN1_REASON_SHIFT },
+	{ .name = "pm8998-pon", .driver_data = GEN2_REASON_SHIFT },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_pon_platform_id_table);
+
 static struct platform_driver qcom_pon_driver = {
+	.id_table = qcom_pon_platform_id_table,
 	.probe = qcom_pon_probe,
 	.driver = {
 		.name = "qcom-pon",

-- 
2.47.3


