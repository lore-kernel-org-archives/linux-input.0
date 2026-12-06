Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598779;
	b=SpfkQTmKZAnLImS041vQ0KBDOHGUOiMcdI4bkO/HHWQMvDDSezbSfR0iIv1bJp9OKeH2
	 gzOscQVYLP3HofyPVlqnPllsgeOyuQTqJf+pjN48jUTzF0K48Ss/lCVABQj02ZMGXMQrS
	 EsQGlJSKcSYWed2cRp/OVQPOGARvXNi3h6LCuvPfXxwqjsJSw7ScdgOmRdEjapqZK6amC
	 4axK+u93rkMPGX8wChhEoX+WOcCm6JuXEMjVhISMO/K3GFVa0SLgdN4oYVFmnp86SGN0A
	 qxOguy6xZ912AvHVgv3xC0ilRM3wCHalzpxq/lZsNeWPw2CqpZG94cmCRBpjabeOSEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598779;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4f89+vRy0/guch0Poo5NSTI8uD/lU6pW4/IdQjiWQas=;
	b=Wb6WKpnC2LC81ee45ebmuCXJ3TBcaAW0aa2578vLJLd5lN5mYNkCNNpZabCgi4RwOyPl
	 cVUSJm9DHIR1LJgQuHS5Uk6pzpoR0xqDqyAXNGgDW4fxZkeXOFTZOJeR6tw7prF6NbysF
	 PNyOGuCqEpKRJ9jmh1uzx65agKaeMh0q8AtPgFaBNszjn9aANKBgMjPe0GzFJB6+K3v+g
	 rLrQFFvCb+ZkisLWiM6vFowVcicLpNLmcs6lq70oqdgtxGZ028zhJ6USoWQzBzzCmhQPf
	 V0ccaBAPJb/9bXIvNoOV3oG8btHNTmk/tNkpqDwIkgHJTwOGgEElzdruIg+PwJ+mn9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdiYsuN3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C06606A326;
	Sun,  6 Dec 2026 23:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdiYsuN3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598779;
	b=TXzgj7V3jPB8utWuSbpYWUQNokbom3/TIlsXVSH2S2Z7VTTOVxBUaIA14kT5LW0ZS4Te
	 Bw3Nkxe88DrT/UWr2s9SUN4bKEVZUy6Qgq/z0t4ReC7yn35pp42J8lrenzlDfnfKosIoG
	 mvu+bFd5vxIIc+qdYjM9EZmwTjRFf5ozmoMmzNPZ7knknr5pJpyJc/qvnLmWg50lqWZVc
	 RFM2rND5tHgFxJLtMlhgPN7EaFZAXENGS5wS0uJQZ8I6oebMRLdM7C0+U1yb/Plil3ayY
	 ehjCExxGRUAAvv0r00AuRxcwu2h1JAT1fEt/lGN74poSgAtC1sUKHX39hdE5Q3ZWwBw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4f89+vRy0/guch0Poo5NSTI8uD/lU6pW4/IdQjiWQas=;
	b=C+y5OpqwDd1pezNy/Y31NXl0GoieVbbXXSVCb2yuyinrPwcRWGPmTsj13e06R3YxUmjK
	 hx2wYqGK1iXG32SNtdjKUxolT83jFZg/vpfxKDA7HLCRscy1QZmVH2LI4ioYRPtyOOnte
	 HnsMibmmNlZ6btgXu/V1XUfDPAiZcKWonl6zdlcnQbM4ASjKNlbeaHy8+dqJAONTtQFrz
	 GV2K+SmcctzzeT+cRn0kSP6jymK5lMpzbgQ0DXySY01n1R7Olx+v28av8eXLCOxlEzj6P
	 D1f4Xol5MaOYGeBfCELU4Th00hZ/UqL1YUFi/LArpmU2w6Bn7/k2H5JbNJ5Os9OTqCA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 224E31F00A1C;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598779;
	bh=4f89+vRy0/guch0Poo5NSTI8uD/lU6pW4/IdQjiWQas=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UdiYsuN3Ck/sAXQWAz48ru4/g1q8H4d24hWI8qOMTposOFr10S3LAJv6xJvP70TNO
	 LT66jd25/DwOwxIhVPzRpPTyEXYBgXzVlWlCJ2hXWASN2m/TU1EJbyOqp7ozdg6GpD
	 jBKCN9Md6nIIotzRW7qL2DUjapoA5CELvWm/dubKRKOZ0RmyCSw0Kdlid1EdtsFn4Y
	 eEuTReuiuFKMfihVF5t4ybRUiK4NklQzdNgsM2/nK9TiU5Ws9kS6antmGOj/n8xN0o
	 qu54t7DnW7le0OOPxx5SXxTRSkanJJjcqjgnq36n5h+RGgyG70CfHqfQaES+hsjtaq
	 qmr9vDpwW/PkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 101D6509B8;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:12:56 +0100
