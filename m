Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997675;
	b=J1oCMG6JK2qfvIJmhukTI9+DIplVX16VbsvEaRG1smxu4ZsihB2xdscYqebqDMIJf8z6
	 vFNYyyXKv3UMiqWFeTReImMgbIBUInQp/gKXWfA6KOCl0Nxh/5ZpLeexE7m5J8P2SfdcQ
	 dxxyXbeRt2pcYBI59DYAHRg/D3GUqHlW2oE0AuStoHYqtHU24za/+IYjuycf+1dsM6P50
	 fmmQXedZdM4rgDuruCaYEpLL1vZ5JCfo4/w585TVYw/McoaF8zGNuXcrXGeUp1N6UQkv/
	 w0MKeVOkIigcb1FKjRuKM9xqM3zScT7ciN5S/ssipFomXcueSttf182KRS4MmMAJr3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YAJMv1XkPKlUS6RDFJ37dp8gpLR20GEdxTsIZS5IoJo=;
	b=0CD/9iK/6Ca6xCOQaJ3pXHMXun0Zkdmb/BDxILB0KKIqfRDcgP5i/Hsh6Bz9JJu8EFTA
	 8a5jKxh1++mUQmmUcXrP7+Vg/kYRcarTt7QchofWFba96AE0FDqLs619laqN7JeqhztFS
	 J6+XE1VNZ2i5drXIcHBA/3O+xBFcydrGaWZ+tcQ8Uv0A4JTDpAY59M8XA3tshMuqCzCVh
	 tHnLmvvUQ7XEZRGBEx4jrWeiPvWhJXJEx5JTamv1nw4b9nkGDjBSrGBdCDwcGbFXxDnuu
	 XqB+Dgl+6kXWX3XY+LgAR6ohSnFZMmqB9l6Lf8MBSMQAlY84ys0fMPPD81itvQKmY2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEP6iRM3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC4B606A325;
	Mon, 30 Nov 2026 00:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEP6iRM3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997673;
	b=zmf2jSZp1cbyMx8YeoBNmdR9CTh1j+C+++OIA+ow8Sp0cFH65kdGkTm06RoFilsuiwPz
	 22rs/qAuyifJa4DWisUNMJyGOiAamdZynTwP1lIvnkaeLAf3/0WxDCmLF4WJLv6QRWLzy
	 eeNmryMZhmRToOnzOhMYtGyma+VvSumQsIepPuxSRWCr4KBle11DUJUTXbvwCCGl55xQz
	 dW2RDYmGDEOuyfEgUTVwqa9FigAXl3lWhPgl6vMQtZYkloB0Tw5DuMDFXmsbciZIqFk+Y
	 w/pZ2BF3x3l/h/fcZd8my8PUKks8NK712Q7nMGR47uxBNipY86JDuoe/rB1qp0+vQkw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997673;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YAJMv1XkPKlUS6RDFJ37dp8gpLR20GEdxTsIZS5IoJo=;
	b=iuaDs99/KLwnPd62CT/vmQief6Ogf6EfcDnhxVZhve6MpU72WPd9LbuIVGRWBDMCnWIi
	 gOwBzuHK3/GisLlwfVCUrQabOK+28XfClzHnzBfzhAy8rdiybe+LzyhoAd2ym9z9sua8S
	 VC2tahl9ucOLb5yL5HHqvn2eOafIljHikuLYkCNJDpHJelhr4SKqQ+ps4IAPDjVRK+nGG
	 2v0lqyQnB4pfDmY44mleI5ajlnDthLrNZznKc6wZ5jR8jhgkIuffh1m1bYPXZBDkHxEQH
	 tErx8acHQH45d1rGjfaqVHhGJs8M7Hi02bXxBQyA+/hr9ADI4aG0HSyv0kKgleoe9Dg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 133B01F0092A;
	Mon, 30 Nov 2026 00:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997673;
	bh=YAJMv1XkPKlUS6RDFJ37dp8gpLR20GEdxTsIZS5IoJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MEP6iRM31n+jnNWKgQngb9hkGApDEPQXxlwox+CQd29BEXFft0A0wQ3TLKYUDr70Q
	 tyE2AQRL5i+HMq7QpLjJvuTDk3oPCMLAIMtkOVti1PcpIQPKNqI/2xK8ZkCXdbca3s
	 DQOByezkBTXGEVKvRCBRgr7y1KmjgGZX17RXYZ1OWXuuaeJ4Tkc78nPxEs42Hxbsq3
	 ULo3woahjPByBue9jgevQFPhMDGEmqTzGTxB+KtnjXpCDk6YVvS3GVVWhM5FDJaPLI
	 opHE60BmBu+cabK8yEgKfWQtUVeJfQxPADGJoUL/T8zXFDzZka7JNCON3TpMPq0HRM
	 V0TktwFqMKnCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2EEB34E609;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:53 +0100
