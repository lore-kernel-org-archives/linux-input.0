Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561188;
	b=HBk5IE5AqhfgbGyOeqeC8ROMYMyGzkWPYomUqu98FVdnkrIaWuWfUX1l+GXRbHGPeOqf
	 atq8aLvz1e6n7MrYI+n6bDSP+skwtXhODY31eBDtQdpx30L6RNvbKiyr92SN+sipTFAIH
	 7fLfF1wTQ0N/vC8ZyrwJIOlm0tBASqa4M5ecmVwP+/LQ6JsxTCHgXwp7+53XJEb4YV/PJ
	 h5JD8mBmnuZCvtLPQT5LsjqcawSbWvW3UTIzMLtRuXkIbq7wcGWsgri1ww01IKFuCjEiS
	 KDWppMp4Xq3XbNRgWqG4HlJO5o/3SrZffzw7BqDkVjkh6eU+XgJPVPAtERMbBC+lITQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561188;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fW+LDE07sTP0zBYh5QPpgGOFHA5B5HqXq+Vsk6J02Vo=;
	b=29WPUSnKpKL6lEwSNHOLITIKrsZSREcG7b8TMJ5VnId9b37WGpFDRuYMHFtO5wyqrav8
	 HchXGOxAwHftaBfDYJnNkvbiy5oGoe4mRpacAc+Sy3/Qsz6uvxRZmwNGptpV3Wo6/KQ3X
	 GT2YvD2GWzGtxmeNJJkuvgJAxj8dpEfHVVN9FFaNOh+FMIc6fr436aKIhe2Zm7PSnx4Nm
	 mt57z4QWnpPYuP28Qs0BgLHQ1jjTyCJNnJ929ZYNlMyvVPngUfBnm3d+291DtGDo8hwO0
	 aP5Qket8cH6ijC8ukseFGVNXI9imISYVXsbZtOeCyiHATxk+BJhz/riptuSLBw+xXLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofeSB9OX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53ABF606A51D;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofeSB9OX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561188;
	b=nHanUcYPviAVGRa+DInnmXMtTcvTuQxhCnbv6JqMEgeYxSTR7LrThfYae5zNfcGyRjRL
	 y6YXTFqKodBe/COfTOae3abDx/uLnLR4JNPkm5bZWnPFKJyg+8GWFQ/CNsiGlvCd2Fzpo
	 BSn7ltQI3AwkFVJKyaWCVCJgiuWZuMGvHQZCbZOsZGvjszFMAfQc9YXeP99JT0qTAVRFp
	 obXBBMrGF7UIv8vYpPeLzP+AJ+3mOBduz1s/2YpFmzX7nz7b0wHC8UAK31XYFrtLXJslA
	 poIEZCa5z6xmrrlo5cz/fCwBXgvkRxsNuxqhFSLBADqO+1FldTxYp76nFu8IWTs0EwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561188;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fW+LDE07sTP0zBYh5QPpgGOFHA5B5HqXq+Vsk6J02Vo=;
	b=Qi/qUyYneB0mWd29YRCBVyl3dsLmqusqPAkjXt7SVB0Z6rRzNsbGqle6c8nLivVW0Jmj
	 T44htO5eMHxvhM+7uvc8Cfb9XGuqc+DvDPFuimlaxc41SdP5YZdS6CPAR4tRPSrOvv+Rn
	 aFsYkpRjAch4ovdrkbn76PYynjhtsfthkpsjrZDDU7uu2gucFdwws0vZwYQ3qPByWGodl
	 uVyZjds5HwbkGiaBR1laVOiKJb1CUI5ON8IMeLNGKHq6ixOvhatfEUz45Nei/wrPW51z+
	 Tl3sbsq3XmK22UJMhT4I/Ghgloe9UEyI4Recbzlb+aYmU2NgjQnpj1rC1HlbqOFFfHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9BB2C1F00AF3;
	Tue, 29 Dec 2026 16:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561188;
	bh=fW+LDE07sTP0zBYh5QPpgGOFHA5B5HqXq+Vsk6J02Vo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ofeSB9OXxK4b6rmynxuiB8fBlvC5mROjtHt6O7iTZH1FWLi0rXajmaQouH1UuZU3S
	 fDyv6UndurkdYewtmyzBEOaBZ8p2Bwoao1ZByKwCELJc5jHW8di7tPOds8Ot4WTvAZ
	 qNxDOwixHmkFkbnnndZfuFSCtwVH18ojp4wZP13q3G/ZTXI7Jl2CDitgKwhw7Ft++l
	 neSXagXw7YTuuBiIHMoGTvm5P1cvplKlkqXiP5vlOXfuY2si4J+Xd7fRJfO85amu/N
	 3m9eXwTYr6ZQ/YWHKB14s0Ja2qB0jjS+0zfCptfVsgRjmfsckh6r1+fVbe3uT/Wxjk
	 LIM/lXHDprQFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACAAB587C4;
	Tue, 29 Dec 2026 16:19:20 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:26 +0200
