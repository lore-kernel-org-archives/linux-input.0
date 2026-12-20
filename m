Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797750161;
	b=U4qo0LPm9cH8iD5l2i4f4YHZU1b/mthhxmChXXXm62ba8NY/qCv943kgxMnJh2j2xv8E
	 qdSp1+yN7alGiQyycbDpt8jwcgy07V5jUcjURnGgGhCGBn71+9aCIOn9h/uUOxDkVh8Ms
	 fqJSWaRPVIWFUX1Wt/DKaRUWPgLTX5Nusn19ddpaYFBNuNIRQLWk8yKp2YF0akjSGP2Gl
	 Q3MTFBlD2/Tx+C2f1D2AqvBigJUc2WSmXEgVEV4e4tlxlzsqs2LKtNELn/p393M18H8l/
	 tv4jy+MO/s+uHGwixJKqxwNGzSEyT4RBbADbfSLVvcMHNFhqNAAZPzaOvA9URqW7jCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dno6YdXon0jNsrWO52jr41oaAToDX2QCmdvC+fBV8no=;
	b=dRevumfIaRi2EhXMa56mBeFxPvDwdH6pw/Vbed9xjL/bDC9PY2uXSwW36umQzQHu/EGf
	 ViZ+1Eoome/GP1vyZIItwym4Wq8Z0v7aRlLwQlYA1koGLWL2xSAuj4Q4Oips3jhEI8twR
	 eWO+57fDw9ERKtlnFigejdrsBOPXobP5DjvLXqVQdVYDjpF4tvZCJLyMVeqcEjV26AWgI
	 F7DnLQ6JGA3T/Kn53ZPmheLX43yAavsZA3tttpI+JvicrGWG5XpLhQLu/A+e0aoEoqfjo
	 Kr7J29yxidXvlrj7qPBKU38VeiAUSCuj9dUaanZz1l9SWec3SwCS/TnWjQo3Jy7eCxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKcZgd05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FDB606A686;
	Sun, 20 Dec 2026 07:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKcZgd05
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797750161;
	b=ItWmxPxmgoMQ8tVo8dPtE9ICWDMf+v7LIwHUxmJMZmFdlNlB6J0oBbFB5ScElGzxee79
	 9yQvUA7eWgeuYliq9WeJe+fAlg4TFnaxo5ik4WdipISAkRRRi2XOx/t7ngqW9I1EmZy2V
	 E4o793utomWEwtRehnjl6Khen5D6P8lWUxsNsQTB4LjoJl74vbWZ1194PVBUT2OyWScIi
	 lGTPKMfwJxP6EiWQgN1m66Gaqnw4Uxe4XBF3IjupxpylOgiqFaES4qVbQgIFRUlKkPd5R
	 RF7SIA0jeDuQx8luPhpqapzyVO6ylGF9UdL7uF74kd5PLqlasFP0/sDz01t7v0ZigQg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797750161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Dno6YdXon0jNsrWO52jr41oaAToDX2QCmdvC+fBV8no=;
	b=Kb3o4D9TZMz/bmsJC8lGDf3O4d1E/jS6ezyKVK2m0bY9TVO3aCN7EJXOD9hZyz+a916U
	 gQDvAd7WkFPRjWFo+H4A4PuULx5RM8+ZdG6cEb5WPg0T81Xwj58BnV9pwriPUiBsOtQMr
	 GdRFtzj6OTT9iqyf1rBO9TDQd9GqOH62p25+J3QFqBPrMQN+XoNoIgnFyuc28hL+rekG5
	 1ZM+oi+G02dE2ASnQZvXX2vJYyXSoZB6/aRz5lKC/BW/yBspDdW6M5Upi22h8LZh6iySa
	 vWBguOqzPJ4DNDWKpkSe/xrEb2cm9H380Kxnkwfe9Dhq9W6emxxzN3fGTrcPL6HW6kQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BEE461F000DB;
	Sun, 20 Dec 2026 07:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797750160;
	bh=Dno6YdXon0jNsrWO52jr41oaAToDX2QCmdvC+fBV8no=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IKcZgd0516bjDTqsFBhLosBdJ1y3cODmqlxZwErwA4QfS9aZMSEId2xVNQwObrwx9
	 Z2J0QUP6xQC0I5jj6ogFwNZupTcdfZEjRRmqRt72DGNIbrshfAhelGkaH8g69wSrvO
	 PySxylQxOW7wO4CZTJKMcbBoBRupT5rUoPD8Q6QLPz9fEDPdqADLTpH1XEJJSzYiGY
	 MNWIgVxUBcwxH9Zu9yisazpPxG7Q0YytBtbVca/DLuFX0a0yhoNpdHezrfT6yHzFs9
	 fg8TcJSzW/MtCTvIRWU8mSJfXe0keq09nquXur0oQiYJFaeav6nIYmaXm2pMjkv3wZ
	 Zwj2CCndqXVMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49B2A55B62;
	Sun, 20 Dec 2026 07:02:39 +0000 (UTC)
