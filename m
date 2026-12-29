Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561197;
	b=xpMQLyFW9shAW0Qm6cmxojT885FgzSxV869xCtwK/06AXQI2YfDDFLT9FJl+6GiOm8rf
	 rwxci0moeJFgJ/keJi1MLQxBPijL+Ilp7NOy+IAB1ugJEf5tjbsg9DCf7ImM1PfsR62/8
	 WA0dJUaLaJdz6uiW51ntXVADcV9O28aD4hktJW7ZaiuLB30CseJdSvn8Hk/UTNjut0k8U
	 MiEAXP8CxFWubbcSUmP28GLDG643FXPKztMimJj1042/TBhCVfbV819KtGlb9/PM35k7+
	 q4aHtrZI/hvwUrKWvbFR9d4GYz5P3DyZgcj1eOe/UGC8mD0qeTCkY1WOG4EPINyXc/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561197;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VfsDbdajSvwwL9WzffPXgPs4kx2CGqLLIs+t8bJvqCU=;
	b=HJtfATygSHsL7n4TR5KuPV1vr/Y04KPTuJtU98iacnE9WDH0iVraFEeXe1JBsShQI8eQ
	 Ya4edqv1BruJEKMJ++9S5kei8VdaLgt9BYOHFIv9J6se6/b0shEhG6uOjTOhnCGQzjMdg
	 tb0lDT15k7PNI+lJToE82XQb91rWbtdPgKN45SurUZBdqdI5oO2OwGeQ/oUTUJFFAFu3y
	 KjHEKOq0g9od8av89Rorkf3o39WEfLUBEP7et163pBNfaLA2S6yPnyKKt/t+gJi991ggp
	 8DLsC57iRdfB+l2BSBoxDOODFVIMWS6oApJ5IWm1s6GlTq4EZPEt+CcWkdjdpVcLL2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq0SS3k2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFACF60784A1;
	Tue, 29 Dec 2026 16:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yq0SS3k2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561196;
	b=ExuGmw74pKItJwdstRomRwDhNa2qB8tzJ0QTwLZ5t8Dd0uiyUfSpKEhwwWSunesI/o5S
	 ACXuUUmzokCZ5zTICBftIljDuDEjY2CRzVjBPPeCgmT6hQHA51c7alOyiHssh4ED+oSff
	 Q+WoZIDaVrayQ8F/ltJlsHs0pI26G9R57I4hdmU2dLwTyJANZ9SW1Vu/TmRkdqE2juKB/
	 0fDFXBNR+Ogu7udRXKjdCZy5ewz6tedwg8fDox9BdLkJZ33nrx5Av66TTzNqgBoQaI3Wi
	 9XOs8UKPr5qhkhECmo3WhiUp7tXVFQe5V6l8I79QZ2GxC8dfwE1OPLfid4dCeNskUeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561196;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VfsDbdajSvwwL9WzffPXgPs4kx2CGqLLIs+t8bJvqCU=;
	b=ybVhRkpgQ/nWIyftHglHcl1ZMs8+GF1BTePr6pFuJHf3ldEAsOBR4mMne/BCdMBhMlEx
	 7JXaMk48t3bsMfLTtwGKBZUQ/D8b4ykiJP0chBHRFzXt4oShMdm2ifHxJpyj0peEXb4s7
	 qA1/7uQa8UYm2YydW0Exuuu8wtSYymf6wIBiae6cNaC65V5b8SuGEOAR0eHsO+A9aQ2oR
	 bbhOl0kQ0cAdcVzkxXxhvE7sHAWTnkDbjX4mk54xjs+rysFqM+9AeRaMN6lgITAy6d9sP
	 XZz48o5NzJyllvS8O+7167C6u/kH8NuyK97Bz92aQ141sLYA+0+j5JdXKB7Z4WFq4hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 89DDB1F000DA;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561196;
	bh=VfsDbdajSvwwL9WzffPXgPs4kx2CGqLLIs+t8bJvqCU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Yq0SS3k26r9WzWih+GVHwsCTji6jgrBCbGUH0UaWCTo1dQe8EcR/r4/a3Zd+8KoXY
	 /4bXYhFcM6vJDGqnAghh6Plu47l9GGehZFmsPHHiM/0LNpSh0m8F1I5FUqJ4zJq4hB
	 0rYqadAo3kXdxyDSpR7O6ePRtCfuDt7iS/NTbHflTwd76z/rxbl3jseqtiAecw6MCQ
	 hxle+qn04lD11nRNt5EXhSxUDdCQQAR0DoZUqi2KH0rbPfHDTZmHBVtWSecNmn6rFl
	 xxsDnTHIRAksrMxBjZWoARg/TrVjHWhOmklzKcP1unK1sNdsFXK4HySGLKnyw6+C5c
	 9ln1tnekTTzOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 82E77587FB;
	Tue, 29 Dec 2026 16:19:24 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:40 +0200
