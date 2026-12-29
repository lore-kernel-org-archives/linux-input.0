Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561171;
	b=tfke80NA1fdL76tIX0pHOoZYsra0bvxBzMqpIGVVsQZtXUGREEp0QamoygTbFo4Z4EIc
	 ajOyZOmux+3mPNZ+KPPD5YWJ2i0VXh2P/e3RW++vLXSf1+dmfMwpy41GVZ4/eVNG55QsG
	 gDGKL/3HN5xq1xseQU9eHa0fU/TzE/ZoZSh87EirceGMQPSiRXgQl0COzIzYWfC+LMUGR
	 vCJeUri2tF8imFfnCHlA6L4amGM8aov9cbWDPcalJPXobUjhjcfZ0FeqN1vBYuk7l5m7e
	 Vi/Qis0/3hvEBOkCMgRaVOVpihagVytGPw0ayuXwmCqUPECKEZx40JCPFMX5A94S3SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=Rl+dtI4/tmaXqztl8e0anTiTM7nKs7fLmOSKzpNguCmSP7aWdLJTazQI/HBSecgBX63A
	 RXWb+qEO6YWTOiHsW+kngeqR/zNx0RIr++zCXsJUHFmF2kY/T9Mr5QjqBVzgD3ut5LFJN
	 1C4QoWvdccf0k07K+Iof21VaxIuIM0NuyRwzXbRcdlfDIVvw9sHePSMcItSRFTD6XTrKh
	 Fr+dWk9Ja8gqgsFYJfmvEHpuZfTBBnyPTnPWaMmnpER6gv4W/ZMXQmKlQUU5SVlgtffwU
	 ZM9vWx9x7HBE+/x9pn07Xvs3cGzg4psTBsOJONYZmiRgVEzLR+lfFiYxgpKHtu5Pvdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaxrXxFM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FAC606B20F;
	Tue, 29 Dec 2026 16:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaxrXxFM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561171;
	b=TqB4Uhyg1j1hpVvpAw/c8hCFehqdO//p7EdnPXKrG6PNPYr3D/ivwJifsXcxBnBbY5rW
	 8MhBTHrNIzyzlmsXhk+jM3hxyQthvMgmRuhJLSzmNrtW0n5wkLQ1pQzuamYyuoMi55tvB
	 2a1BB5MDaFQPkU/yJT3p1J68WzzmcNOgJeuH2hFM2vExPP+/iPLfRtSSv/rizokXRKrWB
	 /bxwf2k+oGMxQlRBUEoLJMlfi0wgho1MxUeEhCIC5b/a9d/SNMrCb8wuIHJ9mVAQgYxiH
	 hStwd4hhhVV6L/MP6nORTgn2lRUgWQWeDrv4cFkrbRICCjDN9JOSN+/hde6OSs5Oltg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=0GsxevW7BRtN/2AxqBTjsouCc4pOEX4cM9lqHO9IQBXFcqqUNq+K4wP2+9Qy0vZLGtud
	 GkTtvIoF/Q8iGW5PDDPMH9VFuwqM/cXrrur47RfGJ/e8kVh1Y7m7mXWafjVqPKvV1WKOM
	 nHmTVG7fwMP/RHX9DnEfCrnpNzplfCRpMo4TaaHg9Xg2HCHUjPun1iBz7McrkGcvCSH7q
	 rdu/LgQNAuGZHK2MDEsGqo/eBoC+SD0cjHPVTfUKTIJ/QIxn/W/P8wBFvOT3eN2aCEDdn
	 rx0jr9Ne3/7RegVIwSm+WAW8HRWBW00WE+f1BXIVLwvue43FU2bl6q3X+uhUJPG/VdA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 229981F00AE7;
	Tue, 29 Dec 2026 16:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561171;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OaxrXxFMjelz6HDgMEpPKXgvUbdu3LhH5fEj8tZu1H7SC0tk2psYYLU8yi7Oztf4a
	 /S5eoj4N9r0t3pez126Pkc56arUW5WESwa8jTrg/CT2qYVgPt15HfnWtBcuYG7dsuq
	 hESWhUTgfD4u7XRmUl46iNJjp42P6cgqZH2JjBi2uCET7d7uw72DTMbpVq3olCXjRv
	 lUZZPe9AUSpwvXsSOMsJgsncTPRT3T5Qfu6+B8GmgEZumV7+1aLy0MCBXH20vhu7OQ
	 00i4glXXwNnLGIsMSqh2Qc6ebKQlhKVtzO1D51tLylcQZtfRnuZw0FO7vTO6eKeWkH
	 pDyDZIaY69H/g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 707E858797;
	Tue, 29 Dec 2026 16:19:17 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:14 +0200
