Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796598778;
	b=BMU2DPAtYGGWscI1y8onhmb4BSQ1SMvBC0azG24QwYv7WxIB8EiudDqzZMiXugGB5IFF
	 AayiJIvdJvKBYQpkqIDgK2nmJB7dmKeje/HdXOEvw3NI55NlIlc3g7hcgAuimGipIfbxL
	 OVGIks0kX5wm0L0WnrZ+SIUm6/16D6vTs3IBQjTGXAJQ5si6KN/BZVOmjB4+cSxymem4O
	 ySCgz4P71SkFx95+RNZuUhbwAxfW90bsroGnWQWOVv7lvP2KFkRPDyjmYzeCzDn2JCucM
	 5FCtTM0Hc/sFuKtsFFCFzRCErJ24X4BYk/ol3xzfqI++11Mmq/f91nVAU8NyOBoP3MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598778;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=71HeptRbkwhPzDUsAaWjevXoKB08sn0l3ciZNew6Zps=;
	b=hGFzHmICbAf7D05EBz9kyfjysPseouP8Hh87f7nfqORKMKAQOguqCg/OPx9u9IEuXXzx
	 DcXxc40gN/2MDwVmpzY0HYLdsp29HjSLHvf//TYr1DCnaQkVKvMSEE5kyIAYFIV0QZynR
	 0+LjgzhyiXiIvCvLqUQ6gOlCLW1fuMrRJ4ZFczXtgP1HNBvfiokH4KGFrwLz7tVHCCHLd
	 ZSBGMPkxIyCo3hFshj1bnWZwJyl/0J72+1ggh6zWfX9bB3aLuxBkMjL9oQpkl57B6FVCK
	 24Qd89hIYEvoDyxiITH8LSHiAwuVtcY5dQtaODTRTK/xPAEu/5zxTDJ9juicbHCr8zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TApWa6PM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1746E606A339;
	Sun,  6 Dec 2026 23:12:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TApWa6PM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796598777;
	b=dcpPIWeJMsxUtYQQzlI8Rha0lWZAhKtoMvaUGYGvpRW7ib0O50r5K9XKhXStsmmc/Mrx
	 JxM5Hek0lLatd+8BDrHo8zrd+2QfNdUx9MjaMup/H03aFQZVgFEZwavBQLMRZm0V8KQE5
	 mblEnNAFFwocggVd5dIwcD1xzNa06/3U9KVN9BKm/gOCB6s25XgdlgQRmbynZyoSzRSJd
	 INsM3Hqa1+60HYR8T+6SpDkbxT1hy+fHU1uZqTwZ9UZ+fKoeaf+k13dBFOo2DucK0IuzS
	 7n+zCE0IJZruPe+ayFFLKmfvXqY6isi4OQJloV/ObHxcVLR75faAi2VeLre+hJLheew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796598777;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=71HeptRbkwhPzDUsAaWjevXoKB08sn0l3ciZNew6Zps=;
	b=hF4chZVMdSnf47rb64NUWOPxj7W8gEdRjMaNAvZc8F0vOE0hLw2vGoLy365ohxHsxCHe
	 sXevvISmRKmodhZe3NKTZ9Z930KstzUjn3t3cLZfJFqqISfZ87sjwmztPxA6Bl8+vpFcs
	 Dk9M5y3DNGg1CrkFQnUF2aWxABm7/c2U0kMCXWrTgs2vOIT/BV1sOEbAqt51bKf/pESQv
	 IBVMtuGL3kNmc2eNz1Wb3g4ETS786/By49FnF/Uz91PIGhfr5D7LMeePQE/Iq7anB/1S9
	 TI6ZE72wx4B0oOPxFJbODtUGmJquj2uwkvsefh6k5JyZCOUhuvxU01UtzSkAhX4LbuA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C08CC1F00A10;
	Sun,  6 Dec 2026 23:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598777;
	bh=71HeptRbkwhPzDUsAaWjevXoKB08sn0l3ciZNew6Zps=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TApWa6PMAd9S8Hw9ql1nMZCydKT6QzdBf9NLnBaTfDqCPzYHeQyvV2ldTV4PO03+h
	 3FsCSTKpoKNDYU5US5IWDX8yi/rokbCCc7qIYMMKTwDaq+gyY7XXn0FwK4QPpWPYss
	 HHpZyrviwIYEmRSXJpY4s+ab1QxPi49RTtRUHydQJ7aVrbbAoQZrrYFgG95oxXU3kR
	 CDFUpnifP57/etxdl385H02OQdGjF+htcHFzuAfTxN7EsDbbQiWnOrjZVbXwq9yAkk
	 pJKsJclK/aRr3z3D1MUgLllXpfgdaPxCrre9vy/jJ5bxAoWareVfRb4KA3Y4TlxirN
	 FuIYUX2bFh5Ag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5048A509A8;
	Sun,  6 Dec 2026 23:12:56 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 07 Dec 2026 00:12:52 +0100
