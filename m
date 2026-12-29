Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561158;
	b=BBU6AEtWFgbWO/ktJ6FR9vEeOjDLcOn9UZY7+XpxKJze+17EFesKqJK5R7QM3CCELnMu
	 eVXN0oyUS61RUbIrSJtAP8qg5DMklqSic6WsyhrV6naqhkRtfFBKnKaPzW7A5a+gWBl70
	 H2ZkVuPo8UTTVD1ETAXGRnbxAKjg5uIGMMLZXxUelEzWtMd7+frULNbLqJFiICTr4yTtR
	 8wE8Y7+ctbix4+a6Czl5S9guTJgS7l8JeWTtIrgEauz8X6XdBdJa0eibwtO9HDOXSON2D
	 Z4Ftl6Z8lCtl4yLHId5FAhoQBFjtlbgsBpK3D+2xg3igyRlsVT8+tVxGJMar1yh5yGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561158;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q1Rfeb7cYUZgZvyw/LX/csc8pqzLWfNbJajG0mqcF38=;
	b=LJZxc+JSB+z3asp5Hb0LVDryi8pyMrZ6ePvg2AcnXS6Bi7l0QnwN1QW3RWBDh0n8J7w9
	 bv2TrT1B71m3KvYpxRAOHrNXSpv0BtAancys7vwcJzz8TGLFrWglhQLlWNFB8Ce9Q87Vz
	 ZZQbdXr1fCwKI0S//d9hg0vhXNGwy+pl/Aa8XTL7Mf9ZIx8pPvTpeofEJAy7jWW7E3tSf
	 WIxwv1Zw86Fv7PqJ+3LVhoTVP9PYXy8S3BmUrAGwQ06asko1jINiDAHxWjGIkT8P3+dXG
	 MLnvEV+JMliV6Swsx7fJzGHV1WlDx1l+stSrkcHXc1lduQQdHgQm0s2sPhrgk2mTadw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeiqgXDQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5505606A6B2;
	Tue, 29 Dec 2026 16:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeiqgXDQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561158;
	b=lrgEzjQPl+29XVNCA3+wal8eWzsZA2n9Ced9n4GuIqSjsvjBD4J2wu91zWpXyHwHWi8H
	 YqtqXZs2hsE6UgNbt60KKi5X+wwf4YMHnzFBllIECMasrwXNygOQi35NOVcbMRCXGOl9P
	 qnHw0M1GztuEjViHMMyW8/NTkJDhUJSHA0lxBk7JSz+ra+18QJ2OJEOsd073pj7NafN1g
	 3QBEnX7FYVTIqDjwzzgcLFniuO4Zni5pPw7Ti2X0AnrHGu9xJ/PREfTNdHqBl3tAQrrHn
	 H3mFIaHWmreRjBkC+kAtdKCCdTJTfIJiYQynps3RZVr3sasleJG+BTSeNPRvf9aJfsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561158;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q1Rfeb7cYUZgZvyw/LX/csc8pqzLWfNbJajG0mqcF38=;
	b=rcWCkrFeKpvhmAVDhy6HBHcZoqtG0zDiYwO2LYoJ7EVWJ37iPhzPEyCwaz9t3jCw5lbs
	 peSmndXbirSTaV0HI1zBmLcecGEdO9wpuEWDAtmDOL34uOV8/CrhVG8RBCQ/skiZBwsel
	 wYFhZXN+Fyqb4tU6KYPAKiO6Zx52j2jVMg01qyX2CZ0rSyotnRiCZpUBN0XCzqsOYZAYk
	 SY++of2coquuiC2e93+UIvTDNPmx8gBC2otX+0SY0opV9mfH44DxyRKW6gQJgbiqm21vz
	 0CNedKal7UUjy9yxNuQ4NS0d2UzsvqEKeQ1r6bCb5HYIf1F90jfXXe/ahQ+NmsQVBew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 27E3F1F000E7;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561158;
	bh=Q1Rfeb7cYUZgZvyw/LX/csc8pqzLWfNbJajG0mqcF38=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WeiqgXDQbigcl+jhYQ0p2LQBF8chXDFR5aVBjP3D0t0S64zSuKAY1lOtHv2ro6fsH
	 z8MQlvgKuW/Eef1uyYPLXJdOWi2DJTDILnFbfgUPdo9U2b6Fc6xesGxk5ZxmNyP7fj
	 r+els8nV76r9ZryZ3op3LwbHTBQkT+dBBo7VNxwwEaVB3tb/awoYFbBC9lxe0HdmrU
	 sZUdvDm/AE1L7W8gkZol7QIfrh/mNymosXET15Yw23lcac72vfrXLW7yZIKcRHjF/a
	 UXAoS9Li24XAZXIbrdbGyOvrAj9WmzwycaZCotpR9bQL8SoUORONFSaLmAmowQB1Bg
	 Jadv2WQxtVIXQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6428D58764;
	Tue, 29 Dec 2026 16:19:13 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:00 +0200
Subject: [PATCH RFC v2 04/55] pinctrl: qcom: spmi-mpp: Don't report the
 level of a disabled MPP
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-4-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1143;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vQsTyLioUkWQW+j2oi3x3P9PGWffmoojPgVves/8aQ4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90jl/rg2w1pCNoNVYAHMotviysFflroyTEMo
 qt6HgvlyNuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdIwAKCRCLPIo+Aiko
 1YMMCACG8+p6HxsJKcWtbCxTH0YD4YkaxOsu3+1blKSDeVwKzuBaDOhW7Rhvgfym+hszv1kJiN9
 eaSfu45SBY6yEVfNAJrTjFLjsS2xQ9rBnFN0i5SRaUjPa5hG1cWzoMQoO3QOxEjnc4jQnkKK986
 CBEogH8/Eh3JqwegaWBhyUfqgcqEwN/F+wQ9OpVySM2uZwpJ9s8WLxAfy5iADBTgwxp6UeyLRo0
 Vgoz7bLQqOzoJ5JiZHkyPj+6S9v9YlBhuWpi9O4zCGaXnMa2fl9avxzpD4EGflehMuAcWxH88qG
 tZBB5Dtn+CScRTOfem5MII396ifdPDyv78gBSv189DKo6PgV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reading a disabled MPP returns a level, either the value last written or
whatever the real time status register reports. A disabled MPP is in
the high impedance state with its input buffer off, so neither of them
is the level of the line, yet the caller has no way to tell.

Return -EINVAL for a disabled MPP, like the GPIO driver has done since
it was added.

Fixes: cfb24f6ebd38 ("pinctrl: Qualcomm SPMI PMIC MPP pin controller driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index e27f107839ba..d7a0c041c169 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -591,6 +591,9 @@ static int pmic_mpp_get(struct gpio_chip *chip, unsigned pin)
 
 	pad = state->ctrl->desc->pins[pin].drv_data;
 
+	if (!pad->is_enabled)
+		return -EINVAL;
+
 	if (pad->input_enabled) {
 		ret = pmic_mpp_read(state, pad, PMIC_MPP_REG_RT_STS);
 		if (ret < 0)

-- 
2.47.3


