Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561199;
	b=CcQv/0MTCvuN33dm1biPA4J7z9L9pYHkGcme6TW68lhaDqDRwXXG6kyMs73zqex61paT
	 1lBvyNyxIi6DMd8aXeHbiAI3yCNpshPXlVbvrgKBNMXzdUaZQ4rFQi7/uNdvCqkQ/YWoA
	 xXGO0iEXCq2YdBmd+tLUl+5C20M5m/71BGpGKPwYnZ9pf7iBxSTosVBAPkTTFN2JUeRPv
	 xv/EK1Ix75/nzRbKLMUvDBfNpQy99OramMdH2lXESrcNYwOu9gr6TM8rqv1ndQASnuv82
	 VOh90g4g4s9yVbgb7r/X7bNxXH/ghFaLrKoztrmxolJqIReVHmVDjRQCOxd2vMMt+dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561199;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AKBRZhEFr+5HSEkuhF02qg7htvCkUxnnH+g2oI/BQf8=;
	b=LpfFxt3+nTUcA0oprn7LLFhhGK48rUXU5pQxt/fRf1mu7vTsuQO5Et16sGbvIUU67nct
	 e0P1QA9B0hq7K+IIETTmqqVW6APXXZBB7pzQvxON4Vc0ALC3zYl4qpgBSU/8VQzuiFYRt
	 R3+r/lT9UvtXPieVuqGcxLEUGMyKE7rxhcHE3fkWWahdkOymjRRBkLAXDOTRZQfo6GPIp
	 ejJLwfWyh5LmY0HiS2j0gWPtiBgTaOxCY9d4I2cXQDByCCtrhgaVhJzd9boGUETVHvbb1
	 IUgCDj4WgFZwvGkfu6imP9n/K4y5SwBqcaLK6rkv3cJU2Jl2PrWXPwoxoT4ih2wuojA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNt2EGCI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EBA6075672;
	Tue, 29 Dec 2026 16:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fNt2EGCI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561199;
	b=mMBB5RBKmCvuPNi54dVrxG4K092blzTQ5zoEnDr2cRQOn26CF+4hHF4rPwXhw1FX0Irh
	 ptApcdHAXkr+Uo4GZqQlzpLBHfj42yXcbpWU1B/XwIwbMoLcIKgHzedByJDTJlsTCEQsZ
	 FHc0dqAKwc8dEBiNmqQLt6zqafcdQzqrB9fQobqOTo4SzWDhvdLfUJymicanO1UOBuN0o
	 mHkAKzLCkzmUVpN7QtTi5L6XH3HwqIYRj1HpVhX4edVNY+YjJHyyQTJCxgbEXufnLaa9C
	 surjR+8J5TQRUa779QC7uWVFARmo8IV1rm0q6a5Qnn0vJT+a6oIMvtYfYEeyWqnAiCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561199;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AKBRZhEFr+5HSEkuhF02qg7htvCkUxnnH+g2oI/BQf8=;
	b=iimw98vxmh4MWxPZE/XZddCqXYlmjQt2qoJHyyIjthaLoXRm1Rsk7BqmlbWKmCh27Qwq
	 8ARBBBFK6b4kLfj+0si6i59StrMj8WCoQsWmnsk7EcJq/kBq60x/iSTn8ViBt2TQCfpOi
	 0ZJ00nVyRB7j2lu5ns1aC1fMNc83LiT7O1Mh9r/R+kq2TPkuf8psmdvQltClE3aYvdJwh
	 DABJ14nc8Ow5Lbyatk2YbLeqH6BEF8YevAwU2x2/uLR/2vzIpjD//gtPu01LUDYQ2r1rO
	 jXQzmFHHmckK7nnqnPUytu51Uodg7pOc7cbS55bkEDU57YywylpnJWqp1HupWz99M3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 206F71F01562;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561199;
	bh=AKBRZhEFr+5HSEkuhF02qg7htvCkUxnnH+g2oI/BQf8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fNt2EGCI8MxU0BhmlSkaeBXWtfomWUtI3rfnGV36WJgcQdRJ77FkG72l34GVj4aO+
	 OoRSY+SWDKv9RulQ098VhapW23C0Iu/Dfrye9oP9aGuTApxw2r6Kp5LbhFlJKaV8gN
	 euBGySIxu3HPZ+9GlZCOg3XIGTrk2M6VJTxhix24Pir0TIAlMsNjewSgMBDnH0gR8V
	 DVIg3Fug6c4bGMZJN9obUOhNBynlpdwcbzk67zlwu91TOD7xAKlWIJXLy++zY52TWn
	 xROjBd+tNg+u7j65ioA2U4PgTKJl6CjgCGUsb5RRbcU5XssUjEM/vCGILrVpwJbjHk
	 df/f4Kx20WsTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F18E4587F3;
	Tue, 29 Dec 2026 16:19:23 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:38 +0200
