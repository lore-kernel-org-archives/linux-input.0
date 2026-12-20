Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750163;
	b=KJZTY2It6XpgRCx138U5gQh2pdBAUUxKTG0IJC8OOCl1xe5aytFvO5+G3P8W9D9FAoFi
	 +nbubkDQWGyZ2ZlYuYqjDLiLqC4tNAg1aGdcDZbiw6z71L+CtYlJ8nVKaotgiZjsexXHw
	 gmZ4x0EVzm9nsq+9uNeDYEiPGiyHbdL/ejESnDaEbhQGjuafLOmnNPrpFCGgTRTBHai9O
	 Dzc3X4rVy1ANt6cbiX9bjACxPJPsGL5UVzjmeoThXVUg0s6NNM+wa/ucIhp5uMEdWgGY6
	 Nd5IFr4ykuZew8M4bjbgo/GDqwb+YUYgEipCkIMyXBOk1paYYJAbSTydJHTy9LonW5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750163;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YULJ69UgB1AzAeC8n0qnr6OGMirEd2PzUnNarHgu9cQ=;
	b=FAC+r9neVcv1nw2Uni6SC1YLKvRb4f+EnZnlolcIL7n3bFB0gWJw2BSVmX14TYsdTYy1
	 7ataaZYFmYFEE3k5lf0Sh+wK1/Rv3KT6nELmkuyWlT/KJ7mvIUCmZiE8p1WVeOOz+svuu
	 inSngMrWmt4W/hS/8Aruia/VvSkpDD1Y8VJVqchaXytUqbXHlRbsLqqDif8Vsbcvzj/0U
	 Hn1Kgp+oqocLRAtrwEDjUyrutyOTgf6K/NrEYn/QoAnq+Zu32b1+vQ7Z2BAly6nxKKGl+
	 EP+froi4tpJPsufBAoE6lgftcoPVxQ+MPXIEnHyPY+NxSFW8ejrTs3Gabqi52I+B+4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eDLb3/QE";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493A8606A336;
	Sun, 20 Dec 2026 07:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDLb3/QE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750163;
	b=t3x67gV3+D1OANxHdp0DARf/qAkWuuhI0JVTME49kZ4ZbPgbe79CEqSmiEBDcttSr9Xn
	 w5udrijc4KST+kiS8kIA2ZcSSKVhCxx2oVZZXDGQpEGzdvMkni2/F2+fWZBvVCGsKqsik
	 1jM7m4DjlQsxbEhmDIv21pbmX6kwMGCf6681q2C12FzoA0fpMljAIRyaxPAtjIi/0qw1E
	 X8OfLA4PAcaURTzuQJisliPy8XhB1Ngbi4+GvSwsml5zl9DBt2P8y+XyJ0t5S8gxqFd1e
	 dtbIowGu580Qbh/JQXZEpqKHcHRmxfl1ew2HHBWteSG6Izho2KLMRZeq7IUx6flCN4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750163;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YULJ69UgB1AzAeC8n0qnr6OGMirEd2PzUnNarHgu9cQ=;
	b=H1au3n7sYJ8yeWArJ8UMVHAODUPx52LJGUTK/pMR97U9Va0jRlX9WNx5e5HGkXobiuz3
	 Gyv2vUBu6beEJqb/DxyMsMzRqQq/eETEGGdmypxhTNeocHHPKwaZyAgezSUsWA9lb01Tj
	 59LfCMiGWntqWr3F5dpf08blJZr391lyuJhNfAbiDktaN6IUHvbQ76MlbJO8r/WEa7Ap6
	 JCsPNnbTQbybY0Qsyj3Z6gnnIG8SEfBHVYWKFFnKyzHLEJKpzZoZDT/DL35wgQmlGuvNy
	 603E8sZnPtEfCEFBdi6+FyjdE2LyDXeyDP70/5r8eAi5BMnU0LLcfB/qfb4QjRmvlZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2F1D11F000DD;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750163;
	bh=YULJ69UgB1AzAeC8n0qnr6OGMirEd2PzUnNarHgu9cQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eDLb3/QEKh6OlC5ORf5Djh/yXxr/MgLI3/ylSI6tbHPoCQNkxz4mnYP0E0tdVon/I
	 JdGj1A434P3DdQtoB0OaF0frquMCxk/GJ+M3oK/kQXjZJuEFfbl9OpOe1x/U/BZT6h
	 nwVs0ICPD390JGm6lpN8xBg6XXjFVwHTEY0enWzzD2iwKzWyK9R/55JRN434/rwRAl
	 jMzoYP6IH2ZbDXVq+IRuhJ9Dwt64HKhJ7VNnC+tZb8c4qkiJDXINAee+1qGFdBdmmB
	 UCfEXhnrnOs5ue8T/uSJRQ27qESrAXWl2DECFLup7RVf5r60g6llY774N+RkqsALwR
	 05+F36l3+SQSA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7ECE555B75;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:37 +0900
Subject: [PATCH RFC v4 07/13] dt-bindings: input: touchscreen: add SiRF
 AT550 touchscreen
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
Message-Id: <20261220-at550-rfc-v1-v4-7-15a6f2a10d4e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=2016;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=4WegJ7GDBstjIhoBrc38EpMdTe1TOQiXiQmdRaYl0pM=;
 b=zPuFbiqKmnNYHRS+SA0foEjyuNp33WIu48tKnz/O3Z9m16DobHiXgepHiGv3thlqNYxWdEGpE
 2J/nyaPET6JCe0aGUIYJSaRbFvuDUd+2N/bIdKHDvVFL/qf/C6ZsSXv
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Document the Devicetree binding for the SiRF AT550 resistive touchscreen
controller.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 .../bindings/input/touchscreen/sirf,at550-ts.yaml  | 40 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/sirf,at550-ts.yaml b/Documentation/devicetree/bindings/input/touchscreen/sirf,at550-ts.yaml
new file mode 100644
index 000000000..6edb03afd
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/sirf,at550-ts.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/sirf,at550-ts.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiRF AT550 resistive touchscreen
+
+maintainers:
+  - Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: sirf,at550-ts
+  reg:
+    maxItems: 1
+  clocks:
+    maxItems: 1
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    touchscreen@80120000 {
+        compatible = "sirf,at550-ts";
+        reg = <0x80120000 0x1000>;
+        touchscreen-size-x = <4096>;
+        touchscreen-size-y = <4096>;
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index d6ea4d946..e8e239c7e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25851,6 +25851,7 @@ SIRF AT550 PLATFORM
 M:	Yuugo Yoneda <yogo.0917.sabu@gmail.com>
 S:	Odd Fixes
 F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
+F:	Documentation/devicetree/bindings/input/touchscreen/sirf,at550-ts.yaml
 F:	Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
 F:	Documentation/devicetree/bindings/timer/sirf,at550-timer.yaml
 F:	drivers/clocksource/timer-at550.c

-- 
2.56.1


