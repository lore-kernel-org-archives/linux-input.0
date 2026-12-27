Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343777;
	b=vKjcOT/bc82ylrtEsm1yL5uKcw8FxYv2uqVH9ITjIueY9i/tj8EjtcVOQzLXDWowXNa6
	 sVlyH4of1pfu8VZgH1ELAslE6zP59mTXqnI01i/g6V7CEWHAwBIOwEU7CNLs2Js5/kCtH
	 CHx2MBcm4FpQz64/Vk7xbPdSbAi/Xmras9G0LvI0ucyFFkGtCDRg3CxWXxWQlY0I3kKaJ
	 fCliP0ZjErKrg/SE6qlNDFViJEUnpOh4GmOc5d7ASTFO/Qa+ImCqoMp8hIV1XNIMV3xI2
	 I+VrAhQaWOUJG5S+dH19HO1ARHmjCuW0kzNk9m881AW/Gm1+uwR0CkgKZekv6Yym0OA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343777;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=InGgRSkNvwBYnIQ7Ae1cPqBF6Adqn9woQcvuzgj55+MzyDP+AlL0pn2aRl1QNeTZ0z9V
	 XkRBpdCh8T6BbZ4flcSoLhQBjBuMJzgN23rnp+8Esu87bg278CXM7yQO61Oytn3naVBb+
	 aFAHoO3Qc+ycUfv1/nZ6/eUk18h7ggOyq5UEK8rmFyguaFNq3YP1A+kV7TVr4qF/eqceY
	 SQ8CEJPcugepCuFeadd69Hz15Va3+xUQvI6mcYXEIRx/rzqjvqLQMMvs4Kw8QVQ//Yr16
	 kQLbw5iPPX3khU79aDLJhQs3wGH4TUONVirYfKJfUJbhJkahScjRmUgNATD7MRg6rIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEZBUpQn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A956E606FCD0;
	Sun, 27 Dec 2026 03:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEZBUpQn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343777;
	b=o58pvCy0BXaOouJzzKdxiCIXRpaqmKRDy+VPW6k9fctli7tbP0QLR8L5SLp6uvl+c70o
	 +ZUQ2pQJHa9u1DriSD89mS3gbksI8dX+/KpzSxjIh/4wQH+j7rt8qVOuiuMN3gi3lxKL7
	 MPHuNu3Ce/Cs+BoOwKgmaqr44HdHbSNAMTQg6tmkmFaytK+Cd5vy3aXeRYDYLwXROyDwO
	 F4XTOM+H8g2BM9kfyDnfv7I8iwN+1cHHSudzvLUVqDEo5ROWPYqRWY5q6mYJns6qSiyPx
	 jUVeiGt/vzCDU5gAV10eqaWvjNas9CC2DoCdGK5poSDZ+7rVXu4/0NtiOJ8TFu8UlsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343777;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	b=jc/xppJ4ZYm+pvvgZfeKmhbWaA60ZqvQvQL/Om2ZdKcuZP+qQiq5w6aMWTD6O/ewAh47
	 marZ7jV25piN4oAd62oF/NCkwLJQOGAb/tHgntlySgN52DdE7eDbyA6s21i3QKPo1HgUZ
	 wa4tUzdNNyl/RNm08R/x2obkKQa+e7MdzQ3fhmV/bYpWJF3CMMv8prEwfkY+ACvjUH9bl
	 Jn3J/3/+OPDYs8hnA9ZOSCw+rtiouHWQoxI2msjcWFgWPVhl+LnYtdCBe1RmELR0qQ5zu
	 uDnhNHXwfnK6y9yvpg+zoNTD9B5beiMFQp5q9soyY7UkOY9XonxymP4BjOBjUTmQ+mQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5298B1F000DA;
	Sun, 27 Dec 2026 03:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343777;
	bh=VBsMpWo96Im9K0z6v4Ei+1fQ2l/fNEQuKlUtPnPTYJs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JEZBUpQnQZNgI2/qmqyVv2dcJ9fuxs47YhN4vogZCtsJRFC1tM6GGrFg+sM9YmnG8
	 9ZKIctCU7WpX/ustV/b9rLU5ykKb+2oXsJ9n1ISwQmiue91Zq6JGX1GdnV3gM8LQ9r
	 ozWoQCFc8/sa2rtumyBQveoiMxwpvJSNLDxTB/syZMBSfdCRIghRlN06FG9/fpQ9dt
	 QbT90LQUXZcoMg0GRmJCnkwyRHnyeRWFqv//YuKKbjHQ8X9mTr1bDBaTm5GdVinAQ9
	 g5mg9LgdrGZIdZ9dSKuJHeNbvnzevMPTZLLxUqeZj2iCYTGzz1GGNeSbDmdDYeK8jz
	 y9lKsBTL+bTMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A95157F4B;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:24 +0200
Subject: [PATCH RFC 20/48] rtc: pm8xxx: Support devices created by the PMIC
 driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-20-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2178;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=78uzlh4LgtATs2gkWueZOZmknx/V6ELoSRxvF8WDiCs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwviV96dqED+IrtzRjZlHTf2a+po9fRllIC6
 pvesXIqRGiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMLwAKCRCLPIo+Aiko
 1dTRB/9rVJEC9FxiaNHK24fIoIccc+8J8TCvg9e6ox79IBGIjVr+rBSul6pnXymQ7oE0g5d6gGt
 wyWG+7T2IHIelrdArcgiut5Al5wzr+TUKge+LjUR1jSvLoexSOR6t5VOOmfOqLi4DBpx7A7Wad7
 +9TdIPTWEIMKNaVzPTgtLa3Hbj9UbYVxVA/vOK5bnDkFO4EY9ixUiyEKmdT1tzJ3CnKjqRT9PPT
 hN4qTMyMrtBXZ4RXtLqkj07mcBmJd3Y59+qacr86AiJFC5fCgOTqZZLgzLxf9CDK0FAPqVMg9H8
 7XDqqeWFKjHAxXgWbxUOeUPYcYeD7YBaREjtGkmAwSmdFzOB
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