From: Yuugo Yoneda via B4 Relay <devnull+yogo.0917.sabu.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:02:32 +0900
Subject: [PATCH RFC v4 02/13] dt-bindings: arm: add SiRF AT550 and Yupiteru
 YPL514si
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
Message-Id: <20261220-at550-rfc-v1-v4-2-15a6f2a10d4e@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797750156; l=1613;
 i=yogo.0917.sabu@gmail.com; s=ypl514-20261117; h=from:subject:message-id;
 bh=oTWW7C8LNvrBLMu+SxYnhZaZqTkEn0NaUocQIPGH7ho=;
 b=2wFatadIo71sSELDPEDrcaU/gzGbS5S4zr8LQLqOWnkWn8rp6mspnnUHqw4vHrvxRUlhHJnFx
 8dB6QdDZQ44Dy4YNgOPR5X1ec+N256v+vTsOgSBCnweyk1HUXYZLk1n
X-Developer-Key: i=yogo.0917.sabu@gmail.com; a=ed25519;
 pk=TIQ8Tk4xQrxyn8rmk3GI2f5qg/kO6g2KZm7YOOyBHeg=
X-Endpoint-Received: by B4 Relay for
 yogo.0917.sabu@gmail.com/ypl514-20261117 with auth_id=1550
X-Original-From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
Reply-To: yogo.0917.sabu@gmail.com
Content-Transfer-Encoding: 7bit

From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>

Add the Devicetree binding schema for the SiRF AT550 SoC and the
Yupiteru YPL514si board, and create the SIRF AT550 PLATFORM MAINTAINERS
entry.

Signed-off-by: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
---
 .../devicetree/bindings/arm/sirf,at550.yaml        | 22 ++++++++++++++++++++++
 MAINTAINERS                                        |  5 +++++
 2 files changed, 27 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sirf,at550.yaml b/Documentation/devicetree/bindings/arm/sirf,at550.yaml
new file mode 100644
index 000000000..0234324e2
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/sirf,at550.yaml
@@ -0,0 +1,22 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/sirf,at550.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SiRF AT550 platforms
+
+maintainers:
+  - Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    items:
+      - const: yupiteru,ypl514si
+      - const: sirf,at550
+
+additionalProperties: true
+
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index d73899016..a825b3bae 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25847,6 +25847,11 @@ F:	drivers/gpio/gpio-siox.c
 F:	drivers/siox/*
 F:	include/trace/events/siox.h
 
+SIRF AT550 PLATFORM
+M:	Yuugo Yoneda <yogo.0917.sabu@gmail.com>
+S:	Odd Fixes
+F:	Documentation/devicetree/bindings/arm/sirf,at550.yaml
+
 SIS 190 ETHERNET DRIVER
 M:	Francois Romieu <romieu@fr.zoreil.com>
 L:	netdev@vger.kernel.org

-- 
2.56.1


