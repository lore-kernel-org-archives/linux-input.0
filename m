Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796248360;
	b=X5DqiW4YGf6lfw2RIVl61nS+SBOpOU1xY7YisVFM7MTY81WWtbNJAlNytO5GlU+yXHMM
	 14UthGepG50XlFXEJqNDf7jjazwaXvZsenFPwgB75MSecnxJAK/W52ZmBGsOClC/tj0+n
	 9HGMiTEPny24gjG/TAzlk2idXJuEcu1+w/igCHjr5JuyAhW8gCMu+Sj69PKB62H4UJ8dF
	 UGNNJ9fxTIzbiJ0izAqwU7f9O19n6PPxlG4tzUDj+zRzHvlB9rEEaRzgSazt/Ev8mneX4
	 Kmq5mERYLwdbGLeF8XdWC/HFpFRnIr2If/GOXxtTz3EKaz14ugg7IK3BSk8k0c9CbKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248360;
	h=Received:DKIM-Signature:Received:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=I2wjkoty303kCO7Z/NjdNynMGc7fOZUmBXP59hzCbMk=;
	b=Zow/NbYMmtr+J4I7tFn/ziYxU4oaGJVKmJZyLfN+V+7aKPFlOSsSPkUpupU5p1e1WlGV
	 7iiwrw1awdkCUUUTcAYQEenTrF17/tchStjoOVN7sHL8MhrcUYljwX+Wks4oefUt8sbxR
	 U1u8rLPt8t+uUIqQjhPQ9QIq6alGcx1ZXXseKuMe6/pBfm7jhh0Nwb7Ia43gJtVMMfGKv
	 Gsu6s6q8r7QFKIlrn6KfX+9wV9d9jU2cTSaKExnQeFfOrJWsflPG2AhLco/0V7yfcRRcw
	 Al/06SkXQgriVSUJbx6Jfbk4rmSlDp+22P9S5IQiwbb3/HuZf9tnjvROpNIq5tKHDDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7c2NMJN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B35D606A32D;
	Wed,  2 Dec 2026 21:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7c2NMJN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796248360;
	b=i1K66UXTbC7rf2dFyI3Llh7U77LjaAb2wfuMVZgkm3B9Df44yKVGPBCCz9OsPmDXGXsg
	 qPbPs9/Xr6op60ETLp/tBgedYa9WB7lZAeSLzy1hZs3xUSmlZ92t+7OOvZO1MctMKeDII
	 ++lHwXjAwAEMaW1JePfab+ZVHMivFO55JHQl93UVprFAVENulrEtzM4gbH1bE84qFtkH3
	 jCCmkulWzTKtLvcOvwRbng6I6t7AE+TZdN5LS8la82dzx9vTKJk0xJ2hbkliXAJRIe9EM
	 8HQUIAtoDxeCTA7iB0oCSPqjDO1ProET2ieBxHeKmddyh0JQU5faDaGgI5wDUBRURfw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796248360;
	h=DKIM-Signature:Received:Content-Type:Content-Transfer-Encoding:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=I2wjkoty303kCO7Z/NjdNynMGc7fOZUmBXP59hzCbMk=;
	b=BMJkQrgX3SSjwhSdtQ+wI/ihFxNZZgz/1FmSlrkodqVaCd2gJIJ4Pu8rBOP6tPJ0aJWH
	 vSmdlzOIBPVahCBP3S1PrNm3msMJ8GNx0s7vxOIMYYqu6hrk0UNZuPDbl7cWSdWGJeAh5
	 2typwhN+ZSZfnn9OpiHbi3JjYbqLs0iXx0U7269gWbdh711xMbLawRLFZz5RD2eWeo8Hu
	 3bpT4R8vgZhZQDdt3RtRxEptVr+KL87ovzLt0c7jwR6nKr7nMuYrDrrJjMfBSq7jR7Sqs
	 CTMtFkWLAtuueGR51ul2FOVzzG5YGBQAJWOuV7GGnsmrzlzi0zQjkRRUkmx1UVWJApw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAEB21F0089F;
	Wed,  2 Dec 2026 21:52:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248360;
	bh=I2wjkoty303kCO7Z/NjdNynMGc7fOZUmBXP59hzCbMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=R7c2NMJNEkqGOR1xiSBsDeB8Ql82ZIus0sK4V+mV0AuorLL+GkPvF1+kaIP5JcB10
	 VwAEsauuYgQqQn8Q+z4vsnZ8zO8kJM3yoWGGH9qP7z+fwM3Tv7+GTrHeolPMMuI2cc
	 iQvRW0SkxuXrlPhrxmpe/pCiMX55m8o11+NxmGIWIjSSB1ehmF7LqSef2DHvFyVZvS
	 vZPs0rIBC2+khjZg2tLpZS3QAenrJGuvBopq3tsm3qTStJM4dAmo1jPXwtcbyF/KFz
	 GZYbLca1+rZwxjopb+SzUtHESA8OrSgruIbaIWYFAXVQjf+f633tHVVJwlr/314HW0
	 XuBbMvm9q7F8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3382B4F698;
	Wed,  2 Dec 2026 21:52:20 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
