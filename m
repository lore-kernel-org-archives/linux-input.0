Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598780;
	b=D34I9NCOu6emYeEkrCtCBVjr/6bOCkWcYYRsN2Fea8XY7AzVrsIOhqFnEO9Xw9XU45gx
	 x2XrIVeQIfyY60nbAHhrqK/MlwgwAZhl3mVUwz1jn+SR/gbN3a1MLwnJOTJRjuphfH5aZ
	 YRkMWJOo5WKMqcz2BKnTffTE4LSKKrNbVt7w4vcxu+aegd2uad7ssq952g+Knpd3I2km9
	 QHrtky0QmJO1yp2hwxH8XjFg1RE5tMq7t+DL7tDH9i6lvWT/qninTtOUJgFzcqJ7ZWvo/
	 SGQHdqEGwzieWplgVI+yoRaZaJIpd1puehjI2EGmtLiwTQUWXN3Wdmq+UtZNUOdgWng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tMBwigz9z8ZGHtZDzt68S8PqnYYJM3S5ULd+n2ZolMU=;
	b=4ydv10A86vG+KIzzwNysWXBMZ9BOUMfU/WgTSWmSHdAJq+BSRPOCHA5yVzkajaDWawo+
	 WQlHBhKJJndmQ2dH5r+s2qdpe9rwUqHwUXFWiIHcvJHjXB7uOQlYENjBiVPV5zC50j7qv
	 QKkKmQNxNsDUiOG/pWV5DRo6cHSMBDoLnDBXcz9fi6cWrBJMLTuX0/VrEUyEh7ZxZL8ma
	 rAPPCuk0cl6fXyRNdhcOMwwXN94bnU3HaSY7k5Qiw7Ez+aDpfoXU934p2wN78pCObOuEu
	 yTY0ygmUMXU+6XQ6/7egPvnWF2lFugTjF9dJJUrPJeZpLwJKiWyN2IuBEUxLq29WokQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqn31yzM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C11606A6A9;
	Sun,  6 Dec 2026 23:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wqn31yzM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598780;
	b=LCx3CxcnJApwGGqy1QtTlfOOGVl7N3uph67jlcUjs8l37N+Xlr396axB7k3VGnamaueR
	 LZc9EePgAQZ+WEDRNNteqmmxtw10YM9mcoOFRfGtSiqEcd+iRUt8LSDDg3P3z7MSX0I5y
	 qeI3fxBOs7kui36ZDHQ9BiMs2NY6reZYs4YufkUy0IxBH5eDe/ZyDlrdGT18oUOIdLqSN
	 RivT24ZoHmpyc5OVmdBma/9+X4ffLJOGTXf5b6l55LrSrMEgdYQy7PtRfu6eD60bZvk/u
	 B+qTN3PvJGPrnLJ/7RRdFvUiKROSl7m4Q7KEPakTIdUOIOaxqKyQetMbXpt9sab9OEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tMBwigz9z8ZGHtZDzt68S8PqnYYJM3S5ULd+n2ZolMU=;
	b=D2Ryc5MzlMVbbOiPR88b0XNxiIOKdlQaejFR5WODXaE1aTbYBfjp2EFlWXNmUdTrCLUS
	 /JowYx/ZsC5AsmQOZvVyXUd2y7r3iO30lFRuiB7iOFhK+58Yp4PxFIjY1Mvguh1yIJdVR
	 wABsiRRw3niSMy8HNz8S7hW2S91PFvThkTDsOFY0IOuOcCWylR4g2h7lV6XI9g8KRtVgb
	 e0hceva5n2agS2fFsGXa6oL6lUwlewTvgkvskdNAFPN0RLAGkbP0ubaRxl6RfkXk0bPVV
	 OoMESjY9mP76ZjJV/jQyqYWFVwNeZSg/xd3yLIp1Jmwg49qnRLbMDO6ld3npz+vS3Rg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 48C681F0093B;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598780;
	bh=tMBwigz9z8ZGHtZDzt68S8PqnYYJM3S5ULd+n2ZolMU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Wqn31yzMvzaaEcN4aYbpIREZtJP7t6ayd6r8F0k3jkLhtbnNhvh+GnT7kO6EDTKcA
	 wNmyy+HuqabASmwuwKYrh8wBg/X+k1SnrOQnhu007aWzCSlIFykjg+HJUvmiASGo+4
	 gmrixq4NcWSE6AKPaQiYvSohBTA4Zo3ld1P7vXe3F7mNBkNWCHrfHmt4bU2v7NNDrZ
	 yFdSte7QKBZ7jr1MXyNuzF/vidrXan8m4fD/ztnUn0OjhNkRjvETwiZTdnCjwMOm3E
	 AHGeK9L284ZNG7mwnWpK0t2RdHGQNvBlU890roI0Pw6hvSLckuVXH/KBDMwIRcFntj
	 FEP16ICPKs4xA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6753A509C0;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:12:58 +0100
