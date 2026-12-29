Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561197;
	b=rlIIs7ugvhY7JHNvfUbejpepi9HuJ2szazdoWlp4HTjInWP8VhTMy0YdrSq+quXM+e+b
	 6CCmtB7Ib/8RAl3I7TN5apX0WWfqr0oI76sF3E+bH1zyPG0uR3VfyjvCfyAtkODFMaO4k
	 T4Sg4xvw59pONkXrG8o8cmAHsG9uUlcLsfqKgaD2L6Hxsb3AQH+BmZnhYaMZfWS9ZORTt
	 uB7yMu2oJhc6j12wHoDeJG1q46f+8Nhy5VZ1Oafj2yN7AQJKVem8Kzjr9XubVN5JMxwYY
	 DhSjZEJw+ujlfvzk5WOgyrYFyZaWMTvsgzU4G9+sQpp6X0suMofKMevSrkbOc9XjgCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561197;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qzyu6ldTwUuGImdSH515qfHeLcklpR1wNCD1ISB6VFo=;
	b=pEYlM+/VYcp6PPiO+58TOepmO6FakESPjkWs/NJv1XCOOLGPKUOlJSWWFnevlNMbjQyo
	 QuinjFlKs6m56pBlvTzBn3nYdMZpYRh9pW33sbGXE6ElPxzyIxDUn5jY7jpWn6cOIwyAK
	 KGhsZK1AQUa90TEWFs+iPP5QN7j1ZhGb1LHRXMiOXNpp/k6QW1NhTKMuFYKS59jM7MGYT
	 a7cYkBCKkRfHYrYBrmBbAfIgqCK46ZrN+RYYnUZ3Qrm2CbFxQ/h1PB0nOU17GMhYRTiyQ
	 Cv8SEn54ScUtJptpZpuh7nh4o9+c7WDc9f09VHDOd3eoyPVtaDrqz1SM+sEAIC9esBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdZEDfKC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CE960784B8;
	Tue, 29 Dec 2026 16:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdZEDfKC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561196;
	b=xpz73miVpi3l6ZiSN9U6Ip4fB1R3Mmlj2jdzRI+YF8TDLqRUPbjS+pnrxKH3rXfy1gYT
	 gUM5GNajtVHZfuc72VDXZslw2CPKN4uAnxKojW5VkSwKdcD1Hp5Wh8qGJ2qdv9H2Fzu8t
	 7FIBJfWYK88EZZaes4mRcYUxE3H9j+oEfLE69fWsXvNh2AjtqvLhvbIA6fZg9YdsiKYYv
	 Qo6q5+ZtEhF5gx0VGu89RZyrvARqIPTZKEDdGr3V2iNXrsjKmF17WZK05p1oXjJKS/qci
	 51uCwf8P2pM9N7+ovVJXst6ANybxaOO6v413yO6s8Gr200u6Q9KT36/ewZh6MVbPrZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561196;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qzyu6ldTwUuGImdSH515qfHeLcklpR1wNCD1ISB6VFo=;
	b=MBRYDADzcBsi3xxHfyr13a1WxJNvaVfOnRTQGMOtbVgf7ugmdrFXdcY9965CX3y9DqCf
	 AwKASQ4bdPJlvqPPFDX1L2W4CePR8BS0IeuZiK+jGN3EXizK8+xnIKDCNwjdBRPjVU7kO
	 nXwfW3YxTNTvPDyDiN+VgDMIoMCgro5R7F21MnD1bpag0AD1QuOqveu20puPzdl2ztOLF
	 /iypwCJIiOdl//QiNmpRDExlF4W6nabqha4vLfWmhhUa+6e3XJrJsfSpl5jazpCrjSa90
	 Eoumaz8VbmA3+/36DQ6X1ymOZ+tjg2jiAFGluJGuvpq8WnPkpg0/4Uyd5EXUZgJfa6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6DACA1F00AEA;
	Tue, 29 Dec 2026 16:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561196;
	bh=Qzyu6ldTwUuGImdSH515qfHeLcklpR1wNCD1ISB6VFo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cdZEDfKChzQsRiYAVjlMjqaGrsVfjkzRJ8E7SvS+OhrKr0a2yFKwD8yFMqeVx8IqB
	 tfqc9L9OV+T4N3K1lKvUrNZdOIbiADZnVTkO67X+7Ck+8ZdPv9cO+GTg1UWrY9CLMh
	 4m8swsmeuFchvVcK7C9H5gESTrqLzo3CTyJaR5hElXxsS0LU45v1fvpaWE7k1naWNU
	 naT7x4n6YRNVjZqpL5FeEbh7wJ7EXsswTnSkLbxHtMhnwxy3Dazc26a1pHcCDjeI13
	 cc4ScfbAKrPAKewNRXeDPzFH9HQEXnzbSG9s0aIE967JWqXVKi8H3gD10IMQBptsf0
	 IAoSDz8MrwbNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C2CE58807;
	Tue, 29 Dec 2026 16:19:25 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:43 +0200
Subject: [PATCH RFC v2 47/55] mfd: qcom-spmi-pmic: Describe PM6125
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-47-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=egiUwn3egIMTwsT/Bl5hkDpFDa5BzHfXPhdPOGmNrKw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91rPjSPytU6/fgH5AFABLBMezMnx+qDHAqrn
 73Uk5V8dTOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdawAKCRCLPIo+Aiko
 1czwCACQm2UhaQKIE/rGuExGbq5pWtzdd5bhvveoybCfztXuO0Zj7l4RsJUOk4Cx+QP2NQZej++
 zaXz6AzDQtILZU6DVjU7XksOXbyWtkcQ3nEgHV1k5gtrG4mhPQlFoZOFbBw+XiXeWM0ABoW0G9C
 5vsL1vY3BPoBvBLBXhflLvpo5VEtj1CgoOBuPAE3ZYGpNXq5HmB5NZ3MiMtq7l/Hn3TOLo5xYWp
 r2VYni25qYHhfE4htT5ecZhLVrzVaEuXuJ3x0IrDMXvCS+saBdhOcOHz7j9DGqovtJE5icXNe0N
 VDcp+p/oIjC6W0i6nSbDeKwY9Br6fQoG0T0ONAlytiqT0t/Q
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB2 can't use the new bindings for PM6125, since the driver has no
description of its functions.

Add one, covering the GPIOs, SDAM, ADC, thermal monitoring, temperature
alarm, the keys, reboot mode and the RTC. The PMIC uses two user IDs, so
set their number too, instead of falling back to the generic entry.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 9fb10053731f..3f76994b4567 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -229,6 +229,18 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 		.reg = { (_base) },					\
 	}
 
+static const struct pmic_spmi_cell pm6125_cells[] = {
+	PMIC_CELL_GPIO("pm6125-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_SDAM("pm6125-sdam", 0xb000),
+	PMIC_CELL_PON("pm8998-pon"),
+	PMIC_CELL_PWRKEY,
+	PMIC_CELL_RESIN,
+	PMIC_CELL_RTC(IRQ_TYPE_EDGE_RISING),
+};
+
 static const struct pmic_spmi_cell pm7250b_cells[] = {
 	PMIC_CELL_GPIO("pm7250b-gpio"),
 	PMIC_CELL_ADC5,
@@ -373,6 +385,7 @@ static const struct pmic_spmi_cell pmk8350_cells[] = {
 	})
 
 static const struct of_device_id pmic_spmi_id_table[] = {
+	{ .compatible = "qcom,pm6125", .data = PMIC_CELLS(2, pm6125_cells) },
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },

-- 
2.47.3


