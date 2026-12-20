Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750169;
	b=NrYAW3tqlVURViu9Drzdu6GCNdKIsEmQ/0AHmpwjLlV0GZb2/EPk01Hlvvec36MzT7/e
	 YY4Z4GLqZMrVb/SUj94m4cYK7s4Z1oFpkqNokfs8gtv9xiVI5ZLVk8F6kc/t6wW0v0BiH
	 os/WCRIBjPkAwdoHXDBDJobm+klvN5qRkeOT2sqzZIlvAdqqH707jWYWS8PZDmMRlzP94
	 c/CJ+Epk75WTnc3Pt+yUO1bV/rz/wO2CqYwvp2eVw+2QGbuV5jn50CyW9oLamO2enONuj
	 ygNTd2J0mL3YUw1dVwlVRH8Wy8L1JTK6512eLo4ha5JGYQN+HHSKDz3lW5mhlWcZI2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750169;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0uhwR2m+oo/SITZDIeOH3DIVuHEJahCSHvDrJG1SOs=;
	b=ttqZmp1ttXEEoktB+up3WUf6GKXtaH3jyBeQBGlYl3wNc/krFXl+D1QXZK6ObNekpFA1
	 FV736QtJ6OrVrW3wTX/Q3SfbA/etDXGzXQeH0Quv/N5cNrk5aAh2NIUksVQaVx4gtrVhe
	 jsKCtP2Jrkg0/m5QG5MjfBy+hBNMA0IxevBdKyFdY0BVLvnW9enmMvqsWC/rEZu17khjh
	 5R2IEhcbxUvtMptcaqrk4WS/VSu0xw2Y/WIF30rN+V6eEcAzertZ5gqWqmx45QV1icSI8
	 Z2Ta+Lng26lgoqQN4Dwudag6yMU/oYUfBZ05LyJXc+IF/3R7CXlgRYGzoGhEUv5H2lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSwRHU+1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8EEB60A383E;
	Sun, 20 Dec 2026 07:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSwRHU+1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750169;
	b=NuGY4she4Y89jesjlT7CyfJjvV8cmGqhZINe89xHFxl8o/tJBwYB5uRcUr9wjuW02q+9
	 /XVdC7j2fcPpFyiW+m+vAMyUFh2F10i7bwE4rD5tdKUZuAAdbF5fQlvBV0ADlsx6eYSLR
	 4KqIkfAT73nrlQivfinS6mkshYxJ0NjpmylTqqHOnx8DyKbW7VI14zvwJLPG6WSfqzBq2
	 qQNFMHEeG6ZvKDHegGXZ+pVKPdGJ8oMt+d3s8yeaqiJZov/BcrSkPbVMtZgJUSejt9fmI
	 noInQH1CC6Y2UnXc3/epEBoe7PvL+UJzMv0owCxH3EJc757zw5emKJxxiHFrUFE4Jyw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750169;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Z0uhwR2m+oo/SITZDIeOH3DIVuHEJahCSHvDrJG1SOs=;
	b=nblSBURUBvp+dOxUe4g5N4+O2oE6cNU0iu/xe88X3Gea+DNOBE8hVl+CihIXxYEPaM9Y
	 3XLoDbIgM7k3Zmdv5zyAgfrsyEiCmEfHd/qHrA9Nf04DrVwjstOQzHW/4sQJwl8rj/8sd
	 Ajj1/xx/ukjSyvCRTboZjXQecxHGkrdfGZBSlOTGQMTrvra2gEIlaHFtuFRBTLG+bCxQD
	 wNowmzCYxVVE+6wn8S6+a5Mv/KZOQyMRieuQg0AY1l1iU7lauSWZHaWPhnvBLiLlew2kv
	 /B1pJ+rkdXV8lmfIBJiWg8xKQeBXVSogojcxakXGm6E4NuGYSaE/qr/+aOuC/XMxWEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7F4C21F00ACA;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750169;
	bh=Z0uhwR2m+oo/SITZDIeOH3DIVuHEJahCSHvDrJG1SOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bSwRHU+126lZUtp5mVPlth46mysFA/Y50gsBfpCjYBohG00SW7u/UvuW6p8t58AmI
	 HU+UiRKrbz3DgsksCU9i3t78MUIJ9SpvSBDGe7uyRHGu2XxFsQJxUmpqfkrFH2YmMc
	 pEQnoaO4FXp5zt9viL0nEqL1kc/QYxMo29kWoD9hkKJy5pym0gJo725awaQxcTqwsH
	 xmPgPQ0dBc8Hz31SdPql/4zmQTnSEz0nyUY30TXIIi6fgT2afWwdLk0ijEZ+2BUWsN
	 hlokPBykgVk0ZZiK65sIqZzuI4bAj+Df63XuRxeYvNZivlboAHlGmHqLYbWhs/J+iC
	 W2p/pm/inaK7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ED46555B7D;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:39 +0900
Subject: [PATCH RFC v4 09/13] dt-bindings: mmc: add SiRF AT550 SDHCI host
 controller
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
Message-Id: <20261220-at550-rfc-v1-v4-9-15a6f2a10d4e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=2242;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=IBa3lvQ65UbuemutSpp8sbPVjLxz0guLNzzgxjivMC8=;
 b=CnHGrPC7q4QH0m7AsCl3eWHsioaBojlS8z6F93tldJVjZh8W2IODPWJYAAnBwFGK4YQ4Z97Se
 tLBRjxXKZhsC2gWy1EOjKSQJvpIKAEI/QYjWPOkgFfX6wx9wKa/C5mj
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Document the Devicetree binding for the SiRF AT550 SDHCI host
controller.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 .../devicetree/bindings/mmc/sirf,at550-sdhci.yaml  | 50 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 51 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml b/Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml
new file mode 100644
index 000000000..879285023
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml
@@ -0,0 +1,50 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mmc/sirf,at550-sdhci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiRF AT550 SDHCI host controller
+
+maintainers:
+  - Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+
+description:
+  SiRF AT550 SD/MMC host controller compliant with the SDHCI specification.
+
+allOf:
+  - $ref: mmc-controller.yaml#
+
+properties:
+  compatible:
+    const: sirf,at550-sdhci
+  reg:
+    maxItems: 1
+  clocks:
+    maxItems: 1
+  interrupts:
+    maxItems: 1
+  bus-width:
+    enum: [1, 4]
+  no-1-8-v: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    mmc@56000000 {
+        compatible = "sirf,at550-sdhci";
+        reg = <0x56000000 0x1000>;
+        interrupt-parent = <&intc>;
+        interrupts = <36>;
+        bus-width = <4>;
+        max-frequency = <25000000>;
+        no-1-8-v;
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index df3d38c6b..1164152dc 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25853,6 +25853,7 @@ S:	Odd Fixes
 F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
 F:	Documentation/devicetree/bindings/input/touchscreen/sirf,at550-ts.yaml
 F:	Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
+F:	Documentation/devicetree/bindings/mmc/sirf,at550-sdhci.yaml
 F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
 F:	drivers/clocksource/timer-at550.c
 F:	drivers/input/touchscreen/at550-ts.c

-- 
2.56.1