Subject: [PATCH v9 01/10] dt-bindings: input: Add Qualcomm PMI8998 / PM660
 haptics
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
Message-Id: <20261207-qcom-pmi8998-haptics-v9-1-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Fenglin Wu <fenglin.wu@oss.qualcomm.com>, 
 Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org, Andrey Derkach <gabin278@gmail.com>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10771; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=7jnkwISD5MEb8dWklFjQh0fFBu4vQnQw7A0rSXMIVUw=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrFev2Uhjp+hTvTe5b2ur9r6IULxuhEO7CmfUpc
 poqV+ODD2GJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxXr9gAKCRBgAj/E00kg
 cvMvD/9ZWeqr11fU3R/NheDRDP3VoSzp2m7L9PxsivWXZIVqXJYdo8/t0WuiXON96cYq6ch60l3
 Pre6QbWUkEIXnAN4pGPXo9aF8ZRH7cnnNjpFOnmmy1iAD626KfkPuH1B2YG31gLx/NhCOiGE22/
 L+fr6P/3dXXdUM8QrCZqBoe1TsVak0pmdklJhZ9ptVjY5QKR7SxG39n/NDksqdDNWBbpI42gbS8
 KX90VBljYs/QBkq1y8vu7h888jAS71/79tN42ipeat0lIRGnifDJbJjODtOfS/h75vE8dO0yKr+
 XQ0mX6sXpO7faVsSosgar2cH/o2VTCBQaUgmFX4w0OLSHfla1WRr9KcA4l2CdX7WU/TqxmysCyn
 ZOktOJauCQWY6IZJsXkXyjEFOpHoz4hVdt5prFdgFPfVXVczd9zbr9Jmz2CBG/C8VMKXmuEYMPQ
 quzONGmc8QVhkQDgLmyRydQEdEa0jdjQiinGMTF/P6EgagmqKqZYFRgniYYa0StkID9RRkj1Hos
 gc71uvJ+BmzKByxtZNXwaHTTdr+Eu4BlBkP55jCazIQFl8jZ0bl6k9Oi66z03q1/9amvrCANK0k
 HJ6YXRAQ79TITDEq6qi8OzjzHOJJlYC4oT4JvG9pX/zIPop1Pf4pfCdn3aF9hb5QRdhO8j0btjX
 sO2atpQhzHCjVfw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Document the haptics module found in the Qualcomm PMI8998 and PM660 PMICs.
It drives an LRA or ERM actuator from an 8-sample waveform buffer, a fixed
voltage, an audio stream or a PWM input, and reports short circuits and
buffer completion through two interrupts.

The module predates the HAP530 design covered by qcom,spmi-haptics.yaml
and has a different register layout, so it gets its own schema and no
qcom,spmi-haptics fallback compatible. The resonance period and maximum
drive voltage properties reuse the qcom,lra-period-us and
qcom,vmax-microvolt names from that binding.

Add the shared constants header include/dt-bindings/input/qcom,haptics.h
for the actuator type, auto-resonance detection mode, waveform shape and
high-impedance options, along with properties for ERM drive period, brake
pattern and accepted auto-resonance drive period variation. LRA-only
properties are required for LRA actuators (the default) and disallowed for
ERM actuators.

Based on work of Casey Connolly.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../bindings/input/qcom,pmi8998-haptics.yaml       | 224 +++++++++++++++++++++
 MAINTAINERS                                        |   8 +
 include/dt-bindings/input/qcom,haptics.h           |  36 ++++
 3 files changed, 268 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml b/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml
new file mode 100644
index 0000000000000..57266e01d5c25
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml
@@ -0,0 +1,224 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/qcom,pmi8998-haptics.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm PMI8998 / PM660 PMIC haptics
+
+maintainers:
+  - David Heidelberg <david@ixit.cz>
+
+description:
+  The haptics module inside the Qualcomm PMI8998 and PM660 PMICs drives a
+  linear resonant actuator (LRA) or an eccentric rotating mass (ERM) motor
+  from an internal 8-sample waveform buffer, a fixed voltage, an audio stream
+  or a PWM input.
+
+properties:
+  compatible:
+    enum:
+      - qcom,pm660-haptics
+      - qcom,pmi8998-haptics
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Short circuit detected on the actuator output
+      - description: Waveform buffer played, next set of samples can be loaded
+
+  interrupt-names:
+    items:
+      - const: short
+      - const: play
+
+  qcom,actuator-type:
+    description:
+      Type of actuator connected to the haptics output.
+      See include/dt-bindings/input/qcom,haptics.h for the available types.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum:
+      - 0  # QCOM_HAPTICS_ACTUATOR_LRA
+      - 1  # QCOM_HAPTICS_ACTUATOR_ERM
+    default: 0
+
+  qcom,lra-period-us:
+    description:
+      Resonance period of the LRA in microseconds (1000000 / resonant
+      frequency in Hz). Each waveform sample is played for this long.
+    minimum: 5
+    maximum: 20475
+    multipleOf: 5
+
+  qcom,drive-period-us:
+    description:
+      Drive period of each cycle (such as active brake cycles or waveform
+      buffer samples) for an ERM actuator.
+    default: 5715
+    minimum: 5
+    maximum: 20475
+    multipleOf: 5
+
+  qcom,vmax-microvolt:
+    description:
+      Maximum drive voltage of the actuator.
+    minimum: 116000
+    maximum: 3596000
+    multipleOf: 116000
+
+  qcom,lra-auto-res-mode:
+    description:
+      Detection mode of the auto resonance of the LRA.
+      See include/dt-bindings/input/qcom,haptics.h for the available modes.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum:
+      - 0  # QCOM_LRA_AUTO_RES_MODE_QWD
+      - 1  # QCOM_LRA_AUTO_RES_MODE_ZXD_EOP
+
+  qcom,lra-res-cal-period:
+    description:
+      Number of LRA cycles used to calibrate the resonance frequency during
+      the auto resonance detection.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [4, 8, 16, 32, 64, 128, 256]
+
+  qcom,wave-shape:
+    description:
+      Shape of the waveform driven into the LRA actuator.
+      See include/dt-bindings/input/qcom,haptics.h for the available shapes.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum:
+      - 0  # QCOM_HAPTICS_WAVE_SHAPE_SINE
+      - 1  # QCOM_HAPTICS_WAVE_SHAPE_SQUARE
+
+  qcom,lra-high-z:
+    description:
+      High impedance option applied to the LRA while the auto resonance
+      detection runs. See include/dt-bindings/input/qcom,haptics.h for the
+      available options.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1, 2, 3]
+
+  qcom,brake-pattern:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    description:
+      Brake pattern applied at the end of the playback. It consists of four
+      values, one for each cycle of the brake. 0 disables the brake for the
+      cycle, 1 drives a quarter of the maximum voltage, 2 a half and 3 the
+      maximum voltage. The brake is disabled if the property is absent.
+    minItems: 4
+    maxItems: 4
+    items:
+      minimum: 0
+      maximum: 3
+
+  qcom,drive-period-min-variation-percent:
+    description:
+      Minimum variation of the drive period measured by the auto resonance
+      detection. The auto resonance is disabled when the measured drive
+      period is outside of the accepted range.
+    default: 25
+    minimum: 1
+    maximum: 99
+
+  qcom,drive-period-max-variation-percent:
+    description:
+      Maximum variation of the drive period measured by the auto resonance
+      detection. The auto resonance is disabled when the measured drive
+      period is outside of the accepted range.
+    default: 25
+    minimum: 1
+    maximum: 99
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - qcom,vmax-microvolt
+
+allOf:
+  - if:
+      properties:
+        qcom,actuator-type:
+          const: 1
+      required:
+        - qcom,actuator-type
+    then:
+      properties:
+        qcom,lra-period-us: false
+        qcom,lra-auto-res-mode: false
+        qcom,lra-res-cal-period: false
+        qcom,wave-shape: false
+        qcom,lra-high-z: false
+        qcom,drive-period-min-variation-percent: false
+        qcom,drive-period-max-variation-percent: false
+    else:
+      properties:
+        qcom,drive-period-us: false
+      required:
+        - qcom,lra-period-us
+        - qcom,lra-auto-res-mode
+        - qcom,lra-res-cal-period
+        - qcom,wave-shape
+        - qcom,lra-high-z
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pmi8998-haptics
+    then:
+      properties:
+        qcom,lra-res-cal-period:
+          maximum: 32
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/input/qcom,haptics.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    pmic {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      haptics@c000 {
+        compatible = "qcom,pmi8998-haptics";
+        reg = <0xc000>;
+        interrupts = <0x3 0xc0 0x0 IRQ_TYPE_EDGE_RISING>,
+                     <0x3 0xc0 0x1 IRQ_TYPE_EDGE_BOTH>;
+        interrupt-names = "short", "play";
+
+        qcom,lra-auto-res-mode = <QCOM_LRA_AUTO_RES_MODE_ZXD_EOP>;
+        qcom,lra-high-z = <QCOM_HAPTICS_LRA_HIGH_Z_OPT1>;
+        qcom,lra-period-us = <4255>;
+        qcom,lra-res-cal-period = <32>;
+        qcom,vmax-microvolt = <2088000>;
+        qcom,wave-shape = <QCOM_HAPTICS_WAVE_SHAPE_SINE>;
+      };
+    };
+
+  - |
+    #include <dt-bindings/input/qcom,haptics.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    pmic {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      haptics@c000 {
+        compatible = "qcom,pm660-haptics";
+        reg = <0xc000>;
+        interrupts = <0x1 0xc0 0x0 IRQ_TYPE_EDGE_RISING>,
+                     <0x1 0xc0 0x1 IRQ_TYPE_EDGE_BOTH>;
+        interrupt-names = "short", "play";
+
+        qcom,actuator-type = <QCOM_HAPTICS_ACTUATOR_ERM>;
+        qcom,drive-period-us = <6665>;
+        qcom,vmax-microvolt = <3132000>;
+      };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index c00d3612c9acf..301689be7665d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23383,16 +23383,24 @@ F:	include/linux/firmware/qcom/qcom_pas.h
 
 QUALCOMM SMB CHARGER DRIVER
 M:	Casey Connolly <casey.connolly@linaro.org>
 L:	linux-arm-msm@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/power/supply/qcom,pmi8998-charger.yaml
 F:	drivers/power/supply/qcom_smbx.c
 