From: Mizuno Miotsuki via B4 Relay <devnull+founder.crepuse.com@kernel.org>
To: dmitry.torokhov@gmail.com
Cc: krzk+dt@kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, icenowy@aosc.io, conor+dt@kernel.org, 
 robh@kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v5 RESEND 2/3] dt-bindings: input: touchscreen: add Nsiway
 NS2009
Date: Wed, 02 Dec 2026 21:45:21 +0000
Message-ID: <179624792144.94024.14972979301349866565.ns2009-v5-resend-2@crepuse.com>
In-Reply-To: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
References: <179624792144.94024.11185562601429753102.ns2009-v5-resend-0@crepuse.com>
X-Mailer: b4 0.16.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3748;
 i=founder@crepuse.com; s=20261012; h=from:subject:message-id;
 bh=J5Vu4eaGlLH4g1cPvBTxdXuhSAI05sIXWGBXtk2x+To=;
 b=owGbwMvMwCUmds2G2fVJ/hLG02pJDNkCkwVtTl6pnH5362OOtY3bxef1/FpyVIk5RSt97sv4N
 11PbOW8OiayMIhxMViKKbLMFmUvP9S84trcCU12MHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOgY4xAxenAEz1mn+MDPOs99zIMGBOdbb0UZt15Vix+8ecUOWQPV8L+jZpbS7/l83wP+HKluQ
 TYlI2/j+eHV3fpafwZ92Uj+oz3uRt57KqOmHuzQYA
X-Developer-Key: i=founder@crepuse.com; a=openpgp;
 fpr=9B150777C283A8D69D90823E16D63C0345E46FA4
X-Endpoint-Received: by B4 Relay for founder@crepuse.com/20261012 with
 auth_id=1166
X-Original-From: Mizuno Miotsuki <founder@crepuse.com>
Reply-To: founder@crepuse.com

From: Mizuno Miotsuki <founder@crepuse.com>

Describe the Nsiway NS2009 four-wire resistive touchscreen controller,
including its pen interrupt, main supply and external reference supply.
Keep vref-supply optional:
differential touch measurements reference the driven panel terminals, and
the 10-pin package does not expose a separate VREF pin.

Allow the common coordinate and touch resistance properties, and describe
the raw Z1 contact threshold separately from calibrated pressure.

Reviewed-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Mizuno Miotsuki <founder@crepuse.com>
---
 .../bindings/input/touchscreen/nsiway,ns2009.yaml  | 79 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 85 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/nsiway,ns2009.yaml b/Documentation/devicetree/bindings/input/touchscreen/nsiway,ns2009.yaml
new file mode 100644
index 000000000000..8ee7ff7156ca
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/nsiway,ns2009.yaml
@@ -0,0 +1,79 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/nsiway,ns2009.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nsiway NS2009 resistive touchscreen controller
+
+maintainers:
+  - Mizuno Miotsuki <founder@crepuse.com>
+
+description:
+  Nsiway NS2009 is an I2C four-wire resistive touchscreen controller with
+  a 12-bit ADC, an active-low pen interrupt and touch resistance measurement.
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: nsiway,ns2009
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description:
+      Active-low pen interrupt output. Optional when the signal is not
+      connected.
+
+  wakeup-source:
+    type: boolean
+
+  vdd-supply:
+    description: Main power supply.
+
+  vref-supply:
+    description: External ADC reference voltage supply.
+
+  touchscreen-min-pressure:
+    minimum: 1
+    maximum: 4095
+    default: 80
+    description:
+      Minimum raw Z1 reading considered a touch. This is a contact detection
+      threshold, not a calibrated pressure value. Boards may require a higher
+      empirically determined threshold than the historical driver default.
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "nsiway,ns2009";
+            reg = <0x48>;
+            interrupt-parent = <&gpio1>;
+            interrupts = <7 IRQ_TYPE_LEVEL_LOW>;
+            wakeup-source;
+            vdd-supply = <&vdd>;
+            vref-supply = <&vref>;
+            touchscreen-x-plate-ohms = <400>;
+            touchscreen-min-pressure = <150>;
+            touchscreen-max-pressure = <4095>;
+            touchscreen-fuzz-pressure = <16>;
+            touchscreen-inverted-y;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index f53047aa8d3c..696f2badc49c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -19467,6 +19467,12 @@ S:	Maintained
 F:	Documentation/core-api/symbol-namespaces.rst
 F:	scripts/nsdeps
 
+NSIWAY NS2009 TOUCHSCREEN CONTROLLER
+M:	Mizuno Miotsuki <founder@crepuse.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/nsiway,ns2009.yaml
+
 NTB AMD DRIVER
 M:	Basavaraj Natikar <Basavaraj.Natikar@amd.com>
 M:	Shyam Sundar S K <Shyam-sundar.S-k@amd.com>

-- 
2.56.0





