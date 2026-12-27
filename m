Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343791;
	b=2wC074bHH0x7t7tE0oxUclyGYKJw/fRyASoWnmqcfJwgsPfamN4hg+vLMhyRD9+tySAD
	 MTbAeRkMVr1H1gfd42NkLgN/fu7jmdQRAs9QUvKL71wQKyOs2WJ5WNpjTL7zZ9cExEnbB
	 UXL5iMkp+QTdv7qqUch9OCT9shXlJQt/6a04LH/HNW3ujORRknNkz2VikdOoJKtcP50T+
	 GDPeiUc8vTFkmpsuYrsTxqQd9Pwp/uokTlxoHjBoSbP7TGnxJfZqSMpDP6BSKXA+WkTa5
	 m6d7fY7XYZ3exwHRM/pkbzkxrHCS+dqfc68Pf7PuknGqrYEB287TTB04rR7O9n58YXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343791;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X1wvI60OW9S0EArOXgZPwYf5uLGTaj/H5smPE1U6cbk=;
	b=L1DcVEsFCMHBEAWCc2NGkj3VMOSbKCK/TqjKcJiKNUoawNCuuDW4pBSw6lMbLoPDpl1L
	 RPjktYF4vbPAhLkQqh+WOT1izb+A1GzQ6GtZrC7+W5z8eDQ0YtFyhtzRIZUJ5gL7YAYGz
	 L1g4gzNOiwRj756pwxoH506zRqtm8YjElhmV6xlrLG7JBYtgV+yXiwAA1T0b5C/vDStfN
	 9jPy5DXY0KorKTvQI3GMUFTr0bpmakj/e9Vza9E78853/8v1eq5Kk4DgEvGHlfaHi5B94
	 yxEuTuWZZDhUrUtGznlDqKQdMapC+atWE7rnf8Hy7o98biH0PjLEtEM3jy6TTm7h8SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joeo5r8F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156DF6073543;
	Sun, 27 Dec 2026 03:56:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joeo5r8F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343791;
	b=VmAOM9JXR3jcLDF4Q4MkjxrZPvV3W44ZQf4hwElSzQxpKo9QzwNQ3nclxpTR3w4AZVLR
	 /AVEGj4sbhhhH2uZcZSk1AH+mUa0dFZGwFznFL7xceLACI5arnaXyPfaxGvo1tjmY5JXB
	 D3fIDUW/SdMqY9iR9tKyQD5QQEUqCI0aMby3hzbLfThc+qksi6AwQjiFfV+PPP9Xcxrfe
	 BrxKpBg9ungAD9jjw5yTyLEJt3EWrPsaEyC/ezh5xX/Et5nL+NEnivHosPmqurgfN5B6V
	 w88rHqV808fNfLU234KlBuMjiYydmvyQytUixIWj7sxpoHNQtjps/nkYDS5A10k1ISg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343791;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X1wvI60OW9S0EArOXgZPwYf5uLGTaj/H5smPE1U6cbk=;
	b=sP7afIGiW5vtRiX4aNMTzuEYnyHZgziQ/b8//HVWfuKxEQi2f9L15JIirvlL2Mhk8YG+
	 61JwbB7gV/X9XWjJyyWm4pSfaJ6D84PpAfyKKjXCi62e2lFc+JywzCPgC62+sxdx84gWR
	 3NLcDXmpMIB/ZWrO9owrTIx42OhVDnnXE6BB8AEb9a/uCdeA7n12v3lfZ2n2M5fiF+qVk
	 //Vh98g7+fiI1mmz/21SAV90thTfFQGsCCiHA4VmgQYEOnc/FnNbOhL40BUD6wvUXPem4
	 9Tvp0TeV2cH0EFyI1XXetpvj4XmLpSY3/XEhts2rSdXdpT+4Aq/1NmbiFSL1nzXWa9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDEC51F01540;
	Sun, 27 Dec 2026 03:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343790;
	bh=X1wvI60OW9S0EArOXgZPwYf5uLGTaj/H5smPE1U6cbk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=joeo5r8FwyGGprqEFaIyP8wsEnl1xYHzqfxevVPtIttfRnIpTsXZ8+JZllLiZUVes
	 G3/I3QmryWt3Gl1iVInZOen8N6V6/IhatSdXG1lGYwwZsEaRmLPEBZa0SagFcLIeFI
	 e+yBdGgkPw1X4U3rNBKa9BJQrscfUoZrzGOhd8kzVgs9xNMsvQDjsMyec1Et7qFA49
	 Eod0a3iD7wipp+T9j8t14aUxlrkkdBRO3r43kuzMhO8MAVwLnUcIELk/cpNpEM5uRa
	 fuRU5ev93/k8Ed7kK0oo+Jdp6jxXTvt1dV55b2UnrCcnzxIItVUsmkAHh6GIFpL5DE
	 L9ke8J+9ZcYww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDF8D57F71;
	Sun, 27 Dec 2026 03:56:06 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:34 +0200
