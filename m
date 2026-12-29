Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561188;
	b=hp5maU7GkpQKXzLUJgAuiJYE1udqkKSDjEDaLXnjmBo/Pzb5dYKrXOLJ4aqwylGWasyG
	 wHpExP0MrQ3a+U20bnwcVa2kWMlI1YdeBdEOH3jvtTL+DwOEJsKidj/I0pRAzGzB6IRmb
	 ZzfU6SZZs77gvAFKOok29MN1iF9x370NZZvUaZg3LXavftEUJ20MKFu79zaWbKKmOs4aq
	 ou4AnGTG63cu12J/vwI2s76oF1OCM28d60YV5AIndAgxg87kAf5TatUYdi59lML70WXgM
	 NWE2hKYbIKjnsWkIv1lZ5yX+8cdVJ2jZOgZnKw6QAUL7s76NheaOMmVP+f843uQ/rNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561188;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iDr8j3aYNPltDmOWoKDKE2mfAoB1VPVxHcOCa2/B2Fg=;
	b=pQUSK+CvEN4tOQL7VADTVaqwd379/fGgpHBHEbYrccHBZaGj92B226BwL/ntJnPmQCbL
	 Veuonxoug/V6dKZsARUIb1AivbF9H/AiV1Ux+DjYDvJ/wXJQsZIB1iL/zcO6aXSb/LB+B
	 3klZsoLxKdqTR4HDoiWxLFDQ0WFVW2dw0nTodifleX2T0Z5kHSDWdNTuw4P+PCb4PjkIK
	 bpQCsdvLuOeH0n13CzVXrg+rwUuYv0PSaq/QZgiVer29sq8Vt01iNdd+mGZ73DGa9SL8f
	 CYg8qHCBpbLX1wTX5qHok1+LfBpr/1bGnHGKbdN4s0YTJgRRRxo2QXMdFWglxRlYlTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kczn7HOY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515DD606A51C;
	Tue, 29 Dec 2026 16:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kczn7HOY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561188;
	b=eowbyo1zuJUxm09wntlxtQjx3YIYr8u0lCu1r8h8JtHm/uLxD6kBu3ueIVYmo7zFmTFp
	 ANloVDiuc+JhPFM8tOtxHbg+CPeiUJn8yiw2QBkPcY2n+y3WNDKyUnvOouitVyq0RhLaw
	 fNulE+R9WxV0cM0Efo1sSxbOTtUL6ihQZW8sqIA0skYsZ0Sq/NI2pYDOYs+nMcOfPf46l
	 cG4m5oYO3QNWta37W5uQhZSbtEW3oOxG2ZZVQRaxgngrMmqXwyo61GkSflmC65sbWepqD
	 trtgZCD9tdysPjxmbWER2rD3F57GUD4hPrIqk4h/rilxvXb8pOID2eBy6VHbGw9ybxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561188;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iDr8j3aYNPltDmOWoKDKE2mfAoB1VPVxHcOCa2/B2Fg=;
	b=Ijufo/O8tSCBx8J06V4rGHmkPht9WECOtLDczYT2WCtBhl3Ums/uJNvtocmxR8UmOgKb
	 BNCsb8CFgxRCJlgk2u3bbTe2oF6n7HhDjuv/znJ1t/8Tt6fEiGRgn0DJALrg1ulqdiaX8
	 y6vQAxJnbM7Cq7bZkn/Eg6+u8XiREXwlcHvUw93HXc3PfYdepD8veneMoyal7kFQNVfLe
	 PvAPWq4GoV8NxrnjfoAZrVvsP49SrJy9NJWMYDqbUgTgox4MN02tJBTyhkIPBbafu3n9H
	 bXDWoca9HJOyTSJkGAh+03X56Vf/z785KUeLgXRbEUswGWvNzoijr67auqS6ru+y3+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFB921F000DA;
	Tue, 29 Dec 2026 16:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561188;
	bh=iDr8j3aYNPltDmOWoKDKE2mfAoB1VPVxHcOCa2/B2Fg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kczn7HOYpuJ4StkFje/+Etx1UWdl2K8vXOle8hgARyxYHcwv/sRgivTgqrwiDKntk
	 KB8hkn0n/Yq2tZ753w4SqqtwSu8p1WUERgn2ogDK9RuEFiWPwzOI9UkmbV4+dzi5IV
	 wCQOTJbdJP+BUsnL8L5w0670Y6gMrbsCmRCDzRnTqF4wKAn1hrSULnbqRwF/f4kiKb
	 +ZzQyDRn0pvb9vRdTK8Nn6t2rCQNbVn9FWEMwPvaqlw2mNvc/Vhgo1gFVZTErMHYA5
	 yq4jaeII9WNvJp8BLW7mpDYK862rylU3gpV0oDnqCmsx7csJMknrxsb3iKJ7eMV9sL
	 k+6ZjXNQ7km5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D203587DB;
	Tue, 29 Dec 2026 16:19:22 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:32 +0200
