Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798561193;
	b=sUlCcmUS9u6/N9+sbbTWw7Ejo/jg8koTUKcosfKkUIG+EBi0auOibzUdc6L3egi0SsIm
	 Oc+5s5a1tbE+b5o4iuodYlJOoHEo92k/9SM7VbyzYFNICyRwwuBGWu+WjU+8MeBNAG0I3
	 doIX4LBEmZEcjG+UTcwATjq8JA2bwziPrg2gi2bMwtOgqHssP66/v93BkovRVu4ssrcKX
	 p+0QJMRFbWaL0nM5FSk0C91adZFz/KV9DRVvb83h2+C8FvtyXP4cxX54uurYm0T1UM6fW
	 emGmcfq5w3lLcZPPYzqOR2xRiftSA4IUWlmpG14RTnpMtjrpFgBGLd/8bpSdx8aHuuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561193;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u/NT46ygIApMgSqv604L9uX3zVhbzxhDkToXWvtowW0=;
	b=1sr1mtZAi7MQunVukcpJarZwTPAsazw7P337iDtS0Iq7TPWa1PQ81TiJPAP2BVxMo/j8
	 F/nrXec/bj7szpM0DfevW+XKjNUE5uaCW57NOeKVm0lAQvsirGPiLDcsl+b5Z+jF3i1e0
	 wPMZvW5euJNfUl7vr5LoyLd9vVVipWUXseHReFXgXoVeSy+/XTHeZmN1gH1fh7R8LG+qN
	 whEWW0yt2gJyyeWKTpQ9UxGX6yyV9oOlAlCsFvcipiRlH+NGDf2vMwDi6KGR2T+fmeZ/y
	 pgm6OineL9XTVZyGlsfwFPumfmCtmGPfpd4YjFZmzLyy5m+ZVtbXuaKTUFGPb6ly7uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H36Lp97/";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E989360707EC;
	Tue, 29 Dec 2026 16:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H36Lp97/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561192;
	b=szOlM5zNBDV2Mq0j/302za7z34mYmQhAahI1HtbpHP+g7RxjT/VT4QRqM1prF0OSUkHN
	 NLc62iOSPuqryHYmtAp5eEFu1WpyAldOxt5vzViJZ29LFHedyLCFjzZ37LYQIfSYnRlS2
	 X/OLv3nAsl1+354nNHHuvKGWGD0FrcVUpukhOd1IGaAUPlMYn1M/TeQwtAw73yAAVz+pp
	 BKhbRUXqe/NgQodahR5XKPMayLXSI4zxFOMJZvNH8zpmoCxU4SGt2E8gtAzUwOkb8LokC
	 SSmtIqJR4LdJoC/+LjFadSYcJAo7YacTy1ELusZKrAhRlrtGwNKhKbpN4dDSu9Mzi5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561192;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u/NT46ygIApMgSqv604L9uX3zVhbzxhDkToXWvtowW0=;
	b=PUPhlvVEVVbeXvvTBx3kJMr5LHGavx4J46KvthdBE5tNHPl+903A2E9LnrqUx0XozdeU
	 E47xXzWgdlx9MAshOQg9ggyUJw8+mjb8m6qua9bqlBW3SFVLvmIIS+I0xJcnbTkEbKfmp
	 VVnSVkjaB4VZ5cq3h24tBtkE3L16bR7ZUPpR6TgM3YXwW0VILNK4v2TY44uxD8Gw3jYZf
	 6mSRi/WVv58hW5tCmxu+phhPsw8T57TPcpQWE4zMVX5A+bJuIJQuXS57YTSa1wQvpk6Q0
	 mh2q+nXepMX4rkHURhB0GzI2Og9it590rpFJu4vycadOdcJ7SqDzdSjtOixZmSrrcXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCEBD1F01543;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561192;
	bh=u/NT46ygIApMgSqv604L9uX3zVhbzxhDkToXWvtowW0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H36Lp97/y83zscc9eTn6MHpUdcuL4N3sfYeAfX/6Y8t/uesXS0CGYJR4CvqwImtCC
	 R0IbdUShmQXyRw1+g/2M25oDFGBWmWV1JkYGLBfyeA36RDtuoqK65nGQMglOxGLlRf
	 ngzDpujUrhrTnbv+c0nVp6VgGu8uIvw6QVlvs1zY5jotdtM6m1SxeWRCWkObU0ek+n
	 FL/gF+L7/w6NGKZdkcMNv474YS0Up9QGREsrf5K3/ALQvPT4Mi6ryEjBw10k6ZR4/A
	 J+ek8PO4WKBkaU4wNNZrzgD77zAbEilnkDu2rzJkQvTlA77QzMvDWnrsN9ZHpbTKqk
	 3+81hXs07T7BQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C907D587FF;
	Tue, 29 Dec 2026 16:19:24 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:41 +0200
Subject: [PATCH RFC v2 45/55] mfd: qcom-spmi-pmic: Describe PM8350C
 functions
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-45-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1518;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xfRZ+dHx/ICTpmGHm/UshisYxtS6kTde8T1yvYls74Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91m1sDSS4dZ+DRAAhcLh4GHHd1OjWi+RNXWo
 342jsOo32iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdZgAKCRCLPIo+Aiko
 1aIBB/oDqwHbu97pGxEr8upLNTsghoOcsh/rxN1PCJNi4iKwljgJJMMguFn88W3/IzCCsb9YtEa
 yTQII8OdFvwCnogra2Jtgq+38wcHR71fIAMlRyxU/l/sxSLIqe7AFodTMwYAMmqFeIGGwyOiJ9c
 EG+5wnZ6txwrOqiVl1m5geJ86I9+U6sntLjF9vE0Zh8sqYLRJ3VTCkilMKvZUpWNlZ5DWyjeqce
 BByDb7acWuUqo29H00VptZF26Dhvsjfd+xBg628FV2QbpXCWcAcRW7tNFWqIwEcAXr9ycoVKYbi
 B1GXuXkMYZG2DDJgiSI9TOAJJ3CneKiXKB7gmVyMwpamchp1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PM8350C, since the driver has no
description of its functions.

Add one, covering the GPIOs, the temperature alarm and the LPG. The flash
LED controller is not covered yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index ead1801c92e4..d1bc061b73a7 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -282,6 +282,15 @@ static const struct pmic_spmi_cell pm8150l_cells[] = {
 	PMIC_CELL_LPG("pm8150l-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8350c_cells[] = {
+	PMIC_CELL_GPIO_BASE("pm8350c-gpio", 0x8800),
+	PMIC_CELL_TEMP_ALARM_A00,
+	{
+		.name = "pm8350c-pwm",
+		.node = "pwm",
+	},
+};
+
 static const struct pmic_spmi_cell pm8916_cells[] = {
 	{
 		.name = "pm8916-gpio-mpp",
@@ -344,6 +353,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
 	{ .compatible = "qcom,pm8150l", .data = PMIC_CELLS(2, pm8150l_cells) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8350c", .data = PMIC_CELLS(1, pm8350c_cells) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8901", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8909", .data = N_USIDS(2) },

-- 
2.47.3


