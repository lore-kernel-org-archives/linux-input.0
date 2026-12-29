Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561178;
	b=SX9jwckRFLCkdwDGZeg39S7UANk2n0QxyGo1vTnEWF4fKz14L/oJMLRBkBRJkBwnnDnv
	 Pd3/aGY296ytrJhFQVTYuNpbXBn+gOJI5jmbAhXrdJ6zLk0lvmdts6+MHXOKKt74CuQ0g
	 guCHtc/uEAH8VBcRaHoC3xbVCnR5s6nQUfqg66Bv3O89QOzd4aDiyVPRN7nNwIaC5jjK+
	 FTata9DNtZqWDyZenwWwUTCFaj7w+AulMFtRX5Nr+Ylie8K+bdlwNbmrWxshFaXa4fInd
	 cP9lRnNLZgbEwTu/J/PRJD9eqAdCDGZ/pwzPmUapnAIcfSP+9zpuOoEIHO/ZrjiKpRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561178;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kjxpf+rOXmacyPbBbhSAHLbB6CaPq8kIkKOqBtTrTEo=;
	b=eGhKP96pRN9Hzk/+Yg0sZCcfKyQk4NDLr3Cu5q1oq0Iz+psB58/m7ODKU5dTGIHR+ABk
	 QSIfx/76bZ7pLkECMinIhbS4MGBn/ZlNv1xKIjccu3KvFmfWc871PkALsQFIm4Sig/HdT
	 s28Umeo6CEv0GT6ndqV8P3So8t8SgVNwdQ/9MhUTId5ly5L/FodgU8X5apAcupHuyz82o
	 CbKO/DUZ42HagrM4vlRtepL5FhITgOgewBGeCj8reJp1QmLrMKSoTmZVfVw3Q109OGmmt
	 wqa1isJvdFjkf+S8u0z1DJHAsr66/bE5bwRK6Q6Ad51llW0f6Gnmqj73Yo4Rexh7ixw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bv48WLH7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FA3606D64B;
	Tue, 29 Dec 2026 16:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bv48WLH7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561177;
	b=gXXBgtwBO3JYut9gTwyr2tl1fBMWHfshGldj1T9XXRD92l3/dSqFAuX50W6fxDQ2PPbc
	 JdxmybWkHbSQNEgWW5DyMlmJZ4Yosse7SLtvAQ6IfIWasYYv0O/Ea7maveFXxDSisIxR7
	 aTK8ZLJ1iEXgYom9hOtTBevGIqXt2OaMaDmlDT19hR1DzvBlZkxFR1sekvUoOgrD3gnl9
	 jSRdcGi8kPUrz4ofa4JTSV7Re863c4K0fEkZZukCmWoT5BqUpe7tBNmjMdcjKIzGWWau2
	 cHrki+F6WuXsVdoHn6O8KtfQagAC+EAGagcD4bn/KyG4lW1WObzq+yWk2NCGrujQ+Hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561177;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kjxpf+rOXmacyPbBbhSAHLbB6CaPq8kIkKOqBtTrTEo=;
	b=gYkmEh8DT/Av4ReeCOG5K9K353LYskkFaL1JAdl/HkTEo107Y+a+pxxVDHd7NXBTYW9r
	 x+ppGiLAydTw6aL/bhA3KNUF7j3uVkDAARhFTSQGNYJanbxvragaHFoZ94EQNM9BFG9Z0
	 Z0khUtaA6IqVIwbpeHmSei7M+0m5YjVRjqFUkhq5i9UojTT0k9uFxGZrrupl/uEtSmmyR
	 ITcaPj1o2z2iQSN6BXP/xK1plop9zyX85PjZbmrraRI3K0jGCc1l11d32FLxpBgCAZUfz
	 5Qzej+nyQlF787PtYzZ9UCNnMYlOFeiq//O/pzQVSLvvvat7xoYLmDSv8b6Oyxj8jFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 300591F0181C;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561177;
	bh=kjxpf+rOXmacyPbBbhSAHLbB6CaPq8kIkKOqBtTrTEo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Bv48WLH7oXMcb+PkMEb17EOQ16OgZtPlSb6/Ba4N7hv29BkwG7EYc1Y8D5UJ0f7ub
	 bQGWg2nt8BKcAODo7Wzhe24DsS5SUjGqRlACmrki5sylw9E0vRiBHgoRCXJYLOBzoy
	 UwY64wI232SQZL+kHU993c9Amx9tDLw/ThdFP+TZzCfPwdIbPng/PZOsiXuxqsC/ya
	 8nUbWhQDbM0VDv8YKynd43oZnHHo4pgRNO8sc4/vIjln8nWp8JB/cFNCSlzJHpCEPt
	 KXiC/2Nj7oUSeqpXiWI+Vf8O6I63R5n8VH6562hEoDRwWPDEjRETyhUQJqaqgwumzP
	 1xHZ6meNPHPUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6975C5877D;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:07 +0200
