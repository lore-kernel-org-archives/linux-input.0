Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343787;
	b=Fqnw4Z1KVMBCdU6H5Wvj8uwYyo7rNdLs8vmuw/wYBdSx3WkcB+/SOXf0QgNxGqda+MKb
	 QgRglrD01NROfYd6+4MaA0nn2C5oIm5RIIsvnU8idSFbxUHRE2ZQZkj2KFLPYwa9RIieF
	 efbzVOv8Q3Yh0QWM6NLa4LAOy1WyXft7n3nKgYpTy7pKCGn/0EbzlbFcF7IXCT4rGZquI
	 IjvKXT1jjnnG/wQLG9EWVOJUv2wWsctOFoeQVWZbTvmNXldwVUlmKeE5/6dfpqhK5ZJMf
	 T7HYQVyMZ53ZxUKDwumZ55PCAgRzebH0vY1RetyasArr+uqlhtLeKcCPXXl6xYznBUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343787;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Ec3orASlzQ3z/sGot+xo55DgDXiQaElx+CyhGvn45c=;
	b=Vs0lszeqMqC1MGq+7JMwm4gHBa6qKKavifq8zlMkXNR9uVLNzhWn1lKKRUmiKZDAU3cL
	 ZEHaEb2P3XibY8eB5mpaCod5DDqM8oDeYhEYOKP7By+WleWHqI5+mFfncUja6Au7OGfDO
	 5WHkxe2eIFjKS8gTL1gKhqBHJNFtwMzLskKIfo5QYAiU4JqXBXIKE9/ZtHx2oM2PUMpeu
	 aZMbFwrgCkrUfnOiKgC1BG7IQO1Ifr8NR/ak7YB1xh+XQwly83ZMOGQ0fpKUqVliqUc1r
	 eE06R5tjYulB4t7BBhOUGsz8/5dgwHjiCkiFEk2yU1KqhuYQluyU2yrE1rE6NhTuRBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNmC432Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA6E6071152;
	Sun, 27 Dec 2026 03:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNmC432Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343787;
	b=OIeKKEjX+6pJ6jSZiCA+/df8oaebqmgOee8TawmJV1sFWal1lM8czAtj91qKjVle/WpY
	 8eZ414/x255Wstrw/OHePiM3MZ17+Wddz/AeKKLWG/6gTkq0kqDatO3PL7daGxVKHaqBn
	 s+g2eJHC+Xj9u5VvXe2yw8WpPC7d73gIg+xHKD3kCPw1EizD6ij1A2WAfy9IySdKTI8cV
	 VRCquqV4d9PDHRaHP/TxZw1fEvv2/XUt0j0h4ByMbRN7bxeyDxgXwjOYvNPSkTyfT4TRZ
	 QUiq/Q5ZmgRBRhKDuIAedzQJJHgBisiSi49nohBc74hdis3gs4HCozfApYTIm7lwdoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343787;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6Ec3orASlzQ3z/sGot+xo55DgDXiQaElx+CyhGvn45c=;
	b=R4gRR4BsgBfWzuD5IdCCgh8uYOgYslDUkXAevunBJO41ALYKNEdgkYD1+CTcMd6H9AzX
	 Gvck2J7lciG3yfVY36EVpD7iw+b+bln5kHFYeh8A87t6CNjNprHyRtgNNs2r091aObeyl
	 s02MopU2JSvbjwBfX6bEMPfZ/oxuuHbZWp6MLMET5lzPCJHcvB6P/wmylj95vX8+i9e+I
	 US0DZOq2H4K90O9fB+WLyQFO4nuekNUFJCwWeIUiPCxscrnq2SyOyX9kG3740XA/TsFZp
	 RhZUe1SvuyTEwDeJu3ndcG7EBedwaI/3ZglyDdZPvA4HQwPyozRMbMJllvAvBbAFQ2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4EF181F008B5;
	Sun, 27 Dec 2026 03:56:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343787;
	bh=6Ec3orASlzQ3z/sGot+xo55DgDXiQaElx+CyhGvn45c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NNmC432Z6FADyfwC8Jfwae7Myb4rufln3zCmFhoeS9jG6FWgtwdI/r4R1n9dd4uMj
	 c3EAXsh7iHjG1wyNYJ73qM//caGYsAE3hXz2LwrVM7ru5eoxdoJy5H0rd7Gq8z5S63
	 OV9JXPXIvXm9B83FUlROJZWyjx0nae0OgrxEjlCzKT3sDPjcezb1IFub/TN/+qR1Yx
	 N5tz62eaxtHx5kPA8hrHfqKBf71iqAVlPUHGltixW3Fw4Gg2oPVudK+8wQgH4OWIXx
	 vo/UL1DqiE2KGKUq9bT0vxuSxCAS2Dk5nnfMPz5d81IFyyPO2plWnecssaFjxN5Mom
	 ejr51QlBnEyOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E40257F7C;
	Sun, 27 Dec 2026 03:56:07 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:37 +0200
Subject: [PATCH RFC 33/48] mfd: qcom-spmi-pmic: Describe PM8150C functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-33-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1614;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+ay0HUuPKvNPurlJ/PuJrEk9G2M/fZF5yisq47/elr4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw7dML7ogRSmxPVL352Op/EP/OyRJsdT1zUw
 hrAdMXIaG2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMOwAKCRCLPIo+Aiko
 1Wm0B/4ru8DtM/+53kijCC0W44mNO/4SJzl5jLH38zicBQB8u6P0JxS2llucLgyVNe/iZhDrAhv
 KxPwq7TUBLOl5i3E/GSWLuzxty3cPoQjywiYR9yT9ex7DMkdaGfOkHODYHHCJf3+O29hlTx7+2K
 PBEb2IEljATa13eUUXOkvNKGKfKp22iQUYvJXuRLwnffYRw41o3PdcGy7+h8XiUa7yeNCJ7xgKi
 atzSKF90JEwa2C6UuOtPtj27793fBKprgnSnCV+AX3+FqqB4/vRPdFAPB4VMH/PYIMAH5fkaPS/
 u+WyfWyj/d89tZCLyRFMlgIZ8qZpFA0w3nIbGj7rMaBMnO19
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver can only handle PM8150C if all its functions are described in
the device tree. List them in the driver to support the bindings which
use a single device node for the PMIC. This also covers PMC8180C, which
uses PM8150C as a fallback.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 1e3438bc30d2..05bf0dcc22d3 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -235,6 +235,14 @@ static const struct pmic_spmi_cell pm8150b_cells[] = {
 	PMIC_CELL_LPG("pm8150b-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8150c_cells[] = {
+	PMIC_CELL_GPIO("pm8150c-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_LPG("pm8150c-lpg"),
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -255,7 +263,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8110", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8150", .data = PMIC_CELLS(2, pm8150_cells) },
 	{ .compatible = "qcom,pm8150b", .data = PMIC_CELLS(2, pm8150b_cells) },
-	{ .compatible = "qcom,pm8150c", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
 	{ .compatible = "qcom,pm8150l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },

-- 
2.47.3


