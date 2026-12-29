Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561165;
	b=M4UpypRPfGoOH9+Zc/Fazw9jHPLO+QzhMEkiMRuTvToKCdKO/xbufPJD0VYS/cyn2bhS
	 bIeVcO/WS23xr5DGt2/FnNz/8MRMf7hHcdEgsn89kcb15hp9nki03IkhwnOpjoDOLFrMN
	 v0snjBeV6u5wqb0uBXPTsWYa6rvSVNqF548xfaUvX+UWgXguJ5DTTaOs+Y3sIWedsZIUP
	 wl2AKXPZKWFiecNAm6PbbQbVd1n9O+xiMnv4KQFrzGXVNjtQePUzfKzat2Zq8nRd/+ui9
	 f/VBEXIQ5o8yU+Dex7l8GHRWVxBzdUhlcTqivu9R3jiMVZK/2o0qk6WgdBHqPvcYqKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561165;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	b=nbHC10PdcuPW12trfi679+W2mXtKAMNLTt7EgbIAfdVEdZOdA/vPOaNMQ0W8Nb7h0Z4v
	 QUK0ITcuDStyvlG1i78cHGCP48eB8uld+ne7zcRE7Ag3hKB7hhaBgZj36YFD9OHetnFt4
	 bdfgorjLH0h2WVxjZoxYX6Qk3Pm3R0Kc1zNnqchayDhIulHaLae42WZ5DHnxHGDrfSmXn
	 egZPZh13hIeug9kW+eZpPBevJSD/5OFCl3zbjMBKEu4lz3IFC0c1DTkUUVgr/JGkBrXGZ
	 CZc6b/EpGfP72Es6c5PEGXFAMSMgcvGqkz8DTeLioAiaoZZXqhWpc+gfjz4NzaJZX3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD5uGnk1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE2E606A690;
	Tue, 29 Dec 2026 16:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CD5uGnk1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561165;
	b=GG099/IloopZBKOubX1BJPkmds/6EeXiu7DjgNkvnsrpC+CcmKpOioensp0ZM6PyZkEG
	 xcBhzaL2MZPUGQNH/4nwM260TwmkFEFs4bzmLY7Naep0ZNIUqpIioRegntzPyU/jkHYkc
	 qqDTD9YihXLrEfRZv+NOStLE4pMgr+Nbod5B6DhvE7Z1RASVegMQdS2lx6/AbzjYh0FKI
	 blkzb2iP1vMQPtuOwbr7ocFerKHJ3O3gPbUfBw/ZeBTYi7dLE/FVdMwz8DlmKaW1QHaaY
	 DwlrBvZqV6N8k2PU3gZKIPc+ayd0teHK/ga1beSZvUupM4uhhTuAgsO0OGFjnAfZECg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561165;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	b=BckLoihApe80ee/vKg8E/sdiQG1b7OQBRQThw04kJvu07seguiEFlxZpdOigck0V5KZT
	 oFYA4BaypVnV5vVImMH+Qp2pfrmM9uOmfjhs6MZxbT1/M7gnhnC4h9G4UggImzH0mivRF
	 TI1WNwYpPlvCIqC1rhkQEdlr6Xe60vZxwcNJzGKMw4Dosa1HMAFp/teFyPriKRtIgTrTc
	 XGOB6z8JUzPduZj3wYUyL050PKHd4bCiqMAwe4YlGAGQ4SLfnAT3bKL+mljS40vPbDl5s
	 nMOmzezOAiP2xeM/eY++aWdp7L7KGktJkNuMPigIUTWwNSPF3U1Ero1MbmJgo6+wspg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A9A1A1F0154F;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561165;
	bh=UxJNc8ZwfLfAMEGsj+YZnGCiFt2390sBwBsKgKeRXBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CD5uGnk1dpHs5uq2JMxMOUE0mY9ht++KkzjIswbw56eynKaqCE2O8HMvJ4df3o2gK
	 54Uyh5J+IjrM7JoqPC1MHdBKTB0Mbc8WsOgTTQtd4Ui+VpfmMsdwUXbSnjSN75FoLu
	 Jwmrg2FOE5u8vunUDfcBI/b6GffMcABR5esJ8ZuwU6znGqgbTWukswo/giEo/gazGq
	 o+UQ2qMK865koBUkWdDLmsz/DVJTiawAO0A83NA8/tpqAmN/Wmt6BQFin/Y0wQOvm9
	 1gJujbFw5orA6nybxfg3k5K6+Mmlsupw6zZoA4KP5RqyD+R6MOACepREVwxnkCso9T
	 RJ6eCyNxHJy1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F1D8A58785;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:09 +0200
