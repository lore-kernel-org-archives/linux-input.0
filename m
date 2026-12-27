Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343791;
	b=qlBkwWzOxcJltjUKIzlLUUH9tC4I90Gc+Al4YJIOc4Vt8KF+ZMEJQaBKscef3EOJzVtC
	 g5rVlHZVlrU6EPSPchjRHEDQ988eT/qzMrieor2rZh6urpykXXnwE5wIrcgj1OYu4T9M9
	 kWVoj0E3OJ5mQtfXkVQamRArTrELrtCEHiiV0sEdU/w37YJSR7Llc0MX673leLXO/JGqa
	 JcJxl6KT1SC08lIlcrZeJ4NoS5FuAwwNYgpPFfngrEHX5ExPae6NGN+mhS9nhBHTLPHyP
	 DCqUZ+Alws6nh+wr9C9OGfZKZ1sIUVTFaPAR+A6uFbydeZNzmEuFGX3V4GZ8yj/AMAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343791;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X0GdC1sQbYcRUXtYWvqE8Kh2pYsmBnNFqgrRMkc15E4=;
	b=ShlIN4kZusTq8OEV3lCd+jNBG0EZkCMnMaD9QvKSq/IAfaP9FcF8NjYUpF71I+2Zqtj9
	 lTWn7Zl0IZGTTykkFAFZMRZg1Px59Z97VNgXfdt4Qa/l1uME2cGleNE76WbixBxQT80jj
	 eGj0wNDCPrwaX4vNlJivwZWbI4d6kYYnw4A1SFokaRhXbLeDLjBP9gr6CF88KmLNK+Cgd
	 XqD7g/fpUFtgZtBV1s2RgTs7uosoFOLixoVGwn3r99c4tCbLpH95YYK5v9x4nGAtL6iaN
	 uw7U7LqLZbqupBs7pViuaFd8ka9+Sd3arC/jHsOp7V9CyoFzXfzYnBGoxxumSyGyO6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeZcFV1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5994A6073563;
	Sun, 27 Dec 2026 03:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FeZcFV1W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343791;
	b=UNGp5JRnid3kFMjqb+53dxINKa9vc9YvLMm+2L3Tx52vTrxnXop+pK4CVJiV6aJr4zVW
	 7tpNUiHCr6iSPRTNN1CnwVBDXC/Wj6HJoN7BzurS4LJ9uCQ+6OgLfdq8cMy/kOEFIdV/8
	 I0WNgcPgaYOazBxzs8ebVa+NNPUMFkKRReAEtFqTbOED7/wUgy/PLEu9/ieXzalsAOab4
	 0feCHSxAYHqzWAXF0zhuchzUmcu0mq5XBKGcLElayWpXlGabkvbp7KGTK9+uM1GTw+13V
	 aMH+oAbt2SONALFKZzQoUDg3DVmKa2sM/J86wjNWQKx+dffPQvPm8AZxHUFr5s3WYLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X0GdC1sQbYcRUXtYWvqE8Kh2pYsmBnNFqgrRMkc15E4=;
	b=guIUNMCL04R41zUvrzgyQmZRM2tnMGF4YAafFzvbJVyV+5iFI9kJvzheC45vqmZlSN47
	 aVNbNu2R0mydvlWkDvpg9HQ13nMAFMiy6gNPPgwVrKbgFwJ+baYty/Lnh2FU6eAJ1xuKY
	 QxfKc33oI65rqAxjfzeY4oUhFOEA7wuf0fdlUD4gv44YbHTLYH84zF656cxuW3xB5MJ7x
	 fachQcC0DYUk13E/rJbDVu4tYcOVBzXNsuPsTlPWH0xU98HOyyuLXrjHbjCBiHD02+DCV
	 MTilfgL3ddaW8gXbAzinmQkU28Xjn1KvVJZTlvE+oFfZtrcCdMPZMd0tVUhXyTYFk0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C57E1F00AED;
	Sun, 27 Dec 2026 03:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343790;
	bh=X0GdC1sQbYcRUXtYWvqE8Kh2pYsmBnNFqgrRMkc15E4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FeZcFV1WaFsvJ19LDDL7bWHOPCX+kgOmBebsBUWSo/oZTcyJQpIMlw6Sa38WdPI2X
	 yXwc/KAWfQcWnHKMk577fMfJMlDHR4tgMBtjewaq/uzbxakD8bEUOAEXxhDYCJOSzg
	 90Q1lz4rzhNoSL0KXTWP2TkUkhwYVB7PEvDqahUlczZvY2c4q8vl+WgMG8fzLXoWVH
	 Yc/j6rus5b5THcc6A7oy7sJhBxgjLGw04q/QiZ78ruYWJModT5NziUKl6eAXCAIbh0
	 RJoECnZ0gwvgLD3rs4cttLH0JvoJDYkgbS7eGekG2Z4nY9AccIMkZQB9h9kicGd9TZ
	 t6DgTzw+3AM8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D582657F80;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:38 +0200
Subject: [PATCH RFC 34/48] mfd: qcom-spmi-pmic: Describe PM8150L functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-34-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1570;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=var5vXFx1yv2W0o+1V05gAF79jUkhUDBP7R+e0EEHMc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZBj01EkJBl7C27n7FZaqtcz/xLeLVX8n2D1PVL8s/+6
 egJJ+h0MhqzMDByMciKKbL4FLRMjdmUHPZhx9R6mEGsTCBTGLg4BWAiX/XY/7uEM/EUxKv+tdoi
 HS9wvrhXQGVr4Za9ke4fz96+U/HG8PmrCTOdHQub5seYrpU28mFd7nUnzMEpMSijJaqg4Ue/t9p
 hsfcX3yu/OtS/SkrQUyvipnZ6XV9mjcpJHUsVpa06Cf+Epy4xr5npYdH188figlqvxM2PzBk+zW
 CreehjrrZugUqZPvvyBRNCWKcl3rzmW7jyfNLHfuM/fmc/fzDbcqhY5317fOW0418jLllNlW+cu
 P77pKd1c23krkQ7lvZmbeyWtCop3vLtyZ1nFb/9y30TUrUrXM1kFy+5NXuhiNKJS5misUZydVfD
 5zL/cBBx1pNbILfa8P25xqrgu62rGsqXTnFQOLXjko4PAA==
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
index 05bf0dcc22d3..0093eb9434c6 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -243,6 +243,14 @@ static const struct pmic_spmi_cell pm8150c_cells[] = {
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
 
@@ -264,7 +272,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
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


