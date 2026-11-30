Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.120.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049744;
	b=Q3jN8c6VOHDIko42G7LD5tTOt/3TSpNTDZI3GvaBafCVhIT6PzWKi64Wm8TacAiParMI
	 mXDmUSb2aOfgZk9ECBDmwfhoKIbZymr4A1XDHU7DpcMJneWG1Xm/d01iVXAC5raPY4n0P
	 NnKQP9BlEVGol1AubZC/LDvqfXSCzn1W9zNrylUHoKcRRoTLpkxcopF+tIQGwkM7lUybF
	 jbbXWLq9bjDvr4+bL5Ddks1L7ERJQJ8v85zqmSJo+RbIeeOcwSO7wmz58XQS9Aa9mbjlu
	 QQQRfLu1Qjjp6Hzz8DlMxMMB3IUTacYT96PGtr4pKL/QTUqjKBNOjCx+u5B2GYzmU4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049744;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam_score:X-Spam_bar;
	bh=IRTDSYvS24msH9lMJEnaLuhxiQerhI9A80PyHC3Zlq8=;
	b=4dikpHvwC9AUMX0DYu+gM/r+UrRHObA9sQMA42DimCXn2OuR4UY3RvhX4rMJRJ3wqWcT
	 5S9ieORS8P6k2gMl9a7cRjosx8tn+nKAlJoVbmT4hzXIo5Peo6HNKQ486BEBc+huIElT3
	 Usn1j0XyKhU08HizbuF/JYqG5Zj07I9mFxcLeL9yBEBmFU+9QzHqwc4wfcC5fA8BY5ezq
	 CFvVT2Pma3Gp6J+gGx/kxrX5qaX5YvF4xXmfENZqxnnwDRzFI69KOqITXEFr7X4PgTQR7
	 96e05zpn+NJ0M0ONijtkCi5Ka2mm+fxihYhirKOEGFC/gr26FKAmyiuFiCUYCvLgDqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hugovil.com;
	spf=pass smtp.mailfrom=hugovil.com;
	dkim=pass header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=JKzgsSyI;
	arc=none smtp.remote-ip=162.243.120.170
Received: from mail.hugovil.com (mail.hugovil.com [162.243.120.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBD8606A325;
	Mon, 30 Nov 2026 14:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBD8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hugovil.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hugovil.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hugovil.com header.i=@hugovil.com header.a=rsa-sha256 header.s=default header.b=JKzgsSyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hugovil.com
	; s=default; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject
	:Cc:To:From:subject:date:message-id:reply-to;
	bh=IRTDSYvS24msH9lMJEnaLuhxiQerhI9A80PyHC3Zlq8=; b=JKzgsSyIvNrokwGHoBxB4MU1Py
	ndLM1lNI4h/V7SCBkJsg7uyt0ZB/aUFLOi0aDPfYtI7crGx1vkYAeWSHBpieXflHqWI0rZ22TH7Gu
	y08pmel8mLXIX0rGNx9vmrfBtBB3zaKrP3inibIXcQT/dBb4gov0CMTTPoFXnG/PXPpU=;
Received: from modemcable168.174-80-70.mc.videotron.ca ([70.80.174.168] helo=pettiford.lan)
	by mail.hugovil.com with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <hugo@hugovil.com>)
	id 1xY2a9-000000006YC-3KcJ;
	Mon, 30 Nov 2026 09:42:18 -0500
From: Hugo Villeneuve <hugo@hugovil.com>
To: Hugo Villeneuve <hugo@hugovil.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH] dt-bindings: update maintainer email address
Date: Mon, 30 Nov 2026 09:42:06 -0500
Message-ID: <20261130144215.1018106-1-hugo@hugovil.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam_score: -1.0
X-Spam_bar: -

I no longer work for dimonoff, hvilleneuve@dimonoff.com corporate address
will be deactivated on november 27, so switch to my private address.

Signed-off-by: Hugo Villeneuve <hugo@hugovil.com>
---
 Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml       | 2 +-
 .../devicetree/bindings/input/gpio-charlieplex-keypad.yaml      | 2 +-
 Documentation/devicetree/bindings/serial/maxim,max310x.yaml     | 2 +-
 Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml     | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml b/Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml
index 0d8d06afed8b2..ee729a550ac3a 100644
--- a/Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/ti,ads7924.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: TI ADS7924 4 channels 12 bits I2C analog to digital converter
 
 maintainers:
-  - Hugo Villeneuve <hvilleneuve@dimonoff.com>
+  - Hugo Villeneuve <hugo@hugovil.com>
 
 description: |
   Texas Instruments ADS7924 4 channels 12 bits I2C analog to digital converter
diff --git a/Documentation/devicetree/bindings/input/gpio-charlieplex-keypad.yaml b/Documentation/devicetree/bindings/input/gpio-charlieplex-keypad.yaml
index c6842c0179341..82efb3376683e 100644
--- a/Documentation/devicetree/bindings/input/gpio-charlieplex-keypad.yaml
+++ b/Documentation/devicetree/bindings/input/gpio-charlieplex-keypad.yaml
@@ -8,7 +8,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: GPIO charlieplex keypad
 
 maintainers:
-  - Hugo Villeneuve <hvilleneuve@dimonoff.com>
+  - Hugo Villeneuve <hugo@hugovil.com>
 
 description: |
   The charlieplex keypad supports (N^2)-N different key combinations (where N is
diff --git a/Documentation/devicetree/bindings/serial/maxim,max310x.yaml b/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
index e598dda4d13f5..56a9e81ae1df7 100644
--- a/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
+++ b/Documentation/devicetree/bindings/serial/maxim,max310x.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: Maxim MAX310X Advanced Universal Asynchronous Receiver-Transmitter (UART)
 
 maintainers:
-  - Hugo Villeneuve <hvilleneuve@dimonoff.com>
+  - Hugo Villeneuve <hugo@hugovil.com>
 
 description:
   The MAX310X is a family of SPI/I2C UARTs with one (max3107, max3108),
diff --git a/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml b/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
index ab39b95dae402..76efd0ff3a967 100644
--- a/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
+++ b/Documentation/devicetree/bindings/serial/nxp,sc16is7xx.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: NXP SC16IS7xx Advanced Universal Asynchronous Receiver-Transmitter (UART)
 
 maintainers:
-  - Hugo Villeneuve <hvilleneuve@dimonoff.com>
+  - Hugo Villeneuve <hugo@hugovil.com>
 
 properties:
   compatible:

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
prerequisite-patch-id: e7faf131a77e05eed578333bdcf52a4addb6f104
-- 
2.47.3

