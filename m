Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598781;
	b=dXH24UOmvvKqkWluFmu0Tx2pkU4oZp6JVbSRcXpqvmitK8RhYUC89Vj29mMQXzd+zgeT
	 o6ponoAwhXCArtconek+mlAexE2JiDqqbWZoaOiRXg3REfWiCIGlN9bJVdGtTRW/bUkDO
	 HPRkGi44YTm38CShCJlpQLQRmVejWICFuFl6UuvlMuYJhmsuEyOzJ+P0KrwWwopYNrOxJ
	 BfYxyC1Sh79cyjHlQyOvpHYLnUiFWKXuXHCn+Yvs6auxaYM092BBTFz/wQMG0AFIYi5Uc
	 wtaYx7/793XeBWfskJ2eUDOvLK7FW+4OpCd/lep3QXKorqBQrVN39bBTXQDDG7TMZEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598781;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UTvaVf/TiWeFDZMkga03G+9PMB2860mi0CVayzta/Xs=;
	b=i5GJ4IjoFy0rIV0QVJ4aF4L6MVxSaoLKWZVqZs8Pfoljm2EstwCegE0DlTqPcGEu3DLd
	 vH4n8oAzOL3c4mysZpr96V31Pr1NJKRksAq7fHwFgcsYBmfSFdrn17BT+ZmYK7pm4e7yI
	 T/9oOcAqiRnTYcd/7S+PUHqM4anoPqrnMQz3gWQIcz9jlZa4LA8NcLY4Orv5LjXgb0rZ8
	 x6LwiZCiNBnY/oLV54C7LGDao0nzVXNXFbh9fErcdVRbdyqtpfTSNYpa3WfJUzpswVHSe
	 iKSpkesObYqJftv6sLkXScZel47tdIZ0eBIsHkBCUvAiK4xaqE0H1G3XLvMeof8aAvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uc1G5Xm3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE1060A2601;
	Sun,  6 Dec 2026 23:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uc1G5Xm3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598780;
	b=MgmG6gsAlpZ17Q4Su+Q2prpFPg9P+QKZD7b/DH+WaKJehQsnDMg6q9c5RO5f1KFaNsBM
	 B90cGyr6854J7Xd3DDcoEQXsHf41j/bi2ndkziFV4dGpcxRh9Nrl8MImKpzp+bdrDeiXf
	 /DMJn2wOIiH4G6Z0mGX+zEmIdpMGsWWG2OIgZ8kSuw0Yu/ipvye/h9iuqUY9UTPE34efA
	 2W3D4RuVkHimTt+z5cUDGJadpHFcG6R/vmi8zJRfc4GR6dGNqwHAEu5HnEGz8J9omuECB
	 qD6MVgX72LNQINmRoD/qX6z1c5n6W19XL+zQe+Hsj4AGIAU3i1PHUdXVrcAgrfgc/oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UTvaVf/TiWeFDZMkga03G+9PMB2860mi0CVayzta/Xs=;
	b=hmwzDyLG3yH/k8XlTaNVSc0x6SpGbc19XJddwUOmymrAmOKhqyDj/FREmjQ3qAN24kOf
	 VAhH7Hroau+QZTkIdR1leE47PLrmMxOtRlQKuIE+qQPm2VEYNVRPkQyw7AFEAX2nPrCcj
	 B3BsLHnhJFB0hSLqrqiFYy13hREuIQffWwaUz/dRmEOh6lTQUM8qWOwCtgbfg9IeIItza
	 mT921wwMY2E+USj/HiyH0UTqT0MWSHca2O/l0JLhikwjlWVkwXin9k//I4VJIpGQu16rE
	 UOu3jEjRgBNsQTq5M4HJyfk7D+KSOysTf+k3MTyzq6mIZogOBsiQXNHeRlIRHXuvmUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C7C11F00A07;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598780;
	bh=UTvaVf/TiWeFDZMkga03G+9PMB2860mi0CVayzta/Xs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Uc1G5Xm3Huh52WglMpAqNB80WLCT374tZ05Cq8FraDZgPu7HbO217T4Z0qTu5La+s
	 xeWWBHT98bCV76ABVf7ZUe+Vl39gbRGfqgYMfl6hJK0YseWKD2ZEri1XApv2EwI5j8
	 RW7sgykVD/Sh4D4Ip1I09jGtA0FC7Yy6sr6Fyk00ZgoPRWWVyYDcL4F/L4qbNFFeDS
	 xntRvpjXViCQ63/11kOmm1qPhnWl2AjQfFlJEDsX6vS9bejqPWzwzbsOEeSCK2HUaw
	 xAV5zPZC4UqoB06MSwyiqM1F+9Fdee8/fC80qabAUQZC8tEhbY24cjC1ndNzjTtHTv
	 XPPwm04yPeFpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 927A2509C4;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:12:59 +0100
