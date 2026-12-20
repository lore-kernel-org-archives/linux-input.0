Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750161;
	b=YMDK/HEfkTsR9QQ3o/dR5ufnBJqpqxvb0l7F9H5YtE2BgzsrWjh6AoX/HKTlMNbU1t3g
	 an8zSnT+qK7J8xPPEk1TG2QwW8RSawevGuNNxhK9afakmvp56sP6+0gynO3s6HZQNrIBG
	 JKLTwbY6hL6adwZy1bVASBPF+GwYo89PrFGH3+4jgDqG2Oq9i95XQgx4BZacjQ03Wmqd3
	 lj77fXs1Sw/9Wu7GEJ7ObmLE31OWX5hx4X+8w/mSs4jbomaww+749jxmPrPEOJR2jnaju
	 2JJgJgnNXKim1Cd2IDZAHI3bMMngX9aH1Filv21KixWDm7Wohe6O+ismTBoqxtnROWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L3uorpJsDuQi8hiKfbI2IIOCDoZSKWRJ97N9hJn2fYU=;
	b=Woyqhqnxk5Q7y+w7admXTWUnrhLTXTGbUxtANhRorzvH+icWh/FntE/uC+y9mgLZqIHe
	 v3Wq7oErSRNUpOQOCQhBnLtMUDwvExOtntZtVCWDbwVU22pd3ejZOpd4naVWr3KMWTCCz
	 e3cCPqmCYQpLNJW4RjX1+OAD8ruzGOqIONkDUlthWJUSIBRNhUIhEhtBRsylQYg+EsYOO
	 fiVF9P5kCWQvMn4qFMVemlvZe4dlFiPI7pCsoCqKv7r8EFnxPgwT4s8tXot1D/xrw7vbU
	 Z9TrIjnFd1/qj+qoJntwq05k1DsutolV1X47kuJWJMm0eLDjkYphdZqC2oA4rNCSU2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTx7F3as;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D38606A68D;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTx7F3as
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750160;
	b=3p5f2Nd1gHsxWuYYYJAQfYxgrk7PU6CGQMY07YDihiFAtlpi3xSNhi3y2UBj+rvpClxt
	 x6dl13t0K7QTcNYQ6ay8C8FpzaQF+1FgPpFW724kufXfzy4anFs6ORn5hbsdakRMb3/FR
	 t00VQgRdJBdZRv0WaFm+ZFTnQw7O+Kd6KOi2OLjQaTcjEQkgzHG56wFmKBIRIY7lbX542
	 3UjkH2AuqrlU7Wcyvh0gpzYfcNRa/HbdFmanQmynhuIDrJigXehVej4SSbs7PJLoZpVBY
	 17BYDU8FtcGn3PHo9Jk+KkbjCfieZGM59Uu4mBxnb5N42jMLj8A6C1PRkn8f/TgDURA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=L3uorpJsDuQi8hiKfbI2IIOCDoZSKWRJ97N9hJn2fYU=;
	b=URmio4ASMiY2wXdbl3eEtNWAe20u08kQUuO12iz7qYSPPtrJ++17nZX47DfoK4BMqOk5
	 jqCIW0PdOdPxpMJKmkjAhyJdXDDM40XW2RwSSILizqN5t4YTZUX5fgA70tYL6ixcpndaH
	 fbEAIY1yw0rk/PA5mD3rGYRTjHvgN4n2ALxcpcNGPTdGv3L1k1umUY7oUTTWBzZyMZGos
	 WBSUG5Dt0z2SOoodwQt1eBWN2dxGZgwmJYodoQBFRdypVwi4Q7/Nr6u/tp/vDHbOjOSQy
	 KQjIXzIU1dMQB9/68qZR2Zqve4eF+PjStNXUkLvUg5BJcOlyiMjREAbza3jK+0dYIJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0861E1F000DC;
	Sun, 20 Dec 2026 07:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750160;
	bh=L3uorpJsDuQi8hiKfbI2IIOCDoZSKWRJ97N9hJn2fYU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HTx7F3asGllwIh+IxRjjz683oqomtajjW8NwUOOUbbU3WRl+g9fLih7sFsVHMHl3S
	 ZYWjvKevjJ3LYO7aYTGjVp0WcBju3DNYOyuSU0sr8dlMmA1yveTiBiQitQmt3iTpiX
	 nYlXZTtYxNS7FySxFzwpHvGmdRzY/922SKFZQU46ZE/cjoKevavprraN/Uqji6hALq
	 hZ3CVcgx10NOPbfk7TLzvz+iJVv7DiG2LLipTWsCuzojGKynvljO7bWzU7OAxAgJOu
	 fMPzbc/05m1ihGKawpyho07liD0LzAyOlEONh6oeAzLYZKMJWHcFigkK7YMuYUFPyr
	 9HrITZJx4LOKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 80F1855B66;
	Sun, 20 Dec 2026 07:02:39 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:33 +0900
Subject: [PATCH RFC v4 03/13] dt-bindings: interrupt-controller: add SiRF
 AT550 interrupt controller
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
Message-Id: <20261220-at550-rfc-v1-v4-3-15a6f2a10d4e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=2262;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=F60mi4ewot5gPQAYKYIRAeZ4rErv6ktzSFwpDWHu6xY=;
 b=7nMJZovN0RNbUZcINsrp5NJPonRoFeAJ1GNTwWNTUTCkDugvfMy4wVsKrQsQdIJJ84qyIhGNG
 YZPJ79xkof2DylrlzX7LPLnEpkYTu0GZzhU2vbZdu5FHjGAnfOTlv7Y
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Document the Devicetree binding for the 64-source level-sensitive
interrupt controller in the SiRF AT550 SoC.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 .../interrupt-controller/sirf,at550-intc.yaml      | 46 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml b/Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
new file mode 100644
index 000000000..7effe6c9b
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
@@ -0,0 +1,46 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/sirf,at550-intc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiRF AT550 interrupt controller
+
+maintainers:
+  - Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+
+description:
+  The AT550 interrupt controller routes 64 level-sensitive interrupt sources to
+  the ARM1136 IRQ and FIQ inputs. Each source has a fixed active level; the
+  single interrupt cell is the source number.
+
+properties:
+  compatible:
+    const: sirf,at550-intc
+  reg:
+    maxItems: 1
+  interrupt-controller: true
+  '#interrupt-cells':
+    const: 1
+  '#address-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - '#interrupt-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    interrupt-controller@90020000 {
+        compatible = "sirf,at550-intc";
+        reg = <0x90020000 0x1000>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+        #address-cells = <0>;
+    };
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a825b3bae..e052d9dde 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25851,6 +25851,7 @@ SIRF AT550 PLATFORM
 M:	Yuugo Yoneda <yogo.0917.sabu@gmail.com>
 S:	Odd Fixes
 F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
+F:	Documentation/devicetree/bindings/interrupt-controller/sirf,at550-intc.yaml
 
 SIS 190 ETHERNET DRIVER
 M:	Francois Romieu <romieu@fr.zoreil.com>

-- 
2.56.1


