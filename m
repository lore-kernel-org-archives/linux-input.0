Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343789;
	b=teU/DWjw2MkxpBRCrnLK7W0pGsJXlRiXgMCUlw0lj5/HwIQYhfSqkYBINpTFKxmLv9NM
	 hjl1xmCVlAS9f/FAsuPEQRW9wYK6v7ZBbWFj1pw6d+RAGFPBXhxIxX+pKZmOty7dV1kAS
	 ZfgasgsB8YVT4K8fA10ZaQGLM798nJ7RKEiCU2irRi4guKbqXcOtmDfrJpkcmCdpztLdR
	 /n4AQDHR/JGZJh6ryOgiZCqySwkh+YuHX7R62oZo1sSfzA9b1mxHH5tT7SEKJWj8zoATW
	 yE4TeHfp9oo8aVwfFmw2ULEeO6ifkWc6Z+rniSKtSCwnDQAXHccZIA7FK5Y25peQnhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343789;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C0JrtNdXTMfliXlXXStpmCKChUK1Xr+2QDwlaiNV0WY=;
	b=Y1PK3yJwQ7tlVqRY4TdHlMsa+TFcEQCVwvBwQJL8ycRWo6u/PhKUN/Yyw7stppQ7E9lk
	 NvllIdyzVld4AXhV3uIic3vMA/kJjGvuWjAIhNeWl3SZoKVMkHwZNL6s63PFbcJtZBbnp
	 l+0CVMq00YQfzc1bff7LunJ8tta8iMzgSRl465JgPP3qgZC/LND6bvNxeqxxVuJ0SB5yD
	 5F4i9rUXDLw4GFhxTeOiY+PdjLplPJGYZzJkl6l4tGoZ48U6UaCC7EWFU4vHOb/KP2Fhn
	 aoTEOgWeIQWl0tGaJzWbZaYtBJHjYllXhq4l2VQfTRkPS+SXda1H/74tFlqH2akTpog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5A0ly3I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B9F60A5BDA;
	Sun, 27 Dec 2026 03:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5A0ly3I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343789;
	b=Ynx7fD7jJ4tzx8sWFL7cI2tQMk9SP24lrBGcIcfu2io5ylU9tiSdQgGg938JX5bjot2t
	 041sNe8ktGBivydljno2RzSiMvo7Q0z26bC7YbXXPYzATsvxKZE0+Z7JEBMTwSOz4ChSZ
	 ZvPDmII4dgBZQl5OpFZg9l6QaTBrzKO+sAvRC5qMjtTLAlOKL7ghIc/ytqV1XNPLdFb5u
	 2kQB6D+eIaqFAujhxInQvQKRui9yrblM26FOcFNoCJYGfuK0SiUijLTmbh1KasHRn+BVr
	 xe1C8DKvGQArIgTBgc2P3n3IhOixCtiI4s4OxuQ1RSbDIRfaWm8iLhEwWmlOuqp3v7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343789;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C0JrtNdXTMfliXlXXStpmCKChUK1Xr+2QDwlaiNV0WY=;
	b=14wDkzRAFybiXdjxWE7HFHvrSGW9G7qyI4q9Sk5CBS2NlNQaQr7RlZcBstFR6yrNBYFc
	 kCTlXb2KUJ0sSzP3szQ41pl37lPBJqPtpUcdqT7H8Vc2wnifqjFZ0r2oR0qGRs8o008Yf
	 dt8hqxPP0F4y4NTxBVoAtGLSyEvAKj6WcKlxxhPJv4ENlKxzgqxs2Pv87E/KBNE4EfDwb
	 LKsillF8pGiBKSeoulX1RUgN9XyWif7dcn3v5OI2N8IOLTzVojRVm4Dx8vXH6p4d7y4gu
	 v2NNW00Q06Mg+QpT/jOYvYOW8QRlW8W+9y6tIdZIr5KAg3uPcrTQ5bZbO+3T2dE3eNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98EF61F01557;
	Sun, 27 Dec 2026 03:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343789;
	bh=C0JrtNdXTMfliXlXXStpmCKChUK1Xr+2QDwlaiNV0WY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E5A0ly3IFnxmtcFrkSY6JfF08idkpEWx/PWWJfr6KuL12UvD8r11BjEI/eBrvZLvM
	 sXzzNSrZnDZenU5qmk0x670aVZXbyXsTNuMOFgDObvO/D4+r0ZyDVIZbVIutJLtL4Z
	 oqQA9sTPItZmdN5AeMZ4YATQgG1FPwEfOZciY5otE3pCl1IyNzx65nfjSCASBxOxS4
	 7E4tisRM/LqOwNH4++czZRXKk69vdZXClUhqjIIRSIyNvgDnKNxZ+wwSc51xr/h+l/
	 OeW0J2n4pxk2YljUH3XVqvnNSeYQLRHPzb9Vk9Ptb9l4sKHs/pPQ6tAMI1CiTo/S+5
	 gcOotvXU9fqng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9DCB57F8C;
	Sun, 27 Dec 2026 03:56:08 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:41 +0200
Subject: [PATCH RFC 37/48] mfd: qcom-spmi-pmic: Describe PM7325 functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-37-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2407;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xDp/LLzvQf+4fyi48IEt6Jprj7MilnoAkTxFVOQQ0j4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw/cBikbgFMz9iB38Iq3X0iHYU+qxMZdMCEO
 isQSxtkleyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMPwAKCRCLPIo+Aiko
 1Vn0B/9Da3v15cjRdoS7af+YS4hAeygBc4W13afncytGwXyHRwZSP2ooED5Sh3WZ/Puj0dgC4SH
 49rBV5dDGbyRbQi12FWfZDv9appsX2PGye8JxPpEeeCeTZuikDWE6whs/FlRNA6RHcfBVhauw92
 B7xunqfIfFsJJYxjXN8HnWujhjZMRSCCLKWvuX9VPiP2kIQ0galCZEBIHE+kr43bUW+ch6pEJIo
 pLq651OeQH2ZSGDFNe/yP9NaNIhi4w8zFLqLgKWEOOdUWnlPsa+0b5lL7uI2YPIE3YmxPS037CV
 poHBW79fyGC5nQMR15u3Ccj2oeHElZQ7E1Qoo1lwM3xKEf9v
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
lack of

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
#address-cells. All existing nodes have it.
---
 drivers/mfd/qcom-spmi-pmic.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index 0d8f1a915ac8..db28d3815a23 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -100,11 +100,21 @@ static DEFINE_MUTEX(pmic_spmi_revid_lock);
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
@@ -221,6 +231,11 @@ static const struct pmic_spmi_cell pm7250b_cells[] = {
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
@@ -311,6 +326,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm660", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm660l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm7250b", .data = PMIC_CELLS(2, pm7250b_cells) },
+	{ .compatible = "qcom,pm7325", .data = PMIC_CELLS(1, pm7325_cells) },
 	{ .compatible = "qcom,pm8004", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8005", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8019", .data = N_USIDS(2) },

-- 
2.47.3


