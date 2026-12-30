Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798661797;
	b=JNnhgrGqpkKWNV+s6wLan4uqxXBPYuC+m7d6MkmIMvn6duULCM2nvEH+UiC+kUTpyM9s
	 asxDps31/jareSiiiMVsgcwPLVirR76oWp6iKk7wTLzqMKWMxa5lGe2YmRfItnkP731NU
	 MWsukRdy5+T3++m/IAwfbiTNnlAEzTrSKVFR/8dTAUEz5CbCaJOzVZXdNnGT1fRa0vFCZ
	 C9b5XIez/HESFgBQcL/OZHc86ROzBXjs3eMXt9/hc3D3b7mPVSL11NhxHlMxQDH4qtVte
	 /OYNIugoUgNTKXsebGBAz5DY478Wm5EHF0sBoGMAVHuU/6NYjNi6aqM9srjsk+U6DAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661797;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVy6yH1/IvQP+6jyrvnXegKT+vBy31d1cxJMdVyqc/o=;
	b=oci0m0MFtzwPxS+vtzBOCCmc07YB7G9uCs6aieCWLbRoFOHBcL5zZhtrgUEor8TP3pma
	 gPR7KyNUA5OYMAV+5zEsLVdorCIXbteWL+lyES1TpnPmGXpTAodMyxl06xjAcRpIMIZ0b
	 scVyIBODazyM7dPWugLPsiVAJfAZlpDXPDL1UQhHxNDWfJX3ZXBr7eXyMeN6K7B+E2koY
	 uvivGOyZhTDuHgAqoIGMlV3aB8cfEKDvJ4txru7RkwdQRGuMwHtyrPs2a52SrTBvvr4N2
	 QWV9LN5VZqNqC6cwS5V9Pt9t7ugoqJ26KVYsM2mhq3wzI7jYOA7mcSR9O56BlcbBmoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq+Pqo40;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9C5606A683;
	Wed, 30 Dec 2026 20:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gq+Pqo40
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798661797;
	b=ydlM5Zb6XNuFEu1OQ+RdYIQh4atb+8nBZEBia98OQZJ+oCbtXaJlx1EQo5uYHzAzsz3c
	 WsM6nNXRoBKn9TlsbxO0DY6ykjvnhv7dguol+3hdUOCi7B7rPDNdltqcAQARsabPn1RpT
	 49mxXVsg1PpMipVwQ60qmGrYYc9mSXO87q6tfzUty+Pl1W/frTE3BMad3CX5RKDEomyol
	 SV0Z83aKzbVJHg28h9MxeLOh8EV7Jei5KmS/rWh/9gqkQdJn03763W1+8jvaWp3h4oBIn
	 BXjwqteIxMsozwqEAOiDzp6t8rxqGau4+Yllxon0ulR2xpFqLArLrC9SSxP1rAysqag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798661797;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tVy6yH1/IvQP+6jyrvnXegKT+vBy31d1cxJMdVyqc/o=;
	b=yRfQKaW0ZXVen+8q72dIHkkRkvu3Pq/Clv3t6AKoV2nP83T5CmInl1rtd8vM9llWbeVy
	 0ZO1BT21Ixa02g1JmfzL1QjYI5Eg/ytBvB36lyTaC2k2WkPmxDFPopb1DS4ErPSQ64eXP
	 YdkxpEav8SDZ/rXN5g1/ZSuJT7spXuw9Z9VgmBIs3aZbSZcQW3X1qp4LD0n42n3iB8DwI
	 MCN5LWaN2EW4jHwIntspNfi6EAwKXwDU9pjK5zSDtH9hwMsdYA0HjH8rxP0HvED1TecVB
	 trlGURS6uXhSVWNC9+q+nBItnt+U7NDgRsCWAPe1S84B56lz9NLycf5dSgkCllZKsYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AB31C1F000DD;
	Wed, 30 Dec 2026 20:16:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798661797;
	bh=tVy6yH1/IvQP+6jyrvnXegKT+vBy31d1cxJMdVyqc/o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gq+Pqo407rcpwdiZsVHz1Tz/wXtXZl5PRat7J4J4tuT1b9RfhpcxRgjiXZWWo7q9k
	 zZS0z8MfxGj7ytLs23J6OpTQSklK5S+ihQ0OkGAEpUaeKypk/R1XiCFwK9qS9G3Mx7
	 kKdFOS6aIyMzrNJb9I7I4wk/zDSvUiveCHN7wEN8q2568Vuj3BmGIZsl7bPphOP5Ee
	 neIBl6qZWkHxnFODPDaceH7s5os86Cue3LYyJfGF8S7R/QkA0wG73xl5sYy2Yxh6O9
	 dbdb94gfMHlPxIVbEzRwejyJCsc4dNworuaKRSHveAgJDBHgbBnxk+R3g+XdW0yobe
	 XFr4LPZE5vBGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3703858C58;
	Wed, 30 Dec 2026 20:16:36 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Date: Wed, 30 Dec 2026 15:16:16 -0500
Subject: [PATCH v8 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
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
Message-Id: <20261230-paj7620-v8-1-49d10781b37f@yahoo.com>
References: <20261230-paj7620-v8-0-49d10781b37f@yahoo.com>
In-Reply-To: <20261230-paj7620-v8-0-49d10781b37f@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798661795; l=4065;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=dXAgcdIlqSnXjWtnlhWfLWmdHbsU9KO8Ckr8Q2E/23E=;
 b=368Qq9f5LMlpUyWOZlRLTpa8et5Vv6286xYJjuZydpO2x/+DaxBI2UABkxjeZxZANgdUEGI77
 BLg6EhT8j27AwNjWz3LFhehP+XmNfKv5ToKQpU1n3Gq59kVclJ2D+7q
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
 .../devicetree/bindings/input/pixart,paj7620.yaml  | 92 ++++++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
 2 files changed, 94 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/pixart,paj7620.yaml b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
new file mode 100644
index 000000000000..ef7e150f6688
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
@@ -0,0 +1,92 @@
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
+    description:
+      List of keycodes mapping to the 9 supported gestures.
+    items:
+      - description: Keycode for up gesture
+      - description: Keycode for down gesture
+      - description: Keycode for left gesture
+      - description: Keycode for right gesture
+      - description: Keycode for forward gesture
+      - description: Keycode for backward gesture
+      - description: Keycode for clockwise gesture
+      - description: Keycode for counter-clockwise gesture
+      - description: Keycode for wave gesture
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
index 5471a06f93f1..6a0d9b0d1d5a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1337,6 +1337,8 @@ patternProperties:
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


