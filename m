Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598779;
	b=HPOXOK6OdLn/au+h6xxywVGgbYbeLqzRyE2+RJ+c5//VGEHB9z43RBaCGTB/gBFztlMd
	 3mzTCbRsCwTw22i2mZXMl8gL2BQQvn4EIwlvQg+TCfAASewgnaBp/QgQ79pIvFXEY7gYK
	 51qIPQYno9J2EbrdJx99qChJ05j0mo3pk48iqKO4WjfX1aLWsORxsYr2lUCwh8KMNah/V
	 Tq/9xQG0M7EkKuzdLIemxjOkVY2KJ4ITR5tI7+AYQ9d5Cv1nL53MuwYzSaISiVU3OrROt
	 Pww4MMbGJOjJ90xA9kogDV8HZpQMnSbkKc671A9UfyU3qmVq/UC5jDG4j7bbehIJGeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598779;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qtc+0VxkyovhuYXdtvWtVooov8e7Ky//60mRBOw/XTs=;
	b=pcdIwicC7nzHpVg2SEWbfigwZrDFY0UovXwYgCLf/wwsVXKPa2CaWRa7wL2JT/FhaliS
	 lxVCL9A16JV2xMrBx+buSAHw0sWKqpvqSMvpwJwWgd0W3JaM8sjVr4xxervAvHeiCq5aD
	 x3xmGFp3Byg/UVqPxSF/aP8SMWKRD7+dGeSbHIZdhUda5+/m3s3ntFf69pUL/Fu8qWoP+
	 vQiZmBYD519ByCgybeLp4Mki+cuaOJ59lx8zS9oTPj6uy4CpAXh9xqFCVNyu1VhRIhJZn
	 KvLW5e9XZNzdRqIGoihrC3IK1M0RWSzgb7T0DtQzwTz8zOTkTr9jg9/AE1ia6y25NEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIZTkXR0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8946606A68F;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BIZTkXR0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598778;
	b=Sj12yaCcxzopqrtKvhH/97yAKf8fH0JTIMrjlNB29HcCxiiK+Og+svD07G68Hjg6OsE9
	 GBzGUS9fsgHCDGGZHc0lJbqL4Sfju3ItVsc3OF+Nt5Fi6oHPAIGQ7MvhH0Xzrt/G7rn2w
	 nl6YHq1qwy6vhJ2skf/Q9ndsXfwy8ZJ/Y2x+3IhAAO44+d/uKKfTkVDqNaATIje34A8yS
	 TaQc/zzRVLOXz53nfv4jnFGDEA6I/eck2O9CT2KjN9FNYHQyj/SGyEMPD1o5Yp1j0t05k
	 4NMc42pB+vrO3aGilOw0UIJYthrJgn1nvbSCIrTQmq0PLeYFbBSyemMlUZr7EkrzH+Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Qtc+0VxkyovhuYXdtvWtVooov8e7Ky//60mRBOw/XTs=;
	b=KxmvrnZWtU2Aj6UCOg6CkRO+L1maFOtgmg22+NzcopTXpBhUq9a/XTcwWY8nstQrKkIk
	 idUEDsVh7Ce3L6L2XXSq9TqnMoFXYVeXWLsfvyhv7qXwrQAMQPYBMDKDCQXCJztXl1GJf
	 /ZevcqFIJz9Q4GK6BioDaKLahzUEpLVvV9uBDT+og35i4wT49wcM4cLY1XpHXmaCc47JL
	 NUSACdFzeyjV34Surz42VdR/21qaGS3zbsY44GccB7rnhfI3Ky6QcmNriw2yjM39rSeGh
	 phdOgEEhaSgjbpKPcvY+kinDsHwC79kwxYMfvz5SmzaPOher4zBqrTMWneNzrX4f8Hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 55FC51F00A18;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598778;
	bh=Qtc+0VxkyovhuYXdtvWtVooov8e7Ky//60mRBOw/XTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BIZTkXR0BKOFavFInHbAFWRrzMsiZgIrcqGz2Df0zg+lEKTC6nbjLiGTidVigywZF
	 n7DHJWmRFI84mxYitZ2m5GYHAZkeQODSXKhWcZtHi4yPcRpBjOA9oApkdacUTTxpZr
	 FBYJ3vlb+EhhBQY/Sgawau8ktrpQvHDcZAVILWI2e9S88nB+0AYtt6iuZd55m6HSXQ
	 zWyJnVs18bAe60tOihm4tNaYMd0VxspiExvBYy0r2Jarr7+J141skr2Ap/bonBMBhn
	 MspYTlTdGmEx2cKQhSzx5LgTo+7tV1sf3K2tnRtfRa5dgXPUa6w7+yn3jf2fWqO8ZG
	 NSO60qMdHof2w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8047509B4;
	Sun,  6 Dec 2026 23:12:56 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:12:55 +0100
