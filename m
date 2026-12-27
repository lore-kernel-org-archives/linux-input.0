Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798413997;
	b=Cd4Y/0P4p0GOLJdMHRPupwr8I3kN5sv9cxTVDB//3XXLftSwxlQkZfV0xiWseGZnHffe
	 aytuEa+GTZLpCKYIwJq4ZF3XDzSsJGCiQFfD2umXaw3RXgjz4gfX/DUQSCB/K+X9DFBM2
	 pSuLxuvWDxJZ4oOtmKZrxYO2LPm3BNU57oAfJyx3HoMw9lqMnpIbMVge7rJcJXaaDgNdt
	 h/jARt2e6hAiFouqlKkxzEj3Q7qOn1l9FQWT0cZtAH4GYrgR0YvkTMfaz4uD/7kH9m0ml
	 ZdZe246oz+dsS+bdzt5CQFHZtodq6K7QvuycZap+puKEBf9xFtgd/YdolvRd1wFfR5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413997;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FzMiCAHRDJoRUwgSXna6XQZiJuTq2kS7itcQ0iIrd0Q=;
	b=AC8n7AerZaFiBC4tTG+RJ6+Xaem4on6Y197tgNWW2ssnDRYZCxQcjtDPHJ+OW7dpoDkv
	 TST+wEvgQPNd9VXk6e3bf81/FRsXLVpW8m+nupugRgWL1HoD4Q7mz9RZjLW4PEC13CJgU
	 4Ad1O7NOz10MLPSCzDRcZlWZexgB8YDyG/0QoyJ5YrHO4aFALGRXod2V4NUdh4LY5jwcl
	 21PpkqW+Ux2glT7n41obe5UfMqUWKA82PZ20ZtWkkbwx8roO8usn+dUTxw7Mca5CI7aUC
	 C/IxPEsenh/p+HpxIyGGlAF+Vjopkr/05b5Gm4y/Fjo0/lhyoipsqWhKkkhIQsqAAfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1TJrBJK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2911D606A31F;
	Sun, 27 Dec 2026 23:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1TJrBJK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798413996;
	b=OirkYJNxrCw7OKpzEvkaF9+m4sTs5c+u2Wqh6CSpHt/Z5W+68qALJGNu8f+baxxUrmtb
	 a7zniLzeGsxmUKvc7uDqudW8eqGrXDjfiZkedYX1x5hUmYn3gauw1lzcd17RqQ0OMF3Iw
	 EhUCKYEMBJT3Zdh1pIxqzOyL0ycgfabfQyVWCyCx4mJfJD/PmFnDEh28W22edk8gqfV26
	 YrtU1TIZ7pzEzkaKdkaoXwsAkgzrpqrB91Fd3uMTjF3vIVRgLvn65Q8KtoxpasrsLukTy
	 GrQs5O1JGpmTCX3cka/bWY41ol6dqA/Pzl3ZCKefqnW7m6SYT399NP2/mg+e3jWcCkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798413996;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FzMiCAHRDJoRUwgSXna6XQZiJuTq2kS7itcQ0iIrd0Q=;
	b=APz0cQktm1HZfJxmouausDQHVFFsmNIAmeU5VM3D3FgtIOiIMRNdKfUH+P060lKLjIbJ
	 sCGrDe0HuNYSZXkmA4Zl0WY6qkpRJoloAKwSkTyHX+fFbGT7abcY9S2NDg654evlOr6GT
	 CtGhMCbL7Y1YdisF/mDjDQPxXdHT/PJoVzwYawtN4yaOGLF+PUoKfJLqlHGYJxSwxo22+
	 kjBNufPf2ROWu9QZF2elt7ycI/VlZ8RTOZKKFb05tA7FW1h7u0jL1SLNHk3bCI4t3taOB
	 rCz4RUyxBEovbxfFy+EGiqEasQ9QOpyMViy4TfaAlKefgEJgPaVYyJ3eGqBpxQEQdFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 454CA1F000DA;
	Sun, 27 Dec 2026 23:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798413996;
	bh=FzMiCAHRDJoRUwgSXna6XQZiJuTq2kS7itcQ0iIrd0Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W1TJrBJKoE4NbtD73iE3lEVLTyZk0aE0N/5Ue2843v1mFJ3sH3jgncxenFhwQZ9ZS
	 wK1HBJI28iT51JIMbJooxaDwqWmVb15QhRp1J+e9vXoMEtUBMLr9N0Ksh7vhRCrBgt
	 JTCXonLXYlu0fM95IQceX0JYf1fK42AAb43WCxQsZ2+KLRTMVwoGn8tc+w1TW81BEJ
	 TI/4rc1i4wCE2LYmuo1G4g1XMm3DwS6tOKPuqebbuuo7yCAL9IaXycsFt+fEwZKxIZ
	 V3sWp/bCP4ZptNYEigj1ytHEDkA4Qxx0IXuuAZkbMIyPXtQHqyXJ73+BObKkfxPre4
	 rzWBCuZV0UPdQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2ED7581FD;
	Sun, 27 Dec 2026 23:26:35 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Date: Sun, 27 Dec 2026 18:26:24 -0500
