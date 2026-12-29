Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561155;
	b=UohVFgp1SjvOodnKAPm9P7bAXwdyos0wtCkkKtPtxAe3wkasPkI7KFuD3lsAIRMfLCA/
	 1cYUMYXoION7MmEKlqARTCeDw97W19xuRgf3MXXIt0E4x8znht5h/hYERbZ5+TErnx8B0
	 S41H0m/dRD5k6rMjV8TaoJf3pxjE6D3ATJkk/0kdzlg1eT6RN6CWa9V7Hy9uoQ35WTLTQ
	 V1Q5MN+YnmkoE0MWWOhZ5/7DrAocFfU5Wv9K3RXVjHdlFiOFZD/TE9rV0kue5DSXWJ7gf
	 54kM7UsxY7GvyNXePb1XN5W+72348+FsC4/EDXjOnot55I2F7ggK1hmWRRz766R20hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561155;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9XXRrF74Fdc00n+rZYn8lfyRSI92surSTEsMx68vGqQ=;
	b=gyy3aPsj9F6zZJJ9bHNkm0Rvhe3wIwlP7SJzzCVGIK9RhbvnQvPOjrij+c4CkA++b/4Q
	 2277DVQi7tafu6ADX7Brodfv6nQ+OhLK51bvLLN1XpxRPLj+HowF0q2HKspQxMK/QVZBP
	 JiovUe492pQjk3I9oVVGIEONmx56f6Aa+IwB0k9BEQhoguiD9SywGQRtj2p8KuIjMYLjO
	 ukmhQ7worSBx6FkH28xStsHBx35nlevgQSd3IAYep39jodLXEn6/9dI47oJFcOIbKcDNi
	 8HeLWTFqDE9Jo5l8lfTPZTkauy2L4JU2lvAQ78Y3h1MvcPH+8v5hUnuxkDo/Cxpplqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQU3KDst;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A0C606A69D;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NQU3KDst
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561154;
	b=W8rllOlgWm9LaPR5UlHY6hNKg8SDHstaPgQ9CqcVeJer7szfuyO6g5zr31Sx6PRoRhLO
	 dV6RrzSpUgic2BTqko9qtvNwJPwoZRbT0uB6TuZKtmzMCGniH+EzEYpPlhLhQ3ydp18xi
	 FkwN11bkdqNSjODukHLTcjXWVy40RnZ5m4Xid/QkgrlifugDtWqCGUS6UBMFzjjvjlZB8
	 VFY9gNB8gInrWCmQwO/YUu6vXI4daFNOrVzDbkQNPkGvBGnItBW4/p5Q0eJJ23pRd8bb+
	 Tkrsbm1j59WCjuGGhSGv/UndXIB0dDKo0k2ofBFwUJbiHWS02Q9Oh44dp8b50TQtUbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9XXRrF74Fdc00n+rZYn8lfyRSI92surSTEsMx68vGqQ=;
	b=u5mzRg/dkLaatL7le00kuUdebFBMw8LjJf3DLBpH1m+Raa85I3RJEwTvsQnIVTU29M7E
	 IM5BD13PdQxQLqWVpwmZtVWWV8olyeA610ibFpxXd6dLMvyCFSTrILMYSfa4e98bxZ7gC
	 QsQ1RE9y6QyOSVatbRsAr/2r4waoJqspG8XTS3GBDb9LTdRpOGs1qoPaVWd1OSWojplFV
	 NZYEYd7ZYw5ulnfki3KakfsQ3yvR8yzH16PPw5T6+Ks9ZUWreKuY3bktq1d7OAkllCGfD
	 CLdoO0sM68KaXkVjyfWrKa6ig1Lwly+00IQh+5ReoV9915aQLCgAbN9YI5CPY1N3+6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D1F01F000DB;
	Tue, 29 Dec 2026 16:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561154;
	bh=9XXRrF74Fdc00n+rZYn8lfyRSI92surSTEsMx68vGqQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NQU3KDstgRIu/C+faixQRjHYTEkeYpjL/iKwd7mYkqUZ+KXok9gaLcCPhMhOQ6ASE
	 DZmTp9838imullOEmXkdgsryYVgA+ASk1sGxoEHwHLr5KnleFhncq7XaQLBI26VESJ
	 V/10Ekmvpj/vXUti61C4zRa3+utzLS5fOu6JyfCWraZWI3SKvrAuEIpVFM9gTLTqD0
	 3/00Bqr71PP+X9pAfYrLNETQTvBwmwwRIoiNXaIZj4GMBI7qJTD2yuf9besjcu+iwt
	 66onsa/wZoKuCe2+lhONUWIg79S3Nwd/KTj2zlSo8QnRqgAiAEa9nBaBnfXUa5bbzU
	 PcomjmA1y276Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A2F35874F;
	Tue, 29 Dec 2026 16:19:12 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:16:57 +0200
Subject: [PATCH RFC v2 01/55] pinctrl: qcom: spmi-mpp: Use the MPP
 peripherals for the interrupts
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-1-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1430;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IImmyEoI6RhR0y3kwTQkcsMNd7Xgd5oeN4pr1+JaHDc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90fCbxi58SKc5J8XAbJrswvX5fDEjI6VqPa8
 A+pbFByMFqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdHwAKCRCLPIo+Aiko
 1QIcB/0d2OX38hkoBMQGXKLhAtbxJ4plw6WlMnVSFRVtYxOXMOMISh1ZRjPNPuzLKUDf6jotT3K
 33OjyBBMjSUmdfXc+ZibjjlYQspAnS7zqBfyH49++4pOv75+LrtS2MMD1+n1YfTX91/Vy0xseQi
 WpoqLMf1aluE3x3qRBElWQTVT88UIkcIwsk9OxNRbDYhPn+Xq5HLY1cnem6b9vOO7WTlyXkpllj
 A90Emi4Rqr/RFT8hzV5ROEIWW8/+qdUE/WJ3YrX+hk8wgx+2uLPiChdqddd4vfNuawYD1E7k2Ym
 z9geY5t5zQgFqdJgD+wFQ4cuSPIkvfqaSODsFrAnLxP2etic
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The interrupt of MPP n is translated to the interrupt of the SPMI
peripheral 0xc0 + n. The MPP blocks are the peripherals starting at
0xa0 on all SPMI PMICs, while 0xc0 is where the GPIO blocks start.
Requesting the interrupt of an MPP therefore unmasks and receives the
interrupt of the GPIO with the same index (or fails if the PMIC has no
such GPIO) instead of the MPP one.

Translate the MPP interrupts to the peripherals of the MPPs. The GPIO
driver had the same translation fixed by commit d36a97736b2c
("pinctrl: qcom: spmi-gpio: correct parent irqspec translation"), the
MPP driver was not updated at that time.

Fixes: afe6777f2ebc ("pinctrl: qcom: spmi-mpp: add support for hierarchical IRQ chip")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
index 9ad07bb28eeb..1d1130d38c21 100644
--- a/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
+++ b/drivers/pinctrl/qcom/pinctrl-spmi-mpp.c
@@ -817,7 +817,7 @@ static int pmic_mpp_child_to_parent_hwirq(struct gpio_chip *chip,
 					   unsigned int *parent_hwirq,
 					   unsigned int *parent_type)
 {
-	*parent_hwirq = child_hwirq + 0xc0;
+	*parent_hwirq = child_hwirq + 0xa0;
 	*parent_type = child_type;
 
 	return 0;

-- 
2.47.3


