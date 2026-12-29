Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561184;
	b=WuW3KPs7Q6mcybYJtdYHilaMfe6Jbf8d+GP3yZARh2e/vIHvbKb6bueu1JGdRuU8dN9O
	 XC/WhkF2rarnHkzzg9IJiV3TzV7wbbzsREn4Cy2EbzpwcZN8zV2Tp0p6t4QwMiWsxLqhS
	 z7zjispisR3vpuW5VBd666n/pG4qXQiRuf70H94+7/GcnWZt6m0PHdqDW7LgvONZjHPYB
	 a9BEaDBmyiEV2H42No9M7GdmrjY0IiDGXEnS/gKuLeup/yvh2F+O3Hy7ZpwjD8dyN/dWJ
	 xpJKfhcjaZAQ8sSYrCM4H28Qj8LfXkyN2nNP+uB/u8aS0vI2v500xnqJBuVDEdJqD4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561184;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=RnuWaKtKF2/w7eHOUgfex3e7X5RBkB1GkaI9aNLUIYRV/VkBotxQLT449DBxsk//tdCu
	 CYtuxtYYm5HVbLxN/iiUpkKlPrcNVD9QG6jwFSRwPVQ7ww3NtaXK+ifHr0Bjq8D55Lios
	 1N0xk34P7fxpYvcvkYiWGGsGY+jtIo4oQ02jHX/XZo5GfG7aOj+zs+5uDyxQcagEo8lZ1
	 Xrv28jg7J8gkKrGb74h9MYJQ73wMLrS2Lj7ZNTm2y1HfZdYAbcbm+pQTHOQ0yweB2CSJx
	 Fl2w4Yh7yg7M5hLKOv+zN6zQpRqb/RNMoG77aD3IR/H8+Z1u3wIeCfy4iU0KBQTFFFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlT8bw+d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E240360A338A;
	Tue, 29 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlT8bw+d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561183;
	b=V7gWUj+o/9X6+v1xc2mvzFH9X3GnOA9oPElF9rMbS+YOG/KvMOoKM418txfs/RYOUFrl
	 GPFx68w1qjd8wOOFewNwX5BhhFf/BAPGS8XgqzSqFXJad6/Lg+FQ1kselNVRl4NI/QgrH
	 oFB2WFCMXG2eZAcjXtNdzFodGp/8orfvvv2tHYemG7rq1+0xjus9HzIly8wDLoCyom2JV
	 TOlViIC0gtasNszio4g0X6sz8r4/McTgunkXrXHZOzhAZ4Wox+BzMvjFLLXDzQktBFI6C
	 wFGGAhsyAJX9cHjFgeXxD+ONVgoWBwzlq3zqQo0l7IJqq8sV9zM+S2cAEK/I1U78mCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561183;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=24H+JEH0cZFFjyxKmLYntTkQ8XwtpVVLEDji+2/v7KR5ZEmo6HLEHbA/AaRQjjvSfWeq
	 RQGKNDMeRaPS7bsu72sYT1I58+Wi6Ku/gaTbblV7hpDTiBy1j3KZRjXpiNI1Rz1xed98W
	 21MGXwlMSNXZIBSWxQxbXSE9mIzN8Xt5p/gW5hE4KZuSufQMT+hAw7wXa1ZMN8w43Wqcz
	 paNlJKH13gYrs+71rBk01K4ufX2kaN7fIOYKIzmsRhIo6P58QgeOKKLeL4PJuyVDLYjjB
	 qnS0KoDjpyOVuIdJlrbZFA5G2YwB9kgOrVveRJnBUjnJtlacxFAPEkypFvv3bqmaJaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C0C71F01540;
	Tue, 29 Dec 2026 16:19:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561183;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GlT8bw+d77YV1eoxe5AfFP7zv/ihFfCbU2kxI0lHXskDvNc7uYV7YqI5l0vu5ncV4
	 g9XiRQ1Rz5yJit0rJgny7hF3kckJ/VQNkmOv8oXEOXElC5P7VFZYHcA+7K5dAWtKK2
	 fuM1GZQTVHwLj9TEG/SO8rKJvcLIMCnL4MEt34ozE9Snpi0TriqBo6K5epyXDHBcb/
	 w9V048mXJi5Jdtei30HSmzSgJf2BrCE26cqa4fdmQEgdlJWX1Edh3sWiP9yQmTgMnm
	 uoaeDpE8Tys8XsAjwT0vLDfX5T6gYZ8mMPrQK5ZBkivTYoCfr1yqdQjW4HlMpaDQuf
	 RptfFcCFQf5rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB9E9587B9;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:23 +0200