Subject: [PATCH v9 04/10] arm64: dts: qcom: pmi8998: Add haptics node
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-4-96f5d7ab4ee9@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1273; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=Qj4+OSP3bzlv8AV76FVoHBTKZnRgkVKgDZV3yq9CqtM=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2sL/Fr8iDWDQt7/CP5I2xqHgpeDd2pNUmM
 GFPDdLeFAeJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 ckSjD/9FExlvlXNAlVVHZYvRHIr64JVOyzIGFmX4vefVEkvo5tY95PVvdi+efbQiNUQmma9oPrK
 Tb/eX8dRMI/iDsQ8eSkqtvV9hC2PeR2vLY3kvwl7m0RbyAeHcf9fMs8BBxrSjxn4nVrIlfRaT5X
 +gfRhS2HgCFg9Gf4/m+wHLRzxMwiEWHAD16QNIx613rog33GMh/gWHYNKDWRicNf4vhLeU2JyNt
 9T2VfA65gtGneuWjVO0gyf6tkoSVrL7d5gBHrPcel3NJcHV6q/lNnnHoyX00chbRoS/zOyWTxVC
 2tqNjLDUX5jWthC6lAJlTCOU0IS9imqJymAgsArAPIqXJ323a7+RMn/+AtD2Kfn9WJvIhBhAhRs
 iT6HCWQRQ0ZR6S79FaazMurDDfiVmxGpTtBfwI4CVSOe85BcsIlkJPSRFZQhHEHuT28VkgU4hKd
 7wRrMfqn4xnfN67Sz0yIY42N/0ro1ZAtjQhFHEFfp8I8FsMVDHhVTbgGH3O9QbitrqUliYSSsOg
 ENCQuE+acsqrVhBaF7p6jQo8TXuZ0bn2NIoFHYaat6Jd+tR6kWDbin5+KbYgO0MjUjSNqHi/ZSV
 /NDfYjG7jEJexNeLoum+ekrt7jgmGr/95nVThwPS6ikf5D1zTUAxGY7cdeD/0eIBPywEnHrpepZ
 vtolaCcb/LqjSdA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add the haptics module of the PMI8998 PMIC. It stays disabled until a
board configures its actuator.

Co-developed-by: Casey Connolly <casey@connolly.tech>
Signed-off-by: Casey Connolly <casey@connolly.tech>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/pmi8998.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
index cd3f0790fd420..05d3a56ac3f9c 100644
--- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
@@ -73,16 +73,27 @@ pmi8998_lpg: pwm {
 
 			#address-cells = <1>;
 			#size-cells = <0>;
 			#pwm-cells = <2>;
 
 			status = "disabled";
 		};
 
+		pmi8998_haptics: haptics@c000 {
+			compatible = "qcom,pmi8998-haptics";
+			reg = <0xc000>;
+
+			interrupts = <0x3 0xc0 0x0 IRQ_TYPE_EDGE_RISING>,
+				     <0x3 0xc0 0x1 IRQ_TYPE_EDGE_BOTH>;
+			interrupt-names = "short", "play";
+
+			status = "disabled";
+		};
+
 		pmi8998_flash: led-controller@d300 {
 			compatible = "qcom,pmi8998-flash-led", "qcom,spmi-flash-led";
 			reg = <0xd300>;
 			status = "disabled";
 		};
 
 		pmi8998_wled: leds@d800 {
 			compatible = "qcom,pmi8998-wled";

-- 
2.55.0


