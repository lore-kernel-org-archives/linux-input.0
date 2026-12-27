Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343791;
	b=yoClbbb6LxgYBm6xIlpt9wAkriF7WcdVlYYJuHnkPxRttFmH7sLZkNgwztwwIjFqeeTW
	 8cjRcVnHi2+lvaXl7FLmDiVaRJVQKB7+bva2KNIHC+QzVEDo4CQ2wZzmqdFfRgTq58MTF
	 8cLmL3uoJQlZsh190j8Sb1AQG5/oacXLXQZthIzBC4VMkBCFPnPki/25aqHP4BLaHe1MZ
	 tb8Iqjj5V3Zi3wi1JZUuoOOyjge9WzxEfcrE0Wt0PCXYMuPsIp2KmyodmkzXpMRVIYQZs
	 AYmwpCGRy2W43JpnIyrssvAYZTnMh1GhikFeG2+ZLtwhcvnxN1mNpByxTP77IXkh74A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343791;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctdmkvCEBEABayrwysmHiSyUgIQqWRef0BBaNSM5+T8=;
	b=e+CPiqkOcoROIdIy7KK2I3VdtP4vgFXGb+RrT4xoT11i5oTVZIKbSjRGFi5UEiAM6lrQ
	 6S5PvMNxvvJqNyGeb49oX/jC2WDmORtXZXf/6Iu0nqfRx1Vtx/ASWQLVPMLDozr98ulcn
	 b+w0vnyQd6GBEp/5l3yK90D+GZjRIUey+ZL1PRq3N6PI8Gzs2EmDPLndrpdjDPTjPJe/t
	 yQIDP0P2bIcsciC96IQkGXHzRj1bKyom/qRlhxYhoDJQ56v085iC15/71KDiSdEYqjIbw
	 inYRxjW2jMkspM5RGPavdVNax2BpC64XzKyQJ8doqtjuDwC7bu6sPxYy4BL5599H+Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw3piLPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE39E60740C6;
	Sun, 27 Dec 2026 03:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hw3piLPi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343791;
	b=2UoBBkG6+xMHIRCs90v4p0vGOFa2IRDS/JMOXM/GnywllPptrfB9Y5GAfUHeeU71SSMl
	 aNFVN5NCmOEPjeY7k8GqlboxdCq5qc6+Wh+wo2SJJKFb8YJhjMw7ZCoOj/6cI/Ckvcf5p
	 98sZz7xxEH2dE9wOuED5HBvDtbFI1RTj5yhg+xWsLzXhvAvyaBOhwm3zlqnLOBKpovhHR
	 wLYD6EnlabMKrH+rLl0aMm8mR0fjY4Ywvdu9qD3Lgx5QaD/OMHw8OqO+EHroobC5YBwKs
	 wJ4ZLlr02J7FvUFQ1h8lZiBFLrK1LI/ioUs5kXOzr/6gvXhTkr2MnBuNO1IHZAXHLog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctdmkvCEBEABayrwysmHiSyUgIQqWRef0BBaNSM5+T8=;
	b=KEs6qsLHKQruEbq3z4YhQTMWFS5b28+ekUKH+S1kgbEg55AY1Y/GATb8fboNFz8ZVp1Y
	 E5plHM2Zjc3jsqzlPes5g18cO9aGIaE3s5/Qwyt0Rre05LKXXKXLz5BjY2H4S8NOmO0a9
	 Rvz1M2PasQoTp+E3J5fq2kTMSANAf8t0f1Tfdi7jg711HmcZfStRDfa5UcvWDmX8CsFdG
	 b4TQELRY5ekS/XoUyZLE7kINSTHh3qruWehHhU4Q/8T47A02/qJMd254UhzGZXuWM9NA+
	 rp5yDLvFkeu5xPQQxyrC81eHI6d6DvrUIC/z0Q5MJ4jxHlUNOThbf4KUIEhJ/3PSH3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A6231F00AEC;
	Sun, 27 Dec 2026 03:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343791;
	bh=ctdmkvCEBEABayrwysmHiSyUgIQqWRef0BBaNSM5+T8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hw3piLPilZwOzQhkuqggNtHvvhEFUQk10TS/cHvvCEfhC2424xab8ld166OrbZxE4
	 lqtXNqrm2k43+MMawSqtdLSMjXGr5tKNU2TQC2qrijwaM/lBk/AtqH/XGQqMzn6k2E
	 +Gvu0BiEscD6FB2uQQuYWpKHYRuRWVmjmYZIcWC26iAk5Wt1JeTYs+Wmtpm+J5n+gP
	 8OT6e4WocujQs+I7T7ZIqBmnzpQ4ZhdelMS/MVew++Z30GfHnzb3FTCQckcwly9NFe
	 h/S/FyKAX2AEDVv20FENvetrYIuTJR+JKv9ZYoKWe9W7v/U3tzZ1r7EIu7jyOJJYno
	 qyZXQushYDuoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B709857F9B;
	Sun, 27 Dec 2026 03:56:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:45 +0200