Subject: [PATCH v6 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
 sensor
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
Message-Id: <20261227-paj7620-v6-1-52ecb46c36b4@yahoo.com>
References: <20261227-paj7620-v6-0-52ecb46c36b4@yahoo.com>
In-Reply-To: <20261227-paj7620-v6-0-52ecb46c36b4@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798413995; l=3632;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=ZvENQ6/JadZnjlGXWa5Ps7cylg37z6EcwIcl+Se1DuE=;
 b=2VIZoBK8PbVaU33GsH+QWzVXCoyJlCMtweqQ9ifFh8jv/Tuq+Wzub654OTMpr9LPqylzGx+u4
 c2Q/x/u7I3IBxlSADmGG0qYs4gZzGjwHU3WXxRGeM/builEwrJ1TQ4C
X-Developer-Key: i=sainiharpreet29@yahoo.com; a=ed25519;
 pk=xht+vKyGRLShWSTBYoH2qBaDzKUL90zr77TVwj1ra9s=
X-Endpoint-Received: by B4 Relay for sainiharpreet29@yahoo.com/20260427
 with auth_id=754
X-Original-From: Harpreet Saini <sainiharpreet29@yahoo.com>
Reply-To: sainiharpreet29@yahoo.com
Content-Transfer-Encoding: 7bit

From: Harpreet Saini <sainiharpreet29@yahoo.com>

Add Device Tree bindings for Pixart PAJ7620 gesture sensor.
The sensor supports 9 hand gestures via I2C interface.

The GPIO controller properties are included to describe the
hardware's ability to repurpose SPI pins as GPIOs when the
sensor is used in I2C mode.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
---
 .../devicetree/bindings/input/pixart,paj7620.yaml  | 84 ++++++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
 2 files changed, 86 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/pixart,paj7620.yaml b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
new file mode 100644
index 000000000000..089e864e82ea
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
@@ -0,0 +1,84 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/pixart,paj7620.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: PixArt PAJ7620 Gesture Sensor
+
+maintainers:
+  - Harpreet Saini <sainiharpreet29@yahoo.com>
+
+description:
+  The PixArt PAJ7620 is a gesture recognition sensor with an integrated
+  infrared LED and CMOS array. It communicates over an I2C interface and
+  provides gesture data via a dedicated interrupt pin. When operating in
+  I2C mode, the unused SPI pins can be repurposed as GPIOs.
+
+allOf:
+  - $ref: input.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+properties:
+  compatible:
+    const: pixart,paj7620
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  vdd-supply:
+    description: Main power supply.
+
+  vbus-supply:
+    description: I/O and I2C bus power supply.
+
+  vled-supply:
+    description: Power for the integrated IR LED.
+
+  linux,keycodes:
+    minItems: 9
+    maxItems: 9
+    description:
+      List of keycodes mapping to the 9 supported gestures.
+
+  gpio-controller: true
+
+  "#gpio-cells":
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - vdd-supply
+  - vbus-supply
+  - vled-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/input/input.h>
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        gesture@73 {
+            compatible = "pixart,paj7620";
+            reg = <0x73>;
+            interrupt-parent = <&gpio>;
+            interrupts = <4 IRQ_TYPE_EDGE_FALLING>;
+            vdd-supply = <&reg_3v3>;
+            vbus-supply = <&reg_1v8>;
+            vled-supply = <&reg_3v3>;
+            linux,keycodes = <KEY_UP KEY_DOWN KEY_LEFT KEY_RIGHT
+                             KEY_ENTER KEY_BACK KEY_NEXT KEY_PREVIOUS
+                             KEY_MENU>;
+            gpio-controller;
+            #gpio-cells = <2>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index ee7fd3cfe203..d73a0bf62b62 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1273,6 +1273,8 @@ patternProperties:
     description: Pine64
   "^pineriver,.*":
     description: Shenzhen PineRiver Designs Co., Ltd.
+  "^pixart,.*":
+    description: PixArt Imaging Inc.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
   "^plantower,.*":

-- 
2.43.0