Subject: [PATCH v9 07/10] arm64: dts: qcom: sdm845-shift-axolotl: Enable
 haptics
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-7-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Fenglin Wu <fenglin.wu@oss.qualcomm.com>, 
 Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Andrey Derkach <gabin278@gmail.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1994; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=pjMavDNVWZWPrNButMsBcyeO2WXvR9BxhCVlfS+8/Rc=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2NyWM6yJhkvE0cvq0+fk7YKk+TcuuOE1vU
 acsO1sIwP6JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 ckgqD/9G2YFBtofAKBXuNXOsSQfrZH0wP3cU42yogS8D2dm/+B9kKxAM34GF2ORaghrpdDS5LwX
 Foxcy2gF4cm4klsxKGbze9wmoO/gMHS9xusFaVn2bDrNO2/yOfpSamJExacTkScFMnv6xEhjFu7
 2cvH+YycMgwSa3IRETsym7471SckOaxMCpViNUyR5vrL3oCdyrKNKeVgeVSeqRcv/IQEB6eUywB
 klVhoCgwTqgA9dEfY6jyB8/6uB5l0toUSJlQdeSfm0EYeVukqd32kohZs3JveY5zlORtn+42ZUB
 OvrAC/hF4nDPFuB8vvawJdUj96erSukvUvIWtjVxZxjRRON655enicQKOZDp0aN1QbTqtnEoKHt
 6oNL4Ewr8YYWVJj9sges0A/KwXksqiBviKmJ4jLcSWVFzO4RmpBuo1JoWF4HkSiP65FsS28ZFkc
 4FzEN3tUY9FDKDEVe0ytWq4upHxIBJ+4zBNUIOszdmV0PMZmCZmJlWY4kXBK+17JnCbNVWJRnqP
 QxgpP7oDw7eI9xsxC7donCIOTt1M5zKBlX6ah0QNhA4Yg4oAfVB42Nlkp5IXQAJdfgF7ITObpjx
 v9vu0aMp0eCL+kiZ9q3ezwS7QttyU/JF8Jg+bVlzS1TsDyGnlstzRJ2avk8O7Ma6D6dUkph4o/b
 GLhC2S/QpaYvD/g==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The SHIFT6mq inherits the haptics configuration of the QRD, it uses an
LRA resonating at 230 Hz, a 4345 us period (4347 us rounded down to the
5 us step of the RATE_CFG registers), driven with up to 1392 mV (the
vendor's 1400 mV rounded down to the 116 mV step of VMAX).

The vendor driver uses quarter-wave detection with a calibration period
of 4 cycles and drives the LRA with a square wave, as the QRD does not
override the default of the vendor driver.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
index 1b0eaeafbd517..bf8906128c27a 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
@@ -4,16 +4,17 @@
  * Copyright (c) 2022, Casey Connolly <casey.connolly@linaro.org>
  * Copyright (c) 2022, Dylan Van Assche <me@dylanvanassche.be>
  */
 
 /dts-v1/;
 
 #include <dt-bindings/arm/qcom,ids.h>
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/qcom,haptics.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sdm845.dtsi"
 #include "pm8998.dtsi"
 #include "pmi8998.dtsi"
 
 / {
 	model = "SHIFT SHIFT6mq";
@@ -600,16 +601,27 @@ pinconf {
 };
 
 &pmi8998_charger {
 	monitored-battery = <&battery>;
 
 	status = "okay";
 };
 
+&pmi8998_haptics {
+	qcom,lra-period-us = <4345>;
+	qcom,vmax-microvolt = <1392000>;
+	qcom,lra-auto-res-mode = <QCOM_LRA_AUTO_RES_MODE_QWD>;
+	qcom,lra-res-cal-period = <4>;
+	qcom,wave-shape = <QCOM_HAPTICS_WAVE_SHAPE_SQUARE>;
+	qcom,lra-high-z = <QCOM_HAPTICS_LRA_HIGH_Z_OPT1>;
+
+	status = "okay";
+};
+
 &pm8998_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 	status = "okay";
 };
 
 &pmi8998_lpg {
 	status = "okay";
 

-- 
2.55.0


