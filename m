Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343780;
	b=y9lW9K74oI1CxO28RzspYIAuI6z+xNqGUmYgIh++HaAVPpQnf+lWnryRK6oalqBb17Ss
	 qLa1oRYipxDAlXbmCPErK7w7aTmOekBXqYJXOLykkz+zukUXxi8SYx6xS9etsfmKVcYh0
	 vnXgRJ4O27N55Vz4nEC9xyzvgSe2wNti8M4gFn3X8fcsUATOLtZvBreOF3rs6zmydbr2o
	 ekmOeSIKEOutK5QnJTl3swpvv4e0rwaJdIXimDVqnjKO1+I/TkIvW4Xo3hgX+qVOZiheG
	 PI+vphg65KmVFL16YiWMKUZ95JhCJ6Wsyiq7bb5kNSmQR6BfaelrMi/fi1L7qdBjVSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUof6VHcvaE78SlBypUXF7I9/SL+v2FYC0g7TJ1iimM=;
	b=Brqi08QhlFQZyumnc+I34lc2oWMUdxHx2JIZFP2OgdLtkiOkDaWHPuKbGigs+co9K8Gp
	 ecsJ6Bnfw2PWKLEn12CPM88uc5Ich/V1k2Bp7g8wBY282M4w5Z4KT33hnjLNYBCkC3HxU
	 dRLztCX3u+C0FEaSDBcwl5bpTZdwnTwnmrC8aS0N95QJlGnrGrZa22ILyLk2hpiQtURbg
	 pbEJG/GiZP/D35HaTmhCWehQidFBFWLeWoS58gUlHrNLV82vdNMwfiOMyWoUtnqIlViMU
	 A1Th+onTiMnlbNUE++hLAue1wTyZTRcfJ1U0V7anr8cCq6a+Ll1OMltqg+iHFofqe/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0eDYp8A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1461606C189;
	Sun, 27 Dec 2026 03:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0eDYp8A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343779;
	b=wcimJjUUhmx6ucAKAAwqKeFtzQJ+1UIHlVmve2tUtBfI70zH6JSBz5aPzM08I3LQ3znk
	 VzbWqwHKgF5ATD5l9nrWpB8pUFNkDgy3vqvHKpb1ElpMVkxdgcgkdmq8IRJHnJiFnG4Oe
	 IqdbDvmmNwNUd8XxBnC5If4aQjh+GfzusOD5cTz0aOhDPXRDzoD/xOeOu/8WlmPf/f6Gf
	 CLgv8RcUHwIrT/pURE8vt1i89n1K9oIGg8O4FKabTN1kSm3AJ3mcfJeqkwE3Lqucr9msV
	 5C5IjH97GgdCoJomnAl/tninUGgXuepKOSbahRzgwCo8sNJfU+H+E2JDpZoyiDbj6qQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QUof6VHcvaE78SlBypUXF7I9/SL+v2FYC0g7TJ1iimM=;
	b=wNmltksVT1Z3OBKbp7FG5wOI9zOnPy56jZ81XlWcjQ4hNxm2FdKk3YMPH59qxvs6FV0P
	 JF1WGG0fjECwQJkRXzjp/UIWTUwLrAOKONZRGbvlUzbhZ5yKIbHB0FUOi16iRBCZ871WK
	 /VIByS+sbA46837wvVlaQHuW/PhAsxjGwMQNOC0fosSeCXfqd1qZdgkJKNky2MheGi1sW
	 nDZYrgI7rz9USZO2JPD0B+qUNg4arES4spZnrTwNL1iG0HjgjKA5EALvNI33FLYYVWLDH
	 AZvaBp/2YxuW5ooIkblERzi+MQqb7WVNlfF+TeauZ1TsYPiEmSmZF5nexPxLcP2NiqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 72B4B1F0182F;
	Sun, 27 Dec 2026 03:56:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343779;
	bh=QUof6VHcvaE78SlBypUXF7I9/SL+v2FYC0g7TJ1iimM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T0eDYp8A/G8CTuGQ0LDyoNxYLMGC5NHS5Q3XyaEcnU1wzf6bSQYM2TiXfqhZDOfUA
	 PCom7xJJ2+4iMCzSKR2asHw1e29O5epoZnRuLSpszsPM5EfO+9/sKxp7xRwe4a+GiS
	 GdRuQ4WfFmKeq6YykvK5NonqjJDnzmVf1HwiYmqpzNxMolX8BlFvskwrQTWvqhxc/V
	 aq3w4HjCJi9dBgRdp3aRVaTbl6I64SCeEcVJCjROMEFg5IxQV2NTKUkDAzOCHGXJnq
	 DOJ/UsVV4Lmp8Y5PymPPmmQGxESZOmQ+CH724r0yW/0jou06Rn0hQyBamUM2Sk2Miv
	 UccjEPFp39pvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 98CBF57F52;
	Sun, 27 Dec 2026 03:56:04 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:26 +0200