Subject: [PATCH RFC v2 27/55] rtc: pm8xxx: Support devices created by the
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-27-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2178;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=78uzlh4LgtATs2gkWueZOZmknx/V6ELoSRxvF8WDiCs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91FKufSwrfztN3HwGaU3gSDsiZqMjstkiTC4
 RUtj4ZD25qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdRQAKCRCLPIo+Aiko
 1awMB/9MV1W8wv/RA/k5v1h2fXJzhcE2Kxu5i6Q4qwWuojcC/EeLLwkMn9V378QIVNfJKHwVFu1
 Xr72vO6AILxbVROTO9NwRh4h3x6EujAxWKj2v4eOQRSX+CSZeAk2Rld5GCwUZjg7fw3cjrPSRbt
 TuJc8m3BSF+wL19mtJYcHmnzdIFya8+XdppO+XiI3zVAXoETejPAD78p1gvVG2IoVB3a7mcz8cN
 Z3hX4F8DGtcYHyeFJk8dF4Mth204KIR2avFyyxEeYAGZsTp56k3sW3pzNG6BqJDed2n413idsI1
 vCvhJqa2EEjQ2I3kg9iA/dAyH3EfkUQrQOMTNqThDz3R52Hr
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the match
data. This prevents it from being used if the function is instantiated
by the PMIC driver, as such a function has no reg or compatible
properties.

Use platform_get_match_data(), which supports both cases, and add a
platform device ID table, so that the driver can be matched and loaded
for such devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/rtc/rtc-pm8xxx.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/rtc-pm8xxx.c b/drivers/rtc/rtc-pm8xxx.c
index 40b6b62116dc..38b0e19993d8 100644
--- a/drivers/rtc/rtc-pm8xxx.c
+++ b/drivers/rtc/rtc-pm8xxx.c
@@ -561,6 +561,13 @@ static const struct of_device_id pm8xxx_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8xxx_id_table);
 
+static const struct platform_device_id pm8xxx_platform_id_table[] = {
+	{ .name = "pm8941-rtc", .driver_data = (kernel_ulong_t)&pm8941_regs },
+	{ .name = "pmk8350-rtc", .driver_data = (kernel_ulong_t)&pmk8350_regs },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8xxx_platform_id_table);
+
 static int pm8xxx_rtc_probe_offset(struct pm8xxx_rtc *rtc_dd)
 {
 	int rc;
@@ -594,19 +601,19 @@ static int pm8xxx_rtc_probe_offset(struct pm8xxx_rtc *rtc_dd)
 
 static int pm8xxx_rtc_probe(struct platform_device *pdev)
 {
-	const struct of_device_id *match;
+	const struct pm8xxx_rtc_regs *regs;
 	struct pm8xxx_rtc *rtc_dd;
 	int rc;
 
-	match = of_match_node(pm8xxx_id_table, pdev->dev.of_node);
-	if (!match)
+	regs = platform_get_match_data(pdev);
+	if (!regs)
 		return -ENXIO;
 
 	rtc_dd = devm_kzalloc_obj(&pdev->dev, *rtc_dd);
 	if (rtc_dd == NULL)
 		return -ENOMEM;
 
-	rtc_dd->regs = match->data;
+	rtc_dd->regs = regs;
 	rtc_dd->dev = &pdev->dev;
 
 	rtc_dd->regmap = dev_get_regmap(pdev->dev.parent, NULL);
@@ -673,6 +680,7 @@ static void pm8xxx_shutdown(struct platform_device *pdev)
 }
 
 static struct platform_driver pm8xxx_rtc_driver = {
+	.id_table = pm8xxx_platform_id_table,
 	.probe		= pm8xxx_rtc_probe,
 	.shutdown	= pm8xxx_shutdown,
 	.driver	= {

-- 
2.47.3


