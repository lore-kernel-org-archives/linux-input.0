Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561190;
	b=OY8qjuicr2uInDkZwWI3ZGM3VUvd7lUxZqCctTkGFp2WAXzDqeu52Ri/zSEDKfVZi4jB
	 ruliXmepAM9XOfHNOtSr5YHTm6XciYL08x5Z714H9Fwb/dHXEZzdfRSxaJQ2YmGBpCcg2
	 vMxIbkANFmRt2grPRHIotWULt9wPswKyNp+Kw2dBq/RhGjJ82ZDuzvFyiptAKl3JxfJml
	 TrMYzD356sL/l5tjUx3qYiEQdOFsUi69PdLv6hNHbXgUcSsLLMh5lRNBzkqQF4vMtVrTb
	 OAcUh99XNxSgdplHmhvDgDSEWftjucFUddtIRjwQvRn5d9V24kOjceJIb1/lbHqutfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561190;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/hwPnsWFwEuQr7IPmXW839YGxDnrTPZXJGx0Xzoc6rI=;
	b=pXDck4N+JsJvY0E2eO1oDSd2Uy6Vv4/nAj/AMQg4YGDwyIEoK1UxXQNbVbtdR3uWwzPc
	 Gdc5z2PtKhUonU1AOTE99eKXIyhoFuF4vtmwdX/lv0bNi2mvHLaC1PP/9GwaDMHIUuGFU
	 R3aNJm79tZjlGmgE6HNL84nviwgaPmxoQ/FnvYE8iHWFDrmrQfnX5I/vsb8v9T8t1PdG/
	 SKwVbzfXMmF2kMPOSXuDnRx3OuZKhWoGvmtGK6FS9+MTvqzms7mVxnOYpSrEsIkPLOrQD
	 es0qGppiHHqR6Ernr1v1LjSEAova3WSpcRlDwolKd2NofBA44gVz+XK5udC/Ta4CwGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jW5ZEORQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF44060707D5;
	Tue, 29 Dec 2026 16:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jW5ZEORQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561190;
	b=h+5xCbyDwk1mFEPfBPHfmbILsKWcSG6M7XNGX7P3HtHi90UWfXVZwKqhPDK7lkp+7dbw
	 lkvFv1vVGadhceyeOek3ZCSxIA1PyLY6LsthnDn6Kvm6c3fHdOjR29Z91Q/Lpjeks8kWy
	 C0fBFb6bWUMncdhD7nDHU6ztNY0/guEPeG9BD3G1gZNS/qvYulQMk/U5SjDCb7JP3waCD
	 Un5FH71uA+DgqM6GOO3bUGj62mZYRAdD9PEAf9O6fy/rz6U6gUhjf0Vhj3q1pvCIfhMav
	 WPhDqoBXM+eHPVyEX5MSqnd4z2X+YIeZbs2fpXf0qOnLg1SZwliA5rYJ8DfNYB+H+ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561190;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/hwPnsWFwEuQr7IPmXW839YGxDnrTPZXJGx0Xzoc6rI=;
	b=nC6cTRXP95FIGLJtOKwo7ir17dFR8/jd8M1oGke/zOBIuVIx+jNkrGb40vQvZRXovn0d
	 vkAnTQMOyWGctHbb/l6UGqcPXcNZ8N9RhV1XxAEQG39qOOkbVUj7T6kJ/bj4awci7TVvr
	 dIBtcpUHOvM6Jow8cxaEcJ/BGjKjZubFk3/IrO114ypGrZ5/VX0Iy5dgggNsJfQx5MztQ
	 QPp/RYhHKLf3ZrixcVGPwC0Lx0DsKjEqCEBQJO8y0Xx9F43opqP7FPqcMcWMoAhehdFjV
	 nmwrERRyBLGNtQ9gEBbVK0XTjzz9pf+lrWVAu7CXBuXU6yPEziUHpVYjFBxca2SyRQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 696041F00AEC;
	Tue, 29 Dec 2026 16:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561190;
	bh=/hwPnsWFwEuQr7IPmXW839YGxDnrTPZXJGx0Xzoc6rI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jW5ZEORQEXcAOvMsjoksJTB+W/5CbRpNgYM8/A+lo1QLAZKIPosXsrh2rHi8GNIr9
	 tlrw4sz+2TUxGxukua66SbxxIyCQEQcGkETT46Qo2LyFN5CHm3i7FV2CwoYitywETG
	 QlkG+TN62Us4jcab3hPDvU86I0iN0bWg59v2d8DxFM2+Zx2mVX/KVRSV9JVTjjD2fy
	 UKQfrxJZHwHDSWl8cY05frUm9prvcT5xmGRuqGG5mws1cgUgoZhmpwCvgvTRTLlB+u
	 nldnlYa44tWNZsYNs69CAAcEt59NFqORrwlJQari6iez6oZYphBwWkhDGV3NjtrjSA
	 j4sDxxniTdDqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B12E587EB;
	Tue, 29 Dec 2026 16:19:23 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:36 +0200