Subject: [PATCH RFC v2 36/55] ASoC: codecs: msm8916-wcd-analog: Support
 devices created by the PMIC driver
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-36-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1970;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vSleoLz25TceV6GwGNdnFzduLVGKinoqgmHteQissuI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91TEs39my1EirFI3w9ZkOMB+7dHymCbThP65
 LBy4DU/ju2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdUwAKCRCLPIo+Aiko
 1dTjCACNdycZcYxD+JrphTeYpSon3tGdcHeC1qBfkZCBzMO/bDzKPaaqA2K2yrp9Zvu/LR3eO1i
 52uAsQ5qtGF3jRnWCYfAwC0ISVdjd2xkPRXQIKUdSwyttIXeXJWR8fv7Ye8KGEmS7yL7YshoU67
 uDOQSSxUuyPImtYED4w7MVwkNLLNbqcSW5rkTgEegm5pd2hPOWNW0LPReT+/0EwnWX3NrbDDfUK
 leoLDt5CKQvKrdrSg7lclDyXaeBtAnfm1rYv0RCks4J0lg6di9BQGB/dKrE1IW6HbSQ0I50iYik
 dmk2tkSltaOe+UvcqERwrkRN2F5XRR9mSXqsqPIP+UP3+0ND
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver gets the initial register values from the OF match data. This
prevents it from being used if the codec is instantiated by the PMIC
driver, as such a device has no compatible property.

Use the helper which supports both cases and add a platform device ID
table, so that the driver can be matched and loaded for such devices.

Acked-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/msm8916-wcd-analog.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/msm8916-wcd-analog.c b/sound/soc/codecs/msm8916-wcd-analog.c
index b7ce8e9447de..b771f80bea21 100644
--- a/sound/soc/codecs/msm8916-wcd-analog.c
+++ b/sound/soc/codecs/msm8916-wcd-analog.c
@@ -862,7 +862,7 @@ static int pm8916_wcd_analog_probe(struct snd_soc_component *component)
 	snd_soc_component_write(component, CDC_D_PERPH_RESET_CTL4, 0x01);
 	snd_soc_component_write(component, CDC_A_PERPH_RESET_CTL4, 0x01);
 
-	wcd_reg_init_data = of_device_get_match_data(component->dev);
+	wcd_reg_init_data = platform_get_match_data(to_platform_device(component->dev));
 
 	for (reg = 0; reg < wcd_reg_init_data->seq_size; reg++)
 		snd_soc_component_write(component, wcd_reg_init_data->seq[reg].reg,
@@ -1397,7 +1397,14 @@ static const struct of_device_id pm8916_wcd_analog_spmi_match_table[] = {
 
 MODULE_DEVICE_TABLE(of, pm8916_wcd_analog_spmi_match_table);
 
+static const struct platform_device_id pm8916_wcd_analog_spmi_id_table[] = {
+	{ .name = "pm8916-wcd-analog-codec", .driver_data = (kernel_ulong_t)&pm8916_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8916_wcd_analog_spmi_id_table);
+
 static struct platform_driver pm8916_wcd_analog_spmi_driver = {
+	.id_table = pm8916_wcd_analog_spmi_id_table,
 	.driver = {
 		   .name = "qcom,pm8916-wcd-spmi-codec",
 		   .of_match_table = pm8916_wcd_analog_spmi_match_table,

-- 
2.47.3


