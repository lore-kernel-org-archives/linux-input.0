Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561196;
	b=L+J5NJ2uNHFihhHM5mV7Sa2T+a74THV26l4EmR+WcVETQVAiodxO3n41HgFrfLU/Ku5I
	 fK0hOYzRDGcjy5wu2FaUjylhI682dQh1609lVTK3Ov7MCKb7lOhwEe3PWci1PDLEEe+2f
	 kfJ3QAHUil448MUhRTzXre+BVpNMYrvrHdbp++xld6GP/xrXM2Z6r7QO8L/Ap+3E+96TS
	 qadPITDOCN7tEm+Ts/FIGCFRdDqoFVPiktCjJNq985VWcKBdlIyXolNoqdzldjuDAEVwa
	 X2B1iYtpwX5XBRP9U/jAQHhJFenv8Zfk3Wm6vMuNaTRYqUEMTGHWRCruyggTMh26gKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561196;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GbJ+Ke0CO7aZh4TdKPJdF6rknuBmRGQiEFTjX+hlc/U=;
	b=5Kylnfv9eRF14hBfLLcxzIln2WRwHuQVHfMxjclx7kvxDpxU4Ydh0g+nqjBnFXgDIjTn
	 8CEtXJ9azZZYjTWicge8pFV5pbFFBqy2Nkge0HFRDh0FYGEnY9OMoLem5gk9HrruryNsn
	 QqrInpjcgoA/CZJgoYHePu4Yiju4ssINMpXNWT0i7N2eO5EyqtxI5CEOwuCIqfH8pRlRG
	 KFYxjl8jKvlpwt5fkJgOweCMIMAS2mHm1JVaoJq9SfkYuCv6is2mqxy5e4JnJXT7Oe2Ux
	 rC8m0RWlVG8blVY4FDu5nnBo4WxUfG3TuylMRqR7baIFZfKLbNo6pR9a94WzW9x6s4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtoCzLBb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A3606078486;
	Tue, 29 Dec 2026 16:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QtoCzLBb
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561196;
	b=uASfNHMhy5/nIKiVtyOXJ9uEnd1OTagL1YXrYqmr1pN3XZcrNv49gQCyl+8h42fHJBH8
	 NpDVeamWBRUW+Bc2Ib0t9pJxfmRqwCxJgkoDxhdJB+b5pinK3FIZO4ek3LzMBddQ1wu/u
	 i6u5CIztvpQLr5OccRs4NTEFgPLQ7vLb3zq3mzpjA4cYUW+ZYeUGy6IPx8RDxUeI9UVN2
	 84JlzghgzEERnNf1U8u9p9ibMdUjVTy1QLwWowp+Pmojj+yBAaUrihUDUUycfr9ihMrew
	 HFkPbDG0AYGOb3aM4JcNpAIFvrDd+zB6kYz4NOQa0I5u3BtcqKIkAnsT4KMn6CK4CLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561196;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GbJ+Ke0CO7aZh4TdKPJdF6rknuBmRGQiEFTjX+hlc/U=;
	b=J4N5u3P6yyBC0MaHF2WW8Rbz3u+z6m/KZJS2LCzqG1R3erFYNP/titXzlv1jDa0aph/O
	 FAZ0cdpCzANy8Tj9Mf2QuD0YU1Jf33n9Zs+fHNnqEmeWYqpItmI+e96YExgJUgBtvVi1v
	 SxWHmKZtbcnmGHGMtLABhkormQ8fFHYOXuwL7VMnQoKem3Ny0MzTduBOSRlVoJfJ2hEJ8
	 +S56l0UTYpSErRG9TStgYrF3bE2C5lphmb/VL6wpdemlQYgFM/ieLVqWQoJmFc+VRzHuE
	 cHV2ynafO1GKHgUQzmn/CSdf7BLJDejuTBE326d5zEXSWfbHNnV5hXi8sDlF/3/SXHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 307E31F008B5;
	Tue, 29 Dec 2026 16:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561196;
	bh=GbJ+Ke0CO7aZh4TdKPJdF6rknuBmRGQiEFTjX+hlc/U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QtoCzLBbvBWY8yMOEvevIl/DZgWmWGNPPY05eKCHv1ELSqON7kJJAKj92oj8qm0t0
	 EbxDrDsZSBp3ihxhq4Rup2xIjpP8yTIbBomrxhbakOtbNPnOMj23sjIcUCw6aYbBZP
	 /jdvG34tqJLBC1sIqLYrEO+YH/ql6QdO2KycwdIenADSGZVpWQ7pa2u5Z3kYrgX4YK
	 YSP2mxQcVSB0VYPThe6tXvmo5gaPgdNpwafNZ0zs8/6p3muUggZnLqhtuw/uVJf9XF
	 mZ3a8VOQM7BMmREEzHcJ/7qMKle8+1Ei1MehWSTGTnq2j1To44aRd4mK60+Ig7Mn3f
	 zpIl7JdFi4FJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1822B58803;
	Tue, 29 Dec 2026 16:19:25 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:42 +0200
