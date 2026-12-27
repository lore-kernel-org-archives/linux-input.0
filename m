Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343776;
	b=lVINElYdZpvFq99hlXi+HWwylIEHJ55b8ZJcwG7ijeIQJGrWOTvWvsli481O8GQL12v3
	 GZNWUiIZDLDa+PYqSNkfUqc/Oem1i2ALOsGP2b8GlBQ2nwBD/9jOKYEMEVO5R19wTlfRj
	 pSRT/6xJiqv8wHGgI3DEo9otIADdAxVGXYXBu6b2tfahuZIaZTjTaptwTSBQgE1VtdrZJ
	 kO8tJmveQoQhwuDNK0ZBG3cvjJ3X/5hSTxQSvIbkvTjGpi/JYD0otA5hdNvSY4BdPkxFP
	 /TIYlSEFmxpsfwFLGIGr7zoxruiLk4AR0ayTPFXUjn6OWk05hQIibkhTPasj1L3aB6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343776;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3nVyVRW+7n6x7/pTDQr+dGcgHk0jpWu43IXF/guapBI=;
	b=fRCoTRanwgTmJGBJ+mp8+uzzrqoRVBKQLZEQoPpaxKblzhiVjXuCagWiW7qPhft35KUZ
	 VH6PIRz3x5ik1tvg1qxztfYCtxjH8IRZwryt6J8LXgubHyWowrcPZJ+zrYZHXaQvOmKv2
	 yddppM7cdBJ/OMZmT/vTfFN3JJFrttxrtvA6c0OPhrdxyLjioIv+WcgQIfFjjoLuH+gZI
	 PcbKaO+ZBIiWEJzRHBi8KN8u5vK4Wl/Z8FHRulYnhMZRr7qXAeKTk53AlXn/B0K3FPVU1
	 fA5vb6EmaLFMS8UA8Heo+j5N5oDQks5OGfhn7wkpwo64Z9wS5nUBopPhQJxg04Pk+Yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIzO19jD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4138460A6F7A;
	Sun, 27 Dec 2026 03:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIzO19jD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343775;
	b=m7nWXmyFDQPRvo1wyICQ20wJPW3hXqGF8T+gzZ9PXOI05oskmGzGq8uhmyuCtNbt5uic
	 4K+AMtTE6FcRwyK1WfNx2cOJ84oLs5/GKd2OVYGI5yxQGQL6AnjT4pupH11zlClw4s2Yt
	 tot9NdH0ht8m26faQDLZwcUuwjaOJtQ39Jq4UcXppu4+xkThnLmphmrDlzxhomgpqNHIe
	 Xfkn/WgAR/SG3213C/O+pf82feO3tzLbyTXNbk35wmN7LvxpjUV8uKxx4IgxLFXhnqZeq
	 ckyEZR624OndwGZewa02FC0EGuoVKiduVmQTqRS+ACG/c27UMtPhepJTXECk8l1VSrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343775;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3nVyVRW+7n6x7/pTDQr+dGcgHk0jpWu43IXF/guapBI=;
	b=RlR8A2QPZ84YT601g387ilWmN7SY3W3GZFD3VlPtTwG2PC+fpsu9UZJwoD2DcP6bjlE3
	 6hts7wYx4CRokhCKe5n0iG1eQ8W8FbowobMnHo8iKNJTVdxQJ8EK6QFdEewH8o+VhbQ49
	 1MkPus6kRmHkNq0sJLeY8bDP0QYmBgg5FJtxQAFqEDxaU/gMdDsKxjKIRDyNw7keaEvwz
	 v0LTSZEkF7TYwF4C1qpDgo691vOdzMBbtuzpe2CKm8GyeD6wgRDsD6JqeNuJSaAcZMFnP
	 9dOPA38oR6Q4Lmgh3Y89l5lSdBTzICxgQ4ykojcy5d8MTCHj0ekvZVbh2AiuWi3wqxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7872F1F00AEF;
	Sun, 27 Dec 2026 03:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343775;
	bh=3nVyVRW+7n6x7/pTDQr+dGcgHk0jpWu43IXF/guapBI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QIzO19jDt8jhLIOVvYxomxMJjgdY4/07zzax+CHMaibYtCTR1c0HWbbc5HzweBD19
	 WUcYxbSs5yOcr/6bQUcakgRNHWtN38zzNEy+2LjTqnc5/zsgPjP32rN/5eXyIKQk7c
	 laOxHk6/D5U1LSJ5m7OvaKX4s3JBOIBEDrNfBSqgT3fvp7nE/CnnQh7PgBemkyvto5
	 4uS8niLDBBgeVMXfkE9/c3JHmTlqE2ukfGGGv8Yj3ldue1YUTn2juYmYxGpQK1oAl/
	 pMvTDisADenX4dFPb4x7uxuddogX+4g4IgFMPI7vcEYr804hNt1ziAB/sdIR7KimUA
	 Gn6ZMsrhg6xTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DE6657F3F;
	Sun, 27 Dec 2026 03:56:03 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:21 +0200