+QUALCOMM PMI8998 HAPTICS DRIVER
+M:	David Heidelberg <david@ixit.cz>
+L:	linux-arm-msm@vger.kernel.org
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml
+F:	include/dt-bindings/input/qcom,haptics.h
+
 QUALCOMM PPE DRIVER
 M:	Luo Jie <jie.luo@oss.qualcomm.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/net/qcom,ipq9574-ppe.yaml
 F:	Documentation/networking/device_drivers/ethernet/qualcomm/ppe/ppe.rst
 F:	drivers/net/ethernet/qualcomm/ppe/
 
diff --git a/include/dt-bindings/input/qcom,haptics.h b/include/dt-bindings/input/qcom,haptics.h
new file mode 100644
index 0000000000000..f3de3543eebed
--- /dev/null
+++ b/include/dt-bindings/input/qcom,haptics.h
@@ -0,0 +1,36 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_INPUT_QCOM_HAPTICS_H
+#define _DT_BINDINGS_INPUT_QCOM_HAPTICS_H
+
+/*
+ * Actuator types driven by the haptics module
+ */
+#define QCOM_HAPTICS_ACTUATOR_LRA		0
+#define QCOM_HAPTICS_ACTUATOR_ERM		1
+
+/*
+ * Auto resonance detection modes of the LRA
+ *
+ * QCOM_LRA_AUTO_RES_MODE_QWD detects the quarter wave of the actuator,
+ * QCOM_LRA_AUTO_RES_MODE_ZXD_EOP detects the zero crossing at the end of
+ * a period. The mode depends on the actuator.
+ */
+#define QCOM_LRA_AUTO_RES_MODE_QWD		0
+#define QCOM_LRA_AUTO_RES_MODE_ZXD_EOP		1
+
+/*
+ * Shape of the waveform driven into the actuator
+ */
+#define QCOM_HAPTICS_WAVE_SHAPE_SINE	0
+#define QCOM_HAPTICS_WAVE_SHAPE_SQUARE	1
+
+/*
+ * High impedance options of the auto resonance detection
+ */
+#define QCOM_HAPTICS_LRA_HIGH_Z_NONE	0
+#define QCOM_HAPTICS_LRA_HIGH_Z_OPT1	1
+#define QCOM_HAPTICS_LRA_HIGH_Z_OPT2	2
+#define QCOM_HAPTICS_LRA_HIGH_Z_OPT3	3
+
+#endif

-- 
2.55.0


