Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.85.9.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257911;
	b=XWhDUSDAJcTOk56f9UJ5Ac6aTz0ifQ0QmAWveb9ZFFQjktU6eJt6LvOzI7PIfHPpDyx2
	 4y4GBbueWApmzl6pLZBsNGUY1RhneXe7X9VS+vbztmO/D2avinNEEbDL61pLNba0dsdib
	 e0g/4INTA5gAMBCKpiNt4qlEg1O1Jx+6aiOrNKfQwDOeTGKn6VEGiq7EYGrj5MyxP4cKK
	 LlFr1RXqUVW1dH/bn/pSShGJF9POC4Dhp9o9t4n0UuYCy+PwFl0vCFsDKceLH1wbUjW/e
	 e1MiwgK9ugLmaoRJMKxAzbErD+CjHh/9w0FLc52DtQhj3W1qYkCmUMwMsAGmUmpnziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257911;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mime-Autoconverted;
	bh=y5N1lwM40MIh07p/7U21ose4PXMAetoA5AlRwvWrw9s=;
	b=cNL3mE5ZoQqFWyrwX+tBChrtKOFds3yndgAhSqSVJVkwDjAEbdh2zwGHGes3PXzHLYVz
	 MLXLhv28nGlW4KjcQGqEIm6vAdosnI8wP/iSbqINRUKohYl0hUH5KC4KR+Rvv05zyn1uI
	 Lvsw76/AhJkBBCcSI7BTpCNXtLX+F8i8/Pp8NjnTUtXDpCa+5LoIrN9EdVrKej6in94oq
	 gL3aQZWA16gXAzSBFZu8rvNs/wRHdEKF+cunJDMKFduoVkYnr5kBOLDxJBhswqtmF0xJs
	 Rp31XNJY/xpwvx5tdKvljuogyEBWt2beweYKD8uqTu/Z8uVTUoTAEECBDldVzCAutYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=irl.hu;
	spf=pass smtp.mailfrom=irl.hu;
	arc=none smtp.remote-ip=95.85.9.111
Received: from irl.hu (irl.hu [95.85.9.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id C5666606A329;
	Mon, 14 Dec 2026 14:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5666606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=irl.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=irl.hu
Received: from fedori.lan (51b68ac1.dsl.pool.telekom.hu [::ffff:81.182.138.193])
  (AUTH: PLAIN soyer@irl.hu, SSL: TLS1.3,256bits,ECDHE_RSA_AES_256_GCM_SHA384)
  by irl.hu with ESMTPSA
  id 00000000000A0087.000000006B1FFAB5.0001E964; Mon, 14 Dec 2026 15:18:25 +0100
From: Gergo Koteles <soyer@irl.hu>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
  Rob Herring <robh@kernel.org>,
  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,
  Bjorn Andersson <andersson@kernel.org>,
  Konrad Dybcio <konradybcio@kernel.org>,
  Arnd Bergmann <arnd@arndb.de>, Gergo Koteles <soyer@irl.hu>,
  Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
  linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
  phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
Subject: [PATCH v3 RESEND 3/3] arm64: dts: qcom: sm7325-motorola-dubai: Add vibrator support
Date: Mon, 14 Dec 2026 15:17:42 +0100
Message-ID: <8278b709bd23b2973be7809edbd2d818b3332c79.1797256849.git.soyer@irl.hu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797256849.git.soyer@irl.hu>
References: <cover.1797256849.git.soyer@irl.hu>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Mime-Autoconverted: from 8bit to 7bit by courier 1.0

Add the required node for haptic playback (Awinic AW86224).

Signed-off-by: Gergo Koteles <soyer@irl.hu>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v3:
 - add &aw86224_reset_default to pinctrl-0 (sashiko)

Changes in v2:
 - rebased on mainline (Krzysztof)
 - order by address (Konrad)

---
 .../boot/dts/qcom/sm7325-motorola-dubai-common.dtsi   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi b/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
index 3860ab8508a0..a90407a40451 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7325-motorola-dubai-common.dtsi
@@ -721,6 +721,17 @@ fsa4480_sbu_mux: endpoint {
 			};
 		};
 	};
+
+	vibrator@58 {
+		compatible = "awinic,aw86224";
+		reg = <0x58>;
+
+		interrupts-extended = <&tlmm 47 IRQ_TYPE_EDGE_FALLING>;
+		reset-gpios = <&tlmm 46 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&aw86224_int_default>, <&aw86224_reset_default>;
+		pinctrl-names = "default";
+	};
 };
 
 &ipa {
-- 
2.56.1

