Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997671;
	b=4uJPk2fEdbZ0UJ/FLE8EajCfKcaFdRsL5J6qqfk3xnlRQFrY2qExbr4NMxFkHctJwG+U
	 hoNMH11QVHwDD+9dStq3dBMwoG4l1M1VEPZR94OQHHEYLTTsEsW/z6cgPvjrV4ZtrZRf/
	 Tnugo8kCb/SR0VCQimxlrAvsFC/1UtT0zbzGicoryXqZs+dYMcU6sEf3mWX0v1a/5KyMP
	 gi/4nDMt4mTj/AmgN/Po4XtiRGE6sH5WTd4uQ+OT0ENYzGAr/013TfcmnKLd3l74FBhRp
	 F5hv322Nr7AF7xVsD1RzU6ixWsvIplvm9tRh7bfmBj5F6ZaKys8KtC1aAh5k3f0lCsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997671;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bC/mmcgKSnykAKAYv1OZPodJEl9lalyxKxeBI5j5mbQ=;
	b=nWKadJsNO5ehVbEXI3JMuShPNrNdLY/5ys5+RKK4gtwxP8uFPhDo0IsVHdEWFHRmDiWx
	 zm30wkAwLSIQAZW8MLvaLE7E2d4ZgncaLG9WVPRpcGjm0HALtqBs6L4ZCNCbRj5+JU5Gc
	 g9t2II8tg1rl3ddwNaFQCynbkcdB1JeealqxRXKCOFx2UDlhc8WD5SWpxJwQRfRn+6XKt
	 FEDiNNq5EYWLVtBCRotvUXPVZ3WQt0O0nDOFolcN1fl8CkvZ0QXGuG4HdoLZ57FTaEMud
	 sC/gWebMKA7EOCFKuvo4W96r6qkG4xINSNKVoFSPsfumusSXCFXjtgFgGW9xMKFru+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIs6QFgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FAF0606A32D;
	Mon, 30 Nov 2026 00:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIs6QFgK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997670;
	b=szUi4Uz7C8U5Yth6o50I+R1Jmx1fLEZtkz+aayKh/GjMKjx6sW2eIXxyfpT0JbtKg4x/
	 Wn9oT01XUyes2A+LAAbMVzXJJfdGTx2i3f8UJjhir/pcVI03rOlBvCwqjQYTLvoLKRrFf
	 0F8n3JaQLWDsPXoztU7PcWilM21RO7MdgHykhP7fhMB21OHKAdSg7voyk6wEcpGvSSifk
	 sVN8nQD1eHdt63+deK51Y8lmSDS04oJgpLS533q/VFJhsC7qcZfTT6BwVlAhQN35CornY
	 PZn33XdTvH8TE/G932Pawf79XQTC+GEinhc1IdSPwGs1Kw7IVPMvTelSTEnJoPATZUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997670;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bC/mmcgKSnykAKAYv1OZPodJEl9lalyxKxeBI5j5mbQ=;
	b=H4SPrYC3CxG/JWg2WRafxFbNtblDqWIsROd4Pt4lkFVNJPiCMbdQfo9BVbWgyLnFxzGa
	 TCM776qvlKwSdYnXuItZVNnDpAouEiynxOw+89Lo/FMnzBGztGzXIuqGIQjVHrPt0DQv5
	 spuyVeoQKhhZNza/7oosgCW9skd5jYAT9oy7syWm9fwvqCLuQ26WZT3SQ10Fb9GTo20L+
	 5wf++XrsD+ob8pPrXvOjAsQczcwJH66XjM01JAoKdTuMTAN5oIt3Wnve063NN0xuR1sZ/
	 uq5gojRiO2IzSdZWA0LT8xHBO3r4+EftH13XAz4HQzbI9kjLpLhjmLbcG5G7UvgSaTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F38111F00934;
	Mon, 30 Nov 2026 00:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997670;
	bh=bC/mmcgKSnykAKAYv1OZPodJEl9lalyxKxeBI5j5mbQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cIs6QFgK9WCXA7S5KSEOkJV0EArkmDbvAf38gLn9kqSYzoZUPlemlZh5wJXN4BaPH
	 Ml3EvZECU1UPr+JCRdgLSHgzkw053DNAii0A2Fg7RTcENVbPUKrooZeA1dcuHGs6KA
	 6U/6ntDpefojsWEhTj3yR8cQ/JUct3AcogKGvhHK2lQO06yNiqWTGBbYe9GB6AHJ4Y
	 gR+JQ983P1A5C/+y269HrQ0Ncg4RENypxpKl/ZdDIqcGd/Jxe/+Nzl2E/IS7qWpFZv
	 C7X75GScvtZa0C7KniVzTIFWDVbWvBtTHD2y344G/9R9MTleS4sGHkvSIKVXoBD8+l
	 4c5yeFBZecOaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 929264E615;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:56 +0100
