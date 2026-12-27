Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343781;
	b=dCijJfMSUlnMAUFuhgDwgf/0oCKRcklf6bW2XUwB5r+jC1gjfNxKRuf691BOYZElaDrM
	 pmR8A1Tfg9NUikZDe00E9sbHbWaSbtPD0dyFJk4VGx2MOh0yDuEK4JENM2OXnHeGDzdRg
	 2kHeIkrZgTlFbU5kZb+rAE5VeOF4r5M0/AjxfTrF63mLoxEJLs8bTVw0RoS6nqArABxCR
	 REWz3FvKA+915ZiuclYMRUxnYtg11b/JS1wIV+sM8Lg/vsfifbaOvPq9uPstqqHZVG+2U
	 kCLZtTRgCiZsY4nl5zJeDx+m95mq6qlWgSTNVF7pWC09OWpNfJpY17s91UUcaetprOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=yqpaGJ+D4vgUnQxhYkOqdlWZOUHiFEh2w5do6HCkkYIfANjQ8mMruq7qdcFBXralYDEH
	 oqGuIZZ8KuUCUQ9LRzHxgm6FIrGNe6xuKNM3KCS06dFQk24BEEWv3F0SES0ihoRrXdIOU
	 9BZ5hIk42mnJT8tr9viLnlC7w99D8INTnfZL7QaPil4YF3c7Enpl58cghNoZ9nDSDILHu
	 9hj1JNsz1OF4JIUV+Jv5fccEdX9hJIZRa7X0HFn5PIjycmGq9bntxggg/iFd4dNsiUPpo
	 RfkVPq10XCpes4s8QYiK0p1dnN5Z2yeuwBq7yQHy1/5x0nWNS+/ccOXYDFQMTU3O5tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEUqMBiQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA40606CBD9;
	Sun, 27 Dec 2026 03:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEUqMBiQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343781;
	b=B2hpJ31+gu5VoVUZIYqXibqfclsvoxfPqxA85oDrlib+BySbsunL5oqbrXFbnxQk9v60
	 P80y+1V7AV4FLIWBQkzE6uhv++QitnLXgCDmh2P0Yatdjt57+VsGXc6bOwZGHiP8CNMi7
	 H5Q1lguLyl/FskIRmBDeW7WLy/JyuJvBwffoSIkbW5FRwy/Na8mie0WtkHZWr26y8tDfn
	 uFA/7kmNuZDdKykeIVgEee/fo8oTkeGFzI4CSPl85y2FO/h6lRmZeylCodK0GkRZhTyL8
	 /hy9TOMO/W9Oc4leJ6iGsTeSG1eSYZ9g/I2h9q7Yo2EGIcdM0CY5Yt3OFQXJJ3OSusA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343781;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	b=uwmwR0ccgOVddIBEk16UIIbwqSQwhnj7AXOgQN5HOq7fbxfzZhsmXJTMnEQMiMv4LEmE
	 lKuXJvUeqDLany7jFv9HFMG7v38yfGld8u40vVOgZn6Wpx54iBvM8eJ8fKAaGmb4bIMhx
	 +OIhfmykY8xPbQS3BBKZB8PUdwd/NloCFA2PMgdMZJhv5zDwRkDLZV8opBpfCMeV/jr1k
	 lHLUret+iWiemPN62BK/dQvS12r+ZxpfjT/y31aR5Sisxk9+FZjRUa5k4lKyxzdi/GGYu
	 9VCMF0pUqvao4LpZV+YBX0d2nnalbUVwvSa772zZ1SlxYmjFs6Gp03Zpi3w0XcebQeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F400A1F01548;
	Sun, 27 Dec 2026 03:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343781;
	bh=bQOD23Vg9BCd9W2xqZ4NBSInGWx+Ops9OdyEzZiffFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PEUqMBiQPhWozqFAdoDclHe09kVKW1cOmi2GDpDP4ogfewkYq02RY13nvotnbU9nl
	 UJYM8cl3mR2bWY+2aF0y8OZtvO4x+QV+kCPHahlRysjheFPpHjHhCemG7t0DCKJfli
	 GCNrWDICmmlYiSUItmK6k8pTCNYVb3TpZOq19lWa/AsEpk2/V3zNk0QLCuq2YAGUrp
	 FVcRoYojVMnQC9Xt0JveT69EdIYKBwxNfSbg185NwbFybcqzyftvRPPb2U+LIPU6qR
	 NY52qpMQPMTqsSH7Ep9/m2ix02NWcXwp7T4WhnhbmMtNcNKYmQki4n3yDaRdq0LeeG
	 bYZORMq+YrLSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 23E0057F5A;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:28 +0200
Subject: [PATCH RFC 24/48] leds: rgb: leds-qcom-lpg: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-24-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1873;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IrD70q61yN2AbJhoaWeIrQQ2a0HAwfHwaFO5cfwMC+g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwzpbETW/mnW3apYHdAhz9p5wgnEwRVpPwmR
 D/QtzwiyOCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMMwAKCRCLPIo+Aiko
 1fzDB/46KVvktxn+XznbF2VkMzd7wpG9m6kWwghcPo2y0veviXWy9xlCCfkZzG5kXlx8kpT6SrA
 ZMSR9a7e2Rl7okDYSXtlrIkNjBQ9eGxq0StVGR8Nmh7C7+L9q9Kb0Slh9ye3iXyRhwmlUqdkLbX
 ZcEeYGuj6TMMybcSWsDgly0xzNo8Bl3KX3iQ1MwCczUY70YDlA3kqKPfHD71C+bQsXg7KzbnLny
 IQaV5DTe1eQvFfc9TDCF2xPWJhLSeHqJ7lTydImNtjozMp8pzYPQQzy8n43IfHUfy7xlQXFyJjR
 XTyCdKqNo5y16YnsSrryS90B8e5AFufHnJC6Ec3aQnUbXwjj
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


