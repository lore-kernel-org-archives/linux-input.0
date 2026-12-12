Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099813;
	b=t3EtJY3fa/14qDzlYy2MG8I84QIP+jTgRi/qnBP5MHIp2CBgbWXwjqECoZqjg+1+vB1k
	 ewsMXGv2FSGZzErttFPRJ5nu0nsJm+3GR7E2w86sHloehpB0Th3Z+ylvrweZuJKmsEP02
	 KHYRR83rmuiKaQUwmHUWxvWO1++dON7mOFPb/2Xc4VUBX9wXHfUKonWlqzFgWwFb/BjMG
	 AjRxChltlMws15aMEuXdIg8x9ntOD7t13kF27WiyOl8q96SfGHWeC7Fatr4hWL+bx3ClT
	 06cqKyh2IcrQE0M2RjResaRAyYXbAm1auk9rFwp27VF6F5oIsANuKhJO7xEcHD8Rnsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099813;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZeO0ce9Zencg6M9w2mjul48q/4dDONpPno50BExGOFs=;
	b=BR6PC97kTTzIFWWFG1NuNW70kYBnhtIHPHQVb1W9O7EExVCTzR1PcSs7D7QrTdQAas7F
	 eBiDEU+Kiz/o79PR+GZ4pZ63gdbViHmsn/d9hZXPBDf4RXFiUlTn0h4VvVQ0JnIi5WSw0
	 UJtBTvgCwk4O8fuXTqCHXJCrX5TFGy01Gr9NNCs6z7ftft6aCeNdmYFh6WGOc3QT0vZpu
	 8WJS0GpJ6Vg3YueLKReJ0VUjwepxQKX1HYKnZ2IPv7UMH7DxYZ4rGsTTXMGH6VgM/lltR
	 jz04Dd6mCNCEIcn0CDPrWqJyYP0nfvPQ3rR0ON+Ec9xk+4BJE3B6E77OFc8DwWwclVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pxz/RXOR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59210606A68E;
	Sat, 12 Dec 2026 18:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pxz/RXOR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797099813;
	b=uqEVEzKdPS7e3+2ojtCSxeMHIDHf7CCZMEeC8fk+m0H9RYZsY50/HDsTnaQGUUNcU6ci
	 0Nng2BO6TGEwwhpjYLCLaYZsMABOVwAhurhlUN5wMA+5koxxedxfk8gryexSUnlXwNLua
	 t1OU0bq7MzOXyYrt8OoHDmnos4NwIUSil55urpS1Wp2kcDNFxOri1jZ/cBtpamAeaTVDY
	 ZZG9ofOPL8e45Ez7XHuNcTkWxKqaI0KBxh8gdKRQ7w+XW5jlp77kVuxC0yoSDOETxL5t2
	 C+FvQs3h2Xl+DKlyiYIB1nFnHD/taB8VCLEbbFp6uxPusKyJTMwlNBwZUcjNaPXvr/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099813;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZeO0ce9Zencg6M9w2mjul48q/4dDONpPno50BExGOFs=;
	b=lgtRDIo25P5v9QQdBO7hGRsL5WjYneavL43Qb1fReDFxqRRt2YlXT2nSLK4S2ozxELl1
	 +RjYWb/D+LRXS9Xs8lzjPTq/UAXVFIfvHLrLeSufolIaUTwd87GZHV7+kIz3srm9O552D
	 e06Hy7B07kPvic86AeDJ/vJpEivjhvCChr9bFqFCIlBn/zLVAiC6s9sD2Amjb8hi1Y1Ho
	 wxY/gGAHsGams/xiK+3sITn+tbjgI+BLMuELKu8R4cmdlZJLgHthuIp+7lbjn5iq3TeWf
	 He8JgQyYj1I9YtOgLCbnRkmwCrPMH9qWs2aH8Jauu/ZH8oFgY9zQVb0Slw165QM7WKA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5237C1F0156A;
	Sat, 12 Dec 2026 18:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099813;
	bh=ZeO0ce9Zencg6M9w2mjul48q/4dDONpPno50BExGOFs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Pxz/RXORiA1rN5EE6tLBZqL28WKhWMpO5aTCowOutR5rjk2IZ2hSeLOuokm/QGwPb
	 eV1hkFu3OA0ij8RA/JpxjK/6i44k6cvACf0k5M2BsMzL3TQY6P8+0zf2gQxGjeCRTc
	 41tNkCTl0DsUpcg9+e+DdBP2H1A0fXNXAeYI8OcC4TxSjzKXDKfR6ERkfusnLLCVL6
	 TzQ1CqErGlCa10tlEdhfNK0x63Y/dWkScXgw5P0zU/BusGzwEzPgdEVLOS6jfrFWCX
	 +BQtBb0ZQ1VCMbUTYWE0cjibEO0U5uhCPdQepm/udWpBztnxfYbHvK/zS9Di9jlNrd
	 z9XHZckP+kRKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C737553002;
	Sat, 12 Dec 2026 18:23:31 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Sat, 12 Dec 2026 19:23:20 +0100
