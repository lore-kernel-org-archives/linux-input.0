Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099813;
	b=PT5HqvixHWCz/mBRO0lt8Mo1UwVUxKzl66HCO2c1HgjkOT2/R+8y+zobuvJB7qbItAdo
	 Luk4RkWozvZ+bS7jz/a2xEzKvGPNMmxn1S9ACXHG0gZk12kwlgBz4EWYDUj2Qsoo951IX
	 DAaaKrXUTC1yHatN5tx7blrYmtOEvhNOsi6hvgIzKVYojgX349UJJhFIAMHS2oDUCeWr0
	 4LFuak9d6NtVEFfspXtw72IQHxXsjxR/W7/u7tWQKtx4elvYK8FkNkpyRNBGcoWqBt3uj
	 DOHYTdLu/9j8eSB/fN+7xGLLJ9Pot5MLEnGHmvNFRi3Jfq8I1pAkA7dQBZDn+vgIt9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099813;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EGzwVz0OSu/g/G1jPgqaPh8VdMVjb/tmt5+cZwYfIqE=;
	b=K3U7Oy2jXGH4vS3idAUkvY7mONtSyULv8BMTucaOBqQ8BPLZbJlsDSsL5fGjP9D8RGgM
	 WDBbRx+tPleIIUtsL1tWQPDxhh3vR5ZUQNfP4KGKkeh2+rmFVTApgyePoU3VG1iukon9q
	 IiJKwRvQnioEJcxAhRMcdkYmaPSG4L3Ix5tsPtFb2fcezZkhDOiZIbxcOF2MIjZ+EXwbD
	 LCpylJLkT3s4J8umEYVscTYC25747p9xpzjhvfkyzPWEZvPGdA3U0qZXCTmo4UdzAjjWt
	 XfxT5U+z4Vfxd6ePI1fBf02eO0YYyU4Qge01GS3006BoAlv7Ckp4I26RUsIPNFpEZLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8c+B0qe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73091606A335;
	Sat, 12 Dec 2026 18:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8c+B0qe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797099813;
	b=v9RleEkESAn6K6PDkQmKMydW0YJUtQ6FvzRsEuh15p2ItYDPTuauNCzz5Y4NBm0Pb6YS
	 NU/khpWp2rYVdU+cwj2w1awIKSRVi9xuTr1tt49SInvWioLQYWKwQUabh/11RaY8s/Pw/
	 BYW0n59wEX9pah+T6/UrLM7VMt0lRPFxKvpy3ubYCT1l+GjZHb2N6QULYhEGl/kleSwn5
	 3XJOuznNUI0wGfyQM8HhTL30dvX+UVconluwRU423jFj9hVWAm82atTwXl/8Mfeu0vptz
	 tnNjwwjla0brwxq8KlcN8wWsbtef53LTsuwnXJYuYusLHYoUmyEPOwlTzyjgNEio9dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099813;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EGzwVz0OSu/g/G1jPgqaPh8VdMVjb/tmt5+cZwYfIqE=;
	b=vK7NOu3XMW2VQUvkB+WyhxxOhs+GNEbpADkQgluPJ2VjQK/Ylr0T4quEgxCN0jm5CIuu
	 GTTeLpk0mWDTJU2JbMXC5tAkaqg3GbOn9MxAaM/Po6NN2ftUgbyVykr0XQOV5rX4mo3sP
	 tH83/X2J0p19au8VhEoAi5Ns9krpJKnLTvJakwo9yArmZLoZh4CdIgT1V1m/XL6A0Fpgf
	 qeSy4Hd8WZF09hgfQmDps3BWRVKnq4CKpVLLLXIcFXJyvizwrO5jSo5BXyV++bDPRIqvS
	 33EisZbNIB79Q/LGgF7UoarPWYkAZ81FMarfLUTV0HrgH54Q/+fXwXmKpO8cmV3bVLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 946E41F0156B;
	Sat, 12 Dec 2026 18:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099813;
	bh=EGzwVz0OSu/g/G1jPgqaPh8VdMVjb/tmt5+cZwYfIqE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n8c+B0qe+HLTOCA2+Bt2Goed9cc92h99x9Vs2H364QJdlV58VnAeniy44qTmUzfx2
	 hrLSJ16uI2DKKLC9D5O7OvFdxlxnBL99y2/UfPTfSRLnm9FStFdJHsne02/tSXhoBI
	 9vikSlgZH7joyjFDHEnHOboOFk5vrRjDvJ/SUMjgWUUEVsGiuridWMwZCQPXI2OooV
	 aOx52mrCvt7WqWyxzdbcVkXAg5idwqCKQor4j5uaOFUltCo0hD6F5CCLQsml95GMri
	 +p2WPDonZgv+dlj9LS44x1VtP7oQ8hubVm/Wa3bpMM8Jqr4aPlsRLrSHLTnx+SHo8Y
	 c/XV9rljHdMsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F1AE53006;
	Sat, 12 Dec 2026 18:23:32 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Sat, 12 Dec 2026 19:23:21 +0100
