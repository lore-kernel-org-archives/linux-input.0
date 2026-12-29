Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561199;
	b=lKXA19XCySCRDkLNAIWsE/yBK6at6lVoeiYztV71IL/h7eyihklCYgsDM/oN0Yqe6GZP
	 vyp83t3itLh7ERWkpYJlNVM5ES3oJlVfJjcKsdtqT4jM4rnVBz8xqaCYquuX0ZiglizwU
	 r6q0ZdZIIIJBa/AiZ/Z59V43uVbtIwknsac6U3D5FjbpJYHRSf2+H14Vrii1+46enuaMP
	 8EONs/LHmibxGPBhuF4sMc4Q2/YyBtf5LFLTMT0FlKkTEM/R5J8BfLxOrjPJz5NnNKgY7
	 S1jljCAr/HShrFodwDyZfc898i1nU5aEpF/1MIBYJd1eH9jndkuQoo1lwiB0gUM4OdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561199;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9AJvPPN20510ygChtvk1jkIgt3oe6hbSFsTVA4a0gBE=;
	b=jCGeLSvBfNHHHWV7LnOGzM7k44H4Ah9tkRcR7MHuehTS7L4HNFYXw05JMzLfXSoizsBd
	 E2qvbkQY+/496KqZzFSZWW4fUN4+aXKyaFVbT7vwHPY068fv0/HCrcAZou72yIrbNL/9X
	 UazJcTdx6mcmTw6be/5jmC8fs6uk7iZ2Vv/juWaDbKUkpCOo2aO7AzGq66fj953gAb95X
	 i/NRRhX3tI2X2nlyMPmlsTXiHAmbo78aDifhJh3QMhtDAfs2rzupBywhxJzL7Vm+4FTf5
	 6eqBWINYF1bbkj4YlT0YpjyFkyswTLHH4PcAZJQKMvmUXzQW7G9g4lkxttHG4VV1HmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcVu65Ta;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AAA606B222;
	Tue, 29 Dec 2026 16:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcVu65Ta
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561199;
	b=a36+x3W78yEXk05Iw7/1tQ3ujXAQnvfT7bsTBn6uT1XLuGQv9h/TE8zKCNU5fvfXXnhF
	 m+rP+scKG4mkRw+jNtBzqvlLRc3tCrIKM8BMujrt9PLunZB2cxMQZvsZsU3yYQAPMJNrZ
	 7kPmTXjEPc1dZMvx30Wi+DX13/FS3wTuj/8F2bSuLnz1rvITnvQYxoZor7FJ2nBST2nex
	 Nuj3bFru7Apo3lI65iUxqYuhJZoZ9sejNzj6xPZ13+j2P404GoygEwb3vxP5dSPZvISUr
	 36AP8hLTkgZbb8kTlJPNOE07YC4kDP2xomQevgBM0873+vegqnHFtOAAc26m255g8lQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561199;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9AJvPPN20510ygChtvk1jkIgt3oe6hbSFsTVA4a0gBE=;
	b=dvnlspx6nfsYBw+eGz5VMD0WlRxy0W1ypOMUsR1CqdZrIuN9/Jf44yQ/5oGkmIksxaFd
	 ElVVUo9V55aQno9bei/oZfuvI9TfZ+DMsVnn+//v6mq7JT+OBpH6KDrXA3L2HU5qMVHfD
	 Xk3+aFI7BMd1bdGj8o3w4HQeSGLqbvARrdqbywAct5z0SzutEj4fEtNQYImfZOilJVCfb
	 fS8pvqDUajObgMS+lbD5TiEkNKsPwE/tEGbJkRWV+9d7JeZodJ5PuLpAQfcDNR2gXXCIJ
	 O1Pvr53hdF8EHNBVKohHsAYEu/WOusUq6tmhSHaRcivEQ5lZmFqfHbpUbuJ816GPZEg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55AF21F01827;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561198;
	bh=9AJvPPN20510ygChtvk1jkIgt3oe6hbSFsTVA4a0gBE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YcVu65TaH60pJpkP4tk92pEheB/ifTOffyoUHCAhFllio1EcZcGD0m6ii9uUIEzRb
	 lz3OLez6cFmKtRgVbs0zg5f1vHW2FhcRZokXSd8HujYm6qVlpX1YGFRFD3zaoyxmwt
	 bTOtI6U3aGd3yz3iPrTAhHM8pQ+3JFG75/VwEn+rSUrtdR8LloYEteV7bma3F4mh4Q
	 +I4ah4vHWrfxyf+5DN5HAZxCpPw00orLpSZqmOyFlDNBJrpvZjCjeG5a2i6CmGLEVW
	 Qt2c7Ij4Bb9wE3gifgLm4nx587le1PElf4c+s1bXFnwh+EcQlkBlxkKnA7bsXWoxJV
	 scqCxO7ojjpcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 407CE587F7;
	Tue, 29 Dec 2026 16:19:24 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:39 +0200
Subject: [PATCH RFC v2 43/55] mfd: qcom-spmi-pmic: Describe PM7250B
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-43-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1606;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GOif+AWqiUmJr39j9NFyDYHYDPm7yrbVwZyzYQ+iyYA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91i5yaBdH3cqgpV2Kdmw/1neoju9jk4eMWjQ
 TdawBIgiaCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdYgAKCRCLPIo+Aiko
 1YtuB/9qGV9JVqpG5OQaY+aR2cWYnCFIMbYGD3YojUKfHbkGajcMsbIKseLHia6OH2ZZVDHP3v4
 byI5PxGbiSpqCBYiu+KLbcEoW8k3viru3STaDhMTqPB728+ggpBGNv4ZMDYscRHBNwgeoxI9a5s
 39MRzo6R1Byr1Mayj7rGe5XFh01qtJL2PQuY+xPLTJOubTlbZGQFpiIZxb4ihwnyGFSEZ1aLfiC
 mXP/9SjWF1DOVfI4mYNotYTHKvNMmy2Ffuq4BlOUFXV2mobhhv+8/3YrdYSfoAl9d828NeWlDrY
 p4kleEvNJ3hD/2x2FZP52uSWyrtyhNfb5u/0eQyj6APTChH5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PM7250B, since the driver has no
description of its functions.

Add one. The PMIC has the same Type-C port controller, VBUS regulator and
ADC as PM8150B, but it doesn't have an LPG. It uses two user IDs, so set
their number too, instead of falling back to the generic entry.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 92f5121634c4..977bfc0140da 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -219,6 +219,15 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 		.reg = { (_base) },					\
 	}
 
+static const struct pmic_spmi_cell pm7250b_cells[] = {
+	PMIC_CELL_GPIO("pm7250b-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_VBUS_PM8150B,
+	PMIC_CELL_TYPEC_PM8150B,
+};
+
 static const struct pmic_spmi_cell pm8150_cells[] = {
 	PMIC_CELL_GPIO("pm8150-gpio"),
 	PMIC_CELL_ADC5,
@@ -308,6 +317,7 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },
 	{ .compatible = "qcom,pm8004", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8005", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8019", .data = N_USIDS(2) },

-- 
2.47.3


