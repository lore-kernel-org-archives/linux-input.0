Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750163;
	b=vufclRiR9MB/HkNseFldCavQHogmHMaF2JkNh1cbczg+opR6K1rG+6OEylBahTXaQQMN
	 QPnfE4cNuCqraX8GDDHycg96BzDWuDTNIE4/tKnNhJ5bTFSt8+FWejgUcX/+mwPAgpYFM
	 sjeDdJWrU1voCqj7EjPJkoDufc78Jk+ZQ2kLVdyTnuufiMmbggaEYnEcJVl3u+Pat4DGd
	 1wP9GFmEEARVVdRMIS+Gl9lpw82KcnLqe4zhQkv1i+dkVaP/SXWSQidmVWDL5VjjINRAh
	 h6tplxc+EQ2sNTOcV+gMu7WB7zFluHabS0aiyjTy3GxGGcn77zOBjSxplyC2p6L2C3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750163;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ab+IA1pUCd9/4D6jxdIphK5teeAP67ldeGaydg5uTlo=;
	b=2PQ973Hse0OB3xj2jftIyFX3NggImHH/lJr36B3VX+xtYGtdHJnOxUBKLGh7TSQwKn74
	 dxQsDYjc+VhrS0/4aDMt3Tl0rpJw5wteYpcdE4eHtE1fHQfbDLUtTw2WW7YglJt77N14s
	 qSa+LBpd8dnF3amkNLBJwGwyFGn2qNAZBBv8LSdQykXLUrJ/wMucfT/HD1t0ZjGZaqPGP
	 XeRsAsIGyrHR11ZVAOjyTJ090iFPjsuh753avjiH6jyensDiIgMw3+rxZNwjZrYndSIWD
	 8I9vVNV7igfVPgmjigllqZesm8pty0tTzk693lkp0FT+vYQ62HeUNU9hHYbNoVqOf3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmHV5bIw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC63F60A2607;
	Sun, 20 Dec 2026 07:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WmHV5bIw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750163;
	b=CxfJbv4bQwA+VcZDXaXCixHctwReTKEOYwMw6tOGqeQrgU1nYjR171HFXSCf0Q18TYk6
	 wKo3vg39yUl+zKu/j3BYxZKq2+89uLHL2aVI+UQjvHj6AGp/B1YhmW/OXRJQ7hawRAig4
	 6e4k4MqKzOXJnFM5VYJBJfBiajm8Bs7ggd46xpQKGaAhhJggCrSGsCmsZCDy6aKaVqnQM
	 FD7s5r9OhHBIl4Z819yW6PbtzY7V6xc8horpe6imQ28p7nl56ofhBEk/YBZ9iN8GYHxeU
	 7HoYMhrLP3Wdg99/B7KsSPkl3BKysg52wS8x2vAbHpb9pE2KJJK1HRNQ/rtN25ONymA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750163;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ab+IA1pUCd9/4D6jxdIphK5teeAP67ldeGaydg5uTlo=;
	b=g8xCXrBpk4HC23QKO5XRm7x3PHZRaYfniI3NcRbuio8cyxUrMXcYbJseaTEnuDAzT5u+
	 V+wSkDkCoNKMLAKmY8susL6jgzH8rdSTI45OslXAdMopjVUE/ZjPCPNMB/Rf8JqS/HY9C
	 TeqywIFC6fg0+yj6nm4uv/0aG7Zp+5P01RFiXMV67e4kO9YOS4GnDFEn2BjoYBfYkcoNU
	 gqRfm3+WOOqk3LefeOFXBpQXD5qTq+uaxRtA9gGCRO81P6CROsB9RPnRJ37t4G8U/MI1F
	 uMRdsngIxqo2so8WyLUivJr0N8E9s7lbQ/Ur7HyuRHF5RQX+rtWvH4jvssB/jJnqpJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A0F8F1F000E7;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750163;
	bh=Ab+IA1pUCd9/4D6jxdIphK5teeAP67ldeGaydg5uTlo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WmHV5bIwvJH7to6zQoDLPaGyNQJhvVbe9VNxGsn+Aee8g+Aa6ntj4dJ1e+uEbmkqx
	 mLgK9cGczRFUExPTdEfPImPJt0Jn9tzJ8Q15tIBSZAQRMYHfT3PuT44lTMI+ntZX19
	 5y5defXaDRdv7NBDwvduB+k8fZL4JZyx7LxWUxQEZXToy/f/4U30iBK/DeY4aX2CYR
	 61el2vlv7liSYtEIOF7mnvZ7oxLPn2GQ0UWCm1Wv/hmE0kP4jRq0KQF9ZlUO70JWmC
	 QPKBVNMYETuFCGoPUBoGwyBDszod0o66DV3fMC4wWtTq0kNsDSiy+LUObnyck2I90a
	 3gm+CbNNrTUvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 084B055B6E;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:35 +0900
Subject: [PATCH RFC v4 05/13] dt-bindings: timer: add SiRF AT550 system
 timer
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
Message-Id: <20261220-at550-rfc-v1-v4-5-15a6f2a10d4e@gmail.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
In-Reply-To: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
To: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Ulf Hansson <ulfh@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Russell King <linux@armlinux.org.uk>, 
 Arnd Bergmann <arnd@arndb.de>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, Drew Fustini <fustini@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-mmc@vger.kernel.org, linux-doc@vger.kernel.org, soc@lists.linux.dev, 
 Yuugo Yoneda <yogo.0917.sabu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=2417;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=5gGQGTX3cM+T0BMuz1s2NpjICGlgOs+GfmuaL+bCzNQ=;
 b=6xivNbe8TSgoKGo6yIzrCbnPbuLfaAyP9l3X9AqWS5ATU1KDBtOX81BnqaBqO5ROHJG7AO3LX
 ApWZ1BDRMmgBTo4LTjfNA0kauMMsI119IR6jaSQf/FyWVrfW7mMqqc2
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Document the Devicetree binding for the SiRF AT550 64-bit free-running
system counter and six match channels.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 .../bindings/timer/sirf,at550-timer.yaml           | 51 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 52 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml b/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
new file mode 100644
index 000000000..48a8895cd
--- /dev/null
+++ b/Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
@@ -0,0 +1,51 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/timer/sirf,at550-timer.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiRF AT550 system timer
+
+maintainers:
+  - Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+
+description:
+  A 64-bit free-running system counter with six 32-bit match channels and an
+  internal clock divider. Match channel 5 can also operate as a watchdog timer.
+
+properties:
+  compatible:
+    const: sirf,at550-timer
+  reg:
+    maxItems: 1
+  clocks:
+    maxItems: 1
+  interrupts:
+    minItems: 1
+    items:
+      - description: Match channel 0 interrupt
+      - description: Match channel 1 interrupt
+      - description: Match channel 2 interrupt
+      - description: Match channel 3 interrupt
+      - description: Match channel 4 interrupt
+      - description: Match channel 5 interrupt
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+
+additionalProperties: false
+
+examples:
+  - |
+    timer@90050000 {
+        compatible = "sirf,at550-timer";
+        reg = <0x90050000 0x1000>;
+        clocks = <&counter_clk>;
+        interrupt-parent = <&intc>;
+        interrupts = <0>;
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 354466e29..3c5a814f2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25852,6 +25852,7 @@ M:	Yuugo Yoneda <yogo.0917.sabu@gmail.com>
 S:	Odd Fixes
 F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
 F:	Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
+F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
 F:	drivers/irqchip/irq-at550.c
 
 SIS 190 ETHERNET DRIVER

-- 
2.56.1


