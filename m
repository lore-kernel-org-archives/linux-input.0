Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647165;
	b=gs7hvJ1ZbMoxjPTzGKO6tWW8BtXnxtMhrMxyiUXqXzwyyWXshRZEqfZ7xRI34cJzP6II
	 lFDfAIM6Sq0ZV7nUVkhTqyggbiKGikYx2AFgz4/iF2WMAxg/++2AhrEab67XL/96nyywI
	 0TfoDd8d1uiXiYI+t5lFRruoJ2uydXwNhwhUR2d3vADKktSUOICc5ctWQUbHGZj+YPset
	 ApDtgeeae4I63lsJraRv2TFA4thJv0b85zFEkkkiawOYjeg8FemHcJc9NKyOSULbCaG09
	 XEWiuv5wQjReN6y4DByCdU1yjlMTyJYvwlElP7X8W1bZub83T1mR81aKrCcrNE08+pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647165;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ERKBpEh0+REPNonOjG7PTPw1y2jjhq/B4qpTQCADQmg=;
	b=wHkNoKkRFcVCu7MvLiSAi91xYdAkq7Bw5qrKTxsdjW3dtq/2paJITJBUCJNeTeRwosnh
	 f4xdxf6CxXJgIpr9kRfXe1C3i4MnF9KgO5XSMDupf6CkqyMDwt10DipUE2BUaXnjrWFYF
	 vX3Oo2vnSVaqaH9cLBlLV3QIm2v3E7UcXkWgSF4Xgj/macDId4d5KH+2Iq0svmug3awFk
	 oeUN9+ICxNVl08x1T/YLkxZG4704QnyG1wJpirKXQcOB8OJUj7beAlCofWcLITiS+DdT7
	 ePMMEGoA+XR0NRowPeZZDpOq8QhyiViiyccCPIbdWsGHa6X6RZ0LhqvAjc9zYHdcWgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn2AsQlk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D414606A688;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn2AsQlk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647165;
	b=WLiW40qAg22DdiLMkrprc6TSXU7zUTrXSAsPCLxg39n/0yAWeuM/sE8spPok1tNgsN3w
	 3504/QFJrAfrGBXNcNfzb2b2mVPOWQ5viMweW/89dwusJs17cFCkL60oxLeSqB5VWOiXK
	 DgsitaztrDLS/YQvrHr73thk2HLpxDYPuhU8aM6Vs4tHo06ets+R4rWZqaBk6PeAOLWPh
	 r9g4h7sOJMl36nD9bKgtlvvP6TNuzCavl0/SqcNcxbpg0kFQKxUFHynMKXs3nZxeEx5I6
	 FGBiQeKh2oR6K+nUuGxfTgzHZqd20MklJudADrO1ZK01bU+P7KFIrDMAgJZqr7Mcxgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647165;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ERKBpEh0+REPNonOjG7PTPw1y2jjhq/B4qpTQCADQmg=;
	b=17pab/FeOdj5WKRtn45fj/ZiUFXCCkQ05movoBKzDB1tTm5Z1EgE91VopbJdC0JS3NrD
	 La7r/8dq90/rwMT8f5jqGnzuLOdOqzdTolj1LumkBfXTo8nXC7JoIAC2ec4vlTaD85ejd
	 fRc2NVlpE3vSMGqBI5HWpLPt3V19qeK3J4Bt8zmarusaYvxcZykWnCb8BWxhvVNvm0fri
	 2vRWqHFq4cF6+zmuKGijMBUxQLlTZZ+yv/3P3sbZNlHsllQtyeFhewFLd7CuudCCr/YWv
	 Zz4pZtCftIOmp4TaFwhAdSThYJnXCiD1DwbaBeHdxBEnT0RI4T+SuJgDlfOL0vjYEGg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6A8E41F00A10;
	Mon,  7 Dec 2026 12:39:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647165;
	bh=ERKBpEh0+REPNonOjG7PTPw1y2jjhq/B4qpTQCADQmg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qn2AsQlk1a1gqNBgj/FMf36v2go7zRFZGfqBC0wuMGnpdXirQZhRkHq2Am3IiNoeB
	 xuNvYJJ0dx56wtgTXrC30bvD/bLgqtJi5tAoAyOkZwgGNZMxWm2JBfSTSSknin7cXY
	 4B9uRq5oQXPRdECuRZGx+UGlVzg8X/rFvLsAbqccRp9A30NUxnfvfubSTm2BKJr3Pi
	 BRNSSQgEwF7j8e5N1ITXCpgbI24FLtJ7F4KfUN9VTg606kOO8eyEJQg4dAjsveoDpF
	 l9ZGH79kLyqSETKAbztMnhJQ7n6bWWXmIEwOrflxG9egEGjqOlx0SSBBFOzJcIjAeT
	 Pw6buOianoNwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB92C50CF6;
	Mon,  7 Dec 2026 12:39:23 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:23 +0100
