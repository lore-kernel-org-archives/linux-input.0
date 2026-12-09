Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796857647;
	b=v571coygrHxTzZBe2pNU+U9hmgVuh/xHXcOH90oGw6EPiiHKIrZzb2/JkXM8BNSiIUT9
	 eWPeYI79HJPgGp9ErCsnMcMmCIi9rrpCfbOXcs0uMgG8A4KjixlmCkI+Cs8dKUXTjBjft
	 gxO2JcoejTBan3rfKtQU9/zmiu7Ymb+d09Q16PAANPsMXKDAdd8KnMBYBTwINUf/5EDLv
	 tyibG2kqnZNeBaz3V/mDu8TInVPRFtyUOx814r6Q+XtMBKJCynoh5qger/R8UN4SWeJRz
	 6+cag+6xwk0fRICpKk80QQUS+18wPSd4CbUqCzGjLQTefYff+vS/gwJE133EmYfstIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857647;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Q+NEe8ckGIdPdVD1iYxjnlSj6Y2GXDFzFx5UNz/Cy3A=;
	b=0PaLuwsxI0UByJAX4zSgPPQ1XkCNVqLjAkGaBp33XzFknSKe0yhpMrvZ9rbTqH1Qn4g1
	 BtQ3448MYrSRGCV34GklwiLBqIdzwbVBTWhAP4i9jrn/+ZC8EQSqKzZvZ1jZjtc7tAbd6
	 rsdkshxPcho4Jxgyug0zVZsRcSg607eWCJkGoxUrn0ZqChZp0H9NALptcsExDzzs8KGh0
	 f4P9rfmDckHU2ZY7ZH3KGjdPB224+h6V2zxvTCcJ5jFqLS48RZgIFWV/fCZoOW8cpuo44
	 MVZuP19yWmRp+kHjFKMXB7VhLRFRQ6icJP6fhmjJAlDUkZ5IJ9yN2Nu99hrHzyPCqfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjsb8glw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC78606A31A;
	Wed,  9 Dec 2026 23:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjsb8glw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796857646;
	b=HycR3OQ5NwwNrBuPOzM3UV2EJkb+hvCQknkGfXxIqAcRThxy0Ra0wIB+4gK3PGoowQVh
	 sWJ86qk5l/hVKkvF2DjSG0Q+7Zy9T8oSiBDgj+o6LjDNdWWNvOUtbgQM8tV4ozz45m0/k
	 4QKk43YI2x/IVzTDctYclp2phQtw1JoYgKU8ILgVgXcITaoTWrvkTcGr0u3C03a82SstM
	 qz8MJ3LdGsdxz3gPNJDfR7akGkTScBdu4llcyKbNtSZMlWqQsffJ1lCi647g4NphhfOYy
	 wNutu04cTPr+CtVYNpDFG2APmRHcBovxZbRrXn/ma8rKzJEKnrbem3joBL3F0ViRRPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796857646;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Q+NEe8ckGIdPdVD1iYxjnlSj6Y2GXDFzFx5UNz/Cy3A=;
	b=Bkl7fUrCTIQK4skouMzx7tELW3vFKMLIpYK4zVwbcnV70UBv/VMgx2vc3be3GMXeUCZx
	 eCvsz0o+1bXlX5CVKn/Qvsl/OZi3ZRnRx0pJ8ZUprs4fodBPZGs6uLcnl12PnGXTihuIp
	 AurS2POHU3HD1itAzc/JOR3SQe0Erkx8rfeXbOjYlINbuJytUtR8WQQ0JGmyD7ENmBwK0
	 PLN/2AhUKQrvNkrl/ryjqKJODYBja+b2loo1tyqnf7urmezcd4+ybjQYxUi0N1AI4ADjJ
	 u5yepLJPUd1gcuqVET6UjtQWcsRkFbYdVpp/0897MKuImOJ2khIi4HAGEU4P6hw4cLw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35A8C1F00A04;
	Wed,  9 Dec 2026 23:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857646;
	bh=Q+NEe8ckGIdPdVD1iYxjnlSj6Y2GXDFzFx5UNz/Cy3A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fjsb8glwslAysC5mA2jQB9J0901H//Z1qFgEO59wbWgPydckvwhEoiXB8mnl1t43d
	 v3RJOFI1gSeeaqVPtjAhecVwAi3Q1hbpePY/VCRxUH1PBfeQ0Fw6oTlEJNUtgLzVz/
	 wYjOTIPM5mKUZ/mMjriwkk6J+A3Y/Rzd1lzbUOLxcpqlY/jFycv8eoti1XV15BK1dO
	 A43NlspFMWL3uMOdgyNgmci40BiD8h67S22PsG14cTvOhLjv5pnPti/QINaIoOh4x8
	 5HpdM//IyqGSvQIM/XCxrq3qlBhwHPQlsIBT7M+lIGouMhDJPc/eZVWY6a/id3L9JI
	 soDqM3AleVp3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B902751C4E;
	Wed,  9 Dec 2026 23:07:25 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Thu, 10 Dec 2026 00:07:23 +0100
