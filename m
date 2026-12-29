Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561190;
	b=k9iIVr/96RBeggIlQ0gVeYjc6LbDdnDJntumD9MYKqyPR70FS2ZyP6VY50AKYaISn1G+
	 pkXFlX+Oy7U5v+1g5Ty97X082GHwJ0qApRWNBw+7LW4hNA9wFM2AoIgBHhiGyzUf4ioOU
	 FEEqfiiwb5j4mD8X8lsMrpEJDS/jm9sXfCOOYk3tv5NDCktX7NRC5e7zWfVlufbdy6fEP
	 Jxc1xt5uGrNanmJQ1g97FWgUF9nzBF+NgXM75cNhfIAQhOsEbggTm0Y1bYKohkxI7mGri
	 JRXJmTniSK4VbA837b58mWQEalWDutMvNCubpxWSg4UlBmYJxX69Oy6TuU2CCwhRwJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561190;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+eV8TkD4TIDU82Q8yf4o9g9a3w83dhf+hBgegt7S2wA=;
	b=mo1q3WD0lGZ1bi/R7smitytVsAtaiMlTcf0dXXE1JRLa4PSNgV33QkLSvJ1HES277dh6
	 7rhwZ7mXbkz2KmzZwRtxryBSIdWCAZjZBMfvQgGRG0/CIeGlU1oA9cIYr32zaOVlzYDPk
	 yZqonVEbe1eqT1r4g6nLmon+XV2CuBeCNcoKpd/zXdG7W2JKzjYDYcu13zd/caOeiuZGL
	 LKjyV01ru/wqVyzZD7D9fDfz6iyJw5p7ook/6YsZ3tqbeFdFNJCc4T2oBVPuMrl6m7TiS
	 pkxruptLtU9ndtVfiuCq8DEIm+/fToOi57Svx0P4z7uEUN+icmf0+SK+JN85GvgDhDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Evl71KSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D9006073FF3;
	Tue, 29 Dec 2026 16:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Evl71KSh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561189;
	b=skKFjWNy8r87abK1jZFJDyRrmmSXxObALhHuWo/1qgR6jiJk9E6hZuzSPSKhSZ4eHeuG
	 R7cNuYaidhk8ACQDg0paDhM0RL9s3PXIrjqH3tq/NW9nZlPNEGs5lpo10qI4dbQ4PIeYV
	 pPRXR2vC6R3VxWV+NdLM/scO8Iwzx6/PXt/cNrG3lfYzV9OOVLr0BmyNPGblFlGD5lVui
	 ZoBI2dQzmu2xZdstbwFfHqvkixSVqApB9S+s4J9PohNvbhxi45AN5hhTDfkF4wGyVdAKk
	 9x0e62FS7E4u1TMdnnQxmWC3706xiOKOUlpiWh3vLRg+44Oyq2OE0bIMuja9mb2vpbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561189;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+eV8TkD4TIDU82Q8yf4o9g9a3w83dhf+hBgegt7S2wA=;
	b=0tT9ZW8RANgDUCw0InGxZmjrf3JkOFKsijcovqpq22ISswh10UKKCI9CA73BYKUCYhwZ
	 ApOLALpR2/CAX+8hr22sV0mo70tiKZZUA75oLJDYrIwAdJR7A7oDHH9cXcfGlCgEblAuh
	 KCkG6gGEVNeKkms03qYYeNRDj4qwHYFAsM7v6q1mO5JfW8aZmbTVCeHMMbkEMZVbdTq0Y
	 fMhK/MQcb+e/3NpefDgJCAqxbBt5QSxio1Q/TqKsfwNtKJbC3apLoCYEXmSncFmz8wwvU
	 PKtozHGT/WJ8fvJrXE3FFppoBcz/ZhZqbCahqY1Tqid31TMQZwsenN7DlqCi1CH2Kcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 378851F01551;
	Tue, 29 Dec 2026 16:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561189;
	bh=+eV8TkD4TIDU82Q8yf4o9g9a3w83dhf+hBgegt7S2wA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Evl71KSh1hsY0Vs/97bdGa8FLt2BZ2wNWL3nxg7LkuK83eB3weINVcpPiBnLDxGhQ
	 TGjRhhKf+zlSI1BGPyEk/TIkSX/O6+i8VbuhRbV9l+U676QUxevkzqRrB5CT69x6hn
	 byZhiyowwX8eogoLo30jX7zFrWiJ8gwXQ/ivL0oD2gBjHzj4CgbCRjZI4J5IygyE+N
	 8YQZjXaW1zhKMBZIod/5nDPE8VfdPSx7SGRDSAZTk8zBPAa1QgCeQNB3r80vMIuIdv
	 q8YIepZxT3SccLoinaMvv9N7ZxwCFpwdVg4ykq5LRugkq3T70+llwHFkRecVFxoznI
	 bMw0KJeinIb2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE3C1587EF;
	Tue, 29 Dec 2026 16:19:23 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:37 +0200
Subject: [PATCH RFC v2 41/55] mfd: qcom-spmi-pmic: Describe PM8150L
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-41-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1570;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/7bJWU7aDcN0AdT8h8+9Q80sEQ7VfA8IZ5mDOKd6rQg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91eLU4k7q21uWr33fJPRQSAgpTfSTVrvYoai
 jRwPS5nc/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdXgAKCRCLPIo+Aiko
 1TrECACWgsN1QfHYAQLZ65laALlaOWCjAY3uTmPPg+IF6Pi8bECpQUZIbqG/P3gigbnzPU8ukCS
 H0M+gfCwRgtncbJmlHh4rga0b0SIuycRo3EYFALt4ADOTz7GIznIsJAKjryWd5iYO5LEb+y0Xfa
 LflnE4UzxZ5wpuaHrVSuvQ7125Zyum0XO4lDtaD6GtmrErTZxY73NY5Y008ui1iO0Z/jChRaX+m
 iukxe+2TN9b8LWV2HQJ/+okYfcqD/tW9Ef/3tFdT8m14+smmIvsWPA1vbz7QhBvkIMv6TRM0H6n
 cFEGXndnyitUqiqJVi66aFkGbQXE+VYCPw4LhOgQXbDzdjGV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver can only handle PM8150L if all its functions are described in
the device tree. List them in the driver to support the bindings which
use a single device node for the PMIC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 36ab36ed0a66..d18ebd0b9c51 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -250,6 +250,14 @@ static const struct pmic_spmi_cell pm8150c_cells[] = {
 	PMIC_CELL_LPG("pm8150c-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8150l_cells[] = {
+	PMIC_CELL_GPIO("pm8150l-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_LPG("pm8150l-lpg"),
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -271,7 +279,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8150", .data = PMIC_CELLS(2, pm8150_cells) },
 	{ .compatible = "qcom,pm8150b", .data = PMIC_CELLS(2, pm8150b_cells) },
 	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
-	{ .compatible = "qcom,pm8150l", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8150l", .data = PMIC_CELLS(2, pm8150l_cells) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8901", .data = N_USIDS(2) },

-- 
2.47.3


