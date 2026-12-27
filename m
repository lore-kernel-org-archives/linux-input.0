Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343775;
	b=osjGUFL+Ge17l9Z2iMG+pnmyL2cHALJSo4c1b21uK34MZPbgLBCQ6OZMtdSPtQFvOgXo
	 zl1KnF1QKsqNJ9m5qoZ4gg6DW9n0Agqk9VxghO/BtA0h5RbHR9L3e9MJAmP6JoIqiEg/s
	 q3W0TFwSXx5qPYORwOjS3q2TYPP/sNrybXNCZbXtB23Lmi+iFWS77xsF05YLUPAsnlXhp
	 2caTpHdE2H0x+0lcjmGCMWpS4g6HSotP7VLYN227J+LzvUhOs82qPAfUSRxk59cjydSfi
	 gfjN5BSbRCWqiVSVjQZixzb04/rvEhshttwmFFBw6BJe9RD8ULEkDpQIg/MMYMH8hkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343775;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ib0IsREJSdheQ8fcwqehOaB/ky+9KqsQtApSuRxDMjk=;
	b=f9GOEr0CaWf/DfWSJyDIXg24DPf1GibVd8e6acmTO5qgzrdB2wegIzIAjFzezp4G0/cS
	 WdJWAkhX0d5qm0b7mUblcRsEUbgluOdekls0gsP1vUEa6HJ9kX/f+TWA4cglPSDj6L2+o
	 wrwQ9YLkxwAPk1G/2FsTSFSayKlkgIgBRAQdIFclt97ChaArXY1Jm3LN4z3q9XhnBHtPL
	 6D+0N6XbCkCrD0NmRzpOVjI6ZFJz4CW5nzXj4Aj4f2RiaLCHPTBhzQpCn2sZVXLTEokG/
	 B+RD69DsYJKWyReUPVdI+fU8U/an6GcgkI9miYp/lltTcTCo0ZS8gKepMXSkMWYErkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOQXr0qm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F2660A6F64;
	Sun, 27 Dec 2026 03:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOQXr0qm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343775;
	b=1q/Rl8DyEKU01c1QLPoZWBuXUDq9LkuddwyA8nFiX8xm8kcFo8G2Ni06LrHtcpkbD4bk
	 WyPjD17biTcxq+24h9QIWXwqoGIrFlwNEc1KQV5//7Lto0I6frgs5Lys03HkNUZ8mLUSd
	 tljf4MK5imdOKjBN3LAeaT0s2dQfAynvCSb5hXRvA4hVa86znDrMfqcQVr6qWFbbxVcvg
	 zQxSIMEkeAhT2cpjRYitixmMeJiGZ7X/oNUguQ/HjyeIQo21/bvQMTVQmQDyTDYTgBCZf
	 JIxEpJRuaWzFYllydMR//vrlIwcsnMc2CFQlkKRaP5R7lFK6PYcew/+xGtTauM7+vsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ib0IsREJSdheQ8fcwqehOaB/ky+9KqsQtApSuRxDMjk=;
	b=1CmKeEBeR6LFLMI3RpRMJeI+WB9DCcAs551z16pb3ivLmyWDNukBuQ/g4WcIGaTFuEC3
	 1MjEv5snFFV6GiB7FCNFTlum51iWGxtWoFcg86QkXNWO4KYM3DF+v5+p9jfTvXCVEEWF8
	 SKoaDxBEQq4OOJbkwUl+xeLp10JGURuIy4cX15pT6fVB7KWzmYRUgCzVjvs+NAy4kYi1a
	 ekfknCngWXPsFf3jrgLJd2a9S++cykIqgOTjgR8qVGtRQkWtpKPsnTgOdwUXn4eS5ebhN
	 qpm9n8pj6ARG2ebH1TksAXuZMYwkkfAGK2mdJKenrKnKRBJbYUq2Va2gdB5jxhbXceA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A5321F00AF6;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343775;
	bh=Ib0IsREJSdheQ8fcwqehOaB/ky+9KqsQtApSuRxDMjk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aOQXr0qmdDQQz89HiqPqAedgLCMT6OT/W6NGGGZIHdym8f9Bxw19SJGsFkpw9KShV
	 Fgn13iYt1QasjUu9qc2v61dupJzPtp6a76PLWh2qJVlwWkLcAX5q3j1xzCivk/FrFl
	 e4LpFbuLQkk/NNB6DXWzPmgDJyTnuYIQemDVaU2xsW+GeaUs7ETKfK0cwWdP4qzZeH
	 z9sXzpTfAV/4OiLtnyDBNup+PbU6UwD3BRpsC2WpBz9ne5hiSlst2TBwjDgoGmpA9D
	 M2N/t+oiu4J7EXH2FdGBD7RH2roP5Jh/Ql9mEQmiUnAN5GiwEi/ix3im/0ub4OcupU
	 dL9ZT2G4PUYfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99DA757F29;
	Sun, 27 Dec 2026 03:56:01 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:15 +0200