Subject: [PATCH RFC v2 13/55] soc: qcom: spmi-pmic: Add a helper to get the
 base of a function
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-13-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2127;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jVSguLv0JrzjMLtxhVS+se0xgincqLTwpuAYmY8SQls=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90weWTliUELuiZ1R31zRglLPIzd1Tm/0+/HL
 PpeSPRTSviJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdMAAKCRCLPIo+Aiko
 1bqXB/9QV0nD358//ipakpXJVuvQylyGFMTxhCNXf5Skq/+lgWKoVJN3MlspQ3TOMiTtNFJqGRy
 PY42RUAmkAox/cufyY8t5CMFprFSjAg1Guhp2z/kac8dPX8fgIn2/89vb4+9juvTpt7h+9Tdfc/
 ZTjjyLdlmdo8B47/KUFCRvF/gZHquLPv+UHLgmKHmdgqzpw/g5y+F3le2xLs+wmptxJzs3cnYCt
 v0fkSSZdiNdOEKp8wNZEpxGT0q/sD0uGQtJGl6YPW5Nj1HsmjaxQRAUoWOdDgxsmukTGe8NZWhg
 sh2EuqWx0iyP4yazhSRCcmA5H43DtUmPW6Mqn2w4zDpG9cIZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Drivers for the functions of the SPMI PMICs get the register base from
the device node of the function. If the PMIC driver instantiates the
function on its own, the device either has a node with just the board
configuration or shares the node with the PMIC. In the latter case the
reg property is the bus address of the PMIC rather than the address of
the function.

Add a helper which gets the base from the resources of the platform
device, if there are any, and falls back to the device node otherwise.
It depends neither on the bus used by the PMIC nor on the driver which
created the device.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 include/soc/qcom/qcom-spmi-pmic.h | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/include/soc/qcom/qcom-spmi-pmic.h b/include/soc/qcom/qcom-spmi-pmic.h
index 997fa18d70fe..29dc46ccb5de 100644
--- a/include/soc/qcom/qcom-spmi-pmic.h
+++ b/include/soc/qcom/qcom-spmi-pmic.h
@@ -7,6 +7,9 @@
 #define __QCOM_SPMI_PMIC_H__
 
 #include <linux/device.h>
+#include <linux/ioport.h>
+#include <linux/of.h>
+#include <linux/platform_device.h>
 
 #define COMMON_SUBTYPE		0x00
 #define PM8941_SUBTYPE		0x01
@@ -85,4 +88,30 @@ struct qcom_spmi_pmic {
 
 const struct qcom_spmi_pmic *qcom_pmic_get(struct device *dev);
 
+/**
+ * qcom_pmic_get_base() - Get base address of the PMIC function
+ * @pdev: the PMIC function device
+ * @index: index of the register block
+ * @base: returned base address
+ *
+ * Return: 0 on success or a negative error code.
+ */
+static inline int qcom_pmic_get_base(struct platform_device *pdev, unsigned int index,
+				     u32 *base)
+{
+	struct resource *res;
+
+	res = platform_get_resource(pdev, IORESOURCE_REG, index);
+	if (res) {
+		*base = res->start;
+		return 0;
+	}
+
+	/* The reg property is the bus address of the PMIC in such a case */
+	if (dev_of_node_reused(&pdev->dev))
+		return -ENXIO;
+
+	return of_property_read_u32_index(pdev->dev.of_node, "reg", index, base);
+}
+
 #endif /* __QCOM_SPMI_PMIC_H__ */

-- 
2.47.3