Subject: [PATCH v2 4/5] arm64: dts: qcom: sdm845-google: Group touchscreen
 pins, add mode-switch pin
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
Message-Id: <20261212-crosshatch_touchscreen-v2-4-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
In-Reply-To: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1686;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=ICX8jy1Jmx8CNSg591QpnbW3HjVA0cNbqKOpOROjI+4=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrHZEhVv+fk8D60FH1AtWB6zpjjLvQdUP3MMhpC
 Ul7LtuSMjeJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCax2RIQAKCRBzj5cqntfF
 x5KcD/9vS61nDsbCIUnGiiI4DNE0mxoUc04SmqA3Zd9KCixld8kBTKqz1E+CA0InmMsogqPn4Y7
 2WM820KcxdwjpDcRPR9PBZJLoNffWWhv2si7Yk0+O32S5whidUWptqec8Sz2XZ/vSTcdzd+ls4P
 Th2HuC+z2BKdydu7ulJ5v1hndv+nBJKoIzXID0Vw239bGmQ91enZw9DVrlL2E466tGP0+gIBX6Y
 YNzG+e6ulwNaok0etesSqGqKzMW86OlW7ikbALiwVEmuHpuYHA3f6gLKNCjGqPYdD8YRItBvtdr
 9VuMcYhrtZRlNp8tHFw41Cj1TljEmSS7vIlFp0SvWsqGQUBSif0toibHsLYpYbNhRuhtWj2by20
 GxtlMA7CgMWEr3krw0RMKq9qsIn4WOo70Vuu4i8Me5qz7W8UDi0il6lZxhxxo+vQrmo5La37bjX
 91EqG1FFARubHwSdrMC0zsXncfZYkPhIuTBXIxDCeLz5BN9x8OrF8jfVr/2sXAq8UKmnRsfw3Pz
 G8z8n1vEqiwv+u0SNrcs6xX1gCkOvjmnMY7boYzFAS4gwjqKGoVEeKiv0KjHXI3obJshP7YL37a
 7ZmrqMWSrZt49/nVCFK12i+NXNsbD94BEMhcJryGsVsq9Gyq3zZbfS6xyi0cGnuNEVbO+0v0A28
 HDSpb8+jCjxM7YQ==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com
Content-Transfer-Encoding: 7bit

From: Marco Mattiolo <marco.mattiolo@runbox.com>

Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
switch on gpio136. Move the reset and interrupt pin configuration into a
single touchscreen-default-state, including also the switch pin into it.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 31 ++++++++++++++--------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
index d811f7cf35e48..9a5ff3babc6e4 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
@@ -727,18 +727,27 @@ cam_front_reset_default: cam-front-reset-default-state {
 		bias-disable;
 	};
 
-	touchscreen_reset: ts-reset-state {
-		pins = "gpio99";
-		function = "gpio";
-		drive-strength = <8>;
-		bias-pull-up;
-	};
+	touchscreen_default: touchscreen-default-state {
+		reset-pins {
+			pins = "gpio99";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
 
-	touchscreen_pins: ts-pins-gpio-state {
-		pins = "gpio125";
-		function = "gpio";
-		drive-strength = <2>;
-		bias-disable;
+		irq-pins {
+			pins = "gpio125";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		switch-pins {
+			pins = "gpio136";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
 	};
 };
 

-- 
2.53.0


