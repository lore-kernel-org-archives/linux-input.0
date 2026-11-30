Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997675;
	b=eGjKUWSCJ+mNfsU1i+T/CULyqTKuJuiVx9NNbUG+dQPmVJ5RRnpHA9fdOFWs3zmnYSxH
	 MoyQzlhThh9Yd5t4NxDbS/+YbcvLcmBYsHI4OiIAs3jpbjMCUTnsjoI2lu4N17I591NMm
	 uV1MjH65zrIT17AWXBt5P/FHRFBM2NncgiGXbc7wrai0/pdHuTZ3P2sYCT8ZNV5yVOdQB
	 rgLhkBGZheMbwR17T6iy4c6AG2tzS/Vx9ZMqP+lYJf+RhWWY38RAsYR+9QZZPHaR3BdSX
	 52dAkjDy3iy128CAxx839XJdwTcp+hCaXV4IbNa/k93hL2ZjWaHcJqone+70H1ISb+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2bxOpQ6ffBY+c9w4A+8+yXFCDJ3WOzm7t9gsMjLY98A=;
	b=uny3ZEQFgh4stC+6CfGOJ4Da/CXZjFA4N+ZOJ0uZ8QFblsQsYnC33Tk5yWPfkQB0pYPZ
	 Cfpw0AifzXv2pOF+s6/gXEo4F2kHEuWB4gCrw+xOEXq9BgU39EBqf46AaJxhnveZLBPNb
	 wTYam6tnUHkD7E7nRQcMWDKWbDGb3hOW+8NkZq0I2nu4PxrRu99mPfnim3inmdaUiy+xL
	 06vzCw2Go60aIrlLEJKvEJMuni14tKioAx00fUdDBRwiLYQ36zR1upEmD9RaXbzvTIA3D
	 65P+WY8pT1OesmDS6hyC+P3bL9QNNLMf/OTN7GWJA+/voiNTez59LBR63efIC9jPH4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMzch0GP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC68606A32A;
	Mon, 30 Nov 2026 00:14:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kMzch0GP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997674;
	b=sMg2PhJtbS4OT3W5hOLM9z+hs6Ehjd5/aSIqDhPoRsxX/VwrzXuVZS+bD63BqApVCo+m
	 htmm0iTO9tgS0O4T5n2HGuda5PnPRP8F0d61GQL/k8V3WguLmgYsf5wqzZN6rJHYj/SjV
	 R6MKXEu7sAD4Hge/059z0SDdd4SHOkDsLtB82QlJgKs2KQLmwkYDH2neA0UlIhARnTvOm
	 7ynhazUmfyyi9kC4V4VaXxc/Z67tKLDJtaI3eTxXfJlqojMtW9wUZvBt3HD9N7g0kZD8X
	 3ct0EbGQxhgI7j99Xu06JUe/2gki8tOvU3az02+8Y5HKBmng05J/YJSYUgL7Edn4Gtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997674;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2bxOpQ6ffBY+c9w4A+8+yXFCDJ3WOzm7t9gsMjLY98A=;
	b=doJamu/T8QlTVZqd2lamhk/VRJFlChkWxxHj1U+3UaDfJBGovn1//i7eqpph8s+6dTn1
	 vC3WJ3pisGFRDuTAgrtaKaVxSloZ96IYJw1YZrS7uXgzLxGJHtlxHlMfd6LVGieiO3Lu8
	 is3fZc5t/7T+/Qui7r0Byk/bPFvNBbC8ZsDSriL6VIgnOgXUPyTwE3GRrjkkDyJg9D1yD
	 /41W/nkw7xJQnBGAfTZiJXznwHVVV0hpMPBvCGufc/NysNMDhTy3L8ZRwIP4J709O6STM
	 jtgt+WKPbHHDU3y8o/nV8He5sNBtZhpcc3HlxdmVU/n5GafJCjyA3bs5d2XcrYmQGRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C47F1F00A21;
	Mon, 30 Nov 2026 00:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997674;
	bh=2bxOpQ6ffBY+c9w4A+8+yXFCDJ3WOzm7t9gsMjLY98A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kMzch0GPALs5xHMDs7U+aFn3BsnBsbkANLSIF7n1Mcx/AtRJj7wA/ZmJi3+Mm5+Q5
	 Ddqn3ENdpOIg4trIUAvpLqf+cuTAviknia0F8Fx0bBrv947Qcsyv6fvlkgPyGpsvMI
	 v54RN+ClfRfmWSRTon6Jt/kwxZrZ3DRY/VlYpxJuiXRZsCZP6ub9ynsy9boyQUglpm
	 YZRKDXcf7QCaLnZfw+MplVdUZvX+7JXuLqGhR2Btv5tOIuauBThKtiWBys2TsYwpU3
	 A2AClSxkrEkJH2+tVNnAFRlgv7H/CsjJNy7CS1DN2COF44+KG+d/L6ycGz6T2aQDSN
	 beIO9NLBAaWiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50C974E60D;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:54 +0100
Subject: [PATCH v8 7/9] arm64: dts: qcom: sdm845-shift-axolotl: Enable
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-7-a64ecd72d3bb@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2069; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=6Fjr6BFnAzDZPNQiRQ1NRP0cA5nt0+sIf38ObxjBhQo=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/F98Xp8Md+mJH8yu/PebV32I575kvSWbzTV
 EjDEeUf6P2JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xQAKCRBgAj/E00kg
 cgRFD/97v0bW43fDf2KOUYi+r8DZK5EmD+nOIeHfEazYlvFxZWpnn8IUbjVKgpntCbPOzyrFVPi
 SBa6eVUyRMWdSYCY71llGAFWBr15xFQynTsXve9pKimPvQXGT3ndge8jfGjIB1eflW7nLpg1YKZ
 yunKPjYYExJS83blzDhHd6Ru5FYMisVbcTFl7iUBEaufikhZ3KhPeJNEB/9L7HWJGKjJFcpVGnA
 rBUmVMBSkqsad7Wh+ZiYRI5pTGJ9/uKx68w6/Ljk1aoIWJaQNDyFbcwl8tdzxCesROVdZMMeurM
 VFoKZC0scBmmWyWjczTrTIMiVpMH3So6GOHovYF6bHyKHFAsH6JvyPyDsX+FBeHfgjs9vdBfVQq
 sLEzaamdlGOZc1w9hKhJmb7k3JQLOgfURDVCKXe3mx3p7si/B8kT3i/Cu1n/UP0WTwVcKONXXty
 qB4kMyuqH7PeIEvo6dEsfp3Ny8iaIH0v5k6xoGWpzuMcGN4nbg4h0Y1bajX5EvrLREUxcq/nq8C
 a6yqUsT4wpLvLSCd2ZxVLYC5O3+L68loN03BKLfXplO+uwE1NGpzNh6xDSD7e6MOrF1koXMBmP1
 FsKjBHByGPxL8xWSo7ZBshXikQlL6gNhZ0B1lFTPtVAnrl4dU+/b/eJ+kG99PJPXdd7YoC/91Ec
 4N2Hx1HfBaxB5NA==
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

The vendor driver uses the quarter wave detection with a calibration
period of 4 cycles and the direct mode. It drives the LRA with a square
wave, the QRD does not override the default of the vendor driver.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
index 1b0eaeafbd517..c15b01a5767d0 100644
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
@@ -600,16 +601,28 @@ pinconf {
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
+	qcom,play-mode = <QCOM_HAPTICS_PLAY_MODE_DIRECT>;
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


