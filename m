Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561184;
	b=vWODsbjXL8OskiVD4QYQQ+5HQo624J1Y47pXvvqLhopX6zOyYoUo2alpMgeAb2cf0FUH
	 aAGQX6Pv3WqvBJzcmDJaMpVJyU24TNEotb64HBYtrkDqla7qN29RpGVmZOmt/+ZlHlSB2
	 etMNrsQA5yD7aSi95QqbTRIL+F1iX1UaTLrA1aZEC2kjyyVnokg6673dmT28c4ZYIl6YR
	 4+jmyWBV5GWJmkrrKBpw3DYtVXLOfipZY/1pu3AvM/9DxK+NTi7FoPfKOO2onLZHesvj/
	 puLFHv4DeNf1pYOTZC8XTAcF8tYg9XFl3wnQydtNXTBvLfwaXctMQw8d2QyfjL8ggFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561184;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=1ZtKmw5rsOSbi90pJasO/hxuGt/IBKozHGanLuyS0Icylsmh2mnq8RmwygtW7bXbtfxa
	 u2ENuHeyOlmEwYwcwRRaLD5qnhC0xYUYD0AYmjd4bhuUwMIewOkC3y9WxuQ5DHEhqammi
	 Qf0wbM2vxFNnEVGSZ0X2c0yKUrIp8A9aNGIFU1sSR6xhN9aERvi5Qxxt9CTA/IrDPbY7Y
	 OKU7uIm7F2gbS3iXn3QMynFjvC6vf4JAJ8aMoJvMOufAkGYURsIe9NEtr9umBSucBTjLE
	 hAQaqxK29J3aBHM3GoL+ry5GSj1QvWLHkdwdVYXEv1HvMqhKOGJH1WVaJ1+LhDs9isw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/yKD0Rh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C764360A3835;
	Tue, 29 Dec 2026 16:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/yKD0Rh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561184;
	b=wiIQEnvjzlvX9FGxxzIL+LQG0ZiIw6gG0NU7vXsnQVAsO+37sBj7M8Q9BoYgAFtsvzP5
	 Jxb8Vg3kMkVeU8hEGIJOYAEtf7hWi3a6nNDAODnsuIT3XAAyzpBnR4J7B0mpmOcjVT6I1
	 9SvFuwLj2LbYhEAT+su7xBgH0295KjTck1yoVRb2YPBRPX1ZgcmgxWYBAZS8d5iidtfex
	 5N2dMPDdIaCEOybI1w9PWhfeSwJQLwlsjRh/lcKJ/ucQ+kZhUeBZZnoF1ERMfhIS+7hZo
	 MXkVBbLwOVflTU0H+tbZXrm1B3TYF45Y7sYy5hJoCM5AorORBJ8psVk5ksGjO755xTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561184;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=VfxRFz89IYcym90LfxxviSG03Pe16hCJjZWnaE6di13em72Fbj2wkKmWFWrMq9Y8ZUp9
	 tTA0PKJI3ZttmWw1yFJOu2yJ6yYRLqN2DwdpiJ5T2fw5CoFXr5wzTAu9coQ7e4r7H+9Kb
	 ySoy+mrEW+4yFjE7sJt99sCwP9OwlRsGxBBStbnLPL5twSbgHzeGVRLY+o+GmkGYMVFuI
	 ZIAoPDmLMdT+eKsg2/xCpnwP7Q0PX72N2We+4PE/SqtK2gMFWNQ/SyJd5mz7lqSRS9FJl
	 ZzF4ti7n6+pSHT9+6tFyooQ/iZ9gt68pExt1oB+wF8zzIDeFT49cxdnCIuHGQAAnFuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E627C1F000E4;
	Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561184;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E/yKD0RhP7pprWrKMUW472ur62+7HLOxb0IdJPnYP5CPsPKyVIue3Z/igRfo5joCB
	 mE6EXZ3pId0CSoIc03yDPNHm/OPqriIRYwliZLMjfY9o/DjpZ7RqvwZxvS+qzxoVQP
	 cBscV77TG6xkWzNq1Yk8AKZzDs1rrxbAgmFZmjFtzSG//GNsSwqps5lncu8FTCg3wp
	 ZsaTJOS4tCxC1A0CtNw7sRv2N+hb90Fsin/NUmDoH1lsyxSXMrfDwB5KhAwEnoYVyV
	 dXnkuZRCsQxyIT64KAYZammxOLKeMpbAaxZA8uEjMbIR7T/tzSSQcmVjkiYZkD2JOk
	 qVoXnUk2STYRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF6AF587C7;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:27 +0200
Subject: [PATCH RFC v2 31/55] leds: rgb: leds-qcom-lpg: Support devices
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-31-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1873;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IrD70q61yN2AbJhoaWeIrQQ2a0HAwfHwaFO5cfwMC+g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91LD/8C8fu9DvPSi2fv37FJpzl+G2ff2Si8Q
 Jo26JA7UIeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdSwAKCRCLPIo+Aiko
 1d6fB/0eNM1bmTsXEtUG8GldJLYihD7oA1TyinA+wEYAebs8CdfVyNrVew1Bh3uv8dHS8FDWqzx
 99dXfCVIY0skqZ2AbTGj/HB1vAk/vCnDNzwp7rE45PKBHB54fGiCzzb15yEc4Ymvs2vNeImioXk
 apz3E3CRXqW6B718WrG+7akqnOwQUPUGsCQedWAoByyerUzj7nQ0/+64PCX4jjkTXBwaLk2Wia8
 fehozBuUODlNNMuTsoDY17WUlpDf8vslva8PQcRJOPyqOxrwTpGhlMR9WOfxTIrHs3wou+66bMg
 NV9FcQz/Rbreoj1fPj/ozbNcHGe2/YDNnR44l37CgOuqjm++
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
 drivers/leds/rgb/leds-qcom-lpg.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 98e39e03b9a1..ee49418f97c3 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1605,7 +1605,7 @@ static int lpg_probe(struct platform_device *pdev)
 	int ret;
 	int i;
 
-	data = of_device_get_match_data(&pdev->dev);
+	data = platform_get_match_data(pdev);
 	if (!data)
 		return -EINVAL;
 
@@ -1841,7 +1841,19 @@ static const struct of_device_id lpg_of_table[] = {
 };
 MODULE_DEVICE_TABLE(of, lpg_of_table);
 
+static const struct platform_device_id lpg_id_table[] = {
+	{ .name = "pm8150b-lpg", .driver_data = (kernel_ulong_t)&pm8150b_lpg_data },
+	{ .name = "pm8150c-lpg", .driver_data = (kernel_ulong_t)&pm8150l_lpg_data },
+	{ .name = "pm8150l-lpg", .driver_data = (kernel_ulong_t)&pm8150l_lpg_data },
+	{ .name = "pm8350c-pwm", .driver_data = (kernel_ulong_t)&pm8350c_pwm_data },
+	{ .name = "pm8916-pwm", .driver_data = (kernel_ulong_t)&pm8916_pwm_data },
+	{ .name = "pmi632-lpg", .driver_data = (kernel_ulong_t)&pmi632_lpg_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, lpg_id_table);
+
 static struct platform_driver lpg_driver = {
+	.id_table = lpg_id_table,
 	.probe = lpg_probe,
 	.driver = {
 		.name = "qcom-spmi-lpg",

-- 
2.47.3