Subject: [PATCH RFC v2 40/55] mfd: qcom-spmi-pmic: Describe PM8150C
 functions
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-40-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1614;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IttSUWlFt+PoxcmJBj1s12Q0cTlWCYNbmJvoXwN2rJg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM91bRSDE6D2Eex5JsJWqscYgEe/6Dwr1MLL5g
 vK/eWfL0KCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdWwAKCRCLPIo+Aiko
 1akjB/9hzEos7/56oU3NXI6mrafQ0lYVTaZmZ/QTjUeARdPzUPVx70Hvb2ldxyr9hWjd/aeCnW7
 /5fXE9UOgAy29kGAY+SKcxzzpUr558p9OaHEg8Eo6UpODdW/EJ67Y6dKa/Xxxx3DpUizeUtz2gZ
 FKm8RBP9nLTu1asYbFolIu9iJJEz3vg5SjcRe3dTeE69GyO6XJ/B5jJFKs8V53GAUQZu4SbvJsW
 MncB5iUAw4WdWgv23WIBVoz2CNDmWG+dj3A8vARxroE6ckrrH0gQABALw/Er5i9y7HJNNvLy/O7
 sbX9xDvTx8E0D05CFN+CQHC9GAVla4aiYGO1juAz3z6xzU4J
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The driver can only handle PM8150C if all its functions are described in
the device tree. List them in the driver to support the bindings which
use a single device node for the PMIC. This also covers PMC8180C, which
uses PM8150C as a fallback.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/mfd/qcom-spmi-pmic.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/mfd/qcom-spmi-pmic.c b/drivers/mfd/qcom-spmi-pmic.c
index c0fb469ef85c..36ab36ed0a66 100644
--- a/drivers/mfd/qcom-spmi-pmic.c
+++ b/drivers/mfd/qcom-spmi-pmic.c
@@ -242,6 +242,14 @@ static const struct pmic_spmi_cell pm8150b_cells[] = {
 	PMIC_CELL_LPG("pm8150b-lpg"),
 };
 
+static const struct pmic_spmi_cell pm8150c_cells[] = {
+	PMIC_CELL_GPIO("pm8150c-gpio"),
+	PMIC_CELL_ADC5,
+	PMIC_CELL_TEMP_ALARM,
+	PMIC_CELL_ADC_TM5,
+	PMIC_CELL_LPG("pm8150c-lpg"),
+};
+
 #define N_USIDS(n)							\
 	(&(const struct pmic_spmi_data) { .num_usids = (n) })
 
@@ -262,7 +270,7 @@ static const struct of_device_id pmic_spmi_id_table[] = {
 	{ .compatible = "qcom,pm8110", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8150", .data = PMIC_CELLS(2, pm8150_cells) },
 	{ .compatible = "qcom,pm8150b", .data = PMIC_CELLS(2, pm8150b_cells) },
-	{ .compatible = "qcom,pm8150c", .data = N_USIDS(2) },
+	{ .compatible = "qcom,pm8150c", .data = PMIC_CELLS(2, pm8150c_cells) },
 	{ .compatible = "qcom,pm8150l", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8226", .data = N_USIDS(2) },
 	{ .compatible = "qcom,pm8841", .data = N_USIDS(2) },

-- 
2.47.3