Subject: [PATCH RFC v2 18/55] soc: qcom: pbs: Find the PBS of the same PMIC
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-18-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wptt51dNNBi1+MBGVkNEZBOO6xVC6IIE29Z/3YCY9rA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM903pmWwrBMrY/WqOxAgzJISzXGoeZqpICmaP
 eFe+TfVRySJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdNwAKCRCLPIo+Aiko
 1bYuB/wM6CQyfDAgqRtzbqWcwTzV2TruOFVBUNcIDBj8yOuqs4cZwO1OYUJ4NNs72xeDFbXqdXZ
 Lm1NczNMj6NOAl8EC2S50EP/Q2qLEQlvimRR96k20C6e6zwGiSStjqwGBdoncRXHSH9e58r3LgU
 yKqSa2AsL8YM5CQAnrbvXM29DNCavSL9waLk2LMMrk71JdZlRtm0EsW8xxwworEPLf6Kcb5/tWN
 RNKWozbqavEywutbW3cRfDtvt2pfeWDqPkqXA0C5SODKdzGHodXXCikNhSogoMHV3d7/FZ/c+Yv
 fJcXhdR8IZwx1vIPxdDHTAUiedYbZkZ2vVblDqNBNtesn1pe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The clients find the PBS using the qcom,pbs phandle. PMICs described by a
single device node have no node for the PBS, since there is nothing in it
which depends on the board, so there is nothing to point the phandle to.

The PBS is always a part of the same PMIC as its client. If the client was
created by the PMIC driver, find the PBS device sharing the node of the
PMIC.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-pbs.c | 38 +++++++++++++++++++++++++++++---------
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/drivers/soc/qcom/qcom-pbs.c b/drivers/soc/qcom/qcom-pbs.c
index 878f1704b148..5e9abf454398 100644
--- a/drivers/soc/qcom/qcom-pbs.c
+++ b/drivers/soc/qcom/qcom-pbs.c
@@ -138,12 +138,37 @@ int qcom_pbs_trigger_event(struct pbs_dev *pbs, u8 bitmap)
 }
 EXPORT_SYMBOL_GPL(qcom_pbs_trigger_event);
 
+static struct platform_driver qcom_pbs_driver;
+
+static struct platform_device *qcom_pbs_find_device(struct device *dev)
+{
+	struct device_node *pbs_dev_node __free(device_node) = of_parse_phandle(dev->of_node,
+										"qcom,pbs", 0);
+	if (pbs_dev_node)
+		return of_find_device_by_node(pbs_dev_node);
+
+	/* Clients created by the PMIC driver use the PBS of the same PMIC */
+	if (!of_property_present(dev->of_node, "compatible")) {
+		struct device_node *pmic_node __free(device_node) = of_get_parent(dev->of_node);
+		struct device *pbs_dev;
+
+		pbs_dev = driver_find_device_by_of_node(&qcom_pbs_driver.driver, pmic_node);
+
+		return pbs_dev ? to_platform_device(pbs_dev) : NULL;
+	}
+
+	dev_err(dev, "Missing qcom,pbs property\n");
+
+	return ERR_PTR(-ENODEV);
+}
+
 /**
  * get_pbs_client_device() - Get the PBS device used by client
  * @dev: Client device
  *
  * This function is used to get the PBS device that is being
- * used by the client.
+ * used by the client. It is either specified by the qcom,pbs property or
+ * is a part of the same PMIC.
  *
  * Return: pbs_dev on success, ERR_PTR on failure
  */
@@ -152,14 +177,9 @@ struct pbs_dev *get_pbs_client_device(struct device *dev)
 	struct platform_device *pdev;
 	struct pbs_dev *pbs;
 
-	struct device_node *pbs_dev_node __free(device_node) = of_parse_phandle(dev->of_node,
-										"qcom,pbs", 0);
-	if (!pbs_dev_node) {
-		dev_err(dev, "Missing qcom,pbs property\n");
-		return ERR_PTR(-ENODEV);
-	}
-
-	pdev = of_find_device_by_node(pbs_dev_node);
+	pdev = qcom_pbs_find_device(dev);
+	if (IS_ERR(pdev))
+		return ERR_CAST(pdev);
 	if (!pdev) {
 		dev_err(dev, "Unable to find PBS dev_node\n");
 		return ERR_PTR(-EPROBE_DEFER);

-- 
2.47.3


