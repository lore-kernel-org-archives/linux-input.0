Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343777;
	b=FhY/R+XQAhzxBxHX8iN33+MDzhMHv053Nh5kAFCEBv5mh0x8GbErkmagaweFcT00TTWL
	 AE8e8NZdDV35BuUSXYncXNfUiAKAyc+ZzmE2cTMSAzn4FLpop4Tz3zpJ/Vg+i7AgrQmxo
	 kk6MgIdUKbgP1VH0Nhb9HnB6pnfgN+i0PV6qmZWbz2uBUHw9SYeax3cP5ei7pVTL6uN9i
	 GWNCQ+Gpx8Z+2RLGHIKig5e5tEy/ajuI0mmfvpLtJtaJuEfjbSp3hcbYH0MhTUE72y3X6
	 sMyDZbe6l/A7gsegWsjdRsKtscel76wh/1oS4Y/6+vfS9AkgHKSU243KBDA6ZGOd0jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343777;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=qLAuI+TCxTQhkvn5HaDEmH6X16Qaxi7EpAQXl2EQ8ni2adfzKY03+jILSAIZ2JxUdgYN
	 eeaXIKIWwzxXG/N9zXufgKxVhJHQ+bcntOZJJ0/3aYKNjFh5CXMT6INo3Vq+eNT2SUibY
	 zuw9xUJFBq5gnjOJLK0y4MtM5YdiPj9oY1e6x5+b8P2k0MHuy71BonWwrK9U+KnbaPYYD
	 ZXOLg2tYxe52blF6RjuAZU1tCLIGBfeKI8Hyih0dYPw3M5vRh01MOkKf47BbPL2QTT69E
	 s5rkv/jVXMK5sjTRGGmKnRDsC+t862FC4aIh/FHheCYt+RpdUjocRNXVxUhIb0Vb5BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX7Li5SC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B44D606FCE2;
	Sun, 27 Dec 2026 03:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bX7Li5SC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343777;
	b=grYvXPLXDUWqAj1wbTy7Vp4d+jSEQOvnAGNBCtH5IP7wL6TwJb9c6cwz2HVimXtLo3Xd
	 o+9OiGVc1JAAm5IECu0KaZj/rvTqV32531QZMpMFVB66T0raAIdEf845Wwk3B5DjKwxTu
	 jDr4AaCMpmOK+5RZYZtXR0jaGsC5AaXbeAd+7njjrOuwSRj9b+36pFeaMXsr30xJzSiVk
	 yxHLS59h9YJVllr1TDqbRfnXtuUqgJO8prNQJsnJ1u13TggswTz3jFB/3TgL0EPu8HpO6
	 Q8k81jATYgnm8frxxWbqIPARF3T7nAdy6jmy54iuRjvS015f0NjMLKj8Un6u6H3VRIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343777;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	b=ibCTg5RBEa4GXpZKkYryuONTCaNrl0dBFWiF4x+aMz5DQSXp59ltJn5LMlbyI0ZUsKCe
	 kMhsuhKW8npUC1w1Q04BtF1S5hRMkiLIQ9vaBTKtiVuIXC2Hrd1DCkYocZ/2iTHWmCFaQ
	 8Ly2QWd0gpwDX9PiIDx+ovEzVwqgVQ5pBm9go2jxMh9WfF5LvpoIpp+iY9pKlm16Oa9U/
	 aA38S8S57NWNlg135I7w2tsYvDLHwqMtVJl6NzfEJUafFU+5dbJwlP3BVNX8bcMlHL0DO
	 7ZRhsaqYGFG/Yfz5RyjzRwBXVg4lKOya43elTzPLMsAwuuExkXjBr1RXEi8ict6qPaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE94C1F01553;
	Sun, 27 Dec 2026 03:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343777;
	bh=WQ9D4wqpG9GlhksbTz8cxuU/qHintad8ftigJ5+aq/Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bX7Li5SC2TiCcNAxBB57i5xijqwo5hhEalgAh3glBLSB7TQdgp48a5g9N85b80bR+
	 T1SObK6AgfvHxFtqHaqq15NRi8GhxR0I0Fwm6ge3MPNkgJn9+T6Kl8adeXDGf3mWVJ
	 dtAVBgrbf4UKNNyvdJA+pL8i4hSwSaZ8qcXMrEy4uPObJOvdokNte1HOWvTEp29fhq
	 xWbUWyLQnINZ8InskJ9pUCC6bNp5bGCFNWXiyqnb57pXjtnDGTuIC99ba11yl9JHl1
	 miTHS1gnmMRNo38m4l6pkObxA6fyRKR41f3nlUfG4R62NWQkSvNAndu8URKZVYf1k3
	 4U4jwR16HVURQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2419C57F31;
	Sun, 27 Dec 2026 03:56:02 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:17 +0200
Subject: [PATCH RFC 13/48] soc: qcom: pbs: Find the PBS of the same PMIC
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-13-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wptt51dNNBi1+MBGVkNEZBOO6xVC6IIE29Z/3YCY9rA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwolGl29bgoEPsfGJS6p5w1HowEK8Yk7FZ2F
 fXIbJCrl16JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMKAAKCRCLPIo+Aiko
 1Z02B/0VZf4T+vD6EOFPR1p0cTBa0xKdOSW+gE3+oXjV+XATRu5XD1+nHnyeeqTNfQSs1qNP0Sn
 JWYFoZdVRVX6dmrJXpMICh/8I5EkUv5ld155n4/SdUBi/Jrju3oiD2lxjjxkuZIccvQeuU5A6XM
 KjBIcKy1VnrPWklKK3DDkVCm0eQ09CNpLj1BfaCbdPkY+1YBqJ+14qcyugkPY8bWvzHTnyLcRA4
 9PY8E2rwZ6FwtnIqtnGZIzxAHLjrtWrT7H+vZaTIDh+Y0JwXBp5efXYo38Fir8hLlLbtkIwD3nB
 K1/iLqsndiHjNuWWo8OZqsOqw53P/0JVmPC8W6ovBVFIG7Vz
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


