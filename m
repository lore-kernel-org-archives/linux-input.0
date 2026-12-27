Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343783;
	b=aAZL0Ev3o6gHolurlzpN0EEnSEtc/C5HJkoOiaQixXMw8RGgc8e26Or0/ntir0nzQPP3
	 5JznL0Yqj9C6z5zhh0quOaz2SSJfRNW2qHM0Xfni0/gWTahMeOvpTWaOIYZUDG53US5kD
	 xt5HhM9Gp7k0PGst/0gKWetvwPLsbqlWlGKCY0zkRRWrVfmsKAh2OLeFp4ObitnnLR/g2
	 fdHNncg7l8lD3DbyBiibEzW5mC62Cneoa2hsQub0un+rvyaaSTB1zMkDonXRQJKaDGSEd
	 ONYonHOP7j/p6eaRASiPWs1gjQe1LzyuF3+gHDEZ8PmoftXkleS9wTbzWMUpAnz03wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343783;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6eV2ZPSi4+k5LhjQhhPo4ir4A8D5qXbMUFa5JTWppM=;
	b=1QMjbIFSlIy2FTB+5HkHvJC6KhUIh4CgcDvFreDfQECAF+UltbaCUxirmOo30PNS+TKE
	 Y0c2BuE+lYbaGhi1NOiRtUfVuL4Z3ZHXEdgcXfQBGQcwPUUkYbFGybtcQvRQ9WQ4iCFsw
	 p1dVBULfyUflLTfkrD2drp90bTtYMcnMXcsXfeYwFuXgVd6HdfFzW9lFr1iVl9YayC1OJ
	 qrcZrSDqDhxW4WRADzmmo9mw6E3677XZ5MFdIj2xCPMSSTDnT2hybMoQSsCvbo8wZBInI
	 aAhVrj1uqQZUR4aMdFE4x8tBmQ+5YJFul2GF7PuDmkEGC4JAahM+NeLEDld7UHULAew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVHvgPv0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27992606D6F4;
	Sun, 27 Dec 2026 03:56:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVHvgPv0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343783;
	b=et1+5C2Eyde20FNWJGHj3B4Ih9fqAEAaTVwpTLkuNmw+HjZmZ4gUYpytJ6CH0zGwRMYr
	 8qq1+VbIThgandPYe7cxu3nl2l5FLQ/qOexX66iD84y77LGsXsb8EQqHpzjar9q3wpao9
	 hM+CajGCCoOO0VuTK28ZuWROuOZQhH1Z86A3SqMsQ7CMfs8wpGPpCPxPZZFBqmQ5pxP8W
	 Mj29AYexK0WVCEijMN4egRfTWVK5Q6cndRmrZzoq0JHBoUwZbjQZnQcb2a9KhOZwnHQml
	 owHtmFvq2Oi4r584Vw3KcRWtkS6km0wXl6h1p06pruKjppIYmbuTXCCT4Iq9FyHstKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343783;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6eV2ZPSi4+k5LhjQhhPo4ir4A8D5qXbMUFa5JTWppM=;
	b=ojE3aap4A/InSrcD/2T/gN26npZav8d/kjKAH8uYgNJr1zDo5nC/RMF9yQT/PMWqb94j
	 Xpg0fbL5mm+MzVlzECJ/dsLdfxZWfDmqjyS1+IvheARJRtwnsxZVV2ovqVfLZ7MhvxjBM
	 Kb5Bjd3grhCE3cSZyVTDxGa3qGcoF35rCfNcHj8OnvHBt7tIlo+EXBg/a6k9lPX/5GLf2
	 MeRGWC7+/6ZbmJ/Bem6SFOeSbPf9UzfagCgxPqOvDEWaVSasNWsAN49sGnWXOq+SPM315
	 EUf1Feyi/xi8O5qji2vrzEwkQXRAfX1HbasjVMe4mK2N3yvIzEq4mS4MJ7mwa7KDYUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4F1CF1F00AEE;
	Sun, 27 Dec 2026 03:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343782;
	bh=k6eV2ZPSi4+k5LhjQhhPo4ir4A8D5qXbMUFa5JTWppM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IVHvgPv04lSU4C0JfmP3ZdCW8SYldiDtdGRpPw6q6mNgomZwAoAjap3CFV8GU+t73
	 s8xTgYFIT8ree5hX2MQq0GD6lNS6VWGJVua1QitllGFmpwwlvozZI8h/wkV9BaQVV1
	 SsfRiW6RDxBGXKscvbcL6Ik4M7GhtHqNLFsA6A8ekKKZa9RhkjNALtSi8A5/rFxq8w
	 Qbv+MyFaa/NxuE8DxSrENf31ti5O+LA3iOOBYQiBuQOcME8s5BglxJGuTMGzl8QSya
	 ZxUoebkn6dh1XDgWRazw1ATvFLDCREfZ3Tixi/PV0Jg2vqNjroQzNXA6yejCgNUzTR
	 0TZh8VpDk8mDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E9CF57F69;
	Sun, 27 Dec 2026 03:56:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:32 +0200
