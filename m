Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343789;
	b=zLOJVTYX3H1Fx8KlHjzjxiWPRjhNyJlret+7JsQiQTVk06RyRDIdENjstO45ifjyjoxB
	 q4RDl3fNHvBn1MpeZoqXSih8kS/j7/rcncht8LDqSeJ+fqMoTDlkJG0F0fQg/q/a2UEar
	 c/xa09fvLMu88m7TseH82P52j2PP9zDoERRFEQbM9edYkxHaDcnt/q/y8xTq4DI/mRtkZ
	 3XfU5xQXObVCUGNz27oslxy9Qed6wlGw6YKe7ybT9a7qZ4ISPLlQMC5uXAt8aexOlEdPG
	 q3C7JBBzHXLFZ4AI2/wHkMYXnb6uR/QXTsdlUL3xOWLaUxympZjNVevpwwB9TbTBLDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343789;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/EG3OtGcg720J9rdJVnXsQBiQW/5E79D62+kd2WQZDU=;
	b=4C+am6Myh+X3DaooJD6ogh/6fha77DrSIiI9VeFypwE+U9RPgIGpfV7/g+l/kxu5rrxx
	 36la4D+48FSsc36krc6KwxD4FyDgVQzWpEMtT7lGUYdKoE5hLmnzzpurgtj8dL3m7yFcv
	 kpSGeaFkTINVINCzVpaMDD7dbkREPcra+GmCwn0bDPsPx9ws3BQcvusve6TKQS9MOi9CN
	 pKirMT6UV8QVJtaxY9SizxVKYratPR0m0a9y8GPjJtTu9NFONEke9MD3BJDKsQUxxtwhM
	 oUo60te23QgDk9Na0Ro9GyRlxXm70mLHw2YpFvII1ioTVU1bhx3et8eJqDuH3Pn5GJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck19xLD+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C35B606D6E8;
	Sun, 27 Dec 2026 03:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck19xLD+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343789;
	b=QPp6xCXYj0/R7A5AVSdtrP++OUFtAOt7RTovGL9tMAjt6g01h21nR7Fl7wFQAd/cxelW
	 dQ2C5NJlimRj7SQLa/rV/rFJ0EJaQ7JPXucEGzrLh0+ntOUGaHMQRI2flaBlLG27V0Chk
	 j2FmCOrxOB0/viCJ8EGssAXJlyzjaRJ95K/FDHDyxKX9ndROopyyXsKm+gvtlQtCo6HR6
	 ejuCCI++Q36p/5M7nNNeKdtJ3TDi2O1A1yEfFfNDeOae1lUeXUmKWCnZTxmm7JNAB53cF
	 w99xz1Y87TvA2BApEw4H+W2uIz69fSz40+OAh8zZQNXqgN+9+tqNhV4l1aLzPvjHgmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343789;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/EG3OtGcg720J9rdJVnXsQBiQW/5E79D62+kd2WQZDU=;
	b=LdZZFDo6+2bTOE/G7LGRohhXZeg87PmI1yQPSSbJWcqq6zSc4/awUIJ5/GQhelQWina6
	 XEin1wE3j15xfm93JfoDhSojv2E3fDFRgy3HpH/QdSIMm3NfmwFNcYNldgcaxlztVCHVW
	 wRC7NYaMRY3kEg9wlOsO5c18XwaBiB3M5FbmN3sqW5Mpu5Up94rm7saUdRR/LkYLpQUPY
	 Gue83jcLcNMu0s/7zffUCAZYSAfGWBVENIIjRtWo3R0BWQUHxUPshItwWvMLHeO+jRyVu
	 Ge7/bhQ5mjzVzrB/R28pLG2iIlrcsqrbEHaAfdmEPdniDmQw1ATsd10DAJ7qKT/FY3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6BC281F00AEC;
	Sun, 27 Dec 2026 03:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343789;
	bh=/EG3OtGcg720J9rdJVnXsQBiQW/5E79D62+kd2WQZDU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ck19xLD+kaZ+RhOZa5GBsPm9InyCPSftWeAz7vRnT4nUnqrh8/mWpmHR08sYsKcrO
	 gagSRRYXpHZAap11CMUzVLVO5/idQLeTZf46QJcoleRMLemYCp5qWx6C+VIMlQEGgG
	 EYUaQaoaYGzoFzd/E463gC6lSaBbEh/ADL+vNbkIP9WyBBaGbOcs9nBPyJRFmTBzqw
	 zecseJ6B/fUy146IklpgUcftksiDIkNpOWilzv/n2Wmus21NvHWbK4BzbwhZXCpVXQ
	 HXm8wfP6e0LwukjbWsJ0WTSEioFuPZz4e025Z9ZCYLXDy3ep+3JhtU5SbwqHzMs29t
	 9BASJ/Ni/pFmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB04A57F90;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:42 +0200
Subject: [PATCH RFC 38/48] mfd: qcom-spmi-pmic: Describe PM8350C functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-38-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1541;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=V4LFxMdSTm9G2jnYleKnbaO+a+GkZeVb3iyA4/5avss=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxAbbD3r52uPo11ztuJBLPn8RHKnHUu3Vm/n
 4JNjOD/N2GJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMQAAKCRCLPIo+Aiko
 1aCfB/9ps6aO8VeFtaY5u7ejgOHb6KZaqksYGCu4gywqoAMHYKunL0c3pGypi9FZ2OgIjePBToA
 pn6fjPySMFdKl5JKsBVrKi/d1qjs7LUQx6C9FWRTDoAfw6IEHTxU3s+ZR2Bc+MF5dMe2wDReYyF
 UhqVhBts+7S61EGUnZdcEZ1KjFW6KSbBKR7ZTZ4cA2sT8CwjJXQM5JwdKPR/KPLYMU8ZAQ/q12q
 NyaNkS7yCqHvfdXwcySFAtvWbOCTyQh0jq9dmdRY7QBVOAx+ER/Di2JXqNnhLihBa+bug42OlK8
 LOSz6rgDpO7Z8rMFarydjHVHhGQ6RG6dzRU4jZNtImlqJrb3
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
index db28d3815a23..f75af16bd746 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -275,6 +275,15 @@ static const struct pmic_spmi_cell pm8150l_cells[] = {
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
 	PMIC_CELL_GPIO("pm8916-gpio"),
 	PMIC_CELL_TEMP_ALARM,
@@ -337,6 +346,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
 	{ .compatible = "qcom,pm8150l", .data = PMIC_CELLS(2, pm8150l_cells) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8350c", .data = PMIC_CELLS(1, pm8350c_cells) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8901", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8909", .data = N_USIDS(2) },

-- 
2.47.3