Subject: [PATCH v8 03/10] dt-bindings: mfd: x-powers,axp152: Describe
 AXP192 regulator properties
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
Message-Id: <20261207-axp192-v8-3-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
In-Reply-To: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=2646;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=TpFTW0B0P2Y0X4H/8NEDJlfnW17qgG91FTVe1qi54e8=;
 b=XhvDbDNnrRdDvW4RD3dEdwuf6utQ4NDKNTaC0Kn1MNhOF7Rr8mru/+PEr6CYS1R75zY5hUfOg
 ufknfEYRU09CGo6IGLDqpFH598vESaYyvVuePEzV/RvmrnDV1h9xWW6
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com
Content-Transfer-Encoding: 8bit

From: Molnár Máté <r4nd3l8888@gmail.com>

The AXP192 was added to the binding without its regulator specifics, so
AXP192 boards fail dtbs_check:

- x-powers,dcdc-freq falls into the 1800-4050 kHz branch meant for the
  AXP22x and newer, but the AXP192 DC-DC runs at 900-2025 kHz with a
  1500 kHz default.
- LDO2 and LDO3 share one input pin, LDOIN, which has no supply property.
- N_VBUSEN is an input on the AXP192, as on the AXP20x, so
  x-powers,drive-vbus-en does not apply.

Also note that the AXP192 DCDC2 takes the same ramp delay values as the
AXP209.

Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 .../devicetree/bindings/mfd/x-powers,axp152.yaml   | 35 ++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
index 45f015d63..fc82ae9f3 100644
--- a/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
+++ b/Documentation/devicetree/bindings/mfd/x-powers,axp152.yaml
@@ -28,7 +28,33 @@ allOf:
               maximum: 1875
               default: 1500
 
-    else:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: x-powers,axp192
+
+    then:
+      properties:
+        regulators:
+          properties:
+            x-powers,dcdc-freq:
+              minimum: 900
+              maximum: 2025
+              default: 1500
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - x-powers,axp152
+                - x-powers,axp192
+                - x-powers,axp202
+                - x-powers,axp209
+
+    then:
       properties:
         regulators:
           properties:
@@ -43,6 +69,7 @@ allOf:
           contains:
             enum:
               - x-powers,axp152
+              - x-powers,axp192
               - x-powers,axp202
               - x-powers,axp209
 
@@ -212,6 +239,10 @@ properties:
     description: >
       LDO3 power supply node, if present.
 
+  ldoin-supply:
+    description: >
+      LDO2 and LDO3 power supply node on the AXP192, if present.
+
   ldo5in-supply:
     description: >
       LDO5 power supply node, if present.
@@ -286,7 +317,7 @@ properties:
           regulator-ramp-delay:
             description: >
               Only 800 and 1600 are valid for the DCDC2 and LDO3 regulators on
-              the AXP209.
+              the AXP209, and for the DCDC2 regulator on the AXP192.
 
           regulator-soft-start:
             description: >

-- 
2.43.0


