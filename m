Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624549;
	b=kEm/OOgXRb8WNCYdhN8IcVPxMM+uFdvgus8kIW9gP7fHWm/h/ICazImpGwDiv6d9iSkW
	 q4PR/lAjPXyh3+b9HNJYVzPl7U6FgAIyzcuDkpKSjySEvO+VdbSgbypqXzUZVqphYKvvN
	 ZWqyb0Ub9U7jrRMWdOkaSv+Q0HIS+Z0Jwbuhkjcb+bV0D1nRRUTXrlkROhDgF7J18R2/6
	 xfV0OKJH/9L1kSb9+2Z28MjnZJfY9wxQQt7bV5OR50FRsXf7rYX/QhPLFhZVVIFt0vFlq
	 4IMOG97e5EaCc1c+WAMOLNx5InAXHsYpmBcVmpaxYbHP05/9jrHseJO2aoeiPuUqtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
	b=Pvo5rC7Z3EW7pTwOhwn6Zmx7/uaoJ4P+7YCDT2kO4syU5ZdVw74oT6E4FgfUKI7Tc0dw
	 qNAU85hicOBAWGDgrXldd0YxEQtCQQJN5gXS6j8VuKyl9pqrMI1AxA7z7mDoTzl/OhLiE
	 1GxrCjCV5n5zbxSlhGz6YmG/Qy2VpJ5pFpKy6OsAqLAVUkU4xoU+v9n1gYEUOLABfuNTs
	 UNpZWLu7ur2NcQyyFhS0o7HsGf6YvbyQpXI+RNLEaK0KFBERpm/FR719Z+O7Dwf4rd830
	 xyTFhzZBjTTVzM0ZctY8EDMqcVgNZVlzQMrTjmVRS7vdFJWQqOUQLam1vliSBcclGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYMlfq0I;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B32606A683
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 09:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B32606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gYMlfq0I
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc751eddf25so5148538a12.3
        for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 01:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624548; x=1799229348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=gYMlfq0Incn+VZQhHkqOlrBipHRkKpgp4/HTBDU1NMU7TD1F2J6vRZmp3Ibj5zqpOQ
         bqPKoFJQhqmnkEWKfLMj0uvzw8Ggt2Xf1ttMxT2Huvc5vqywjwXA0gM+jXb1i2VE5cMa
         fGQJ1zjFo8IAn6UEETyZpMJCPN13N3ugwF6fdk/bv5vr6HILpCxVY9OU3opBttPkCCaI
         AE4Yg9eTC85sNM91hFQzABA6gTSu9yih3Zas9ONu+J2itsHbZKGk+sOsKdINgUb/XINU
         emLoQAFRo87oKamXsDqtE6dZHlang6BM2abJRT+Qrxu56rO6vpxfZXMWkiO7F+4OtdkC
         oemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624548; x=1799229348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pHn+MpZBhCGXWRtRO9k3FluBWZViRUsHr+V+uhjrYi8=;
        b=rzwvZ+RLBriKkKK7pGIy1BXpg5a9hBE0ruJKfMIcohmdVJIm9t63i4/+ghkt82Mewc
         D7WTmrtxaoDilKuvCRGmVWU5gJpgE6mS1Z6kUlqzMiRhDjc04d+HyZiJpzHdL5jlVCDT
         +bMV4h3xLp1u2lDxdSp+NVstybcABMU5VBtJVWtDStZISIkRRHVwDXjdUH4/AW3pyOkH
         Q89VxS1CQXOqYC25XxVAEGEkhiUzK9VqAixHg1M9vJBz+HIuOTwUR2weDEg3fmVLyJhD
         MwpMxth/laCfMhFRndBkSuLde+FfY9jhQTZB3CplZWmZC3BpTtV0AtPA6D1vwGAQs5uX
         vPgQ==
X-Gm-Message-State: AB4q+uHqUZLMHJXpcjFE0jcSGSMHZkF7XTMN7UHZfomR5c/92/g66Mj7
	fU6T0X2U8RK6GileOX4klsNnTwibn7h4RSZUWtY3bJ6YL/JsTx2PA5vC
