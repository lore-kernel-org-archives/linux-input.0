Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598781;
	b=hDa2YkvVjQbWALuDb82t8dzD7AdFFw/ImRnVTkUBDJAelinG9+0gzE38cOvdj5KoetHk
	 9mTIuj44uhgx+CM5j+vng9Cxt1C4F/kKbZRzFe4U1Ce3sbot3QJKn3OUzl69Z61JvDBpp
	 rT3yWH4GLKwpjyJJQZwjmivZ1XTORiwqF3Pechqs0UEWvmKP6XCs47VZFLdBjbk3Gwx0k
	 47GVtMILh8rLgjOOwmWta6k9vb2ftNx816seEonn+ObiB30tyHcKENQXPbc5ajG0AHPjz
	 PSyJlkwE0ddR8gkd95MabKAaXlDxo5UXRU8ZQOBYet8Df7fDonuIH4jDq2hO+wUqiow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TW+CO4mYf5lHAmg/R1kEQLDKva3Ol8etvbCn5xLWA/Y=;
	b=vwiYd5izTzctitJDRwlENec1pX4coM8uaQktFTWNkMlFJSiDEEMW8U74EJml/k7DPmDz
	 i9kaIZRHJc303w1NSmp1INqUH0cZKg3kJT8wcJjfovBtcjMFVtOg1xPI/dNDnWe+yghkA
	 /eMvJxxKBzs/f8F5BFPKTJlpPm1ryWKlzvLGSk48H88s7/2hQZCL2o6YE2ADep3eZhSPo
	 kMhuYz0QfzqP6CGR6yQt1dvsG8AG7YU7u5Nnq40WJLESgwxova9BiJcih4aRnhgANdK8e
	 amyP7zyNyKaxov8ZxorN7p4w/Cw7kxwZov+Lpre1+5k2tC1fPL7DKQcrd0ZbhSHfqCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLF9sj+m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3301360A2603;
	Sun,  6 Dec 2026 23:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLF9sj+m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598781;
	b=BVtUPPr1co4w9/aG+/+UOD1dJwBYYD3j8F4j3yzyY5lIIg3rb2uUHbvYYJn4hV/2TQu2
	 vWNE/hsKMKRo0GT0DY1+znvOVYtTbyXHE0VjXkNX4RsnanQHdxF1mMuhrahMpJdou/MYa
	 XsCS84FPB1F9muKAf+hgANzhMKcFdo3C1BsRyjxVN0VoL70zKhgJIG80mi2+YoXdlhxxP
	 utHioPi2NwTEMT8iVXntOc1KpB/R3M4YJOUeMjIT0OSCCAH99oldJPvKAwJzGvB2zMbNr
	 AW2pdnz3dficcMQOA0yDO4MJjq2H8QEBSwqUTrvv83iz4PLeRCW2K8q42+Tl1+A8lUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598781;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TW+CO4mYf5lHAmg/R1kEQLDKva3Ol8etvbCn5xLWA/Y=;
	b=gJCxlPVFxB0vnz1wntThbq70T4/0qFXjTeKGVwOmp4vdBTVFlI5IkGSXdEq0Uu1H4zhl
	 okOZ7QcKa4tWQw1/h+vsbPHmDnVZekVZWjbVr8ev6kGHJE5ciB2A2WKSEz8xD4xm7H9le
	 nM3sZes8f00VYYjSh1Hwi2NoaO6YEzV1d+803VzMCFE8N7j+4n677iu692wSNDFry/Vh+
	 AqCBEZ38KiK8jSSww7QlWZf8vYHxfdz6m0zApwI92a0c+cpRPPDzGB9YNJQ4mahIfhOFF
	 wN1QdPjugfyMHsEBwAOow1fPROsQoYtUo3x8Gu9cKAWaoT28P6Ed8YxH9VMZKiymGtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E342E1F00A13;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598781;
	bh=TW+CO4mYf5lHAmg/R1kEQLDKva3Ol8etvbCn5xLWA/Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fLF9sj+mfCbLhxHeofQ3k0fjMvdCAmlaCxfcQAcmRuyds0hqVFUq/kQRt3WkQHDaO
	 FN5+vIDfreKAoAInv/ScGLGEukNPshHMfO1wsV0vL7sopwIqIvNkrvGQ9cgVq2NzBN
	 t0POeSDZbMgaxH8Fr42EukgK6c4TwNpSYjtSpZxXrcfezD16Vbu7RMdAD8W83oG2Gu
	 rGaguwQhJ5tekdRUueQhlKmoqxfdNl5dk5vZs9auV2acKQFemCJtoyAn+Cbfvq/2W1
	 nN1qtgvyZugfvw7uilX/7wDpyijjPcfGxsTbxdvFK7aeek9dGPhT8EDlAgUM0l1XzF
	 xh5vtbvZKTvqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC27A509C8;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:13:00 +0100
