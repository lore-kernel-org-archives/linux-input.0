Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561178;
	b=dN4Xl3TF3gYOPoUFewW9glpx/153CDmbFkqHtzXOVu0Z3ub8LwoTTJlpZcW7L2pBDmFi
	 qQDkkZpZxhfcxNc1tC7zuC/jIycQSfWWYLg3kh5CMQ4xPbNqKcl/Y93WUxWEpKou8zHad
	 EDfHrSgVMIYdhBiiy4JC3Z4wM7yZqoLHhmpD+5dNPZKdLt733bhBUgSR+PExglY/K/uPU
	 OK4JotEFNA2RaglVT+7AQ6r+xjGA4M4lZaEsF2Pt949hTo5ApPGqF7o6af3VvDzqfxMS3
	 lQTjxKrvfAcW8xeBiT0jr/gE/SH11snzONI1ottzM1VOn26NyGMnnBR/6lzUsVPRXZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561178;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PrEMDXrUvlQRQFOlXfotzQSHqqBVS07QaGgw2QltwJY=;
	b=v9P59V1kZ+UmKjbJMtpWlDu/m1DnDgPbTdCIxTw6zAxxVa0erxjzm9C/t1g1E/gWcDR3
	 wN0XdpTbyReq3RaX3HrPZQulg9e7TiwZhPzEY2J2kSuI4p5d/SL4UO8mpkD0OcuveW/PD
	 i9XxGa+QXBX6r0c427scpRNeeBOFV7b3EmzCyJJmShRggIs89Iny3eWMpNNG/SjDPVzqY
	 oxXZoXRHgDQ95noTZcO+Pg/GEKvdqEGsNUjWLkTEfwBqyx+86cEQDBF+9s/1JPHIYdzUb
	 ujBS8WxA0zps1HoHKJS4ItQCjF1ExNU9Qty58QWD4IFZagpN780yx/ZojOsEf4EELCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KX0CUB7b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8F160A261E;
	Tue, 29 Dec 2026 16:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KX0CUB7b
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561178;
	b=c9AHK5pMaKSimovjJ7Oph/zMLQ0KqtBWOLKjIOdLH7HG9vBRq7D57mAgTOn3/2+9XXm9
	 xDEujzGaZnEutR5V6fCZbpZg++JnyWY6h2Wp6bZckFXSYS6g1n7pzTe51Hd5IyX8Xd4Dp
	 R8vFa2DLvpVOh+cTG9M9sDJEg/nSdvQ7imRYVaJQgbN21pmTa9njlZSrIZ8hjXRku16RD
	 7/KUvrETSJSIgdLNtEvPQo5Q3uqjboY6zlcx1mPEvi4BqTK0iDTr6l3UduBSxoLg/0ui0
	 MQzfoy4jhd4mfdZW7P/6Woq9gJ1dzqFAm0xU2sLscB0B+L7JX95dIAseB8VLMz2QP5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PrEMDXrUvlQRQFOlXfotzQSHqqBVS07QaGgw2QltwJY=;
	b=mbJimvoJ7Fn+A+BjDpPnRoc+eIJ08hume0bvGhqHRhVrXjFDTbVC5gSH2y6KnDoK+tU3
	 3IBHWedewNtMRIKIAUsGfZ/jltXJqKqWr1jFAY/AOq4tex9H4/2Nx+biWAO0y8R3dJDOA
	 XofrUfRx1DYWw+D3Ms2GjZeWdR2Rx4XVrpVyS2eVrA0qe9Ryc1dB904UsJyF6Urzgeksy
	 8CFFBOwP83l1MpZzqFJ0PCep4OESTvEqym/ZbrOpS/JAJuOJr4kgR6KPJKC13NzdJjzq0
	 xgJkTfGUhSvm7+cj1YWMwvVwOXa8Va0ivakWfaeL39Lcgt14b9K7vbot3QSJMYDfFSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A8751F00AE8;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561178;
	bh=PrEMDXrUvlQRQFOlXfotzQSHqqBVS07QaGgw2QltwJY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KX0CUB7bXk741wcPl7GAsAAYrm3voGKluHpUwfvHNwt7KQnVngXM5JCrTU9rcaLDN
	 lNCYU07ksO81MzgsoWo3WsY9CLkuGZJdFvBWc5HWIYvG3Lp2XDuLNOpGLk0YfLoc8T
	 r/WMo4obzUxgzgypMUqCx0cIxpWV4DEbE7NmGuAudMGiwnjccPKO6ZzY+cUZXp9H1R
	 t4gMaxVkFv7b48m1UrRSX2TuU2iIThbU2nhogCeT1L+tGN/OjDHy3VQBAF6VlrWVbD
	 1KiAMH/8xmEdozUGIfX8KPoz1djVLnWbHnf2q8Y7KWAlk8VC+z75QFaRgeQaeG+K0e
	 bSUgBklYXPV+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8D2558790;
	Tue, 29 Dec 2026 16:19:16 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:12 +0200
Subject: [PATCH RFC v2 16/55] nvmem: qcom-spmi-sdam: Add a function to
 control the PBS trigger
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-16-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4052;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DNjpOut+CRcSoDRpqk6XZVBDEd3uVxxUau+EFu4n+pQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM901JVTC87oxp2i94Udmjz+1u7PeEuUDAQuTk
 xsCtA+tduiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdNQAKCRCLPIo+Aiko
 1QRDB/9M2t+PfdOwVAuQKAg18EoxpM+Wgczo9fiiAkSZcZKDXzs4i0RNRISWVdryfW1Ev1z8H/g
 fKnmJMREfwU1aT0iQSdr67VYLeWS51ATJWnJqFFdebCWgZ/76btzpVxHD8F0+p56Niy/uTNxFcH
 QNU55WYwpdr2bsZlA9GZ0GArBCZwaGKwr+7L2GNPs9XaGSKP6tjBRfZEjT3vxMROR8h5c7OyQ9i
 6Vt8YRDtdshEQWNBzv82IjeguaBcJ1g9UPUi9B5NmmuJCiu5uxrQabYp1xspZqpDTPy6u/QZ0xz
 J9jWn1wbUkccAnlFHo6+kGtOJd40kOKEqHCK27ebFhTP9r+u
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
 drivers/nvmem/qcom-spmi-sdam.c          | 47 +++++++++++++++++++++++++++++++++
 include/linux/soc/qcom/qcom-spmi-sdam.h | 23 ++++++++++++++++
 2 files changed, 70 insertions(+)

diff --git a/drivers/nvmem/qcom-spmi-sdam.c b/drivers/nvmem/qcom-spmi-sdam.c
index 43ae17a7ce97..2465344faf54 100644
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
 
@@ -158,6 +164,47 @@ static int sdam_paged_write(void *priv, unsigned int offset, void *val, size_t b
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
+	size_t bytes;
+
+	nvmem = nvmem_cell_device(cell, &offset, &bytes);
+	if (IS_ERR(nvmem))
+		return PTR_ERR(nvmem);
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


