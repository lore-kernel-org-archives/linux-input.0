Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598780;
	b=EhC/k0tTYW0g7bOpvDAdiqUkEl/zNp7fHJlb4knz8KirmQg5XFe5ZQ5DNTQZTb6coniE
	 wBJch83oc+w+Mg1L/SYx7ZETAFIk4S9YoG2MTOFbkX5ZYqhzdfNsQ4UHeYuqlWPO54KXZ
	 HiXMrWyWL+2PThf3tE1kKyWdS0S1XB6MwNQNnRdHz4YEPVpcqOikzwRFmVM2auxAD6/JL
	 TrcNDJvgLUA2CQPTlmKFBi5JzzllktESB1lf9do1XBulkp5Ei71c+T+XYTDs2xeC1Xlyn
	 BukZDX+w9/P85wgDG1SMHhxx7nMQAR8YnmngoCeLWh1yjrFuM6QExGTjBxYwgDGPrnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598780;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=gB9LRTYQ84OUnv0S7W53zizZPHKacAJ8avY06mIk5lY=;
	b=tBJ/+h3u3No195zlEbwy/ntGwGoFfXgVfzZ0MG/VlUtPKPb6Pf6iUYu1HPASMXd1GSks
	 wyh17DcVMJj6At6ApzKhdQ18Ukb3slHW7ZZdOxDN0Otak1mdwYl6QTc1u1SaMdcSQGJ7X
	 f9W4kholsMsNczbbg2q/aTmGyALQ/caqbNhCmBChUaNWbKUd24MSHCzgLql6ZyQvsnGUW
	 8dEktycN1cL8G3CpZhevmEuE+rFq7n+q8db07DDYm5joVLfVaP5t1Y5Zbt3PM4J8i1Kbj
	 DX7mOPun+32+93O4CUieWWyT3qlQGte6ieWU2FuvoK5FQrH1xV//lTfWdLMb76ofOow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuglwpH3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA31D606A6BA;
	Sun,  6 Dec 2026 23:13:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuglwpH3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598780;
	b=QAAp72WjfOcqC0o413RGsJG34s0PFi9/Ml7osM9TDMHEeMabH9/4H38QhimV9+Z/TVW+
	 o4s+IYXBmtLNA5DVDb/lBwx0yqAI770aUGKP62VcRv72qXpLoi2oV62r9xWnOK/ya0hgf
	 UaeG4zlFZQM70p+8EeDuhleS3IVPN9GRwJSGl9cZN4LL4LnqfFi5vK2+J2KNpAy0lTODg
	 Xi/IX9k+6IcFXifP8jEG834ZKVk2JrAOctlRqJoHx874sZQ1Bl4SemnTs8F8VJ5b4XLSj
	 8Rt3gzZRj/QNx9obonNI67L2jV7/xezfqcisEzck4MNErnWr501+0AjACHicIXMJ8nQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598780;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=gB9LRTYQ84OUnv0S7W53zizZPHKacAJ8avY06mIk5lY=;
	b=ZL29iiK/Uya/Y+O/4K+Wm10Ejr63gLOV5N2W+vj35hmxHOAID+lS0jGicb3/wDKpITWR
	 ZshJdF2IykrrVQaCQtd79w0lwpsAQQzjYUqihVzwBgzuE+or4ettphvYZN/D0LbTle9V4
	 yLbAGNjqLmiXWJ/5QNcmyI9l/tMyvpX/8qvutZ48r31XnlkAss7Avja1QQgvTzinRlCqA
	 oqFpdWC0ZodHciMmoW5LAd5eLtih53go+O+ZU9uHYTxvl+OUhW5G1uaSPR4CJbhMC9miN
	 JmNYRpWwEHubv5Pos6zttlxXUDrIYyfztpsJ6qvVpkd7F+hKLxBh6yuPuAnAYdcPUrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EA1FA1F00A10;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598780;
	bh=gB9LRTYQ84OUnv0S7W53zizZPHKacAJ8avY06mIk5lY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AuglwpH3jayEgr18zG4Zr+SJ7Boj4EcnDqt4jk+nJKEqmWWox3QY36mKSHrzJU9bf
	 0SaOn76ULbCR+/xRMeQto8ZXKydNB+HNEBBQU7/J0R4uIKPlgOGxffTtrEnEHsfl17
	 m8uEjZZKiS0/IgLrGNs4lzM3n9iVSQAJZkI2t6n5HG9zS8oZdwt/rkLyQYi6fWILSi
	 qMbKFNlu2umLNLHiK03boo6M8XclWNbOB81QN74Iwe4e+laYiqM1+ju27KJB8vmQO6
	 uKPtUOGxuZXelWuDjsDALHd5FJTa9swslwBEw4qq1huuab3z0Qy1pRiIAFhCTF6iHM
	 2Uk1o1xb7GeKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB8AB509CB;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:13:01 +0100