Subject: [PATCH RFC v2 42/55] mfd: qcom-spmi-pmic: Describe PM8916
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-42-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2740;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3sZdV7lL4dMclCbnXriSYcFrExOJRn0le2mproFXxv8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91gI0RwvgAsaUmi3bEn08+Et2EKooB6RvxUT
 cNROO5sRlCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdYAAKCRCLPIo+Aiko
 1VjBB/9J8peVT3LNdx4q7lX0hDfJOEx/QZl99Pl2RT6qFkDGAq9q70ZSlmPxRHcTQ3En2cGhOMq
 ttDGvsqt0uxcExDsdlLw5+5J7zRbPedwh8n6/0U1zsU7+uMHghiWoLzq0zB6ImHi93WFVoqHrHq
 gteXAQAYKP2Tx9lVfGy1oqLONItfbF4jqeedDjxInDP0GgxatkCqN+5nCbjc9ujnGMvv0VTBCK8
 KMhe8R/rqKqeH2A3t5X3Fmo2ZZ5rlT3aLbPEn0lzNDEffD7sxqL4f6UshyE0e6N8fT2X9rK1+sI
 Ddg52lTLdqrZqSI3vNsE+MO+D0+2L2LvugucdctqF3VNA1Ck
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

PM8916 is only supported if each of its functions has a device node, with
register offsets and interrupts being listed in the device tree.

Describe the functions of PM8916, so that they can be created for the
PMIC described by a single device node. The GPIOs and the MPPs are
provided by a single pin controller, which is given the register ranges
of both blocks. The RTC and the watchdog need no board data, so register
them unless they are disabled in the device tree. Charger, BMS, USB
detection and vibrator are not supported yet, boards using them have to
stay with the existing description.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 39 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index d18ebd0b9c51..92f5121634c4 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -258,6 +258,43 @@ static const struct pmic_spmi_cell pm8150l_cells[] = {
 	PMIC_CELL_LPG("pm8150l-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8916_cells[] = {
+	{
+		.name = "pm8916-gpio-mpp",
+		.prop = "gpio-controller",
+		.reg = { 0xc000, 0xa000 },
+	},
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_PON("pm8916-pon"),
+	PMIC_CELL_PWRKEY,
+	PMIC_CELL_RESIN,
+	PMIC_CELL_RTC(IRQ_TYPE_EDGE_RISING),
+	{
+		.name = "pm8916-wdt",
+		.node = "watchdog",
+		.optional = true,
+		.reg = { 0x800 },
+		PMIC_IRQS(PMIC_IRQ(0x8, 6, IRQ_TYPE_EDGE_RISING)),
+	}, {
+		.name = "qcom-spmi-vadc",
+		.node = "adc",
+		.reg = { 0x3100 },
+		PMIC_IRQS(PMIC_IRQ(0x31, 0, IRQ_TYPE_EDGE_RISING)),
+	},
+	PMIC_CELL_LPG("pm8916-pwm"),
+	{
+		.name = "pm8916-wcd-analog-codec",
+		.node = "audio-codec",
+		.usid = 1,
+		.reg = { 0xf000, 0xf100 },
+		PMIC_IRQS(
+			PMIC_IRQ_NAMED("mbhc_but_rel_det", 0xf0, 4, IRQ_TYPE_NONE),
+			PMIC_IRQ_NAMED("mbhc_but_press_det", 0xf0, 5, IRQ_TYPE_NONE),
+			PMIC_IRQ_NAMED("mbhc_switch_int", 0xf0, 7, IRQ_TYPE_NONE),
+		),
+	},
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -284,7 +321,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8901", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8909", .data = N_USIDS(2) },
-	{ .compatible = "qcom,pm8916", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8916", .data = PMIC_CELLS(2, pm8916_cells) },
 	{ .compatible = "qcom,pm8937", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8941", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8950", .data = N_USIDS(2) },

-- 
2.47.3


