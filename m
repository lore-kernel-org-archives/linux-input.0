Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857647;
	b=YbGuTdIt3lsoWw2GEAR1GnL2WQjFSMNXG3QgvRWtRuQjiTfeUTOKP6Px60sqJNxIDinN
	 TYD8bbz83ADdM1VrEaJz1RRaNA9CzzANewApBuX2pMDOTih+EpGgn1BLmMKTMlk/KQrLV
	 sHgESRRICDce7QE1+9yT9oIDYeY40uPbXriw7sO0BWn2MiAh3wHvksSPIyFH5gnjR1ikZ
	 7z/fNBY2TEv7de0wVp2fN9jKxF/7onT0wcuR9kaZ/9EiRm8sT1qB5Y7kFiMkXhOidE8Bi
	 oRkG38J59fwsGYhdbn5cDhIGfmTUc96cmApJ2B2Mv4JjSC7WqS+WMmu3d6UjUFvBeIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857647;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=GfjTysj4XvIW9vaaMMmhTdExkUaYxmauaGZoVLDKwRE=;
	b=o3dPRAGV6vjhUiAytcOa8AFSRihDyf7RNYzIa29gg6awt8+2QqRdBdOu+MT9yCZ1Lg9a
	 nYMvCqHHMJp1O4u7bsJmNbJHHo7ngay+ScDj+ykR0f65Ki3pJk80U4UH1zcxpxXG70mIA
	 TVnDv/r1XVMW4a6yF9wBgw8GrWtG5/D+TF9FEShBk/sIvwczLilTgttc3dld3eQjekrIx
	 EwG5pzL22HCVl+WAbEPqQWrI9+3rzFLeyvJCb0qMD1HqPEExoaLHEGTCQ/+VK9EIHkZKF
	 ianIH5Nj3dNIUMzplXdlAy5hnKdBgEQx7bAbqq5mHObDA1qWH2FXaICmPIF7hP1wz8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D90TrrM6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5885A606A330;
	Wed,  9 Dec 2026 23:07:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D90TrrM6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796857647;
	b=uHbTZZ9MQPu51ESX9/c5l1aaXT68kEZH8X4nexCmtrGsseLg3s58100BBvmmqk++YXea
	 e97QgzOIrZg1D+VyahtTVJivMa/aDmLnyekRfCuBZMmgt53engwFCNY9O6uxuUC5ad79y
	 B1DHwKb/588rmULQBqR4taZ6a3/U9bcWijYQ9yWKBLwDCCeeQbCwb9GsEzr1x3TIAtY1R
	 cqiS2z0hR3h86BizE3zCGih4netTvlCWhtuCPzJaqZqvNOxzW5zDQo3tlsjsi4CqUuJk7
	 lYoZAe8FQc0fJbI2Xvus2IPLYV6mnTNd5is66sghdHYJGdyLqyIlOegqmG+HnjZsasA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796857647;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=GfjTysj4XvIW9vaaMMmhTdExkUaYxmauaGZoVLDKwRE=;
	b=cNp8SpYjK757Sirc1a1e0RTtusNccXbW7xR5ufVwvHm1YysJq1lWYYCFfITFjuXUmidf
	 cHxbKgZhBLyCIhl6/QkrD1gbbGz508AmfI95O4pPLp9QA22tCsUoV0/3sRTQlQL8ZuxAA
	 zog3FjqQ3ywCXO0ie/uaQdLpuzce+2oeI2wL17RmsKzeA+UC8pi83zMi+Q+Lb37+AguZF
	 7l/eBZ6g4s1oLMNu0YeRbs2M6ZYa3RNFMHS7dalYDhn8oLoMok0fTgv3ntOsNij0xCamJ
	 swURLK+jM+vuB87cT1nHuspuRSqZ4dHCoRljtmb/hXSYkRYvQ8TUvJJuFsak3SUkYjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6628A1F00A07;
	Wed,  9 Dec 2026 23:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857647;
	bh=GfjTysj4XvIW9vaaMMmhTdExkUaYxmauaGZoVLDKwRE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D90TrrM6Jzir10MJpAz2jPWLMktj7Ix/JdPrjr/0ps4Fi9iY5rK1oi0W2Pv+Te4tU
	 oNFoC8CXa+xTBZS2HOpdYOX/I9Qr9sGLOwwharbSOIG2j7b29JrjvgjN2EOzDw5E68
	 beDqxl5als+WUuH+qF1APsJOUoE2hE0c4ZISrPNfw6R5ASrrDMqFtjUfOiQ/oKeIL1
	 vogDAtNIZeas20KtgAxtgFZlBN0QQdgEicQvilvh0Uek8MlqWW5pzh0rMu0RVbuMdN
	 8L1KxwF2lhtcUQG8k/eE9Nt+FRGX4y7QsWE8YlDhHGXcSufy+bTkaNGKTQhq5OlgEZ
	 /+WCdYEmAl0xA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E7E9C51C53;
	Wed,  9 Dec 2026 23:07:25 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Thu, 10 Dec 2026 00:07:24 +0100
