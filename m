Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598781;
	b=19a4BBfuO8kcYGpVN/FvpnkkwXsvMIICdgZpgvK1kMx13hUCzqUjSgJ6K3SXwB0vVnqf
	 Wd9LaIm5o/OI5u0RELtcU3wG6JDXnJrmGJAg00snTNB8torSXgKcIEozXg1zm0JfitiWM
	 crZ41UBIBv24sXhOvt2SjOpMEg+repw8W+J9dTu4NwIYAuuxr1w6PG47zUkeKxADTZmy/
	 KAqUPWXNBocxYkh+GpNeZCqv3VXOH01w6TUpzdL7aytJ07kuttdwC2xTRAX+LIftqyRDw
	 GOM7kgUJNUN9vMAkGC89Y9WZNqOTJFm8Lin/+PSjzeh8TwKoraVp8BvAvV5v36t4G1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rKiEzgzPIHzWzKQBvGKCyGewB7KrmBqWBunm5KNs0fE=;
	b=UVCaQMLxtUS/9yaeVGgBWSxl//aEsHE1xtGRMoJdU+6l0qq2/slcaRkL4WyyJXWd52n7
	 dKeQ6OV02+ARC74IjaEQ6yCyZIPTKpQiAyv6w+GfQc6MHfHRjsLHuFWAtwIzdwEXOQWYh
	 UiMvSoJCD8CIMzWUfR3JzSYXBOMbe7FHQVg0bbTFPatJnkrTDmu/l2yJykeBcjbmqXPQl
	 ZB0Zv9+gujDjIbJTYbDySbRHmdfcm97+2EpCpsNOI4Q9lr2WaaO/mD6ax9Tg7wLpLTLGG
	 awfckbdKYBzMTYNCrHuhWIkvwFUCfjuvfACjc3gubgni9NYdhnECO8CxiM1gXzb/axA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DY6L4QXo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDF960A2600;
	Sun,  6 Dec 2026 23:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DY6L4QXo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598781;
	b=CxEZ/88lNf3cTCR8ouGXbK7YQ+qSly78hLgmqmIMzMloKIBTdeXYn9Iro5jxfvmrcNPy
	 12fwu+9xP3DTa+L0ATi9PJPaCq05NqTBA5k4mRf9VKnagvk4cK5v9c7NNWKle/ButAaC2
	 Qxl7DJHSAoJFHINDgBaaXVnUi0uSG5HeN6CR//Fedcjwu80zGDqH1p4e2th36EJHPH/ic
	 3C1yfqWWCs7S5e1YMI6gzLLsu54JrEmDey5pQ2p/qHG2jesfe0nlljRTpQYKi/AFHU7gv
	 e1NVctLwgaD/VjZ8S8J+r0hS1Eurvboc+bPTM42rNy7Gm7x8ByL8bpPARKmXl951T+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598781;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rKiEzgzPIHzWzKQBvGKCyGewB7KrmBqWBunm5KNs0fE=;
	b=C2kIubHO0ovWRlvcrCYqXHIMdAsedA7a97fv/ECAWaVY8iG1K02jd1hN7BUSN9xWL1o4
	 0trhBHJmUs5W1rCvHpLuN5PtGnXveSUje0E/NEFpFQ/t+ObiwPBCuZ/swwkxuhUkQ5SrY
	 Vxcwz3tuGrvIR+VhDzMZ+IiYoyqPuMpulFqTSy7enUVJVza2AkrXthXi9w0j1BgonyDLX
	 un0jAyfBFXL1E+LhnUXH9zv8Vd1ac74AWUHnUXbbHDGB6Cig+gHPDAka1AUiixG7fvGwP
	 og1FJQqc9OyIEjrk+elCeOOX1xawQWXJjFdfI7EwMKAkN85KTunnhkJeL5M2t+d7Mkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 235CB1F00A1D;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598780;
	bh=rKiEzgzPIHzWzKQBvGKCyGewB7KrmBqWBunm5KNs0fE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DY6L4QXo0/mDQ42AWymTlePDvQzu+eF1dn52S+/ejOa10+/M5Y50lTaI0fZL1aVZG
	 raj2HmPm1pXO2LcCvtAl/HdRdcecuoQxuxFD0Lexcr9XBNMMZPeYhcToofCAVKfdPQ
	 U79tcEi5TXwH/zWBuHPaYgrbXT777yEbnLKVLTZKFsGo99IdLWj++kP9T2CB1hU1B2
	 y+WGgMk/qbQVSAHrlvOlsAcm8WGvQa2QJ+kYI8VsZd9FlTMYFcjWF4GpbfKGnp+Fde
	 e4WHxiAXIz95KN8xDM6jAuzZg0BmXQevptT6gOZbPN6sSd8lBYHIYT3WENfZUvsrEB
	 WV0W5e2FqpHuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A9BF509BC;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:12:57 +0100
Subject: [PATCH v9 06/10] arm64: dts: qcom: sdm845-xiaomi-beryllium: Enable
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-6-96f5d7ab4ee9@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1896; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=R2dsWjB3/B0uENtNhz01mnS0yG+zjKYYs1eh43Sz87c=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2GZfqPvs4hb+PRZXUh08Iv6PEFMZMI7mak
 gfKK7k0XjuJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 csUYD/kByYncuMb6V0VJe1vuOxC0gZN6IrwkYL9ZGHHu5w7gdgRQLHhegMEWIC7Nf4qKdKcHNjV
 NdsYo11j8pWjeUwGNeZjCiEsPDEMtDkrWbL+tr8mFILfaYestI30aoOoBmn26j3mxkCv5M+5gE9
 Zb8a106WQtlX87dDqGFUaz8SbYV1tG5ZQHAUrIw3dU3+3k7NA2p0VUVPT0AqIQ5GP6pZ1+M0os1
 WP17kQ7MgsTlpsKHI9FS4R8svUIkxoXXZ+rrJ9VTCkHm1fDvLO2S+/ZzNLkwr8U9G/O5xtAsjkF
 yu9rdboi7AS8vK17hVNCbMNN662T6WsXN0NJZOLYRTE77twC1Oma8CQ2h1UuYXtPFzaR76rtG8w
 SvdsotsgmmZbDxCvaYxOJiYFfl1EL7eT12FPFcJmLsvFVQuHEjbwZggdA1oeimC8JXfQCApG/Nm
 lSBfvgReRgqm/XOKKLg+PjQIZISkk9Z0LbpVL4K8GbSKJZyPvf9/RiSDbpKlbgR3U1z3+uiYduh
 hQalsq+YgNWKKQowX2yqw+FtA4IcMiNR+kzjhYSa5M7Nr8W7roVGxs3epxiIZ3PSrxw1d+wXMjM
 uSes+1qtvnQBuGeOg9TlmLuTj9A9ackpfmKRKd0SrH7pidYieGQCvF+CsTMJPcm8VHFcTlbA03P
 k9fnBuEG+D0+9LQ==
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
 arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-xiaomi-beryllium-common.dtsi
index d57851b0b9419..8fce91e0ba668 100644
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
@@ -413,16 +414,27 @@ led-1 {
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