Subject: [PATCH RFC v2 46/55] mfd: qcom-spmi-pmic: Describe PMK8350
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-46-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2275;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=k/YJFt3/jEXNSgLW1qYq64E8oqSZq//NOVXpNomFjjA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91pNaPAToaK4LaH9Ys0tqTIyJuTebJHNYn6f
 TAfspGn2RWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdaQAKCRCLPIo+Aiko
 1U/FB/9jHC9UHpDPUNXMoGPdSLuPFF47pT7stpf5/lf7lOTv5KNGmLv8Du3imz6PmLAPjVgqgsA
 83BAiilGjHOXqJFK14BeQBoD/n1unQEhjvwqaYRkhEP0NGcVV7AAd0SvxqzcY0nYVlPGvT14Vb/
 OYu9vGZbHgMim+V1kAE5+zgb72Ay/cDmxTrw4HM1c0msvGRmMxM5GRVGrd29ExYEI1fuuGEX2wj
 flCqSEjwcyuHsUVN0+oGOm/hoQ16SRLv+gYTNPOUIgiHOlMofvpY6RbrktOKNTTPX6Z+tHlqZta
 BUpcBEQq2I49DowuUvU4TAY4QhvzDZKGG05DWZKb5Ze/IPp4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

RB3 Gen 2 can't use the new bindings for PMK8350, since the driver has no
description of its functions.

Add one, covering the GPIOs, SDAM, ADC, thermal monitoring, the keys and
the RTC. The reboot mode is stored in SDAM, so it doesn't need a function
of its own.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index d1bc061b73a7..9fb10053731f 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -328,6 +328,40 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
 	},
 };
 
+static const struct pmic_spmi_cell pmk8350_cells[] = {
+	PMIC_CELL_GPIO_BASE("pmk8350-gpio", 0xb000),
+	PMIC_CELL_SDAM("pmk8350-sdam", 0x7000),
+	{
+		.name = "qcom-spmi-adc7",
+		.node = "adc",
+		.reg = { 0x3100 },
+		PMIC_IRQS(PMIC_IRQ(0x31, 0, IRQ_TYPE_EDGE_RISING)),
+	}, {
+		.name = "qcom-spmi-adc-tm5-gen2",
+		.node = "adc",
+		.child_prop = "qcom,adc-tm",
+		.shared = true,
+		.reg = { 0x3400 },
+		PMIC_IRQS(PMIC_IRQ(0x34, 0, IRQ_TYPE_EDGE_RISING)),
+	}, {
+		.name = "pmk8350-pwrkey",
+		.node = "pwrkey",
+		.reg = { 0x1300, 0x800 },
+		PMIC_IRQS(PMIC_IRQ(0x13, 7, IRQ_TYPE_EDGE_BOTH)),
+	}, {
+		.name = "pmk8350-resin",
+		.node = "resin",
+		.reg = { 0x1300, 0x800 },
+		PMIC_IRQS(PMIC_IRQ(0x13, 6, IRQ_TYPE_EDGE_BOTH)),
+	}, {
+		.name = "pmk8350-rtc",
+		.node = "rtc",
+		.optional = true,
+		.reg = { 0x6100, 0x6200 },
+		PMIC_IRQS(PMIC_IRQ(0x62, 1, IRQ_TYPE_EDGE_RISING)),
+	},
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -370,6 +404,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pmi8994", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8998", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmk8002", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pmk8350", .data = PMIC_CELLS(1, pmk8350_cells) },
 	{ .compatible = "qcom,pmp8074", .data = N_USIDS(2) },
 	{ .compatible = "qcom,smb2351", .data = N_USIDS(2) },
 	{ .compatible = "qcom,spmi-pmic", .data = N_USIDS(1) },

-- 
2.47.3


