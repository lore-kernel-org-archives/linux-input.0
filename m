Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795978507;
	b=Hb6xo0GlfiSfUvR720krN1TnvMuMWnXxf8Rfp3cRRhuwu9bpZHmJCQf9IuFvniCjV8b7
	 mnr1CcutTFTC8U6X9zGR9SmFIhmJZlZGtHvYeBfmlbEdGh8jvjq2ORFuuRXRjGKWuG8IB
	 IahailZLjQokMPhwFc2uxqhlW6E3OEYeUKr7+oZjpeZe1Km9dGbJjFDBMELexvRT5OuVo
	 IU7eEFZT96FBNGmuT7EEW+Vactt0dHgLmHBnO0m1dKZdDxG78OjMXpQrDAfnCXL41JSq0
	 US76nG3+h+4zUrEgSC82t5Kf6W/wvQJunJboWzb/thGN3Sg3eup6BpZdGU7Eazxcsag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t5dEQ6Ub/nWmDutye5KUatxdNGlILrgTwK5d7llB5KY=;
	b=nJCmQq+4PMA2yvu2NoiOjjlus+HtpEtqZWOpvSqD8qr21n+JSMU1sf+VFD5zjlAwimny
	 GEc/I1JKbAWCODlJ715eENVtjV8bngkLUZupSJYBqs7KEYRF+pKKtlWDgwiwHxDRmSF4f
	 dFhHEU/ATicdnlhZyVvCtRWWTmdhqEMhUo8MEmssPttt4haGaRWJzzaObFKGrAdIab2dd
	 gHdAA7z9AKkiIJCg3yqPNH7pi+8+ov8uEEzqAoIoHP84/jlZh9jR+xmZppMFvdQFohz8l
	 ioeblrxJk9YU60vRp9QrOeLT9vnOfOEffua9e8zwwFqkBfI9M55dRK95YQjLW/LHKpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAW80BGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7966F606A31C;
	Sun, 29 Nov 2026 18:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAW80BGd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795978507;
	b=GPBNsdFt28FOZoxl26F5Hz2aMtw3sAsTZ93dG3l9GsC2Fpa0c0qjQiyNp0zsZzle2Xv6
	 S0AbV26KuqQojYqlhl0uPTDzjf276YIYoh6u+JCjvt8XRJiJjj0ksxYyOGztK/FqNmasY
	 ZW0Inoxo1Ay4Bx5C/ibls7ZjlbOTLwEAUHpv5xh1aCqzpN2wsYleeLSk4JKTtH25afiRF
	 D2Lp7VhHzg7EDNDPiMMgVr77ob5/vAYCXwRhgNWPPMKUUEjcmQLNzaxyk/p+7suZLrcE5
	 hAC7vTEmKk61ENmnlEjNqomNsbigHNUcQgyhDA8tWRYsbvnNhZIIvg/iy3MkLRMfC0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795978507;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t5dEQ6Ub/nWmDutye5KUatxdNGlILrgTwK5d7llB5KY=;
	b=HKj9UY6Bp9eAYvmgi+MZ66idq+uPvacF2YSs9/0oCzETzXFJ9umQEr7Bumczxvm5SE39
	 YCIcHt1wei6edlMh2Abt3+i1OKI/Hn2osK5t+oAgdoeETG/Ufmq9vLoWkXODml5Os6HoB
	 9W+TkW1ZW2dL1IdnmqHfLbGHK9qga02inQHjOhKa9u4iuwrtnJHJT3QU0KMjEhHWqHyMF
	 cgo0oVOBhMbF2GxvMX1Gi+S6Y0EWZNUEsb08PdESBi1ZyvXrIM2K+T0SQgg93ocOOCwd0
	 lW2imaHymw2g1Dd9AgOvwJLLRpPSHEoRIxpVW8K1ckyXAaf0HxVSuuyNOaB8WHP82Iw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF7181F00896;
	Sun, 29 Nov 2026 18:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978507;
	bh=t5dEQ6Ub/nWmDutye5KUatxdNGlILrgTwK5d7llB5KY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cAW80BGdwX8btmO9n/iz6q7DKs6jYFAfBtKF18QaE+ZYc8bFWik5ZlHOGhisibkMd
	 z/grGKlJ1hCrU4ds1+Lfca+EZQbf/XWMX/eKmGj4Inm5S/rg8r5/UXwQ4jpwDvS7iC
	 AP76koau7zZdYaOjPx1gdgUd2Mrnk1hrE4Zy2rQySQiRE0QdrMgTYA2IGqc85KCpQN
	 JXE/3eOSdi2Lr7muq1Yiq8f2wi4d1uiT2TfXFipbq43iH2SrG7wxdzVXbzrQuruqjg
	 jVi01o4C8Wpn+etKtGjsquUbohVM7sGmd1q/nB09uDQ8Eju0fUQ7wueQ2o79D08Zav
	 sMN8GQiY2UV3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4710D4E564;
	Sun, 29 Nov 2026 18:55:02 +0000 (UTC)