Subject: [PATCH v9 09/10] arm64: dts: qcom: sdm660-xiaomi-lavender: Enable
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-9-96f5d7ab4ee9@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1810; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=2PDwloorJXLSpRr4S5CsiixynVUiHFMGH7Kspn+1idQ=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2NXAHN53nEACTrjHUwLulbU219hbkppHYq
 cm0d3zrZw2JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 cuvYEADBEHo4Obwx3csKBxXIJ0mC4+DuXFbEN/27gtXygvWytO6pO83BiNT1WAi60mB2voy+HLr
 ZsvpimUJvibAr2wxFynNrs7O+JcEKHj0PyEiXW2hOFiJ7nwBrNI/AiDdIo6XIn34XTm2sdPnhZ+
 249c8/jBknHWp88SguISQ+QhJgm1QHa6t+GKbboVHpGLfBw1mSKjhH7AE3Kdtg9dSQ7ENQKUJyc
 6o+jpHnX2wlSRJLE2UZz5qDkwqNHVOZ1v37Jy6ca1SmJ+JVrqFqOs3eUa0gNX/EyPjdv6zh6+yn
 wwEiHAOitsPHO6MZ8Fru0FT9zGsueOAlzVRYU0whYVnn6EZnlIgfrw/C1PJ9IXosQ8+MUm0tZDJ
 aYLnCAquSM3Qu4xKN1/VLQLvfMqJNhtaNIa8tvMFoWf+qL6Xi6z0JQIqdGryU99gYQFHmc9AMsY
 RTn0bOG0ayhcu97lHSfJOrlnUzWI4obFewsSM+aYORh0dqzUKPbuRkSfvRlpb0/8XVY3vJn4GBq
 6dcJiw8tD7764wa3u55w3cCsKzPfVUQmVk+jYZmYl3GJP4Hm4ve+8MWY1KNg9WrPMbYVqfAULWT
 XuDNWBpEqzGkKw/pOeJHBRpyH/FSATLwac7VkLhXstWjPC00pHpuvkZ1R5sSA8RP8MEWEYHJQo0
 n6KN7ihZxdEd/xg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The Xiaomi Redmi Note 7 (lavender) uses an ERM vibrator driven by the
PM660 haptics module with up to 3132 mV (the vendor's 3200 mV rounded
down to the 116 mV step of VMAX) and a 6665 us drive period (the vendor's
6667 us rounded down to the 5 us step of RATE_CFG).

The downstream lavender-base.dtsi also sets qcom,lra-resonance-sig-shape,
which the vendor qti-haptics driver ignores for ERM actuators.

Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts b/arch/arm64/boot/dts/qcom/sdm660-xiaomi-lavender.dts
index a9926ad6c6f9f..505c024a32c91 100644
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
@@ -88,16 +89,25 @@ extcon_usb: extcon-usb {
 		id-gpios = <&tlmm 58 GPIO_ACTIVE_HIGH>;
 	};
 };
 
 &blsp1_uart2 {
 	status = "okay";
 };
 
+&pm660_haptics {
+	qcom,actuator-type = <QCOM_HAPTICS_ACTUATOR_ERM>;
+	qcom,vmax-microvolt = <3132000>;
+	qcom,drive-period-us = <6665>;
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