Subject: [PATCH v10 2/2] arm64: dts: qcom: sdm845-google: Add STM FTS
 touchscreen support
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-stmfts5-v10-2-e3b112c55617@ixit.cz>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
In-Reply-To: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
To: Abel Vesa <abelvesa@kernel.org>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Bjorn Andersson <andersson@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Henrik Rydberg <rydberg@bitmath.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, Rob Herring <robh@kernel.org>
Cc: Petr Hodina <petr.hodina@protonmail.com>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1538; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=iLexes94jJXY9Bw/IcpnO7xmoSV1xp3MtkpIOeZlDOc=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGd8sl7XZ145ASQr29/JGbMyCMrf+2Faksmon7
 xuRCD5SXsqJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxnfLAAKCRBgAj/E00kg
 cgjIEACQQ2Rm4OFd9zEUhZkuS2WNWEYIWS+/6NquTeVjzTs7BHalUCGPsEAQwVT8lagpHnztRbn
 NYeAPvC06cggdtBlvHInLg7bi4sKZypHQfcT9pgy5YGgEC5Ls9Q5KsTw1yLXNLOZoVTKYrMHcsK
 B80+GBrRvg5k2D1S8+WowpVx6kYuz5kISd14yJ7sLOQ5s4h1oKLrPeRCwmmvgxKVTzjV3An/50e
 6vFiKiAewc1uk4R6hXIywr5oNQQuRBQhHRIXqUg4AKMfc4NePNen08tFtqyBaX7J0dLeytMyz/3
 mzKVvjZjdf+bd1aWf1uNscIox568sJackYgKrn4Rcbf+BJc5K6nIP9OU0aHAeuEOTbjbsc7GtRD
 mz1gVv9Wr64PDLGCaH+eoONJTE11znBJ3BlaCzmX5ypAa5COK1PqTD+qOwD2e09spMq5TRczN8b
 yvK/hoYzjscF5H5k6GYG6OcqIfkBHay3GMKw/UGlggs3ppU+Cqv+g08OXru/DWJAHhJhSOkG+f/
 R61R42yb+9CtCqJd+4IcMjltjodmvDE6ZNY+P7RH96L0fccFiGnGXIcqFDFGpyftQ0t7UVrWsaX
 esnVmG+u5DisqOBMNhFm8clhUFTfEgdf9cxMXLCbuMLe4IWjtJFKr0IzaxxyTLOzCl55Y5Einth
 FYTdCN2oxg/HS4Q==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

From: Petr Hodina <petr.hodina@protonmail.com>

Basic touchscreen connected to second i2c bus.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Co-developed-by: David Heidelberg <david@ixit.cz>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts b/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
index a000c75494f1c..a412d2e93850a 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts
@@ -21,17 +21,34 @@ &framebuffer0 {
 	stride = <(1080 * 4)>;
 };
 
 &i2c2 {
 	clock-frequency = <1000000>;
 
 	status = "okay";
 
-	/* ST,FTS @ 49 */
+	touchscreen@49 {
+		compatible = "st,stmfts5";
+		reg = <0x49>;
+
+		pinctrl-0 = <&touchscreen_default>;
+		pinctrl-names = "default";
+
+		interrupts-extended = <&tlmm 125 IRQ_TYPE_LEVEL_LOW>;
+
+		mode-switch-gpios = <&tlmm 136 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&tlmm 99 GPIO_ACTIVE_LOW>;
+
+		avdd-supply = <&vreg_l19a_3p3>;
+		vdd-supply = <&vreg_l14a_1p8>;
+
+		touchscreen-size-x = <1080>;
+		touchscreen-size-y = <2160>;
+	};
 };
 
 &mdss_dsi0 {
 	vdda-supply = <&vdda_mipi_dsi0_1p2>;
 
 	status = "okay";
 
 	panel@0 {

-- 
2.55.0


