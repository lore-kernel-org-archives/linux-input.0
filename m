Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798786721;
	b=qt8iyWPKAQrsFGuLCJovHdUHAGFrtV6kjXA6ifOVJY0RknkM4+eA8D7u7ya4m0DsPWvp
	 MpGkjKXEcuFboSaISCdFsQVBTRwTxbaibXEj4PBVo+PHKBVyV2i1nNNf/hQ+U+L1jks7t
	 F+w1izAQGnJPmcmWCVMcvzz4eZZsJYCUkSD8pchssW0eGvzjZNbtkpKYPP/msB4qiLkkd
	 W/dqBLfbxmggoKuvBw5u6l52G3BBf6f5X2KUUmU/cW5X0BOloZZR1t8v6tHOOZPjRhKn2
	 u8S5+K/oiVz3W5mgVe/RNlbcRfbs2H0RVmsSrFVc+Flsu8MWYHyqujYAyE7wh/ZyK6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786721;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eqAuC7gcA3+4lzBZoEd1IgW0MyJgjVnqfQ3VI2RBYac=;
	b=nGo8eunQIeXHvA1b8xn0SjRpyPs5huCefzBFKApwYFKkZRHBI4H7vcuKEfqBKuf1/Cby
	 zzeN0nl1/Aczr3tnnON79AgADJszItFRwCqBUeHcuvqRbyxqBsgHagab039hiq1jRqIdO
	 rHlcglaxH/F16DNo5dh47BYKks0Tf93KXHneelftkvxkZetCFSPRbEhOKkNuRmH7wmfoS
	 /64goZd8VbRzMSJIf4as8AfsuiJxJl94PQ4pWLgjlYZx8AXf7WbTGHA4VE/kM6mLDwIdD
	 qwNAS1TfYgca27mjCVMsePvnLKIZDuqT2sKRt6vONfojCv1X4Uiee2QSloDHQO8OENg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIAm2mWZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A723606A683;
	Fri,  1 Jan 2027 06:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIAm2mWZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798786721;
	b=LDPNVFmh0Zi1dco80uYpmPh/ECb8Py23zrjChOTSj4z4XbFnKdfrOkGx55RZ4TqSGAUb
	 arG48N/k6KpPewvAktlNd9Ycuir5/F2oPNS5A2g+6IFE4orymrAVypgbLxjp35N/xmVUI
	 qe9u1DBGZre3Cxws5x171OLAMDIAv6ulThyZSz1xuhjjr2yKO45oCSlgJwVMuNK0ej5Cd
	 aPczdss6+63n6+C2yLlrz5aqT0+E8LBN+SkMn0EOnXfB+fQU94eL9ANW0sM99EcapynZt
	 kbAT7GL/dbiyaFBDhuTqrwFylNfjeffySpUrJh70xohZsC9/cmYTPqSQ3Kap9ZNGN+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798786721;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eqAuC7gcA3+4lzBZoEd1IgW0MyJgjVnqfQ3VI2RBYac=;
	b=N9ZQOK/0E7h68UH6fptTJP5JjOX5mxD0SLdiPk4ve9n2vsn+ZejCcoVOMvTnJMZvXuVa
	 /20rgaZJvz+PsDKdRPKmMEEaW23XAv9Elp+yeubam1xjUzC9DLdkklFHpIfWOHFFuy/Dq
	 0qlkiYuwjszg67KDMJukG6iv4fHaFnZK/oR5qgOzm6fURQu1KVCLwA/DFqlBowQl2o8OY
	 hRmg0tkrMQBt1N5d0wSGtpjWtM9TGPivWGBVDnpNApcQwC88iyoeeb/Gv1BjSSaJnNdv9
	 7FXa1f9D5KvrTzBp90/RDNNrjE+F9F/AlRDQx70CJtIaXv5vF+eIoiXDzgROFzDhMFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB3891F000CA;
	Fri,  1 Jan 2027 06:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798786721;
	bh=eqAuC7gcA3+4lzBZoEd1IgW0MyJgjVnqfQ3VI2RBYac=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kIAm2mWZ1Mc2A96fmP6czMawAGO7nU8y75MsKt/57PqIYiIQ52wD1yNI5EDsStfsf
	 OeAeYd7l9n57a2OB3BRr2irzx+nCTuQ4wLPb/cIxsvzZwQaxRGkmnD5Q5osGG2iTDq
	 IP+niYAPSrCcxazERTzOMnwhnxiJjQqA34BOjXvkL9zvm1M4Top37RTebi5yUxQiKg
	 8s0y/iY46wHUriS21x+nxz3YjZbm03RY2xh5U+JwEG5kJ4fZcQEXrdOFEOnwrArpgd
	 XNUaiJVa0XZMXvMHhFb4fUa1NFPIEhNn2KFTVPurdDxBevI5lfweZsqB/NEB5ZW8so
	 Xry4TNU+j7LIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 450BB54FFF;
	Fri,  1 Jan 2027 06:58:40 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Date: Fri, 01 Jan 2027 01:58:36 -0500
Subject: [PATCH v9 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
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
Message-Id: <20270101-paj7620-v9-1-9fa842085045@yahoo.com>
References: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>
In-Reply-To: <20270101-paj7620-v9-0-9fa842085045@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798786719; l=3942;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=isKP4bB5RDsl3o6wDb5VJz4HWVqaabfcqZeSlKzZFRU=;
 b=a7Oubi+g8cX+rDoqNymttGsLEpQj7ELX8Y5lso79Yehx/GjU2ruwaxmOjGdQJcciM6lJcmeiL
 WJ+WV6PGAslB0CsFaQP0hMlfHjKEWVzn10sSX49LXvn23XmteDxpC/i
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

Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
---
 .../devicetree/bindings/input/pixart,paj7620.yaml  | 91 ++++++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 +
 2 files changed, 93 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/pixart,paj7620.yaml b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
new file mode 100644
index 000000000000..e18b6d911e73
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/pixart,paj7620.yaml
@@ -0,0 +1,91 @@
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
+  gpio-controller: true
+
+  "#gpio-cells":
+    const: 2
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
+            gpio-controller;
+            #gpio-cells = <2>;
+            linux,keycodes = <KEY_UP KEY_DOWN KEY_LEFT KEY_RIGHT
+                              KEY_ENTER KEY_BACK KEY_NEXT KEY_PREVIOUS
+                              KEY_MENU>;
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