Subject: [PATCH v2 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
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
Message-Id: <20261212-crosshatch_touchscreen-v2-5-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
In-Reply-To: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1246;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=IMubtfzlEBNOSh105k0HdzxS7Wdj9cb1km99tTFMfL0=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrHZEhxAUpMNJ9bLb6r9jSz56Hc6Fj6Bni6/SZA
 pIIVKURnnaJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCax2RIQAKCRBzj5cqntfF
 x8+5EACNXrgWNA2jwcycIR6eKeboF6PRq0dAw93UWgSNwjNwsJ54w4axk0CQDH671yQE63Q4Ble
 PMNn8DztQ/O1Mx3LqCTPXfa/9Uz1jIvClb54050GVppHT/6M1hU0OJd1N7ci53t7cpZxFE5NOjG
 jJGKNaOglUiuyWUrfxbQsAug2OVfBWiZ2cAX+XYSKdHgAC2xYefNDoSl1UrgHm3tdtndfhwdF+I
 StTLdAIYaesYSYuhdLnrMghU/lQOcirFOPHHjusgEdHlhEqbHvfxmAI97Jr3A1faZxmX3fAA2IE
 eOhz97e3d6VPqoGUSmTGls51/TI2MkVcgQXx5779AUuPpnQk70rz2SwyKWWjA41x2nazXei/CzL
 PajBavOyvIGmPv4FMRT1YAZ6oNl7r7HHH/594UxnleXwU5B1omVo3Yu8iGZyXqtHlarBMrYxqHj
 qcM1t1LmSI4r97rcPdk53FdQGZb9iBv3DlYiWHVr+qfaEYkKTcpZSutCbFb6FrLOfLSlhd74Vk1
 LZObMKCwROjIUpF+Idjgr5RboRHIo6Snpre+z84vG5iztoSh4Qv9HrLG0DX/1SbzY+W2UbDY5om
 n6oym7699XnfUekT++aaqx23vd5ZucDOReyRIRYz0bU971gIUEUQR4Mtm9a5R+Gw6wPlGERzjEK
 nIlQiSoV89S7B8g==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com
Content-Transfer-Encoding: 7bit

From: Marco Mattiolo <marco.mattiolo@runbox.com>

Add support for the Samsung S6SY761X touchscreen controller connected
on I2C bus.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
index 3b788757b7303..17b09df49998d 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
@@ -21,6 +21,28 @@ &framebuffer0 {
 	stride = <(1440 * 4)>;
 };
 
+&i2c2 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchscreen@48 {
+		compatible = "samsung,s6sy761";
+		reg = <0x48>;
+
+		interrupts-extended = <&tlmm 125 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&touchscreen_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 99 GPIO_ACTIVE_LOW>;
+		mode-switch-gpios = <&tlmm 136 GPIO_ACTIVE_HIGH>;
+
+		avdd-supply = <&vreg_l19a_3p3>;
+		vdd-supply = <&vreg_l14a_1p8>;
+	};
+};
+
 &ibb {
 	regulator-min-microvolt = <4600000>;
 	regulator-max-microvolt = <6000000>;

-- 
2.53.0