Subject: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2660;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3e9oGBv1dcGS+UHdAKWxHH2Oc2gRKYkTt4aqrGs7y0o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw3lUKPWu1S+cfetpxrL4P72GjCVlAqSd95H
 R4er/meTY6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMNwAKCRCLPIo+Aiko
 1WhHB/4iNNnDg6RFXRwXCO9gxpENiuKXzvXzb8U8kYCdfhGN1RopwDCeuTqen2Wfvw2IQdzstFb
 JSoq7OdNUujVgMEeL9ReoMKBm9MjTGOlUBLkPke2yknPVSfOCqYw+/IUJ4vp+9L7XnTxCOmXHqL
 aOpTFTTU5+Wf/ybrtoTrHsGIve5yMnMHWOFP1X0TKIOWgGtNuyV9YE5UpCN2i/yHkDpC/6VwpbG
 hmfijVj70fVNjhe65HWnHRHT/RwWDnogOwfL6CmT9kAnMycWwfifwZ0+D1rDAt3NrgJEFbmGYQH
 znmvy4hCLgU4yx6lvTcvKTJOeXzfr0f8GyiremxkzMhwGlDF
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
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae637..7ca2d5fecaf2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -14,6 +14,8 @@
 
 #include <drm/bridge/aux-bridge.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #include "qcom_pmic_typec.h"
 #include "qcom_pmic_typec_pdphy.h"
 #include "qcom_pmic_typec_port.h"
@@ -32,14 +34,13 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm;
 	struct device *dev = &pdev->dev;
-	struct device_node *np = dev->of_node;
 	const struct pmic_typec_resources *res;
 	struct regmap *regmap;
 	struct auxiliary_device *bridge_dev;
 	u32 base;
 	int ret;
 
-	res = of_device_get_match_data(dev);
+	res = platform_get_match_data(pdev);
 	if (!res)
 		return -ENODEV;
 
@@ -56,7 +57,7 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	ret = of_property_read_u32_index(np, "reg", 0, &base);
+	ret = qcom_pmic_get_base(pdev, 0, &base);
 	if (ret)
 		return ret;
 
@@ -66,7 +67,7 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		return ret;
 
 	if (res->pdphy_res) {
-		ret = of_property_read_u32_index(np, "reg", 1, &base);
+		ret = qcom_pmic_get_base(pdev, 1, &base);
 		if (ret)
 			return ret;
 
@@ -151,7 +152,15 @@ static const struct of_device_id qcom_pmic_typec_table[] = {
 };
 MODULE_DEVICE_TABLE(of, qcom_pmic_typec_table);
 
+static const struct platform_device_id qcom_pmic_typec_id_table[] = {
+	{ .name = "pm8150b-typec", .driver_data = (kernel_ulong_t)&pm8150b_typec_res },
+	{ .name = "pmi632-typec", .driver_data = (kernel_ulong_t)&pmi632_typec_res },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, qcom_pmic_typec_id_table);
+
 static struct platform_driver qcom_pmic_typec_driver = {
+	.id_table = qcom_pmic_typec_id_table,
 	.driver = {
 		.name = "qcom,pmic-typec",
 		.of_match_table = qcom_pmic_typec_table,

-- 
2.47.3