X-Gm-Gg: AZFdTZeNFA+jzBr+STdepevUUMAXvM2IvSdI6txuY9p6Ql5czGmu0tNIbdo+CqARM08
	vADv6quDf7AwNt+FJR+4GsztXouITBiVibmjSCnyJVxuL6SLURUH8MHQfchLCuzTco9q+Eoxjwi
	uy+gu9BSOx4WjgSezLIW23aXfc/4gkx5yx+vGHf6XFSQ5zeBpqyT5/3bXnA29HH+HM9chxw/L1G
	56fHgt3/o5g0JBcCGmnqUt8wt5ZzvGMoynstuRxShtC79TR63qwsPdTwxgkGagN+uS7TkLR5xst
	EHCmWUFa7jNDjr4ppJFmpDzD7aBf3njBnLvGiZshxSjicoKl5AnfsMw6yLOCduPoKYfmq3HsBOO
	a8Twsv52i+WWsdMVEns+UgCyI1YX8vYfYEG5hBDDkIHZTbPJHOgh5YeGk3UEC/IySXWg1La45db
	VCZ1icd7j3QBsmlkM6BfVLaXLX/2YyssZl5MkRJWxGWb8romLriDGS1mkmOrDEnZ2laI0aaru/y
	SrHne+vn0/ptDf6ExTViqU8cWEv6W5+p5vwmm6VfdEdx2LVuspUDC+A3g849LrcJJm6Xg6ALV3E
	imt1asTng7TTdl1s7l9JE7xHHuRBACmmvyc+Yhjfd1A1p/GdUjpPgLP0/jaGlBOJ0H9D4aM1U+X
	+XXESdyCeUDWnWW59eVpkvy5s1aE=
X-Received: by 2002:a05:6300:218d:b0:42e:5291:126a with SMTP id adf61e73a8af0-430e05cff87mr25060170637.65.1798624547878;
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
Received: from fyhsueh.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d12a258sm23676408a12.8.2026.12.30.01.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:55:47 -0800 (PST)
From: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	ychuang3@nuvoton.com,
	schung@nuvoton.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	u.kleine-koenig@baylibre.com
Subject: [PATCH v3 1/2] dt-bindings: input: Add Nuvoton MA35D1 keypad controller
Date: Wed, 30 Dec 2026 17:55:36 +0800
Message-ID: <20261230095537.99535-2-fyhsueh4linux@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
References: <20261230095537.99535-1-fyhsueh4linux@gmail.com>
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

Document the Nuvoton MA35D1 hardware matrix keypad controller.

The controller supports up to eight rows and eight columns
and generates interrupts for key press and release events.

Signed-off-by: Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/input/nuvoton,ma35d1-keypad.yaml | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml

diff --git a/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
new file mode 100644
index 000000000000..ff4f94166f0e
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/nuvoton,ma35d1-keypad.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/nuvoton,ma35d1-keypad.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 Matrix Keypad Controller
+
+maintainers:
+  - Feng-Yi Hsueh <fyhsueh4linux@gmail.com>
+
+description: |
+  The Nuvoton MA35D1 keypad controller scans a matrix of up to eight rows
+  and eight columns and reports key press and release interrupts.
+
+allOf:
+  - $ref: /schemas/input/matrix-keymap.yaml#
+  - $ref: /schemas/input/input.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-keypad
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  keypad,num-rows:
+    minimum: 2
+    maximum: 8
+
+  keypad,num-columns:
+    minimum: 1
+    maximum: 8
+
+  autorepeat: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - keypad,num-rows
+  - keypad,num-columns
+  - linux,keymap
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/input/input.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    keypad@404a0000 {
+        compatible = "nuvoton,ma35d1-keypad";
+        reg = <0x404a0000 0x10000>;
+        interrupts = <GIC_SPI 79 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&clk KPI_GATE>;
+
+        keypad,num-rows = <4>;
+        keypad,num-columns = <1>;
+        linux,keymap = <MATRIX_KEY(0, 0, KEY_1)
+                        MATRIX_KEY(1, 0, KEY_2)
+                        MATRIX_KEY(2, 0, KEY_3)
+                        MATRIX_KEY(3, 0, KEY_4)>;
+    };
-- 
2.43.0

