Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997669;
	b=XmvT5ky0VY6NNGLN9y90BkcKB8oqv2QuACCXsksm18P1Y0eWcZWxrUwp8udu8ZFg60Jp
	 wL1kqyi6dd0BQQwDoqbAfj129HnuDPLyQdhOFsPemOzLMtvS93BENAA7djwSC31aPJhPN
	 HV3QTmCM/piJFf6J7KanQC2h2g6WL3s4wF0egqnnYKEfCdTspzbEjs0VOrmeybTY11etw
	 jt8eL0YiPME7nVZiRprhiGwPKQULwreyx2YrXCdLLWNc3TXQ8xbS3utPvSs7ClnADf1ah
	 dNJbCHjWNM6ozbYW3cQIpP4ld/HQRDU/Cppf0DmyM/gZKIt5gTcluFgrO9Eu7N4L/Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997669;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hzet6N5bVcGBDnP+SHv2h4IAsuwU00F8AgzQKdXE2nw=;
	b=Ka6lo51i5KmOlp2PGrhzKjdM4LAkL5VazQUapWffY1LW+ipmFm4tMKeqYBeiXYwizfRi
	 jqjofuLn5d4lktIGZdAgynrC6VhflXRlP2I+Sy2wVMYRpkeO9SH8/lxcZAdqeTM1n7TIj
	 flDnH54SHt7FOjGwaZBv9GFlFzsz5VbAk9jk0ZClYFL2R7rbocMndxKB/8TL2H+HmioNA
	 S0op76ArzS/sVHCbVuXUrpHUjpgLIzon7zSIjpkmd+xAciOsoX/jt0Crg45DZ4rCgeaY4
	 bO2vKqvJzK3rZSHW2dldGSxoUX3DUlrpXH3fX2ya8fGEsTgLtQNs3uk81eMgQJ35wVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Co+QYBON;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B40606A31C;
	Mon, 30 Nov 2026 00:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Co+QYBON
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997669;
	b=LSBp1v9Ix6Wz8ZICTcRKEKKgv4fb0fInRWfkDP6vXSFF6UxKiQ9+CeQFjicrmvos9UcC
	 DatC/ZgxIFkY5TqskZL4cH27NuLQGDKQ/s6WY8UylgCy+6uSm4PzVy40QxiD3CTsh+rLi
	 1cSj5Y+2Ct5Wgzzk0I5hiDPrGlA4CYVr7vM+SUNSA3jkLqmG9izK8OZuCeTKn9CfKIjWH
	 lqvB/Kp2TfkQyWGoVMR04JbusQYI2zBjkcf1iNxYG498LceLo123EISCPaJATaDTAEt4G
	 zV9ep7TmII1LAsuLVlHxvtGAYg9gJvEpv0LA9LTqopFzPCxizeQltaRW00c+fdnZ3Mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997669;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hzet6N5bVcGBDnP+SHv2h4IAsuwU00F8AgzQKdXE2nw=;
	b=fOt3GyU1fRwreFFBRVv50tmWQlgMqI7y7rqx/mCTBRLqW+3LvcOe2XJNGAcbSJ7amsDe
	 M2R1avZLUQt/YsOdRvklw0JT3CKsfvYLkoXox+Njwe4liTgStSbtv8VG176YfnF3jhD/f
	 9KgZQK0Qyp+oGI+s9sXSFG6nPh0OwOCZ/gXENq9K6Nicr1Tg8GS0iimCOsS95hAy+HdsS
	 2g1RhJbhAAkdmAUCxcyEw3HvBGQGF+r5PoaBhVmfs2DOi5TXvVBWdv28UXx3mYIE/fRFf
	 1qAQY80OIamL91s1Es+uFl8qU6+bkl4bHwEZyybKNIILub+hFld8YDH3KONOLABT1hQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10BF01F00926;
	Mon, 30 Nov 2026 00:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997669;
	bh=hzet6N5bVcGBDnP+SHv2h4IAsuwU00F8AgzQKdXE2nw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Co+QYBON38DAdQqf+sngOI+DYXbtmXV7FB9Px21XJ/9mie+VnXHC+JDBON9AzkU2x
	 GGitYHnevS16R26iYyVHgLP2Bl/42+L5eXEL0QrB51v3Om4E/nuCYbKoy4mXNbBxNE
	 pzDv0mBRdjVygyukUeNkyQTcPR4IA9o8q9oK/1mIAttCl1osILjBPKH8CWHx0oWST/
	 QheZU20v4j7lcOFqzh8K97DwC8eK9VIuWuHM/d75qdiGN0ixLMZkmBlG9OaJHkk5zc
	 9Wt1TDV1zC0ZtLKIklD4nmHxjUkdHMp6q8FkKDDNy2s0aHbY6z3Vovd/mtJwPLjpn2
	 HGd0yykG8rR4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CA6C4E605;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:52 +0100
Subject: [PATCH v8 5/9] arm64: dts: qcom: sdm845-oneplus: Enable haptics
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-5-a64ecd72d3bb@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1983; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=YCm+setULJuvaMgzZWTiENuhZnJtfCIo8ZvJ4Fe3L0Y=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/FLpnAbw+5ASuM2MupU7E04d8JkVNuB/EDj
 iPBiqVgPUqJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xQAKCRBgAj/E00kg
 cjrmEACTH3WalxFSeXNbLWiUA3auPlXiOuHUS7H4I+16qDcByDkMTRsrjPlyIz/nEz1EzgTf09K
 yZsWzgxxj1SqI4jqfeN1a5glGr7EHdIWgYAzFHxZ4YL3RZcAuFtDXfz87hZHC2ZE9ZN6gMbHVbI
 GG6mWnCYFqoxw7EYMdNHFF+i/R8vwKmYy9dWujZoi+kl/rblhntgvGwqTUD4KVJeK6Ae+wk1Fp3
 pPLhOafG0FEX+lIi+Q8lC2r/Rb2JUo1UZ/XqRRPr4XwiWjxnzg5XyA3EY4r+If1jwthb6g/dz89
 8QWwQlBwsNQx+KLXS4pgJkYq4/VqK7S7vVo9Pt9JukCqVhjxhC4c4C/48EEyKSCA9dXV6bVjoO1
 FLgq6rNQjlYpiZJ4OVjDs55+ycYReeRQd4rfXHn2AGhk3qk/tM/eHjhiJCQjtp7b5plygO4twUi
 81YAKQFCtCc8qZbzyuXU1rrUYK+F8fevK25H8ApYztd4PtWufRAZuMRUOhyYkUU7seU/JKRi1iT
 wJwGJhM1BD3ALYMEYKJYr28GW6Ap6aSDHkbDBi4xZdbT8/3yittomAyQ5dNQ+KuL0GsDoGdbcH1
 soqYJ2gbsVjO6BlN+JfTEus0Nu/dsplFqVHlAZNoUUirbXaSdxHSN9iy2ewlLsnAzJB415dxHQp
 w5J5HjEQiyPFi9A==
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
 arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
index 1df09da3c4d71..1aa1b754de3a4 100644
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
@@ -660,16 +661,31 @@ led-1 {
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
+	qcom,play-mode = <QCOM_HAPTICS_PLAY_MODE_BUFFER>;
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