Subject: [PATCH v10 1/2] arm64: dts: qcom: sdm845-google: Group touchscreen
 pins, add mode-switch pin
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
Message-Id: <20261210-stmfts5-v10-1-e3b112c55617@ixit.cz>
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
 Marco Mattiolo <marco.mattiolo@hotmail.it>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1905; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=CHmiKsc3WT1MP3L8hh4ewze42NWey31LhaccXhjGdTg=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGd8s3AABz/pIjD/ITUK99aZ+0ZbHc5IhYxVYW
 SGQfLOt6ImJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxnfLAAKCRBgAj/E00kg
 ctHkEACQvWFtQmDzkTudeo+SB6lLtlfJOJOhXIgb0el6qPenMnK1PPrgiZb2G2weMn0pLvBSEvD
 3OCR+ETg1cngdoKBuyUPrNzjhKSzj7Zq0jKKShAkWXl2yg/KoYQbNuFpKkZkxdZalpEfBwjzRVk
 fEV9XcB3jRdEcrF5ivt23iOmFwha/STkOowo3sHQ3ipw7fz4r+4gV3+zY4yFeoliqFcvOBnugY9
 CUZ8Kp+D3n4N1wJv6uZhgYxa5n0tEgEwGmH0XB2UHRMXWcI6OqkKGFn19FwtLOmwZGG5vmnLUQB
 J7mn3/164E3ebXaa8AX6n6Nw14jztP4OgQO9mBM/L9+bsHK83vN+xzhnoVgSdJoslmwn1nc9gXJ
 +DcWkW4o0tB6fodY5GmQ00+9ijK6pK0ge6c2kbfopTfhXjPRugbqTDf20TNTzoMcvJW1OSYAiQ1
 PsPt5Icfiag62LZfa78KdgAtg1XV6eQMb8genH746cmanMcSYQjeVhAqnRFTsRJgBVCXCWMqx5c
 gUJ1enQvAOoYJnj7QMhjFm3NhzqIr6rvL9T9HOf9A3Ebao8x751h8WBXO9olIcOvnxJzgd0lAOn
 00CI1lO3WGLhzYyjk0iOw9w3CDsVfzDluz2L12GtL9GP9x869RMgLbau9+Tt1AbE6XJn5a1Uwto
 4bawCePEnRP94FQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

From: Marco Mattiolo <marco.mattiolo@hotmail.it>

Pixel 3 and Pixel 3 XL use different touchscreen controllers on the same
pins: reset on gpio99, interrupt on gpio125, and the AP/SLPI I2C bus
switch on gpio136. Move the reset and interrupt pin configuration into a
single touchscreen-default-state, add the switch pin to it, and use the
grouped state on blueline.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@hotmail.it>
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 31 ++++++++++++++--------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
index d811f7cf35e48..9a5ff3babc6e4 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi
@@ -722,28 +722,37 @@ cam_front_aux_avdd_default: cam-avdd-aux-default-state {
 
 	cam_front_reset_default: cam-front-reset-default-state {
 		pins = "gpio21";
 		function = "gpio";
 		drive-strength = <2>;
 		bias-disable;
 	};
 
-	touchscreen_reset: ts-reset-state {
-		pins = "gpio99";
-		function = "gpio";
-		drive-strength = <8>;
-		bias-pull-up;
-	};
+	touchscreen_default: touchscreen-default-state {
+		reset-pins {
+			pins = "gpio99";
+			function = "gpio";
+			drive-strength = <8>;
+			bias-pull-up;
+		};
 
-	touchscreen_pins: ts-pins-gpio-state {
-		pins = "gpio125";
-		function = "gpio";
-		drive-strength = <2>;
-		bias-disable;
+		irq-pins {
+			pins = "gpio125";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		switch-pins {
+			pins = "gpio136";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
 	};
 };
 
 &uart6 {
 	pinctrl-0 = <&qup_uart6_4pin>;
 
 	status = "okay";
 

-- 
2.55.0


