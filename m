Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997675;
	b=y1+h6dTxPDDaF7jR9jqTzl6cnTGL6CGXJkTIx3P4I5BDrly36vZf5y/SPkYG+iGnoVWT
	 HOdOzv81Zw42LnHiWOHxtX+/OxzXyMIFh2hsPF9IZgm+qKYFgmxuzZX0K1V1uZxvnobtW
	 AM3iLnGhpjY47EZXx+0nRKGdvFv2cLZcC0mJx3C/+VNvtaHI2pUrMzSUpKOWya3U/zXho
	 2RuXTXoeGB/IW9Ri1de4LkhzclqwiKxT1mEpCNWlZU/EZrMiK7K6FDPxue2dKTKj2Qa3z
	 NzNONwqdnnw5QTNsqOX/M5GEGLtoPKiqTDoE9axXaNRaE2hrG8END+1A2FvGUFkctAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997675;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IXq5jkmzTsDjM3Ng6G3wQT74ZwHNnONopA3sMPqOnq4=;
	b=BSNWdsnUgmPl7Zm7iTNxikOdgnIPE8VVPrKm9MH5GwvmLPP3PwbCDFjPS5zYf9ZgouTy
	 /FqsrXstduE8LV3YOjNxx94ReWw+/x5Mn1wE3qbSG/lrHK/Rc1BfyPJL/MAXpM+DXBiuI
	 Ifpq3bDsy0wu6IpWiqlHZiTemKbFm6XNZ20WhlLy5HweCis1t7iH740Kh8/KU+sENHea7
	 XIR0qRNjU71sqScmrj7ByKnG9vtC0y3OFofJSTVALP5Czjeoqc659tAS7jq4CB30uWUdz
	 fCy9uX8Qzdm4WpRbIktqmD5ciLAxWD8xfCdyUTVt0BIxYeHqG/hDi9Wreui6sbD4I0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQvSsKys;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D8F606A68D;
	Mon, 30 Nov 2026 00:14:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQvSsKys
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997675;
	b=KJO46klkhF3CFkrN0TgouOB1wi5mw+qOtw/iz/Mj7Sz2P2z/wYV4LcEWH+RyXEj2WjYj
	 N9ELHMR4T3jB0aCSl93U/larvDtIuWLhNWATkcYnhzNkOhu7Xeo9Ha9iZwSRn7Ju5Eyzs
	 96iAiQsMAoYV7Z9ZwWv2JypWd82ZVxTx0FBgEZ5a0EUJ3GkMYoOuKqrgynWOOwNsVzg79
	 B4z+tXIwVh4ASOZdhwCiNPuodTizqreMLINPDWPM5FmiqLiYNYfeLvy0znoz2Nt2AYRCD
	 g4TfKv1xVWChyCtLjC8mckvLzuZMokbarbC30bTb5arRR1U73WPJtAb1UqUXMrEsC5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997675;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IXq5jkmzTsDjM3Ng6G3wQT74ZwHNnONopA3sMPqOnq4=;
	b=IbmbiHqebYqoemdrY6HhwXHil12a910YsVmNRKiQaAUtb6wcyqSZz4Ai3L35fipXV3RY
	 4BFTDfGyhZ5RqaaKC3+49XUBh3e7uQgIR/ws1FOnRajcpWzNY9amiXD58ArJXEaB7Xwi5
	 QUwxvnR61hfMFcst3NfwS0t0pMgni3gtjTssPX/U+fsU6q1wOuJqiPIBhk0cpn3RPaD4p
	 L/he4e9UlJjt9PXha0S317PXlKXS8wOeyOARKjHR7RSNgIITvi7p5x/NCymxQ9W5eKmz8
	 P6gmyWG4GecLOOYMz+cZ4Ebv+ZyacHTNjuBdSuQJs2h1/VBtEAcpVZXP1H60u6h8bIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F18D1F00A22;
	Mon, 30 Nov 2026 00:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997675;
	bh=IXq5jkmzTsDjM3Ng6G3wQT74ZwHNnONopA3sMPqOnq4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SQvSsKysedH/sqAfS58vAUybRuR1vlZwLwKGeNlF3HusQ4khEbdOZdvgY4oGwk+a1
	 MPNLoA61vP8HHZG9y2qCRB4Py91UJvJKIM6HkKjp7oz1ROFS/BSQiYwMZB9wfkASDg
	 jELS42qaynI0rWhvgLLMyXHRMh93D3VtIwAvioXgZcj+XpJcZIXKhdf9swxDfTVj8O
	 FqFYIBpdZhdXgwUsejsJO9XtjXWNiUzYC82Dt51WRd+yj6d9VQVctzllCTYnqJZSVr
	 8RrNwl4IJWse2FyxzA5CFrh1AkprihmauVt9j1wDQcXuV7l6PBMXfbfhL6epx0tSsu
	 12WEP2i7KZHUQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 717E74E611;
	Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:55 +0100
Subject: [PATCH v8 8/9] arm64: dts: qcom: pm660: Add haptics node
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=aH/7D+12P099xOVYZgC1mCJhDNnZREwK2lnzWQ51/LI=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/GkrClYL8taixLZabsLZRzsLEpoGXNhYYIy
 xZRhK2V+t2JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xgAKCRBgAj/E00kg
 ctiED/4uiDA95t6OhzoIKTnbu5ZH6sVgev6Q64UDcN5650LoO6JYl1rspfV1E6x9lqf3i6VaXiY
 +VhFdst19AFIHAs+xS2mgZxl9RSDZBjUc8x9+xicL/YayuOuSc718DSGciFk/GaPD351P8Hd1tn
 3GmFZL0Er2gpnxvZx6a35q8o1hfbJbVQqMlEO1Er86ByvI/vApMWaiJfe7qffOUPiQa7aSmgqKI
 /ouDPORqI6O0hUhF1EOtVHjmO43v/jbqGac9VZOZDAX2d4rx9AWm5POFmaRisa12S1+LzFaPNJq
 nc5YHN2LKOeZjgyRMq5wwnWYtyjBUKV5l3/FP42mC4Lhx9bLLZ1SN+mggNOsdZRf7WDVQjeOinX
 fFjc6gyBDL1ALXg0Xo03zay4x88UNnZvkDi1c2H0nreV/WGQqmzoQ7/q1dLymFn6pv/w80JFPcJ
 s9WzMg22q8A/Tt2KKnq86TbkA2gUJIt2dSMs/wX/uOib3MVE6d4/3sLWlczdQzf4uHcrUHtz/ou
 5r9HmYZ2ZLHZxq1cnz1VRA4snCmMj7Scn29i26hcmZzRcIszF3FTalIkRp8qBOxofjfv1HLtCx+
 M818sm1j4HTLUk65oZs4WsLdEFCwKPW5f8gfy2IG5W9XQMaADseI/GsSpJQW4QmkN6k8F374gr6
 ipTR+TzrJz/scEg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
disabled until a board configures its actuator.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/pm660.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm660.dtsi b/arch/arm64/boot/dts/qcom/pm660.dtsi
index 156b2ddff0dcb..b1fcf39232267 100644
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
+			interrupts = <0x1 0xc0 0x0 IRQ_TYPE_EDGE_BOTH>,
+				     <0x1 0xc0 0x1 IRQ_TYPE_EDGE_BOTH>;
+			interrupt-names = "short", "play";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.55.0