Subject: [PATCH RFC v2 44/55] mfd: qcom-spmi-pmic: Describe PM7325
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-44-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2419;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/D4kQ//o02dnpMLZX4GfOJ4mp0SAWOyyy+eOPnNnUj4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bx3RQlhbr1dx1qxBWCXNaHNMfLcsU+29PfozZrGXe4R
 uuvSOFORmMWBkYuBlkxRRafgpapMZuSwz7smFoPM4iVCWQKAxenAEyk5S0HQ/9lDxPvdTHskxiW
 C/sEPjrHdChxqu7duVofK9vOZmeuae4R7WL8ECapaqS5VaKPPXI7q9zShcJpi7i1f8zudq//v/L
 +0lcXi7YLSh37whryNfegVdu/sg8/Pfm7DQ5N0XvKWCAhLTAl4PnkI3aP59ZoRMefFPZQZYo4b5
 lgnv6idN+73ev/no87sPliyrEKndAluvN3A83qXbpP7Imjj3GrpUnWBZOo5uf3drW8vMC2QbB8M
 XOPdkX+Emb+m89Mti62rGLR0ZG5M3nXwe2+G353ya+4ZTl1/YpzFgVtOWunHl7/vtD8hfptjoS0
 epWNi1ufCOhs4H/2L069fVOgZvLetLc1F5YY32K/2tgCAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PM7325, since the driver has no
description of its functions.

Add one, covering the GPIOs and the temperature alarm. They are located at
different addresses compared to the older PMICs. The PMIC uses just one
user ID, so its node is told apart from the existing bindings only by the
lack of the #address-cells property. All existing nodes have it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 977bfc0140da..ead1801c92e4 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -105,11 +105,21 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
 #define PMIC_IRQ_NAMED(_name, _periph, _irq, _type)			\
 	{ .name = (_name), .periph = (_periph), .irq = (_irq), .type = (_type) }
 
-#define PMIC_CELL_GPIO(_name)						\
+#define PMIC_CELL_GPIO_BASE(_name, _base)				\
 	{								\
 		.name = (_name),					\
 		.prop = "gpio-controller",				\
-		.reg = { 0xc000 },					\
+		.reg = { (_base) },					\
+	}
+
+#define PMIC_CELL_GPIO(_name)	PMIC_CELL_GPIO_BASE(_name, 0xc000)
+
+#define PMIC_CELL_TEMP_ALARM_A00					\
+	{								\
+		.name = "spmi-temp-alarm",				\
+		.prop = "#thermal-sensor-cells",			\
+		.reg = { 0xa00 },					\
+		PMIC_IRQS(PMIC_IRQ(0xa, 0, IRQ_TYPE_EDGE_BOTH)),	\
 	}
 
 #define PMIC_CELL_TEMP_ALARM						\
@@ -228,6 +238,11 @@ static const struct pmic_spmi_cell pm7250b_cells[] = {
 	PMIC_CELL_TYPEC_PM8150B,
 };
 
+static const struct pmic_spmi_cell pm7325_cells[] = {
+	PMIC_CELL_GPIO_BASE("pm7325-gpio", 0x8800),
+	PMIC_CELL_TEMP_ALARM_A00,
+};
+
 static const struct pmic_spmi_cell pm8150_cells[] = {
 	PMIC_CELL_GPIO("pm8150-gpio"),
 	PMIC_CELL_ADC5,
@@ -318,6 +333,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },
+	{ .compatible = "qcom,pm7325", .data = PMIC_CELLS(1, pm7325_cells) },
 	{ .compatible = "qcom,pm8004", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8005", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8019", .data = N_USIDS(2) },

-- 
2.47.3


