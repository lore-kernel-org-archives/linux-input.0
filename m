Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561185;
	b=gUOkTj+T5g6n/CmVIl9iDTTvhOCyJ1icd2vOcJr5/ihRRXkXkr6TOApjPZcQ4Yl37kov
	 woXQR6I9ROlyb3xAQ9AYihQH682bSXutituAGrbtRkAeBILK9Me7chNKcKNLVNfRlBljm
	 70Ry55LIZkbpvruOgGIaMyz7UF2KDaKfomV/jCSkR9SgXUlbhGPmFNufBHRxyYIdLUFuB
	 p9s3PhUcven6TkDFTmGvkBkpg4E1SOLO5Iej0xCIFacPFteOSshcrI0xewaz20XJk0B6t
	 EtrYoOs3YELRm8C/zYmJs6Eo2cuCuH3gk1EaOozEKGrUW8U/lHDwlB/iG3+Fp4aA9jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561185;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z5Xfe3RXFYE//vjeTjigGqtgInZeoSP2t/bI5LLIePw=;
	b=Aq8nZIxjdsiC8TGrdGcF1cq356nuDSUbKriuQ/Cx9+bI9hcS8QJBv9oA7BGrWkm2umxm
	 WzKdlTkPNqpE/K6i4l4qzqlVGjPsa5qMb2VwOE3SDsc3m5ICRQ5zYu5ebv6UoueSMDT/l
	 cs70UywOEG4rNbNDx0SbtYmp8rJIgD+khNHYniYoLTF+tNdspXoxnyxIFwkWp/IK8bjTu
	 z3SrUBC6V8N6cIGfzk28aVTfE9SxoGxdvyBgmyixje+mdcuQ0hdQErrISxXOqS0sI3jS9
	 bsEuShe1F5K088Q72LQiQXVgv2xv/a3dF0GZqm2gxgA0KRTt/8gsSXW5+rrLZXBf3iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Og51RHLD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CFB6071672;
	Tue, 29 Dec 2026 16:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Og51RHLD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561185;
	b=iSoChTsGBngRRP8bJnddI60MDT+9RwwYN1EAag+RoxcQ/3fKtY6k1WoPvMs4a5eJCt1L
	 Rb9PP0hvag1tRsFz+0XI/M3a8XKll/ZscmXm+FaMTuaG1M/uSC517lWSzamlRHH2MEapo
	 f9RK//gdaT3ERcLujEZcyQDh1owLdjCnwxX5C4pBEEB/3WdRGYtJbGV973th39rO+97RH
	 IfEWoun749+9xN/rP7gqUco32aDrS4kw/T4bTsAqINljCVggyrhIVjIBNVYzORmHf0jpx
	 VGJc3s1O32Eg97QjYlFNqeDleri/z/9k9P7PW9IK/EWFSYk8cLo4beqmbh4+fMWI2Ig==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561185;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z5Xfe3RXFYE//vjeTjigGqtgInZeoSP2t/bI5LLIePw=;
	b=nE6YiD7oTaeN3/hLVlMHbiTFsB6d1Bn1Ln9AOpfXN1ncOVSmmZP/wRevOMnbA09tPEc/
	 S73l3CWpGdHTPYCzx2ohv0Yi4/ePtqmRAJ6wKGdxbux+5G+eJQ8GcbTjT1b2wzDjtmbu8
	 bdC/duOHRhiYS+MUzDz9f9u5MGBLBQKCtIuiEAufkX6jvS0M9U1B3r/Kg/PwQdAUw7Lsn
	 vSq8Ln4neRzTQv8H17ZBABEm1qzk2IKQp+9Bq0JXFRSF0OvId7GMgYMgTyEStpjemgqBX
	 /hhIccQ0MXvs+fKo47dp90Vd1d62BcESvUDX1Ht1EnRVl5EjOsmnw/I2k8UA4nLuFoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3B55D1F00ACA;
	Tue, 29 Dec 2026 16:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561185;
	bh=z5Xfe3RXFYE//vjeTjigGqtgInZeoSP2t/bI5LLIePw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Og51RHLDs1uTMWMkENpTozdsW7tDP8iJ+VYZjYqGCEop51yVVxgi75qXUy3UrXzDP
	 HXC1Ro6qyvQqyutY2EnXfkEIYDJRCL2vbkBabqT0rxqVQkw3LsAcMt0vNH5YvYlRAh
	 SlBY9t30v3rnWNp17k99HLPM/CT/hgz2ooaPpHiN0ogbDIaRllzxRakpgmci60UNjv
	 j7F7ThsUJWTpzeDbSRXLzG2nrjuzU03cJ4bisMyDCwfNKORi+81h1DCYNhTGOI+tCf
	 x1PcVqNxBfsAKcb1yF9wy2PKGZ8AjQ+9WLQPmR4NKPkbW0T/pcGWLR4pKvIhGVTml1
	 eqEN1vAbP3qug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5426A587B3;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:21 +0200
