Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343794;
	b=J9YAv6VYSmrLmhGCBwyEvuxGR8pt3HmtLh4K+U0nQeHB8iM+suLlsd424NZR7A204E0j
	 1faSTs0Jk4bVahhH+8h/8lvbR/mUr0MKZ8ik8Y4/t5xUeHMsfFb7NGYEXKsurTB20gB0i
	 z74nPDjhJOWq1bVOsIwI2Of4ybN152avN/p7bwotV8LCv2vP2eAK2NSKwVOqDBX80OeaU
	 OwjuuLDQmMefqlPW3PPYqTRUCBjQPx57R9Ji1YiKOKVywNhSX8r0mfVB5wkHH1kvHBxZR
	 fovImu8GPPZgE1jO1DJvqGbyDBHSBRstMvS8wRoiuJgUicK9r0QxySUcPVcrevDgRyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343794;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KcgmBz4Cd9PAt2Kh+d/srba067IHxVcFpqOh7yO0zu0=;
	b=4jtlq09W/quLf0nc9waYeVNPuJH0cd9+7VFpjTGZLsZUy2Slsn9G7NWJMIA4x3BoNhRS
	 LdUVnTVr4EXR/1m4P1oO0SHai7/gNuezOdWabtqLfaqSTtKLnzMlJ6JDop943gOPi8v0r
	 FG+4GmnAmQr7D00pxE5+eXvIxiX/Fsnh6Y9xszyvttMA0NdDkH9Mx4WyuNVNCsCqCWpX/
	 5SnrQeOQWsc42+f0g08FJllsFJOfcO/1hMuG+wFhWiCidzeMHL9F9Rtkboy/vrWc55vNj
	 J7xlht38CeejmJIih5161MSUoUrE5cv+8YaNHiPYXzhKVfCo7Clw37Y92u5XTRZ/91A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E/bYVWW3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0808606A6A2;
	Sun, 27 Dec 2026 03:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E/bYVWW3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343793;
	b=xsuicWQrHQ4I43wHeJ0srVcMLJ1xfLKuCZitFYTeNWgbY+lvBhXnx3I/jnbmBdHMmC5z
	 m3cKrBilawOWSc35Jin8J8cN+Q8QJpSzKUh36LqmDW2MRDWcHzOWs6RFV/pDRd7POBzaU
	 WtDZLTddpP0l0lrN6dbpbywgQoKu8qT1e57ygyijArvAFY/FZiWKtt1KiuWi1y9CAUSbp
	 mz+dDEa6poDsuSdV0Aa5OzfH5fMzECgMNAU89AGFTK3HlB/9eNQ2jd9cUQ68KWPsgswx2
	 mlqFWnQu7brwMqfvqGjFN+T4A2S3nGAmo6efQ6GjWpiaPKzr//35cmykptRgUyMY90Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343793;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KcgmBz4Cd9PAt2Kh+d/srba067IHxVcFpqOh7yO0zu0=;
	b=m1o7gxZt/TN/nmEHfJRrgJsIA1GhkObVUKKB96XnVCNpEriYj/zttB9Hw07bgsdtb2Gv
	 0wUpHg8ypmDXw7QDSlrJTX7VciDVTccB9F3fWEZLaoYpTpqf/7qSBODaueAzMssSr/CVy
	 h8TCcGaLKZw0d77g4bDqdlWYVh5SsjGg0mu/ERkl/Hvuu5njFhw9o7bdaNZKt4K3JgVWB
	 nDqD95yKarYoEB9OyPeXUAO0lNi4VNU+nAWgWQfZZ7Oywfc+EVH0mBaU8jnwXheGRiSQs
	 Icp8Z2uR7TySzpK5+rtGDaf7wc2LM0Q0jXT5fLxoZAIsME7r+FsA3qiAviWEbwO37YA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5CD801F00AE8;
	Sun, 27 Dec 2026 03:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343793;
	bh=KcgmBz4Cd9PAt2Kh+d/srba067IHxVcFpqOh7yO0zu0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=E/bYVWW3iD9lb/aWljbjNaoPbW1uvjpQpiIbt2IbesHp0yvXCqOdoEV4OFQkKFXSX
	 UcDXUf1Mq8FO0jlvybwppvpwq6OFp3GZwQekeLeb0xkKTH5R54HwJsbIHciMSmvbi0
	 4jVwb81h/asn1ScRmffOrOgzTiQjf7rNXXxx1pNESBgphpadh6HtTT9EqQAVTqBjuy
	 IRRdPZeNyuWxXgKm0MN3f5kMMeGMn6Fd4s9WEgZ/Qux7xYqlHODeLXrnKqcSGRh6FU
	 yVqaXuIZknFWqIncNOdF8e1hCRh5sMArSSWrjjNWCw3/veHA40BUCGGKXW1Xzx9OtH
	 Gy6qe+xV6Z49g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7E0BD57F6D;
	Sun, 27 Dec 2026 03:56:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:33 +0200
Subject: [PATCH RFC 29/48] ASoC: codecs: msm8916-wcd-analog: Support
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-29-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1927;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=RHVc5qelceudGsipvJagGWTqDgYIeymBeluzmtRSDc0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw3SF7jpNACdcsPzd9sFaa67JGvfBno5T1Ih
 jYoEiST632JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMNwAKCRCLPIo+Aiko
 1UMJCACdb1Mw7vLHlY79+ephiYNIHsgLDBoHZZ0z0ht2Ak2pejriRbr7vXkmdhUcALRDn0suo0D
 YkDNZcNhMfFm2V0Y0bpWbWVM0T8rgOggObzDeiHMWrTlvStSX2ceMCaSgSeASj16s76mNAbPiF2
 2hkjrCge2yAUYw6tB1vgwSIbobolXb6DgQbUiQ5VqBOSaqv30YOxOmlDqKnBvybYzZ9eWf2k3Pv
 oMZVwlHV7OcEQH4zRCNPBEmJiX/75au7Qf3gRrNDL4jkrg/jhF43XW1JAbKTmBFliQ7uRiVb0en
 b4cfe/qsc8Vr0QqaM+dBC96sNwq41HfGJiTWXe/cAnF81/jv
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


