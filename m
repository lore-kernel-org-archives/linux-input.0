Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561188;
	b=erp8RQQwd4ThOJ3nkgwYiKw6A7+spATILpb5IPF3BPZKosUZuikUuPzHirTIq9OtXfbj
	 0Qs0XZoZWrQuWuLH8OF+lnlQiFBdUkrVeOD8sVjp5wqDdWWg9Oj+MNdpcFlHfTjiMhXJn
	 dc8wt9xElOh0i8QQCj+z5xPFcRI374Hfr8IrAVr9HOiJ5qFtZGpJ7sds72/LJy3hoIP3c
	 Ca4ncJJP/z42pZcEaQCcUDZe0xs1AY4o2vVM2BRuZxNDyfBp7o4cIOKDL/nYivZERR97p
	 NaUyLnYp+77Abf6MEbr89vhi446L0lQqDPssxryJOPCOxyt6OrfawOK2LFaCFLhUlnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561188;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	b=anwHbRrLBrs/aYdiFeJ3QmOlzE/x5xzPKrjGFeX4K+GNklHzi726QQji72zdcWQ8AESB
	 zBp6n8AxWDBKjKVDro00W8S9+A6iXWsctVPsyGPstjgjP879f2FdWNd5S0gLNDB4HjoRB
	 dsBDBoB8pZKqjF86/Bx/b/45POB7HmM5G8JKdljy/AAgkk1V9yT558D4ynmGt+zUnDXtQ
	 KgXgPpvE62rcG/MsbvfhCyvB6UIyOc/EeGhQD5W/U3K5FVyldlzK6xSHnn+N3oop4D9EM
	 lz8CjES1PqbY1KnX5iA+2gt3DNshBLdd9hkyd1PUTE8uFkVsW6Tn1iXPhXBrQTi3pDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebU54NFU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E2260A3813;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ebU54NFU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561188;
	b=soqxnKwkgO+dwlVW8wCqUPxXU9ggLsI+tfiPEv9J0oGmvGouO6n1hJFhptKbfKpfbK5l
	 2fAoZkvvZe03g2wRn3c5zt250zNv3F5kYquAwDVXxmbg7fJzMFSd6/PkqiYv8q16nYKoe
	 Sgx/g7zDWX978TmNAWC9hfCI3Wnar7DZ1GXUuI6orSgG/6wnVDIEAfNFRRY157zfntmi2
	 LbYfRtxSXGK6NYU+DAdAnlMvWnVrOBbpTuqnP+4nEZuyne7N7GgcJOfWILsN5gpyhbqbm
	 3mc/NTpAk9WFflfD5kO9aOLOg+9dBudYnXBTBS0xj+dsaDgh5X8Kr3VMdcfQkgySZBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561188;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	b=GgNnme50jJjJO6QJIni7QP5jEVaG3lwkNN2V9ghWftGVIVg98IyPcI2GtAf0qZdQogkH
	 Skpg44iZ7lH5yG5QRSZMHq5JUiw1WTY1aZZ8XFqvMbVS/OrxlDiSCnY8SGVxbeFskF4Tg
	 qB+CcCoCcly9WdswbFmq+ZSX+nVp+jWLz8mXhkjvwTwUHiEukM2dQuh3bzo2LFP6Otwjg
	 79gAEihfjwe+jkYtnCMZD/9Xo/KdXHbs2NO0SvfE/gtXzaQhi+FyXK0JCizNVYeWP3LyF
	 xe0MtJM1x3vWs8aCPEolJuY/4RZNQG8Jxv3GcK3LuaKkbOJ9D83d1aAEyXuwd5eQ6Uw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E0C111F01821;
	Tue, 29 Dec 2026 16:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561188;
	bh=zLxxqhlUYF8uoz5ohS3FO+JCPpWuy1DhcXvvTTf0vsY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ebU54NFUzmpz8tzhnpAALKeTZaq1c+wsJAlpsRA2TdFu7KDomcY5fxx3yEOKS5PvN
	 PuJapj288GS56HC0S5w4tWKeGehmlKboA+i8yaimTmVM5VcXjjzkDrw7EDu63gwh9Q
	 ElS+VkuabM4BQMBYgDO1VnTvWB0SldRJFXeTG7HqecHOZSL8qCjhQQfjZjO/ILCBsW
	 MuJ5f+4qzpsXIpHpEDzUw+jNg4qtlMpRhCm04tUL7/yyRSy1fXCJTIpsdBwBfaF7hG
	 n/ejrspLn+fNWEa1edE13J9aHXGl9+QeF9ulioIte5VI7uX1sNfXs5a1010B5psQ6v
	 Etg2BUXjM9O6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29346587BD;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:24 +0200
Subject: [PATCH RFC v2 28/55] power: reset: qcom-pon: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-28-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2568;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=s2Pr5WvPswMisHE9ER9WTB9DwhmFfCQD7/AyNCypCwE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91GTr6duO1vvnRg5QKvCM+sKy/s//6Rq0vAp
 9pm5eu4bJKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdRgAKCRCLPIo+Aiko
 1dZmB/9FY3NKjdVctQgSHMX0vA04kUXmnDeR/4xT+yZZrDcq8yMo6KAXjECbLVwlzE4NwEejFSL
 qOh438Xdt3KigZe0o7ZFrA2XAefQzZ7V6AwvCUvIXg8D1iEjBpU7rCY9xKdeNqh7ZHJ0kx4M55G
 77rCDRtuSnFHOFnCwFb2vh0CMRbATKFyfaiJPL3yitDBK9rjpfxHNp/3ascThNm+nE1CIQAJqZb
 3JL3u9av7AHeIODdbNp6DnJKHTmKakXaDGnRsObTtG4D3xsoopByKNjcL80g0A3wRnR72ucty/g
 7XFa1IYFnye5yFrb6IZvQLVOu3tl3Yic12dR6cjWfT/ST2Im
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


