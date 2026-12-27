Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343763;
	b=mYnb3QxEg2ipM/prlAJJIhvYgtfauJHHqiH6zA9iKkzDYlW3KOxjFle61ga00oDj9btZ
	 hZec3TsiEwIYasU5LAL0bO7JvtS3hRHWtZ3vsYglpy2tYBD8CQUDJCDWfkgx7RBacZfBO
	 lkRyFujDyNkDwlDkqkF5AUplboKK7Ezwkcbsgbb/X/3f31EMg5WDcBYgNpWt/irBGl5lR
	 BPHYR+ji0l9dH3/7hTCbNHYGLt/SpsWj2XHRmRTTDxGj1+9Y0vx12YGxx5DK1pf+OwvJe
	 RU1ZEMeI1NHTKCwhQNudCCKyK49ejxFfUMSoqHd4W1ieX0sP+OrZ052VTflN49q728Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343763;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rEtAOsrMx0vp+wEoZHEqKvUTyjdb3NfqnENyvUZdwPo=;
	b=C9Wp6eLB/zB2tFMk21RFW2CYqqMLtwV3kegT0IvAPvkmd+LGsxOTO+s397rJAmjgfG6R
	 NGmHzplCw8hCTVVpQ9PqXr2KBTiGRI5koImPQJhp5pECB432ECnKqDWYhUS15a7Qx0TWI
	 zzlsU3CboifRlp8bbX8BKuhKs6Qk4cm76fLwsGptZO1+/Uw57itdTZ+ml3Eo0wuiV9nBc
	 1hMsfYMdsgPcytRsqxJx9MJA/FQr/Br2mpAyRHAQytYpWqTzn4VXI9Xlx8wvz+cNhJAbe
	 /52tsxuKXVowtimHb6WIiaWAZK9qjEeTrBNA9Y7Rzlp6qDhacOE7hBFYeCFz9v1uMYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F12sEClz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE07606A32A;
	Sun, 27 Dec 2026 03:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F12sEClz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343763;
	b=KEU14jSPxVkivMAxMbFlPiO0NqfnTvjfY/LIEw7tUj8/EnompWwwshvHhKJaMlN5fBAm
	 ULaklOXMLAq96sdTorQIcxooIyMngulnFyxivdtIDfbIECkI2zRLcp44eaMvHAMij6Adi
	 sXgrX+fffI+PTFGVP7aDRAAcDK7DvQBQrq4Ia9jOvAdyGyb8Ohzf5WmjnlIfVqwdLYw8n
	 6faPlLNwEdhO+uN+NhspP38Fee+ZG96ZtD2uq2BAtwi12f4jv7jbq98rNKDAptyUUKvEz
	 0oKR3p+lT1nQYVmCZTMYS06xqWMpXukssfgFaCJqo49djJnO7XZJo3LM5YUA8NN7SlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343763;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rEtAOsrMx0vp+wEoZHEqKvUTyjdb3NfqnENyvUZdwPo=;
	b=keDsml1oEA+bhhrNCiw+enbQ4X5oeHPvk0ouo1lcsiZMdmG/wCsVXHPNBINwWwY9/DLn
	 b2b6wj0PVLPR6Uby5gZ2WKUwGvf5kc6E2w9932NCKP9E9VUH+eYiFs2LMtgidPFSIRhLG
	 yoaJ9smcxWd7QJmVMueMAlXqQU+aXpWE95luQ+bu2JMW7oxmHmFD+kUgwMt06kUrbJ/RI
	 Sa5/EYJyPIqjRT233VwbGq3+vTpYgKf0KF0QB/RxoCRO2jakCUGm/uKNG+nvmw3gi/ocS
	 T/GH9T7Prrud4dIz0t44X3M9JpDJEg0QnteTIO7fKVbMi+RL+/4j4eUK1lz5vcgPXGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 447691F000E8;
	Sun, 27 Dec 2026 03:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343763;
	bh=rEtAOsrMx0vp+wEoZHEqKvUTyjdb3NfqnENyvUZdwPo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=F12sEClzqAn2M7XpK407gvoxsJhuzehTB6jbhjSaI1gcQsZvtvFpYztA1n3t1sKs5
	 HW/QN+Qzl+dlOeLFDEyNb/N+sMdoEyCA3h5ez1W48wPaHDT5lLyRmS8W7t346GC4WX
	 jZYqbwsBOPL8ezJfVdMz+j75LbRyuS5Iva9Y43yLzRFJFOCzEmincO2JSSzBqkTS+k
	 SMJ2mdRtGrMItJFT1nSTcZPDAmxpve7l46cPcRJNqyOMJZItmYibkoUIoOXXn8+1VN
	 pmwvt5SfNpXzUMD23Ee0GoSZMAJrnlCnPftCRUWVpucqj3XAFJYOafD0a5YWHGOipf
	 5utL+YLm2y75g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B69E857F0E;
	Sun, 27 Dec 2026 03:55:59 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:08 +0200
Subject: [PATCH RFC 04/48] driver core: platform: Prefer IRQ resources if
 the OF node is reused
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-4-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1596;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AVeWXECqWhONa1Vj1W3EL4lGOdJGI/vxmxUwq1+zwkQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwg7TACtM4dMslBEUoy6AmP2OsQGVsTcM3Tf
 xL/F9NLHQ6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMIAAKCRCLPIo+Aiko
 1WZ/B/9HEth8ofEgfXFF7UzzKphbUixYDRdOarXNZdQwX7vVWFKiYTmsqOE029PonOOM5C2WIfn
 odPrNVBy0V4iPlBK4O2AP/jWz4rh6AhldhihfAtt+bZFQ/Jg9gwaZqgxZLE9wyDt9N/B2rM3/q9
 RcgQO/1BvpPI0uhqPgqPY396LL477YQfnJtIrVbpfPBKRrov+xQBVdVQT3Z7Ps6q56zBU80xSWP
 z1831J8xAiOVESmaGuuOftlGxm0Ow+4BFkXGluwp4vmBwhax5hNyCjh/GUjQfEW6OJhR5axzRki
 g7Uv2XApEc3ICEUyyqWnqUv8nXxNNtdhwlCDooTdIxGbnbWO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A platform device can share the OF node with its parent. If the node
describes interrupts, platform_get_irq() returns the interrupt of the
parent, even if the device has an interrupt resource of its own. For
example, functions of an MFD chip get the interrupt line of the chip
rather than the interrupt provided by its IRQ controller.

The drivers have to work around that by assigning the node only after
getting the interrupt. This is fragile: max77620_thermal does that, but
the node stays assigned after unbinding the driver, so binding it again
returns the interrupt of the parent.

Use the interrupt resource, if there is one, for the devices which reuse
the OF node of another device. The devices which rely on the interrupts
of their parent have no such resource and are not affected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/base/platform.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/base/platform.c b/drivers/base/platform.c
index 9317bb2ece2a..7e3d874c9208 100644
--- a/drivers/base/platform.c
+++ b/drivers/base/platform.c
@@ -193,7 +193,9 @@ int platform_get_irq_affinity(struct platform_device *dev, unsigned int num,
 	struct fwnode_handle *fwnode = dev_fwnode(&dev->dev);
 	struct resource *r;
 
-	if (is_of_node(fwnode)) {
+	if (is_of_node(fwnode) &&
+	    !(dev_of_node_reused(&dev->dev) &&
+	      platform_get_resource(dev, IORESOURCE_IRQ, num))) {
 		ret = of_irq_get(to_of_node(fwnode), num);
 		if (ret > 0 || ret == -EPROBE_DEFER)
 			goto out;

-- 
2.47.3


