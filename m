Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997652;
	b=Ut1ToisP+jgCONc0pLTrQNF0WOFyPcIzfwpz6KDCDTeCejhRr2bGeZaUcR1rIAwBh7d6
	 AqgrakHG77RsSucQoegBodHk9/yU7miVMcZyAOqrzBoEQccj6cZvHvQMUYDRgu0C8vhk4
	 AAhS9gSIHXxHsheuTSSQAyOTRKGeRrj7fejwOu7RF0gvJKJGn2SXC2o6kM7h8Ic0qav53
	 uXhK0I2KBEJTmK5V1VTRv2pfwALifJNu89JWRpFaEeuwWcxZf+ELBNjZKh3+66n3XYaoi
	 mQEyVqV1Z4sz5f3tuF7n3AiWlezGpHIcdLg9BUekhWBPJ2PIQEIKOUzk9bLMX536z+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ebRDiuT0kaWhuM1dT4ygIZY4cLVY/395ym7LVEvp8VA=;
	b=eZVaPVJxs1V9bjaXYCHD8AQF0xt00noTpjsMdA/pmaS/j4NVn+EO8U/ZtJxcnz6hjLko
	 TdkSgoTVbE7ER0LzwwKY3yBELp5dZZZsk70zBAtiD4FxWJlFFVLfhQSkiPqauqmYeEPAQ
	 cxTzg/Z2OkTr26YDG1qsaHXjgOgkWJDMERn9tSAuJl2W/EktGiOL3YvwaOtQ4y3wlyAIC
	 dkK8G5Amy7RYEcLbaPIYCfsVQbUbHGh48HivEMIRxl3jmaEWi41rcYa6aV8RLUUxzBgAs
	 Nv/I3FGxNA8Cym4ykG4nk/MZWIZXEfyjrXWPI8FvGv2xwJUUJZqw2tBaTkTdlZb0KoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyD1kHIT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B45606A32F;
	Mon, 30 Nov 2026 00:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyD1kHIT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997652;
	b=y6Uek2mAuESEsbAWGSBDhc+D90rNU2gW6ojpkcdZzmAhWt6YXEXY25bEA0HvIgBNKU9v
	 AXVx97OiDDyw+ZRs8wtNuyEHrp+8hqJbuZ3dYhyRZQNUs6jei0AZBNC+Jamek/xsT08nU
	 PU8AtXkoFJRnBZOgZI/6Q323k91JSZnHQroy1x2x7BJWpM2UOxAoVXsj8voq9pHstAeqy
	 JRN92o+1+lE/V+gXB9VVJbxzdA/6XyRzHdT/K58LajXTinHlXUeSW5h8TCYea83Xc7ys3
	 pnuC15fxRImAjxmLjZBTrz30YGYyehHlV0n77RoRfGIccCfvLMpvY2qyh/+GzT8+KPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ebRDiuT0kaWhuM1dT4ygIZY4cLVY/395ym7LVEvp8VA=;
	b=i8+bVQshNu+ojMjzGi/LjQ4ukOVRGLHyYcA7A9axXIxN+m1KXNbx0euP/Om3uGoDPwvb
	 ALDYboPDQWhoqH9q8z8FiUEv9dMVBTxunNE8XAr3DsAjV7J9DXdW45gJye0mm1Yg4cSTe
	 ngJGnNlENtVdT8+GIz5fJDiASqmfkrtHeEz6odEc20iflKJigRgCE6OcMlqDFGbklGa5/
	 R/fDK7BRUDyYstUW5LQ0MMLogidFs96JV0Cwg85R1ZKSI5KaWICtPnzJQDQGM5XvTVf1C
	 ZcIixHOi2n2zHWew002BIOsXIodVFifUBUYGC5F9VYjvJba+pKPVe/PzXQanS1H7tdg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5C2121F00929;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997652;
	bh=ebRDiuT0kaWhuM1dT4ygIZY4cLVY/395ym7LVEvp8VA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oyD1kHITWeSfQHXAGlj178hJtTYeK/o/OsbpMEcbcOAFWUWS6xWUN/XQ/AW/elswv
	 CHX0xlwrUP9INYS2eBW5pKWIdg8RcRgL6hQ7QLHj64LrcvBw3ZLdd4QwAXkTPp2s2d
	 vHbfhvRoYRSkMomVRnmNYOSDTumycWr/mWBWtCKX29D68vMKMYfEpt6FGLaLgKwxjm
	 det4T3mbaS0Pxi37LtonCGRHgaE5BxzZsMlXPH5K7PRjBKRxafNgI1I0qhukDWijvG
	 Z6oL9aMqo26j+hY1NVdaWmx1VpOBqRermajQB7NH79ocxCcZUa/6B/u84XvAVc3yfQ
	 /eSnY0ylV76Hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE5F74E601;
	Mon, 30 Nov 2026 00:13:59 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:51 +0100
Subject: [PATCH v8 4/9] arm64: dts: qcom: pmi8998: Add haptics node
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-4-a64ecd72d3bb@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1271; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=7hfRM1i2W3CWdkenbG0Yl/RbZumEJEW2Ng29gaA6d7E=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/FuFEuv/fuFr5PMFY0a6BlmF/HcF6tMDfbg
 cPi3ueOjJ+JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xQAKCRBgAj/E00kg
 cgXyD/0cIn6g2zTR/ctWPIH2jWZgVj43Q0eekZRJ0NgMZh5AzjaWw6fLDmioZbNAXmZAvuV8Tim
 jm8wXBe7SG5pFROBAWDGJUqdwpLsypqLUKTY9td0cpe8ps1Pfm25pHt6Dn8J4wj1CPYApSLH5qI
 ZIYXadmw5KBLiEkk/W8D0L6/IxZ5XOi2YBpdn4ltfcVNQ5DzoLcl+SorOa4p2lxoIecdlaf6VsC
 L9xt2Y0U5FopugfXO13y4vWYiwiFKPIaGdJ7qeTYykHt/CxKJdVkD164Pjfg7+xZqdoPzjzeQfV
 6sP5f52YbLhDw26W/Kb6cTV4ntD2YKye8ZMZHa7aNT8mOMLIkN1uC4lzOqQ2O17hTSkRdq5dWEr
 2L4NE2GlG/Rf36n0hV6fnToLkqBXXoBBmhEEQzxyQjIlsekvAwWVurh14340CvU7Ix3AgX/Xn08
 vXlwxQ1iiJD1T1ckZVq20v1zQd14iViuI5o6Btj1mmW5kI3D5PSumcUmw9Q4xAReKy68CoFKOCc
 dWCdc1WJXDsI13uPagej280FkMhsYXoN2Dji7o6mD/ytYNbwFvur5xBE7SdBDYG5KQDIVW6CxYK
 LPGb0ijJkfqV1cO+1RbCV0QjmoZVjlc4pgWdC/iTbNkfZ2zUnDfbCtrN2psb1NSERf0fgF+IBrg
 03tIn1Uju8HnDDQ==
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
index cd3f0790fd420..5489602843119 100644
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
+			interrupts = <0x3 0xc0 0x0 IRQ_TYPE_EDGE_BOTH>,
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