Subject: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3333;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qZFS82hoZDjoThBv9GKikPjlioVQW/BPfWbppExmtwI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwx95PGlG7cGrtjKNqnZbMthuWFHUTvya360
 jPCQwOISleJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMMQAKCRCLPIo+Aiko
 1VopB/4gxpKe6kJN41IRHcYgh932cHsNWdBQIt9DG7evVWD7lfkpcxPVbxy9simb/ov4xtRjY0r
 sGJw2CExyKlSMPXl73qurMLYckiP4i0pd/beuAUS9DAvY8rX6u83aepUgNyvVu/fQc1AvIr4HoB
 f/k69U82uGucFqd9MJf4lWm3aD4Pzzxjs0hofFXtR/tfK6h2C0ErDLwRAAz/OnWjqkruJMByxMK
 XifoTaSWZ9ZPtuXJ57ldQ5m+hpPcMvcCQ43jBh9tAuQzh1baNVgYXAg1st0Q+eO2ZUclFiLoAB9
 RJy4iuEYp+el5eQigFB5vV+SLDoGtrvoCfmJyPeIEijwsCO2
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
 drivers/input/misc/pm8941-pwrkey.c | 44 ++++++++++++++++++++++++++++----------
 1 file changed, 33 insertions(+), 11 deletions(-)

diff --git a/drivers/input/misc/pm8941-pwrkey.c b/drivers/input/misc/pm8941-pwrkey.c
index 034db0ccc9b3..666760a42450 100644
--- a/drivers/input/misc/pm8941-pwrkey.c
+++ b/drivers/input/misc/pm8941-pwrkey.c
@@ -18,6 +18,8 @@
 #include <linux/reboot.h>
 #include <linux/regmap.h>
 
+#include <soc/qcom/qcom-spmi-pmic.h>
+
 #define PON_REV2			0x01
 
 #define PON_SUBTYPE			0x05
@@ -271,7 +273,7 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	pwrkey->dev = &pdev->dev;
-	pwrkey->data = of_device_get_match_data(&pdev->dev);
+	pwrkey->data = platform_get_match_data(pdev);
 
 	parent = pdev->dev.parent;
 	regmap_node = pdev->dev.of_node;
@@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
 		}
 	}
 
-	addr = of_get_address(regmap_node, 0, NULL, NULL);
-	if (!addr) {
-		dev_err(&pdev->dev, "reg property missing\n");
-		return -EINVAL;
-	}
-	pwrkey->baseaddr = be32_to_cpup(addr);
+	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
+		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
+		if (error)
+			return error;
 
-	if (pwrkey->data->has_pon_pbs) {
 		/* PON_PBS base address is optional */
-		addr = of_get_address(regmap_node, 1, NULL, NULL);
-		if (addr)
-			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		if (pwrkey->data->has_pon_pbs)
+			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
+	} else {
+		addr = of_get_address(regmap_node, 0, NULL, NULL);
+		if (!addr) {
+			dev_err(&pdev->dev, "reg property missing\n");
+			return -EINVAL;
+		}
+		pwrkey->baseaddr = be32_to_cpup(addr);
+
+		if (pwrkey->data->has_pon_pbs) {
+			/* PON_PBS base address is optional */
+			addr = of_get_address(regmap_node, 1, NULL, NULL);
+			if (addr)
+				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
+		}
 	}
 
 	pwrkey->irq = platform_get_irq(pdev, 0);
@@ -474,7 +486,17 @@ static const struct of_device_id pm8941_pwr_key_id_table[] = {
 };
 MODULE_DEVICE_TABLE(of, pm8941_pwr_key_id_table);
 
+static const struct platform_device_id pm8941_pwrkey_platform_id_table[] = {
+	{ .name = "pm8941-pwrkey", .driver_data = (kernel_ulong_t)&pwrkey_data },
+	{ .name = "pm8941-resin", .driver_data = (kernel_ulong_t)&resin_data },
+	{ .name = "pmk8350-pwrkey", .driver_data = (kernel_ulong_t)&pon_gen3_pwrkey_data },
+	{ .name = "pmk8350-resin", .driver_data = (kernel_ulong_t)&pon_gen3_resin_data },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, pm8941_pwrkey_platform_id_table);
+
 static struct platform_driver pm8941_pwrkey_driver = {
+	.id_table = pm8941_pwrkey_platform_id_table,
 	.probe = pm8941_pwrkey_probe,
 	.remove = pm8941_pwrkey_remove,
 	.driver = {

-- 
2.47.3


