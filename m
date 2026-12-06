Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598778;
	b=tqwiLrOxg3M8VoGJ0XEBDiLkN8s4rX8KyhCvpQRBYNvAD0grkSVTLBeBJkKbXoYI99Ru
	 Eo2cOfp5L4FiZ4Tol2WJXF8aHE2pwyX2fedOE6r4eKYG72B58fsqe35ezAyYqik5PXk06
	 A4zOK5PZ09YjDMWbzsY+lTpZaVOCnk9VxmGo6YfBZBfHRRDFRDaRCYMDOgWF1xWxgwK6j
	 oigjmGC2S2VjSjIX7al+75jJiaWhCitWoPaohxllQXX1z6E9PU7yIhLJZTsNW6CagSnuK
	 rIGtgL+TgwVQKExh1ATEdWW3wkJU02mzZMlGxEfKUv5x922+qRw89nLXP+aU7TvwMYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598778;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s+9Na8WDLoIQ4RZjOx1L6fmbvtPYZC1NN4QuH1QUgLo=;
	b=tLVpasfwPvjBkIjx9o2XiVKDiW+bT5/UTXxBu7REK6vOLARssr+wlpWkB1/NXoc9vIni
	 qjm/lwp59Tx4T1Dxmc/0DfJIICK+0IjsxVrAB+S1cDpmd8rakWgYXUCvJ0+0MMb38E+tw
	 R21rdQPCzamMTgFt0053ObJJKSvVOv0hwovWxX+QCPd3ykBQvzLFHhsgbX0EhGfd7HCqs
	 W3gzs5GkGvh5mhHQkGClm7bgQ89oyzJCVDW5iHhufcfvNqHqsP2rOlitrWnYIGXhWHBI0
	 8Px4rpRYQEGkdEJw5dFpuxtJA5IZ9x8fFzJCICw36RatfVGrnuqAFr3qojgtpA0+yzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Cn1l6/Nd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1BC606A686;
	Sun,  6 Dec 2026 23:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cn1l6/Nd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598778;
	b=1WdqY1dhGph6eunof7KDUSIYitxurf5jD9l2yHad6Bkm8bw75kkCjkIww50cEPxehols
	 lLKrubHJ6klRcatThzwTtNtC9CI7zOuxjp4YCdDLlQ9ml5GOMCBbUDe+ZTfbNNaUl9IGa
	 6zUhgxYlbN/DxT08DQBsG4ZUS0X5YLOuqX/y0uxAD/voH5kcq3Hwr4roENdBQmvTi4Jjf
	 +mlfE0QK9yrIrA9eu0UiHeDjbfMG3wqUSYGtcz1Vu7v4f0uHp1/e/mrt+MyHMOzB1P3Kj
	 pEWWuhnZ1KSM9lRrNg9M3zMW+vfjU+9tBW9S4dg0k0TrayifScP1wkChQcUSoihMadg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s+9Na8WDLoIQ4RZjOx1L6fmbvtPYZC1NN4QuH1QUgLo=;
	b=13kmb/H7x0ycL0qlCg77TRBVZj2fo7/Xpde8CWrpVrbYKVKUlPHNqa78ISx8avqMKpEc
	 eFcAKYcSLjr31b7B75iOw5vQ8f9fk+cV6N2KAxV3GB/F1heTHkWsqzfLbavwbmC79crWv
	 vtqIuMYOOXhc30kOLMj1IlusE6Wuw3Kryv7KxROKRUYpFB7EC0rsfS+K4S87okm6dM78X
	 +s08VnEa9cUD+7WqUfcNgIBIEr0B19pYwS3n4spjVa7YUAd4bV5ElYBrWlFrljmBZ/TdG
	 yy/6II9DJcId50F7sqtlcYlS1vyPz0X4pOV7bXVJ+TbLv2pQSyZb4fnXOoSA2F1iGkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EDE811F00A15;
	Sun,  6 Dec 2026 23:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598778;
	bh=s+9Na8WDLoIQ4RZjOx1L6fmbvtPYZC1NN4QuH1QUgLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cn1l6/Ndb7Zp91Pj/MhxXi0uS1jrBV9ABWVbMf85kOrAzKP7fbjcJcrDWcR35r6oM
	 MXtHsJxIIekgGnb3LyBf0pxzqDbIJSi/OXHiAporuuiVvBnQfj19zDPfy8uLsPTKWT
	 mSfF9rL8U2R2tfVXtCIUcqqFEsd41UrMcVRiUoXT51TP8eGOXatv+jGnMCfkVTyZFu
	 j92wT93VuwsnfCCTJUSAKGOpB3aJa1kZjji9vwTxonPBnAAgVtYzW2cZphnnnGkxDX
	 Gd0FMjNGMe4kwi71PBjaO0CCcqElO+ey2k3n4Gv1DQ73NLEgd3gkx82p7fGsIk9XSQ
	 dMDSs5MKbDjBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C530509AC;
	Sun,  6 Dec 2026 23:12:56 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:12:53 +0100