Subject: [PATCH v8 9/9] arm64: dts: qcom: sdm660-xiaomi-lavender: Enable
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-9-a64ecd72d3bb@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1826; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=/0ACrjVri3GtWcZnRonAPW3rv+LrjXMbfgqlcmRgPXo=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/GEgZlpkDR8W46GZ56UKn3eyf7WYonMpnWs
 sVxybYFICOJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xgAKCRBgAj/E00kg
 cjlwD/0cJ2i9/OccpbL2MNcR8/XhysGGB2jslmbYjnAiWOwCFF369d8A7G5zYVrIYVa4pEa0EVY
 Yv+meihlJqs2qPOzK8tAEvn7zwQJrECHMRjmQ+Myo+hVktefQpQRJaLB47mRkeJuF+ZjTYe7eJ5
 uQ84HkP7lk6Lte+248liHC10x14lHfUlYJ/MoxBNhdhuBx+dms+00NMdGOkLjcaSjCeOCscHnFT
 Tg3lkc2xHCFu8/EGhC5VdmO2Ow0yucBh7t+lFatE2YDN5AyZk6Uw0XQgCu4uJEKi23RCFFl3R2L
 tPpprnLrDAgwTF0B8x/ZYc1zPIDyrZZja/jqB13pns65kibRhF6bVZTCvCf2HnIBcFEGcszMpSM
 Uvnt5CutauJabrSqJGi4+HlWn1PUdYnTT6WfNF1E6Xf+jHHh/r/o/GbcQbFSXYBShOvuTZhWkq0
 8yOy1CM/19u+2RZMuYblmMDLJOMWQC6NA2H607W8MupmZMi26GHoemS/b3ZQ42ig0lLRYbH/OTb
 aKTm+Atcav6rN56dhlqBXLcIEQmen8Ch3f901BGm2E7Go+D+BzbvfzD0NNifLhiDduzhu+dAqYW
 /R4O1wakNCy7clVnsZXH9h0yyDnxmXRnntJLIh/QebfQ5vH3wMj8dcOzcvX//gofJFqlz69+SAU
 +t+z4y9qbtvVjQA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The Xiaomi Redmi Note 7 (lavender) uses an ERM vibrator driven by the
PM660 haptics module with up to 3132 mV (the vendor's 3200 mV rounded
down to the 116 mV step of VMAX) in direct mode and a 6665 us sample play
rate (the vendor's 6667 us rounded down to the 5 us step of RATE_CFG).

The downstream lavender-base.dtsi also sets qcom,lra-resonance-sig-shape,
which the vendor qti-haptics driver ignores for ERM actuators.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts b/arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts
index a9926ad6c6f9f..81d1289c98642 100644
--- a/arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts
+++ b/arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts
@@ -6,16 +6,17 @@
 
 /dts-v1/;
 
 #include "sdm660.dtsi"
 #include "pm660.dtsi"
 #include "pm660l.dtsi"
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/input/qcom,haptics.h>
 
 / {
 	model = "Xiaomi Redmi Note 7";
 	compatible = "xiaomi,lavender", "qcom,sdm660";
 	chassis-type = "handset";
 
 	aliases {
 		serial0 = &blsp1_uart2;
@@ -88,16 +89,26 @@ extcon_usb: extcon-usb {
 		id-gpios = <&tlmm 58 GPIO_ACTIVE_HIGH>;
 	};
 };
 
 &blsp1_uart2 {
 	status = "okay";
 };
 
+&pm660_haptics {
+	qcom,actuator-type = <QCOM_HAPTICS_ACTUATOR_ERM>;
+	qcom,vmax-microvolt = <3132000>;
+	qcom,play-mode = <QCOM_HAPTICS_PLAY_MODE_DIRECT>;
+	qcom,play-rate-us = <6665>;
+	qcom,brake-pattern = <0x3 0x3 0x0 0x0>;
+
+	status = "okay";
+};
+
 &pon_pwrkey {
 	status = "okay";
 };
 
 &pon_resin {
 	status = "okay";
 
 	linux,code = <KEY_VOLUMEDOWN>;

-- 
2.55.0