Subject: [PATCH v9 10/10] arm64: dts: qcom: sdm630-sony-xperia-nile: Add
 haptics node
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-10-96f5d7ab4ee9@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1631; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=XnKSGhDZcEfuda4zlBMdZnXPAND+l399HMmSdlPjDSw=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2IdX+lO1aQlUwf9n7KhANAoahoEmstPNUP
 nJBAYyiF0iJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 clYyD/9EFgRTZra8yPQ6mxReUA3q0kA4nmI32WAPOW1lzPvbYhwXh1neng5u3fkHT5jMzg3j8UD
 NM+/EWt06ZaEo/evZWaKqlRCaJHpQi9KdSmq2EYwJPH/L79hLU+zjuKZ7oIi2eOMnr+r/eulh8J
 /cBeR9NBDW6DafBvHlhsn0tCPNLBM5d1jqSDAso81c794MoUJAWHFIoTePt/tMDMent28Fe1a4G
 IJ7czvSXDqoxsTfOdnuvRiMBOZGj0LFKLqeBgiSIzEbW5OQBt9q6a5fZKCD7Q8AnZuyavWWe75X
 C787VAAEajyXYfimCxQlMxpDWMXa1Qw9nSwaXnmS3ZmuiKwjWuSHI2tDxr1HCrMnwnUOQDcilDX
 p40SXHxKwO/OSvGpCuMqP3ZrTbFSe+cPJ0it7mI56q8cU/46V4ECNIMlDCfkkFyuWQwLNOVOm6K
 DScyURWtFxPXnW8+4lqup5iK5+p5ABTKZkf1uPluZr0SVqRH4d7SESDN4NH15D4s1k1vIwQUGTF
 BNY0CJ3p5LfBe2jowrbR1VCftRfjimvG+ZniFWquumyNhaVWanwA/cvQkr9JzirVaRbfH47CeQo
 W7IGRnWkOq4BMgwUmO6y+TEJak1WikvHJ6J4owxnaprop8L/0rZ2aOhNL5wrwAXinBvWyzv/ofX
 Prg7frTvqsgM1zw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

From: Alexey Minnekhanov <alexeymin@minlexx.ru>

Describe vibration motor used on sdm630-sony-xperia-nile phones
family, using the newly added pmi8998-haptics driver.

Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
---
 arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
index 40522e237eac8..aadec2e80f7fc 100644
--- a/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630-sony-xperia-nile.dtsi
@@ -5,16 +5,17 @@
  *                     <angelogioacchino.delregno@somainline.org>
  */
 
 #include "pm660.dtsi"
 #include "pm660l.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/input/gpio-keys.h>
+#include <dt-bindings/input/qcom,haptics.h>
 #include <dt-bindings/leds/common.h>
 
 / {
 	/* required for bootloader to select correct board */
 	qcom,msm-id = <318 0>;
 	qcom,board-id = <8 1>;
 	qcom,pmic-id = <0x1001b 0x101011a 0x00 0x00 0x1001b 0x201011a 0x00 0x00>;
 
@@ -209,16 +210,25 @@ &blsp1_uart2 {
 };
 
 &blsp2_uart1 {
 	status = "okay";
 
 	/* HCI Bluetooth */
 };
 
+&pm660_haptics {
+	qcom,actuator-type = <QCOM_HAPTICS_ACTUATOR_ERM>;
+	qcom,vmax-microvolt = <3016000>;
+	qcom,drive-period-us = <6665>;
+	qcom,brake-pattern = <0x3 0x3 0x0 0x0>;
+
+	status = "okay";
+};
+
 &pm660l_lpg {
 	qcom,power-source = <1>;
 
 	status = "okay";
 
 	multi-led {
 		color = <LED_COLOR_ID_RGB>;
 		function = LED_FUNCTION_STATUS;

-- 
2.55.0