Subject: [PATCH v9 02/10] dt-bindings: mfd: qcom,spmi-pmic: Allow the
 PMI8998 haptics child node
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-2-96f5d7ab4ee9@ixit.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1348; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=iHpDHn7lPwampnx4gsZVhykCCDefIKrxqc/WqJwAP6M=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2Mb0m2fTWetyBlws5Yvewv3FiKPP+0upLH
 NwoiPiqOdOJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 cnBED/9+XpvEi87kpkserGPXpMkYHvlRNif3DYq68+YYX24CS8ib30GYHpNQjKKPLHjQzFJ7VRd
 8aUyKPxZhmKvQioxPYyHyJhAhKjpQun68gQ3sAkvIDPft0Dcl0kp6tryFWi04pXu/wFPMvEcFe7
 PdPEzCmuGYh87LEj+9i+fLOerGHyMmPKlHbeGYKfXq09gryLQ7orR06/4MViKltFNQd9wqTVmuc
 LDQpI/ejmXYP/8b/sK4sh9usjDvWIgJNIwJF9usY0Y/QB6woqebO+LhEYIYrCoNrQVhnVLo81/5
 kfHOFxo5MX8fLUmzb1I+OeTdypGbkscQfoPMbmrqABb3U56J7o84hHhwP0prhO7vEqyIs5GoA5V
 p6rTwa+uT4snL2ijcvVJfsZUCS9+gXBCK3tQuleiv31VTiwSsNG7LG8EH9VzDYCMz6x+6a6aEIl
 kXlsSY0UbyJ6iS62cfChRjZa1Ia47a2jm24sRc9r82vzQ7cKuUq2lQijPf3ILswqhRreLVE1yik
 wnEOPJcjY/0ZmPSIg+N5d287HBPzTp2mgJu0YAzxyLStxXrHNgCtZ4xNMlt/RK716U5JwBlFYMt
 K6I/svB7VpU3zLAgpRwJTtyZJg+NXPvMPYqBxL2vDfiVwbi2XDdZsZx83D9mgfuysC3wMIHeIRz
 qXsXhyTQD52ZU9w==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The haptics child node currently validates only against the
qcom,spmi-haptics schema. Let it also match qcom,pmi8998-haptics.yaml,
which describes the older haptics module in PMI8998 with a different
register layout.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
index 7a889d8883835..3ed0e69e43ad2 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml
@@ -166,17 +166,19 @@ patternProperties:
       - $ref: /schemas/power/supply/qcom,pmi8998-charger.yaml#
 
   "gpio@[0-9a-f]+$":
     type: object
     $ref: /schemas/pinctrl/qcom,pmic-gpio.yaml#
 
   "^haptics@[0-9a-f]+$":
     type: object
-    $ref: /schemas/input/qcom,spmi-haptics.yaml#
+    oneOf:
+      - $ref: /schemas/input/qcom,pmi8998-haptics.yaml#
+      - $ref: /schemas/input/qcom,spmi-haptics.yaml#
 
   "^led-controller@[0-9a-f]+$":
     type: object
     $ref: /schemas/leds/qcom,spmi-flash-led.yaml#
 
   "^nvram@[0-9a-f]+$":
     type: object
     $ref: /schemas/nvmem/qcom,spmi-sdam.yaml#

-- 
2.55.0


