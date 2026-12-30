Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798601211;
	b=G8oRmcXlOEcejuVoF8mq0Vx6xxw4Bahwml45b35WMWQxdNz38S1NZCeWk6yoI6+fDRn5
	 N4sYhMEn1ZvtjEZDw3RyQZOaiiZ9yHDprujKlPKmq7gjIxae1M8wHREYzySnyTRbANvnV
	 23YqWf/if5NTjHOCazXK7zv8/yDSOhPmhT9TYlIMb9B1blPClN1kpiiE9KCfL2XNMknor
	 sLecWu4JGFD6Dv09RVmG+EQYzPTHQXjdWd4OhbEm2JITYAlloxoToj2X4m9Dt4a2oxov4
	 hInasybNf3ukbc4+2BTvln/h0SO4PUFN0VMUUYbc7Nhe7+RPyIBg6tH3fo7f2j7Tpfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601211;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MXx12Ca1Dqqr2zB3ZGhCYaZ62ZUrjso4UtIiqp+gEkk=;
	b=D2Z4s9LP3c92/qFuTxGxNqZkP3DnNtRkNj3WiRZ1wrt0GCDOvqgMfK5RnRB8JpjH3fnF
	 GM8cYTa8tXJuSIeE/xLCfs4CwpLmC0qvbr/q0vQxF8gX8m9PnnnnbyCwnwQ8tDDdouvK/
	 wa9IPcGUMfNLh+JMyUl//3Ql+sQTxGADSQBolNeGiyqd7lKKOowoxOXPjeZbe+/ShTbSf
	 qxJEOlEOMaGAtBgmJDws+p4TjkJqynDgJJVMwN3EN0p9Lp7TSvgbPkZSV3g9SvwADn/Cr
	 uPVMHdPRzsI9PVVXyAq3xvg+BW+zObI/LZgyc2BERbZToj1SwlAsevbh8HiHOQwVSLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb3qXk3V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F82606A31F;
	Wed, 30 Dec 2026 03:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cb3qXk3V
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798601210;
	b=yMnJSdOy98YsaP/kRTQ1mtkv8lPF/J/xR89VBxLpuWgpYU2WbmnjLwPGzSAYKq4RfGZP
	 XMzWNFY4kgRlVxH2gnYcqW2MKjis/rpap8H4jTkzIlLUzl30Fd/olfzR96myBUJKw+ZsB
	 z+2BgVg7BxpFfC37MhdiO9Wnrf9whL6ZmQgwEyW57KjXPNnYzSFOCih+X/LloxEHTiQ2o
	 foBTQoqoe+FKUkvvsLdhSbdJIFDTME0WDMi6cIpGsuXAeadg8bWUW3mB00PE5eXS04Hgg
	 7DmeVMVnZiOSUwgdzTAoflD9P7EnzBA1XUzQAnC9EP7IFHBLDfXTd2AeXO8oaF1m4NQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798601210;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MXx12Ca1Dqqr2zB3ZGhCYaZ62ZUrjso4UtIiqp+gEkk=;
	b=etKvpLiNwJU5hpuyMM8MRSxf4FKlcLho15vaMgaD5rn9cetfB1J4fkfWFvc/ttSZOLgo
	 jNiiJexIySeNT9hs2EWZedKAuughmxU06xRcy5SWYz2OoVyYgzt0TgZNu7oGAU86UaXh1
	 JusH8j9LW7KZs9EnhjKsC9WQK/fIHVorqvaPvO3f5ZQ913YvJTSAZxHMvueNt44r1MqdW
	 SeRobfHSSCE3AVi5rQFvLB5TaqwUh7X0UxO2p2h+hvK4bR1DcYILnKcsQg33GrSgOqGV+
	 7EjLTVEx8/5aknHL87xCswUXrEJgLIqjOkP8e8ASvXKkr7StFNrXrjL2w2sSntdtW3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 330E91F000DA;
	Wed, 30 Dec 2026 03:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798601210;
	bh=MXx12Ca1Dqqr2zB3ZGhCYaZ62ZUrjso4UtIiqp+gEkk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cb3qXk3VFP11A8oBY3x2h+VMhrdCzboCrkErUFggJ28j52clbTxxP5ZMX2VPnIooO
	 lFAvGwZLq2rx6YMTJEhFtGFqyXYDjix7Xo3yigeLjI6gf3hmA07fJ+5oLrQSenu2oC
	 8bECY7nWSwXt95GF/A1U5k/omhGLcEvva9gv2AVqy8GZi2/4cspQYSCmscHGQ2V5XP
	 h2ZSp35U/+okFqWL9z3cfG/1QfSOzQBfCt6I5m8GZ2BriH+tIBCsgwLPw4cZWIw/zV
	 FHAXOib6+T/xYxqclmSrqj8Mu1L3TxzBGDFNTSsku+/08C8q8yjIz+i3vaZRXa1e4w
	 jwT4msQnIRtcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B39BF5899D;
	Wed, 30 Dec 2026 03:26:49 +0000 (UTC)
From: Harpreet Saini via B4 Relay <devnull+sainiharpreet29.yahoo.com@kernel.org>
Date: Tue, 29 Dec 2026 22:26:37 -0500
Subject: [PATCH v7 1/2] dt-bindings: input: Add PixArt PAJ7620 gesture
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
Message-Id: <20261229-paj7620-v7-1-346b8d6e3b83@yahoo.com>
References: <20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com>
In-Reply-To: <20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Harpreet Saini <sainiharpreet29@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798601209; l=3992;
 i=sainiharpreet29@yahoo.com; s=20260427; h=from:subject:message-id;
 bh=pgRX/TD0ZVc0IYKkiqepasW6uO8/yCf5Gu+Q3Czhzqg=;
 b=t8v5exZpMZhpu7XgkSEJ47py9fdzjkDziSFb6P35YxPhwRgymm3h1IhSNBVTvFqKeHunXPf+0
 IgEyS8y7ctUAuxO+IQGGb66EwZGQNFkynBOzFBfzXn9zvEWvrDutIPO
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


