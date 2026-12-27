Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343796;
	b=HJWz3ehgMFbw8J4OqALRb/EjOwkoICP7ypA17Em0bkCC5BLnFjlVkeqWvqmsNdbK1oEY
	 b6N/pWmGZ0xtuSuax/0NBcWSFdr4EWjfkSNXGH54wSi5jtvnVYnUkF5J0pPWmy9Ji2qRR
	 EDEeMgJx+vr6PggkKw77dXnpqalzwAlkHyZzDXfZQc3mWnyh4XNsYGrhMXYa4h4UC2Apv
	 YH+OI1A+8zpQycv9NJqq0NSwMKvy5S5mNKUcuqEmf/LYcj9ChWkoUH0hNioLc/9QHdF/L
	 uxaV2hqZes3kwktCfE+jGgtZOyNcszRcRBV/t8aixqhJ2O+3NrOBEZnWfCTTHQ15atA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343796;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OTBPUNAruDrx/rBexf/pd0JhZKvQ7l+dJitX9VOYAmA=;
	b=UU7VYmpVCPaSO/UPCWfm0sT6yEAha4alfngTIUAoLTT5ON1F+NxzlVy68DZWZNktf+ee
	 HXOn2pZl4ng9xjLNOLhsDZgUL/RlR6iWk6UcK/5jB/jIu1GOmutjjOVPrMytKECTdnWYF
	 EzlvWvaae81oJCtPy8e2oWMDDNFVHk4Bftm8lrNzZBbMIey+M7Xb8J1TBJNmlhvbX4FWf
	 P/t4vS+EP5qusEn6w1AhxVbdiv6SQm227drm6YQuy7noA0q9iM8Squv7cynQ1T8Cufv2x
	 4TfWwedRV4D1N/dhDUoN6iMJow7GiAy1f4Q9Esc7a7860rPGD+20pLHkYoYeei4Zvvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nVK/ZhDR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E3160768D5;
	Sun, 27 Dec 2026 03:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVK/ZhDR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343795;
	b=3oYBz8PnomHaTZWWFjmPUgYlJruBUxVtr3lYly2fI5ooNyDCE2hHw3S6AeDnVeWkNtEw
	 ZuOepXsCikaD1SliIxZxCv/3PIM8Jm7b8sszsL2aypGvaRZ/zr3vGX/XIafu2ZUB1WHrS
	 dbL0TCaWb8CYqgigmivzOLApScoaAV9BjtS8s0ggW7m/Jmhv6nc29wcWvTAtGH+4Ctvqy
	 dKQ1CDwUgbr/PNjdgBxP4Gu0fQ2HrZ/ltdvo3XbvIc2TCAcuQqeyPd9sewmp0uMu1PiJ9
	 QAwlEgDwY9XHdSOkzMv/Nti50o9UBLyRTNTsAn1Otlmkny09K810UmO8/8X5NoGpSPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OTBPUNAruDrx/rBexf/pd0JhZKvQ7l+dJitX9VOYAmA=;
	b=mOCcL6flAtBn2w1sai/SWXgg+3sKw+8gt6YIeHvgifRWSZi3vEtWOYHV268zasdHYvLr
	 3Yqg8iuEzyNpPodlonyyB6Ai4gcmHer0v6vBH+UULJkxarodQ15eHRkIJm55jFfPPIzSX
	 VwyUAbddqrLrtmTRAR2ADwh8/YqeQBL1eHsz77cc6Es3R8R/L300JpmsFIbK0G5+MALpB
	 XjYZHDAWuDP5EC2MJD/2W/cvGzmCqRMHfghcp9s3Nx0EgunjWXw6BrykPRObQuxLrdoLe
	 gfbczzRUyy9I7b/pJppdSNZHZbz8NkApGKa4AxApuTRVpm5wonLpSwQXPnZ/mu877yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A5061F00AF8;
	Sun, 27 Dec 2026 03:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343795;
	bh=OTBPUNAruDrx/rBexf/pd0JhZKvQ7l+dJitX9VOYAmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nVK/ZhDR4/xc6gWww2/kmA+dBEMn8/GAz0xsXyq7ii4/MnnKrxriGeyus3np339AE
	 +G8UPG8qCwjhr2tTqYZ5RghcLzb+OHW/juR6sNFFuxSVd1Y2cdpxOo4d/pvP1vmQvO
	 TQ0PbVZQUHY0rN4rostbczclxrjKfZxPkv/+fSoKhm3r0cM43J5nd9T3ZEv+pca9mE
	 HASxMtP7JI4YOn/N9lS0YCapHRxIeWLQ6x4nk5GMfmJWCkGSI2eDtyY9e8jeL6X04/
	 hMd7zOC0TlbUUdQbVhCoxGoaorn42k9+k9Q/OdZAEpU16Nt/iTdZofUPzrLSxg5GkD
	 RLpD+sziaNpzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A34E57F94;
	Sun, 27 Dec 2026 03:56:09 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:43 +0200
Subject: [PATCH RFC 39/48] mfd: qcom-spmi-pmic: Describe PMK8350 functions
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-39-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2223;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bPiRDpGdM3rxKmtYj+5dcs/jcjaYWACIeQYGo9+3e9k=;
 b=owEBbAGT/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxBtLhwRMPjokG/WEL69rtBBaHEHNACXyMmo
 kTIlzIBP0qJATIEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMQQAKCRCLPIo+Aiko
 1fEAB/ik9pqgEWBDisRvCr2PJmPyPsRYu/ELv77AuUtJTXHvqieOMDfeVYD/X/xPTJyiI5jNSsS
 ULMZ/acBc0t0SNMy6r+C+SSlcJFV1sxcvK6q/DbIPif7TCfj734H2/zJAm/5NvqVjSD9d99yOZW
 2FcJf5rwuRyTOs1du2gqyTxKzBRq9YO8Y5f+VUWOuhNyqW9DHGy4Bv1Rr2zKB86S3ktrAGeEMp0
 E2p6q43sqmqjAfO0Qx69bOdPOoq5OYufoF5jm4dkvm2RBymU6MAWaIK2pg6vez24qhrx85JLq82
 ac0xmpPNvMAH6tNj2KIeqXconAwfgqE1QmKcmxvOvIN7LAk=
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
 drivers/mfd/qcom-spmi-pmic.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index f75af16bd746..50295a64b1f0 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -321,6 +321,38 @@ static const struct pmic_spmi_cell pm8916_cells[] = {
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
+		.node = "adc-tm",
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
 
@@ -363,6 +395,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pmi8994", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmi8998", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pmk8002", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pmk8350", .data = PMIC_CELLS(1, pmk8350_cells) },
 	{ .compatible = "qcom,pmp8074", .data = N_USIDS(2) },
 	{ .compatible = "qcom,smb2351", .data = N_USIDS(2) },
 	{ .compatible = "qcom,spmi-pmic", .data = N_USIDS(1) },

-- 
2.47.3