Subject: [PATCH RFC v2 11/55] driver core: platform: Do not report an OF
 modalias for configuration nodes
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-11-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3515;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lGWd+K0kNftLbaPte85672/9/bQAnPmARQ2NqEOZ2gw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90t4FHmqBPb+49k+tbnsDN4oUf7v3PJZLq/A
 WeywdXxP4mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdLQAKCRCLPIo+Aiko
 1Rk1B/9izN5IJX9eyflRFQniNYzkkQFScsvKEumJgNZTOS71oZRKc/+3K/0Q0jMgvqVTcuz18mS
 dDXbdOtz+gSNPI/b/M4hMbrCFN3IKyDMvqXr9YSTNmQMZVIV1NQaGjeAII9JmwV6yHyu+daBVAe
 xwHOw9/1u1KcEJZ+1qDmZbQCyRB+8+3RySM2xx5nDl4t1TFLfEzx8lQ33e6T1DnjBULUmKQ7UI+
 ssUoq+Vzvmx6WieWfroU0ID460q46bAPuLkxL6EmIuasAJ4hVvkSWC/fq9+uXzHW+DlgiuMtWM4
 AdrmZ3kncpO0w70kxmOjOI0Yerf5+Ua5fUAT93L9OCfXPPAK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Modules are not loaded automatically for platform devices which are
created by the parent driver, but use a device tree subnode without a
compatible for their configuration. For example, the Qualcomm SPMI PMIC
driver is going to create the ADC, RTC, PWM and Type-C devices in this
way. If their drivers are built as modules, udev never loads them and the
devices stay unbound.

Such devices are matched by the platform device ID, so they need the
"platform:<name>" modalias. However, platform_uevent() and modalias_show()
report it only if the OF code returns -ENODEV, which it doesn't do for a
device with its own of_node. Without a compatible the resulting modalias
consists only of the node name and an empty type, "of:NadcT(null)", which
no module can match.

Skip the OF modalias for the devices registered by
platform_device_register_full() with a node which has neither compatible
nor device_type. The check can't be done in the OF code for all devices:
the devices created by the OF code itself from such nodes, like the AMBA
devices on SPARC LEON, are matched by the node name, and other buses
return the OF modalias without a fallback.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/base/platform.c         | 19 +++++++++++++------
 include/linux/platform_device.h |  3 +++
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 8096b1e6cf29..7e78defd94f4 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -961,6 +961,9 @@ struct platform_device *platform_device_register_full(const struct platform_devi
 	pdev->dev.parent = pdevinfo->parent;
 	device_set_node(&pdev->dev, fwnode_handle_get(pdevinfo->fwnode));
 	dev_assign_of_node_reused(&pdev->dev, pdevinfo->of_node_reused);
+	pdev->of_node_config = is_of_node(pdevinfo->fwnode) &&
+			       !of_property_present(to_of_node(pdevinfo->fwnode), "compatible") &&
+			       !of_node_get_device_type(to_of_node(pdevinfo->fwnode));
 
 	if (pdevinfo->dma_mask) {
 		pdev->platform_dma_mask = pdevinfo->dma_mask;
@@ -1425,9 +1428,11 @@ static ssize_t modalias_show(struct device *dev,
 	struct platform_device *pdev = to_platform_device(dev);
 	int len;
 
-	len = of_device_modalias(dev, buf, PAGE_SIZE);
-	if (len != -ENODEV)
-		return len;
+	if (!pdev->of_node_config) {
+		len = of_device_modalias(dev, buf, PAGE_SIZE);
+		if (len != -ENODEV)
+			return len;
+	}
 
 	len = acpi_device_modalias(dev, buf, PAGE_SIZE - 1);
 	if (len != -ENODEV)
@@ -1513,9 +1518,11 @@ static int platform_uevent(const struct device *dev, struct kobj_uevent_env *env
 	int rc;
 
 	/* Some devices have extra OF data and an OF-style MODALIAS */
-	rc = of_device_uevent_modalias(dev, env);
-	if (rc != -ENODEV)
-		return rc;
+	if (!pdev->of_node_config) {
+		rc = of_device_uevent_modalias(dev, env);
+		if (rc != -ENODEV)
+			return rc;
+	}
 
 	rc = acpi_device_uevent_modalias(dev, env);
 	if (rc != -ENODEV)
diff --git a/include/linux/platform_device.h b/include/linux/platform_device.h
index 426148768b38..36854c42b9ce 100644
--- a/include/linux/platform_device.h
+++ b/include/linux/platform_device.h
@@ -34,6 +34,9 @@ struct platform_device {
 
 	const struct platform_device_id	*id_entry;
 
+	/* The OF node only configures the device and can't be used to match it */
+	bool		of_node_config;
+
 	/* MFD cell pointer */
 	struct mfd_cell *mfd_cell;
 

-- 
2.47.3