Subject: [PATCH RFC 41/48] mfd: qcom-spmi-pmic: Describe PMI632 functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-41-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1972;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I+lFch2SZbDa2pr9PjcIHKLB9gxsau0eHXWoWwUkRvo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxDTI+vjPO9+H9IWXEQQyXYXjyJGNXH529nT
 cg9vfDZc/qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMQwAKCRCLPIo+Aiko
 1f2XB/9Uof3SZLAq1IUvB7qacn5XwvyhMOywBNal8EYnZlnKXdYr4H0BTFUn17Y5EiUR016Xsw0
 9voa3sjhluApYmiarzxWO2ejMldhxrG0kYkZ4tIWq/bdoa+evFUxO0ICoZnWYjlF6Ep0IW2NINK
 lqKgIhynf4LM1aeIp9EugnRX9F31BPfnN1YeRhoxOhc0X3hPKbjqAdw/p/MwUt0dYNOpDS5GroU
 muCHuDzaHn9uSSMxuXZj+y6H27DoI00shDTT+EdLvskXFyzCfKLkASm++CMFkqDf2PpN08q3Gn/
 s5e8wqZRwwYE4O0N/bYCpWtvUskg9o06PnO6vLJ4qc5+z/PJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB2 can't use the new bindings for PMI632, since the driver has no
description of its functions.

Add one. The PMIC is similar to PM8150B, but its Type-C port controller has
no PD PHY and the LPG keeps its data in one of the SDAM modules, using PBS
to run the patterns. The charger and the vibrator are not covered yet. The
PMIC uses two user IDs, so set their number too, instead of falling back to
the generic entry.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 14820fa7ed9e..9d8453f8b174 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -333,6 +333,25 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 	},
 };
 
+static const struct pmic_spmi_cell pmi632_cells[] = {
+	PMIC_CELL_GPIO("pmi632-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_SDAM("pmi632-sdam", 0xb000),
+	PMIC_CELL_VBUS_PM8150B,
+	{
+		.name = "pmi632-typec",
+		.node = "typec",
+		.reg = { 0x1500 },
+		PMIC_IRQS(PMIC_IRQS_TYPEC_PORT),
+	}, {
+		.name = "pmi632-pbs",
+		.reg = { 0x7400 },
+	},
+	PMIC_CELL_LPG("pmi632-lpg"),
+};
+
 static const struct pmic_spmi_cell pmk8350_cells[] = {
 	PMIC_CELL_GPIO_BASE("pmk8350-gpio", 0xb000),
 	PMIC_CELL_SDAM("pmk8350-sdam", 0x7000),
@@ -403,6 +422,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8998", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pma8084", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmd9635", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pmi632", .data = PMIC_CELLS(2, pmi632_cells) },
 	{ .compatible = "qcom,pmi8950", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8962", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8994", .data = N_USIDS(2) },

-- 
2.47.3