Subject: [PATCH RFC 11/48] nvmem: qcom-spmi-sdam: Add a function to control
 the PBS trigger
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-11-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3979;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QdCMMbx50YSC63IkK17mSATI6iK9/HtNUTug0TXw2Tk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwmHsEYc6CHoPQNgICJmPE7ctNX8U5ukqsZX
 d5OQJp9BxSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMJgAKCRCLPIo+Aiko
 1S08CACM6Z52jFZwKLMX76klEpdKx6XqypbM0nnUuxEqT034ZCdGagEQq0MU/cd5SXyspbIv5jc
 sKvsyrxzHEgSBsN/aKTB705Tk/S6vcfX5p7Y88MrOeluDBDC97dO9IQT8ArUet6f/AbFxSvBdnw
 ISfCuUABYf+vuHVqN+osyeAt6tMvM2RmJ5TkxxOHEKv5frbTSc3jPUMMMCpIhseMY3Lv2eStsZZ
 2PPrtq50cZeM4H/GCXHULBqBEBqAOHj7hgjdXD0hktc6C9SOsRBuULOSumxdaSfvrXAaQPYGirW
 ZizOPbnr1MW8EiUAJ00FissZvlMLy3UMzMfqO2uwCNdeDzMW
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Each SDAM module has a pair of registers next to its memory, which start
and stop the PBS sequence using the data from this module. The LPG driver
controls them by writing to the NVMEM device at the offsets of these
registers. They are not a part of the memory and can't be accessed in this
way if the NVMEM device covers just the memory.

Add a function to control the trigger. It takes a cell located in the SDAM
module, so that its users don't have to know how the modules are mapped to
the NVMEM device.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/nvmem/qcom-spmi-sdam.c          | 44 +++++++++++++++++++++++++++++++++
 include/linux/soc/qcom/qcom-spmi-sdam.h | 23 +++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/drivers/nvmem/qcom-spmi-sdam.c b/drivers/nvmem/qcom-spmi-sdam.c
index 21e7f49df229..2113eb5c647c 100644
--- a/drivers/nvmem/qcom-spmi-sdam.c
+++ b/drivers/nvmem/qcom-spmi-sdam.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2017, 2020-2021, The Linux Foundation. All rights reserved.
  */
 
+#include <linux/bits.h>
 #include <linux/device.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
@@ -11,16 +12,21 @@
 #include <linux/nvmem-provider.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
+#include <linux/soc/qcom/qcom-spmi-sdam.h>
 #include <linux/spmi.h>
+#include <linux/srcu.h>
 
 #include <soc/qcom/qcom-spmi-pmic.h>
 
+#include "internals.h"
+
 #define SDAM_MEM_START			0x40
 #define REGISTER_MAP_ID			0x40
 #define REGISTER_MAP_VERSION		0x41
 #define SDAM_SIZE			0x44
 #define SDAM_PBS_TRIG_SET		0xE5
 #define SDAM_PBS_TRIG_CLR		0xE6
+#define SDAM_PBS_TRIG_SW		BIT(0)
 #define SDAM_PERIPH_SIZE		0x100
 #define SDAM_PAGE_SIZE			0x80
 
@@ -158,6 +164,44 @@ static int sdam_paged_write(void *priv, unsigned int offset, void *val, size_t b
 	return regmap_bulk_write(sdam->regmap, sdam_page_to_reg(offset), val, bytes);
 }
 
+/**
+ * qcom_sdam_set_pbs_trigger() - Control the PBS trigger of an SDAM module
+ * @cell: NVMEM cell located in the SDAM module
+ * @enable: true to set the trigger, false to clear it
+ *
+ * Setting the trigger starts the PBS sequence, which uses the data stored in
+ * the SDAM module.
+ *
+ * Return: 0 on success, negative errno on failure
+ */
+int qcom_sdam_set_pbs_trigger(struct nvmem_cell *cell, bool enable)
+{
+	const struct nvmem_operations *ops;
+	struct nvmem_device *nvmem;
+	unsigned int offset, reg;
+	struct sdam_chip *sdam;
+
+	nvmem = nvmem_cell_device(cell, &offset);
+
+	guard(srcu)(&nvmem->srcu);
+	ops = srcu_dereference(nvmem->ops, &nvmem->srcu);
+	if (!ops)
+		return -ENODEV;
+
+	if (ops->reg_write == sdam_paged_write)
+		reg = offset / SDAM_PAGE_SIZE * SDAM_PERIPH_SIZE;
+	else if (ops->reg_write == sdam_write)
+		reg = 0;
+	else
+		return -EINVAL;
+
+	reg += enable ? SDAM_PBS_TRIG_SET : SDAM_PBS_TRIG_CLR;
+	sdam = nvmem->priv;
+
+	return regmap_write(sdam->regmap, reg, SDAM_PBS_TRIG_SW);
+}
+EXPORT_SYMBOL_GPL(qcom_sdam_set_pbs_trigger);
+
 static int sdam_probe(struct platform_device *pdev)
 {
 	const struct sdam_data *data = platform_get_match_data(pdev);
diff --git a/include/linux/soc/qcom/qcom-spmi-sdam.h b/include/linux/soc/qcom/qcom-spmi-sdam.h
new file mode 100644
index 000000000000..5d98180f7172
--- /dev/null
+++ b/include/linux/soc/qcom/qcom-spmi-sdam.h
@@ -0,0 +1,23 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _QCOM_SPMI_SDAM_H
+#define _QCOM_SPMI_SDAM_H
+
+#include <linux/errno.h>
+#include <linux/types.h>
+
+struct nvmem_cell;
+
+#if IS_ENABLED(CONFIG_NVMEM_SPMI_SDAM)
+int qcom_sdam_set_pbs_trigger(struct nvmem_cell *cell, bool enable);
+#else
+static inline int qcom_sdam_set_pbs_trigger(struct nvmem_cell *cell, bool enable)
+{
+	return -ENODEV;
+}
+#endif
+
+#endif

-- 
2.47.3