Subject: [PATCH RFC 17/48] pinctrl: qcom: spmi-mpp: Support devices created
 by the PMIC driver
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-17-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2926;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=GDvKB3trmLGy7wiAZvVF/yxF0M4vw4AtrLQVsdfX29o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwsU+qDETmcMPoZB2LXNMt7lVkcjRssydVFq
 0tKTwVmloWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMLAAKCRCLPIo+Aiko
 1ZaxCACVLP7ufdHla6cyDIIVXu/z0/bmAKgM/hICOk1JCghS6pSN9ctKzZcCIV6aokvXoGk7PeD
 qvT98Awc6BhBLGJhjhDmRhVQ57rh5maKbMvSvjNdxioJwH+qc1Prfm5aVSL5Q1bT0KMQA0HUtN9
 r/jPdgXuG5TanfDv9L7tVsBjMCV35T+Je6Rr6+0EmxCmSCn/nd2eVVD39zHcoqzpK5mnRDaafqf
 0LZ8uxXDeejpbnYCvmjTCuujwz3ybGrstieIBGqeyaahnt8Ht9GfFjQ3W43ybN0djekdzg7E6+l
 IvlRgR+w3AqBZc6B7XrGte9hPLWcQfI/imOxh0vPbDdAKK4F
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver depends on the device node of the function for the register
base and the match data. This prevents it from being used if the
function is instantiated by the PMIC driver, as such a function has no
reg or compatible properties.

Use the helpers which support both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

MPPs are described by a subnode of the PMIC in such a case. The PMIC node
itself is an interrupt controller for the PMIC GPIOs, so looking for the
interrupt parent of the MPP node would return the GPIO controller instead
of the SPMI arbiter. Start from the PMIC node instead, the result does not
change for the existing device trees.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 9ad07bb28eeb..24122d101dc3 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -20,6 +20,8 @@
 
 #include <dt-bindings/pinctrl/qcom,pmic-mpp.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "../core.h"
 #include "../pinctrl-utils.h"
 
@@ -863,13 +865,13 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 	int ret, npins, i;
 	u32 reg;
 
-	ret = of_property_read_u32(dev->of_node, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0) {
 		dev_err(dev, "missing base address");
 		return ret;
 	}
 
-	npins = (uintptr_t) device_get_match_data(&pdev->dev);
+	npins = (uintptr_t) platform_get_match_data(pdev);
 
 	BUG_ON(npins > ARRAY_SIZE(pmic_mpp_groups));
 
@@ -933,7 +935,8 @@ static int pmic_mpp_probe(struct platform_device *pdev)
 	if (IS_ERR(state->ctrl))
 		return PTR_ERR(state->ctrl);
 
-	parent_node = of_irq_find_parent(state->dev->of_node);
+	/* The PMIC node can be an interrupt controller itself, skip it */
+	parent_node = of_irq_find_parent(dev->parent->of_node);
 	if (!parent_node)
 		return -ENXIO;
 
@@ -996,7 +999,14 @@ static const struct of_device_id pmic_mpp_of_match[] = {
 
 MODULE_DEVICE_TABLE(of, pmic_mpp_of_match);
 
+static const struct platform_device_id pmic_mpp_id_table[] = {
+	{ .name = "pm8916-mpp", .driver_data = 4 },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pmic_mpp_id_table);
+
 static struct platform_driver pmic_mpp_driver = {
+	.id_table = pmic_mpp_id_table,
 	.driver = {
 		   .name = "qcom-spmi-mpp",
 		   .of_match_table = pmic_mpp_of_match,
@@ -1009,5 +1019,4 @@ module_platform_driver(pmic_mpp_driver);
 
 MODULE_AUTHOR("Ivan T. Ivanov <iivanov@mm-sol.com>");
 MODULE_DESCRIPTION("Qualcomm SPMI PMIC MPP pin control driver");
-MODULE_ALIAS("platform:qcom-spmi-mpp");
 MODULE_LICENSE("GPL v2");

-- 
2.47.3


