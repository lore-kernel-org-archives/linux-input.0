Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343786;
	b=U4YZtBqi8KYvuzpHfyOQqjz3Gvfv0Uk/w0FiAE1olWcnzFkwzZ/M9Df79n3XkHGNP9a8
	 CfY/HJ2wwaJZyoJY57SQ65/RM8fgMJdap0N3PAeBWH1XYM3LHcKdNe4dUZftDX33zFSue
	 DZdOOeVrAzm/GbQ35gmfxujQDwmBmD+Tl0VDExs6PjDX6ZhOOFaGe/XJo2f4JIbA1NZDb
	 r7lFgVKfILP9r3caOWiceJUsqWM4kt7AksE2Zr8f/TB9tNb98VVm5KDhDkCF9MMl5bbOD
	 1qtyPhqusNCdtGobGlg7Vih5aMOLdNDA+lLe8eia8Zdn9rwrckMx0pKvbX14SbMiJKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343786;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y2UTfucJ+6aaycX9BaeAoD0zv+JivyVy2k9P23yp5Dw=;
	b=MKC8SlOI+HpqH6hE+I9zvwW12bL5kyvJNmSZv1o/AeJHprG1VtUKsdUW9lftgMH3ZvYF
	 9RGZBrrtWJFwkWFjcSPLSa8I/FtmdrZXCOmlcon73bPZUyttGRB5l/vP2b0VeigMjxZUF
	 7FpxeceetbBGe/cqi4LIwzKbmr8co0vk6dGMMY/QwH2CZAOV4ucltKf7/Sv7lcpq+PDZV
	 MRUjvEmE0Z5jigKK9dRzuBPYOXwaMA+RD/0X0jOQ3CiBgC46jHkid5PuKmv9fS1gXasSI
	 bUmTewCQ6rxHvd1vW6ZYTFRF1i16ThOj0uZ+dWNakj72bbP0cOloEF4qbtA1sBtJ7Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeE0ftDQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC8060A5BC9;
	Sun, 27 Dec 2026 03:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeE0ftDQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343786;
	b=ymdZvFTsmG7SQiQzcmdoiXIIluJ3lbFKepn3Icj5ERytaqd+yRdXWENBHvoZ1GcAzzTT
	 1t6hFznC2hJxdbLNALZeWavey2K+n5/ExHbx4NA6E2pAtOBRqlLydBavEw0JKUomGzdcC
	 Jj4w716/dIycPWL0laWjvjHuefoYqwuVA61VJPUOhInEvkrPr+oFHzQK0unhfOsAPlpFG
	 ++pL7/SA2WpALQml9xVwBv8tbz/eUpXiu6vUS8YlsoqVw5oog6N3pu1u3hzVNrX32JfZx
	 KWL/RzwscO1WmatCaeC/272LU0oKwLQivnaHJ7e/m7SADfJJWspsl5uBHnE5BsWXXNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343786;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=y2UTfucJ+6aaycX9BaeAoD0zv+JivyVy2k9P23yp5Dw=;
	b=A3WfF4AXVfeC22BJb88By6XV96H3Mfxt1JWixiMEmVEQY1hTK5aoX3hRpXOMduP3N1Ne
	 LD5rfQYP8I3FzAtIm1TMoqeHYv2m4XUHCd/AIHbM721Itz9eHvrMPDTXOAWZ2uT7iBte9
	 7xG4k/ecuXXCRsJmj5dwkW8AaD/O7QuC6HxCK6KMOFdbGMIMKWUdg5qTT5Hgls377Gic0
	 Uj7eeuLTCszTVP9y0TnkjkkKKM1w6YWAv4yc6ZGbqkkSFiEZZgQJ9uQP3kUHEfEHIM0JT
	 /mtCmT3yW+NXLm7lEQxv4EV4e0PQ52SQ2UB9lhUwUoXYvFD88/WzCpIkHalLP7G/eDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9578B1F00AF8;
	Sun, 27 Dec 2026 03:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343786;
	bh=y2UTfucJ+6aaycX9BaeAoD0zv+JivyVy2k9P23yp5Dw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PeE0ftDQPxq2KxobT6fyIMjWLq5Wbe0jtHaPU2onP+5X6Dv5b/YRfpzDq7W9YbcCL
	 c+cVL1nzT+ZF7/svf+QhhXiwr2CwAeAtxbysZF6H6Q/bYlvNqVfr26omRTcXEGu52B
	 0EkAGzSmFO8yj8+apdQPUqw7Rjrk1o5PIfntb1E26DoJ0xO8Kjb2dzhWLQoHmWOCcI
	 33k+x5PyVXKQwBm1jlx78YoavRHVNtvvoyXJmBFYrO6bpDgtUH0fSiqXn9shgUqb+k
	 9ub8FLdIRNAhT2uEvfQmNyPYBHc9adD1cpsgo5d377vq/yPPOseWe4UcmPoc8NrBZp
	 qqtevWNTD3uQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9FD857F47;
	Sun, 27 Dec 2026 03:56:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:23 +0200
Subject: [PATCH RFC 19/48] iio: adc: qcom-spmi-vadc: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-19-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1982;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=iUu73kE7sHuvypCTD2VPxLS6kr692vtCDkrR9oy+gq4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwu9Fjp4RMOej7VevjcA1OyKD0jIDZxv8dor
 dPf9342EIiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMLgAKCRCLPIo+Aiko
 1XvWB/sHDNqrMltMXXKFcnVo0XL5RFMj7DXvJH68WdPdcFdxVVF8uSseLtOfVLZYXYnbOgt8RVp
 P+39Ht4eOAZTFr4lhbhn0BlVWqwgWLGWoXNj84AJa21awbqHuv4yjnpPBn5Ya5kxAvH3/wQQlcg
 TUmgNf2fbw2vS5LvBwC3M0nGGg0YNCfZ/dsQbdLV+jfrnNUDNJNmdA0o1nsBd1DqH41WYLgx0bB
 cYDuqkRq4z36uB2VCfhu0Ec4Pboxwbl6S9wiVflFueyyx67ko1CPzDYMl6OUJWKCzC6d1irWHad
 8SSxWShYehDfKaGpCVh8mgPuyJMP/S6dUKqGzvc3N2Zz9/IR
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