Subject: [PATCH RFC v2 25/55] iio: adc: qcom-spmi-adc5: Support devices
 created by the PMIC driver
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-25-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2587;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5UdIuxNoPtlwedcg7W3Ua15NcTxYA5JORIhATpHVwxg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91BccnvYpJfGML2xxYSEpg61SiGHjHHuc1rH
 Os8KBfLoWeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdQQAKCRCLPIo+Aiko
 1eBjCACZ+KzS7vA0I/7D/qQlbuF7omxttUPcS8gj7WiLoY4fvoZwzehD/M63bkQsJ1GWGT9lsgC
 PsVN/jN1MYtWWQMRHqomzKFIRApnuBv+BlILwu7tBqF3Tffj+wf86YwXwN80ncOHL5RF1KSacWN
 QFadz8EGm3J+Ft91TDF1qo1YfWupzN4ar7dpMrs4Qdrc2qZxSoAnnwbhrlw6T1KedEZoPG+wdDh
 54KArlTqpgAgXvuDkjahfBGs1CXyEhxHvPqBNkmMPEPH/2iB0A9UhyCR9RvC0y66XPa3vpdWdQz
 gJbovL9x/Fzv+ysBTC1TCAMlsfHwm5NhfdlhmwY3dsj+OMaZ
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

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index 24ac84580570..6f6c0d9f76bf 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -19,6 +19,8 @@
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include <dt-bindings/iio/qcom,spmi-vadc.h>
 
 #define ADC5_USR_REVISION1			0x0
@@ -825,6 +827,19 @@ static const struct of_device_id adc5_match_table[] = {
 };
 MODULE_DEVICE_TABLE(of, adc5_match_table);
 
+static const struct platform_device_id adc5_id_table[] = {
+	{
+		.name = "qcom-spmi-adc5",
+		.driver_data = (kernel_ulong_t)&adc5_data_pmic,
+	},
+	{
+		.name = "qcom-spmi-adc7",
+		.driver_data = (kernel_ulong_t)&adc7_data_pmic,
+	},
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, adc5_id_table);
+
 static int adc5_get_fw_data(struct adc5_chip *adc)
 {
 	const struct adc5_channels *adc_chan;
@@ -849,7 +864,7 @@ static int adc5_get_fw_data(struct adc5_chip *adc)
 
 	chan_props = adc->chan_props;
 	iio_chan = adc->iio_chans;
-	adc->data = device_get_match_data(adc->dev);
+	adc->data = platform_get_match_data(to_platform_device(adc->dev));
 	if (!adc->data)
 		adc->data = &adc5_data_pmic;
 
@@ -890,7 +905,7 @@ static int adc5_probe(struct platform_device *pdev)
 	if (!regmap)
 		return -ENODEV;
 
-	ret = device_property_read_u32(dev, "reg", &reg);
+	ret = qcom_pmic_get_base(pdev, 0, &reg);
 	if (ret < 0)
 		return ret;
 
@@ -932,6 +947,7 @@ static int adc5_probe(struct platform_device *pdev)
 }
 
 static struct platform_driver adc5_driver = {
+	.id_table = adc5_id_table,
 	.driver = {
 		.name = "qcom-spmi-adc5",
 		.of_match_table = adc5_match_table,
@@ -940,6 +956,5 @@ static struct platform_driver adc5_driver = {
 };
 module_platform_driver(adc5_driver);
 
-MODULE_ALIAS("platform:qcom-spmi-adc5");
 MODULE_DESCRIPTION("Qualcomm Technologies Inc. PMIC5 ADC driver");
 MODULE_LICENSE("GPL v2");

-- 
2.47.3