Subject: [PATCH v8 6/9] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-6-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: David Collins <david.collins@oss.qualcomm.com>, 
 Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Fenglin Wu <fenglin.wu@oss.qualcomm.com>, 
 Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1949; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=TEtvhECtI/ftrvDfB3vOH+4dFr19QBGFmXFUa//0G1E=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/FMXesPtk4xkrEe2Ch4o6P5uLfeotZJwtjX
 5Xyq5A7ueSJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xQAKCRBgAj/E00kg
 cm/nD/400BVm4/teD94Bo6O2+T5Dva6Jl5RxIXXdr7YPd4w0fzr2w4dbSvEUz0bg+F30usy83XO
 wJgTbsUQ+FI2B4m7M2oYLGZHrazRldowfBfynZ2ePtRQ8WnVFMl1RI2vBN2ziGhWnwwEuWA92x4
 wbSqmTPgDh7CMGloHAsBgRx+n29gfxvUaMUFt2zat11SyonM1U1p+Kwcq0sLy4pIB118toCI+DL
 lYNG2lQ4L+bZZJyFlGKwi5McvybKQsQiATwrhIhPMo6tHxm7gax7K/LY6kaNVlInOGl2oYbrXYI
 fAORVuRdC2FjZPimN38rWkJxueWoBuXPhWHCdfWGtRu9h+DQB3WtrbZThHoDEb8M7USsYhprT3e
 L1DDCZ+7tshx/BZiV7bNcHEopPj7/eHQQUgSeqJ8eVhSNfPsMStjq6eMVdIurI3UzEU0xO2VnHU
 a17wufnyvL1SMtusJCkNs0dbSDVImV26DnZiXw0Aq2A2vkhlS6KJyF95n5bxwVQUNp5xGDFntLz
 NiIH4WiGQvQlOseGhcY3mG8hZp8C3DyHYZwz6dRjJ8Tjxg6pnu8mL6Gc2Ri+vfVQp+/G3lKQC7X
 3ZHr4arWkFwIIsFWSFrY1D5trjI5OQbkAEo2JcdqscvvhCbauPr+FiYRjluHpoLyx1Ohq6Fax2V
 kuZMlPuNBdTG4kg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The Poco F1 uses an LRA resonating at 205 Hz, a 4875 us period rounded
to the 5 us step of the RATE_CFG registers, driven with up to 2784 mV,
the vendor's 2812 mV rounded down to the 116 mV step of VMAX.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi
index d57851b0b9419..0b9940027caf7 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi
@@ -1,13 +1,14 @@
 // SPDX-License-Identifier: GPL-2.0
 
 /dts-v1/;
 
 #include <dt-bindings/arm/qcom,ids.h>
+#include <dt-bindings/input/qcom,haptics.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/sound/qcom,q6asm.h>
 #include "sdm845.dtsi"
 #include "sdm845-wcd9340.dtsi"
 #include "pm8998.dtsi"
@@ -413,16 +414,28 @@ led-1 {
 		color = <LED_COLOR_ID_YELLOW>;
 		led-sources = <2>;
 		led-max-microamp = <500000>;
 		flash-max-microamp = <1500000>;
 		flash-max-timeout-us = <1280000>;
 	};
 };
 
+&pmi8998_haptics {
+	qcom,lra-period-us = <4875>;
+	qcom,vmax-microvolt = <2784000>;
+	qcom,lra-auto-res-mode = <QCOM_LRA_AUTO_RES_MODE_QWD>;
+	qcom,lra-res-cal-period = <4>;
+	qcom,play-mode = <QCOM_HAPTICS_PLAY_MODE_BUFFER>;
+	qcom,wave-shape = <QCOM_HAPTICS_WAVE_SHAPE_SINE>;
+	qcom,lra-high-z = <QCOM_HAPTICS_LRA_HIGH_Z_OPT1>;
+
+	status = "okay";
+};
+
 &pm8998_resin {
 	linux,code = <KEY_VOLUMEDOWN>;
 	status = "okay";
 };
 
 /* QUAT I2S Uses 1 I2S SD Line for audio on TAS2559/60 amplifiers */
 &q6afedai {
 	dai@22 {

-- 
2.55.0