Subject: [PATCH v9 05/10] arm64: dts: qcom: sdm845-oneplus: Enable haptics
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-5-96f5d7ab4ee9@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1929; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=KslHDlOCvTvwcJFcF0391H/SkYXslJpT4gtl0a2NIcg=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2ELHWhKuzv5G+0yE7reJh2Vuewtm8DtVnN
 f6nuT9nd1GJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 cliHEACzi+k1CUrTkZ+1bmlK2tzo5Xt6fkZAtQWgP3lUNidZ9vRT6MVbgmCEkF7J2FeEGpr5/SK
 JKgXTnc1edr0e9UG6f6A93+GrVJFGUM2emXsNb7GthEypw7kIbahIxTq9X270/SKJ29i/2TnnVT
 FqN2Hdy/HSMcOHqSrzVqXdSBzzuh+qoUtVTNqCSYPnp+usji9OoyYK56lOUVDEbvr1cvCY9A3tz
 oye65XlG5HCMWY9f5bjqpJU+UfdlZH611jNp0sDrGyGusKDMJi8nWMSDfmFG/9qDj/O8q4LY61F
 cAx4xU9n72M+LpObb43MX03wfvvK7FcOzQMl8+Y4GkShnFqdcJx1nDeq97YcKjtU1DsLLCHWNyg
 HzoQOWbStmLabF5AvcKAtruSJVdwCDvjLsFNMUJwIZOZzzTKO8BRdevyqYh82FyXaOFC4S66wDn
 kJpWnMefPb2A66n84F0QrRcsAYScqzz0L+/Lskv3+9K0FrvX/kzhl0C/qTSdx2QFGV+BGavD231
 +0+rf0tHhvxngwsxyxTrcbR6NeKD35KCUVxu6jdu6Y7FZWmcvIyxTd3sJIB5/sDGY8qa9Ttd12J
 KvNvUHsoyMbjONGZX+Rn6Rj1WqQO7nwVbFM0REm5ueXDtiGddd7/rRWUfmw98W9WO7CmMmCtw9z
 xGGBfKwd1RWUhtg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The OnePlus 6 and 6T use an LRA resonating at 235 Hz, a 4255 us period,
driven with up to 2088 mV as in the vendor device tree.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
index 1df09da3c4d71..9c3fa18c57af3 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
@@ -4,16 +4,17 @@
  *
  * Copyright (c) 2020, The Linux Foundation. All rights reserved.
  */
 
 /dts-v1/;
 
 #include <dt-bindings/arm/qcom,ids.h>
 #include <dt-bindings/input/linux-event-codes.h>
+#include <dt-bindings/input/qcom,haptics.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/sound/qcom,q6asm.h>
 
 #include "sdm845.dtsi"
 #include "sdm845-wcd9340.dtsi"
 #include "pm8998.dtsi"
@@ -660,16 +661,30 @@ led-1 {
 		color = <LED_COLOR_ID_YELLOW>;
 		led-sources = <2>;
 		led-max-microamp = <500000>;
 		flash-max-microamp = <1500000>;
 		flash-max-timeout-us = <1280000>;
 	};
 };
 
+&pmi8998_haptics {
+	qcom,lra-period-us = <4255>;
+	qcom,vmax-microvolt = <2088000>;
+	qcom,lra-auto-res-mode = <QCOM_LRA_AUTO_RES_MODE_ZXD_EOP>;
+	qcom,lra-res-cal-period = <32>;
+	qcom,wave-shape = <QCOM_HAPTICS_WAVE_SHAPE_SINE>;
+	qcom,lra-high-z = <QCOM_HAPTICS_LRA_HIGH_Z_OPT1>;
+	qcom,brake-pattern = <0x3 0x3 0x3 0x3>;
+	qcom,drive-period-min-variation-percent = <5>;
+	qcom,drive-period-max-variation-percent = <5>;
+
+	status = "okay";
+};
+
 &q6afedai {
 	dai@22 {
 		reg = <QUATERNARY_MI2S_RX>;
 		qcom,sd-lines = <1>;
 	};
 
 	dai@23 {
 		reg = <QUATERNARY_MI2S_TX>;

-- 
2.55.0