Subject: [PATCH RFC 30/48] mfd: qcom-pm8008: Fix temperature alarm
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-30-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2399;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9iuW26pZlhU5eCtRzLn+D8NfQ+Z75ZqftVlg8zGOALo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIw42FoonttQj/jvMMpz7eBQ3GvVfzWlqk9hk
 SY31/WOaruJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMOAAKCRCLPIo+Aiko
 1cD2CACLmjsZDfrxudzKHVtm4VmSeH0UJvXUvC5s5iYDdi3z7v+ZrKLG9/++JI/9YsUPT9N8vfz
 wmdvrRQcdek7+21ho4GlbJmAXTYW41T1wDg0xwL7bMJN+2VZevN6qdSIfEmqSzVCbKkXkOQezUh
 apg95wllTXkRuyv7JARUWKevShCqXLjhTjhCHVGVjohVXdc8HcNVhDQn31rvAlpvwP4diI/Z5R9
 QIw/MozaElRqrnpxr4pg8faLDe/S9Audf5Dlg1BTTbYNR8mO0BPd3yDqRlam/QRwVp5pUf9wFV0
 54bGzUimaQ2ns09kHbqn0I2Nbfc2Z5BayN+AiX9h/IOeEeM5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Boards using PM8008 describe a thermal zone for it, but it is never
registered. The PM8008 driver creates the qpnp-temp-alarm device, while
there is no driver with such a name. As a result, there is no
overheating protection for the PMIC.

Use the name of the existing driver, spmi-temp-alarm, and share the
device node of the PMIC with it, as thermal zones refer to that node.

DMA is configured for the devices which have a device node, while I2C
clients have no DMA mask to pass to the cells. Set it to zero to prevent
the "DMA mask not set" warning, as neither the PMIC nor its functions
perform DMA.

Also describe the base address as IORESOURCE_REG rather than
IORESOURCE_MEM: it is an offset within the PMIC, accessed through the
regmap, while the latter claims a range in the physical address space of
the CPU.

The alarm has been broken since commit 288b550463cf ("mfd: pm8008: Rework
to match new DT binding"). There is no Fixes tag, as this change can not
be backported on its own: it depends on the preceding driver core, MFD
core and temp-alarm driver changes.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index 8cdf4fa5423a..d741fc5447ca 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -161,13 +161,13 @@ static const struct regmap_config pm8008_regmap_cfg_2 = {
 };
 
 static const struct resource pm8008_temp_res[] = {
-	DEFINE_RES_MEM(PM8008_TEMP_ALARM_ADDR, 0x100),
+	DEFINE_RES_REG(PM8008_TEMP_ALARM_ADDR, 0x100),
 	DEFINE_RES_IRQ(PM8008_IRQ_TEMP_ALARM),
 };
 
 static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_NAME("pm8008-regulator"),
-	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
+	MFD_CELL_PARENT_OF("spmi-temp-alarm", pm8008_temp_res),
 };
 
 static void devm_irq_domain_fwnode_release(void *data)
@@ -239,6 +239,10 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 	}
 
+	/* The cells do not perform DMA, but inherit the mask */
+	dev->coherent_dma_mask = 0;
+	dev->dma_mask = &dev->coherent_dma_mask;
+
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
 				ARRAY_SIZE(pm8008_cells), NULL, 0,
 				regmap_irq_get_domain(irq_data));

-- 
2.47.3