From: Patrick Fischer via B4 Relay <devnull+admin.tsv-stahl-riesa.de@kernel.org>
Date: Sun, 29 Nov 2026 19:54:48 +0100
Subject: [PATCH RFC 1/2] dt-bindings: input: touchscreen: Add Maxim
 MAX11936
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
Message-Id: <20261129-upstream-touch-max11936-v1-1-6f98b121b56b@tsv-stahl-riesa.de>
References: <20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de>
In-Reply-To: <20261129-upstream-touch-max11936-v1-0-6f98b121b56b@tsv-stahl-riesa.de>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Henrik Rydberg <rydberg@bitmath.org>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, linux-input@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Patrick Fischer <admin@tsv-stahl-riesa.de>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795978495; l=3472;
 i=admin@tsv-stahl-riesa.de; s=20261020; h=from:subject:message-id;
 bh=ADLJ5PSSkY+h3L4iVigQjK6IE8cNIPqfF3FuVxS0dH0=;
 b=C8v1vQCtjx4eRjaxiOxJwlyb0zmD/b1VVRr8VBKAM9H+l21yeqq45PCA5LUXm49V6gmVSJgXL
 vSyeD5QqNRxACrWY87hxSA/auAEj0wL9BxHgL7F+b933ju05ZyA8Xqb
X-Developer-Key: i=admin@tsv-stahl-riesa.de; a=ed25519;
 pk=D+v6EloYcEY9PIUHFyTM5sqcGIU/fIXzLUdkR8vjAtk=
X-Endpoint-Received: by B4 Relay for admin@tsv-stahl-riesa.de/20261020 with
 auth_id=1251
X-Original-From: Patrick Fischer <admin@tsv-stahl-riesa.de>
Reply-To: admin@tsv-stahl-riesa.de
Content-Transfer-Encoding: 7bit

From: Patrick Fischer <admin@tsv-stahl-riesa.de>

The MAX11936 is a capacitive touchscreen controller on SPI from Maxim's
SmartTouch family, found in the NVIDIA Tegra Note 7. It scans the panel,
delivers raw frames instead of touch coordinates and holds its interrupt
line low while a frame is ready.

There is no public datasheet. The part number comes from the version
string of the vendor's Android daemon ("Maxim 11936"). The panel geometry
(40 drive x 24 sense lines) and the tuning of the evaluation are fixed for
the one panel known with this controller, and nothing in them is a choice
of the board. The driver therefore keeps them as match data of the
compatible instead of DT properties.

Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
---
Questions on the binding:
- Is "maxim,max11936" acceptable as compatible without a datasheet or a
  product page?
- The supplies are named avdd and dvdd after their use on the board; I
  have no pin names. Fine?
- If another panel with this controller shows up, would it get its own
  compatible (e.g. a board compatible in front of "maxim,max11936")?

Tool use (see Documentation/process/generated-content.rst): Claude Code
wrote this binding; I reviewed it.
---
 .../bindings/input/touchscreen/maxim,max11936.yaml | 73 ++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/maxim,max11936.yaml b/Documentation/devicetree/bindings/input/touchscreen/maxim,max11936.yaml
new file mode 100644
index 000000000000..2cb7088950d8
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/maxim,max11936.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/maxim,max11936.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Maxim MAX11936 touchscreen controller
+
+maintainers:
+  - Patrick Fischer <admin@tsv-stahl-riesa.de>
+
+description:
+  Capacitive touchscreen controller on SPI from Maxim's SmartTouch family,
+  as used in the NVIDIA Tegra Note 7. The controller scans the panel and
+  delivers raw frames; it holds its interrupt line low while a frame is
+  ready.
+
+properties:
+  compatible:
+    const: maxim,max11936
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+    description:
+      Level triggered; the controller holds the line active until the frame
+      has been read.
+
+  reset-gpios:
+    maxItems: 1
+
+  avdd-supply:
+    description: Analog supply
+
+  dvdd-supply:
+    description: Digital supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - avdd-supply
+  - dvdd-supply
+
+allOf:
+  - $ref: touchscreen.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@0 {
+            compatible = "maxim,max11936";
+            reg = <0>;
+            spi-max-frequency = <12000000>;
+            interrupt-parent = <&gpio>;
+            interrupts = <82 IRQ_TYPE_LEVEL_LOW>;
+            reset-gpios = <&gpio 84 GPIO_ACTIVE_LOW>;
+            avdd-supply = <&avdd_ts>;
+            dvdd-supply = <&dvdd_lcd>;
+        };
+    };

-- 
2.56.1