Subject: [PATCH v9 08/10] arm64: dts: qcom: pm660: Add haptics node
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-8-96f5d7ab4ee9@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1120; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=p7SdrScr4t+bXSTFBThYLfzvu62MnoHJnx+IfCvmfGw=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2KBCnWlkM88HT5vJ1seeKKCTSBYvt3pUJR
 0b+FmJZpbWJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 clUJEACXOHYhubZWd6KHDhKAWA/AMsElYbSq3qYHb2ja4Z36A06fEwkHbnzgIwB5Lxmev9qda7y
 LCtoxCtLLWfmvT+ZSjJCNHXja2Y377PMLzXgaiGMpHXzQL9RBdV24Ue/0QpKsIOcp/nb/oe/+Tg
 yvusWFIGhJDFIuGBzwbEo8GAlnmmBfeHNdpWuXwLDUZ7j8JGamqWXdlcuIHUlRpZxyc9eVkltop
 QVWo7CF216P+rT3K5JzKcQgjc0ocv9RSoXdioPwT4jHVl+5tb5/AkTdqQskZh8sk5m/G4/CAfrH
 z8V4Uarnx9NdPsPM7tqGc9+EZ5Ccvzp9+LcvxLdUvuNAZWfawDVmg2YsF/FX3Y7t8+lZvL3bIXw
 e022fgPYUutP3UFjuBi2vg32+GOR8MLsNykGTLScn87O69hW/r4ZNpHzyA+mnlOW0M4Xk2rE/hj
 o6vzB96Ci88SgxNDgC6dpuGLLAvnUpROF6zLvFsOgG5avBdwf758aQyL7z051lpmZDJxszBpIWB
 /Oy+0wT2XVyJ7cyOxrrcmaTmcdEQbzUlcHb7prRVHQSrFKxbyzP5uFE9iRtOfF16IbqK3K9g2Op
 IaVLfH3ODmrp6iz6SmcHSSiLnUNjdwWKc/ECFFHYu/506gsJ85y6B73ZMHLX6nFeimu47aLRvRO
 GGNhHnomRf2U2zg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
disabled until a board configures its actuator.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/pm660.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm660.dtsi b/arch/arm64/boot/dts/qcom/pm660.dtsi
index 156b2ddff0dcb..38cad38ef0bb3 100644
--- a/arch/arm64/boot/dts/qcom/pm660.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm660.dtsi
@@ -220,10 +220,21 @@ pmic@1 {
 		compatible = "qcom,pm660", "qcom,spmi-pmic";
 		reg = <0x1 SPMI_USID>;
 		#address-cells = <1>;
 		#size-cells = <0>;
 
 		pm660_spmi_regulators: regulators {
 			compatible = "qcom,pm660-regulators";
 		};
+
+		pm660_haptics: haptics@c000 {
+			compatible = "qcom,pm660-haptics";
+			reg = <0xc000>;
+
+			interrupts = <0x1 0xc0 0x0 IRQ_TYPE_EDGE_RISING>,
+				     <0x1 0xc0 0x1 IRQ_TYPE_EDGE_BOTH>;
+			interrupt-names = "short", "play";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.55.0