Subject: [PATCH RFC v2 30/55] watchdog: pm8916_wdt: Support devices created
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-30-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2556;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=zCBp2za0/z5c1JO5QC87RHMrRQdQyOTtpTrx+j2hAyk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91J9t1XyUJDfFjjgkAtJrPcVzgAhfmfKyhKe
 IxpeeopLI6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdSQAKCRCLPIo+Aiko
 1bxeB/47RJ3PO1x3LGa5VcPbbiyRW6rDR1miezmlxmo6MMfZdjig0La6vgMJ2nctlM9YOQ521nJ
 M9sURmBFrQQpEJLWtou7G/QEtIYM9VP8FvifeOfjy4FtEMMuxcEAPRYNm2fDy5gvBuSm9gnBcKK
 vAE8fp4SzAJxVWepPcfUS74Gjw4fJHDw9cahZGPOZPFUaHSR9N1vOyp7GZs3Ppk77AfqnHRD/yF
 INHSX/7agBiU+2A8FNrzimocJUr0dms8nipf2WSROg9ieWAz8HdXbRDVQXLYl9L3kwTReHMYhRH
 DQcsGzUwDZ+6X1y+Kw8JstWLouNUPz2kg3Q1V+X5TWOa5JX8
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver expects its device to be a child of the PON one and gets the
register base from the device node of the latter. This prevents it from
being used if the watchdog is instantiated by the PMIC driver, as it is
then a direct child of the PMIC and there is no PON device node.

Use the resources of the device if there are any and add a platform
device ID table, so that the driver can be matched and loaded for such
devices.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/watchdog/pm8916_wdt.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/pm8916_wdt.c b/drivers/watchdog/pm8916_wdt.c
index 16778c67d429..cf13440df0ca 100644
--- a/drivers/watchdog/pm8916_wdt.c
+++ b/drivers/watchdog/pm8916_wdt.c
@@ -9,6 +9,8 @@
 #include <linux/regmap.h>
 #include <linux/watchdog.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #define PON_POFF_REASON1		0x0c
 #define PON_POFF_REASON1_PMIC_WD	BIT(2)
 #define PON_POFF_REASON2		0x0d
@@ -157,14 +159,22 @@ static int pm8916_wdt_probe(struct platform_device *pdev)
 	 * of the pm8916 mfd device. We want access to the pm8916 registers.
 	 * Retrieve regmap from pm8916 (parent->parent) and base address
 	 * from pm8916-pon (pon).
+	 * If the device is created by the pm8916 mfd driver, it is a direct
+	 * child of the latter and has the base address in its resources.
 	 */
-	wdt->regmap = dev_get_regmap(parent->parent, NULL);
+	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
+		wdt->regmap = dev_get_regmap(parent, NULL);
+		err = qcom_pmic_get_base(pdev, 0, &wdt->baseaddr);
+	} else {
+		wdt->regmap = dev_get_regmap(parent->parent, NULL);
+		err = device_property_read_u32(parent, "reg", &wdt->baseaddr);
+	}
+
 	if (!wdt->regmap) {
 		dev_err(dev, "failed to locate regmap\n");
 		return -ENODEV;
 	}
 
-	err = device_property_read_u32(parent, "reg", &wdt->baseaddr);
 	if (err) {
 		dev_err(dev, "failed to get pm8916-pon address\n");
 		return err;
@@ -262,7 +272,14 @@ static const struct of_device_id pm8916_wdt_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8916_wdt_id_table);
 
+static const struct platform_device_id pm8916_wdt_platform_id_table[] = {
+	{ .name = "pm8916-wdt" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8916_wdt_platform_id_table);
+
 static struct platform_driver pm8916_wdt_driver = {
+	.id_table = pm8916_wdt_platform_id_table,
 	.probe = pm8916_wdt_probe,
 	.driver = {
 		.name = "pm8916-wdt",

-- 
2.47.3


