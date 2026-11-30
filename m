Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795997654;
	b=ZP9Rb7Yfy1PgLy5F29f9GsipZ849x2LXdNk67WsR3h3rsT1zV2CWKSOq44MBDLNjeMkl
	 K3ByARziEBTHsiCGKUqdn/eRA6va5B6gRGccw+sIlCkAlOCmP4G/A8OhSArH9xFMJuH6k
	 K6h2N0jSgoxOOQJzq01qXLdafvNq0j68i3KaC6fViRpNsfVwrK3E0mMn5FcphzuD/3gp1
	 xobW7JB8nRjYQGd/SQwDnDvuRoHx3RHl9qBhDwQfb5pvh7ObY7/FLc7gQYIFhGy/vXspQ
	 t9JgNwcunyKMj2sFPAzFPZoAjo+LBLyCLTNlU3gCAxxRSdNQ1KOvLSdj1pUalfRPtfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997654;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jktlY5ghzCqt+2MKSWvXB6baSdXedLSc+pEnTND1lHA=;
	b=dHu7U5NlitXQwrQ67vnKl0JtKf+JnV43yrHehLaLr6giIVB1ZjgRUukMk4Z3VByeXhX3
	 pKk6Gz3ku+nIRfM6y+h4RfgUU5kxwOycfHJ+HSnnf26JCXWQkzZxF7ircYXaQOXPGLWln
	 ZtOjuj7bPAyRB2xAaJ8zuH4TuRw/pUU0eWDn5OhxdVm1P2Cp3yoSdDS7P3mdtoLJS/RGE
	 weuanF+au3XcgVhN2xfjhPMVHXE8N/DFBgE/xgiuk23/VXR/iA2KCnmpSFDh4SFH2NdGR
	 5/geaXjjnMz3ZIycxtv7p3K5b/h2CH/XCQHy9ihCE/9nGb6KaQKogb/CzzuRuOeTxIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hkp44c7k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960A0606A696;
	Mon, 30 Nov 2026 00:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hkp44c7k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795997654;
	b=jBlyw8QsbPxxjT5y2SfhWi9dXgcJUpLbqhOYDj97ZAr0hkLbMu3eE+cnIwxZdT8jREt4
	 Nc0fraClpplpDH8gEsHgfrvy2xowy4MTi0XRu1TxRArymTv2vnz2jvkXjyi0xRobCvXyr
	 de3GQdFRfV7sfeCV9oK8AXdoC9c53TvBp6VaiGEXUoDhNXSPg2xKjxCPA7CRlCi/FA0iM
	 WRPcTaRW7m4WdqnpLs8KQ116g4ByVmgB8inacAIi7nbai1n3E4MI7dNNTsIkWyUK0rkH5
	 H0+ZaEAc80ExKFL07keUTvaMrxzPr/9exwrFN8pPG4q+1aw7olzSO//4YaHAKRtqHaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795997654;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jktlY5ghzCqt+2MKSWvXB6baSdXedLSc+pEnTND1lHA=;
	b=xqvItQuAq9Fc6o1CqJQBokm1jZJXK82ysiXvMDmCw0g5tczNTheaYNDCzCasHPIV8L8k
	 WVXfLvGkIA9LVK+2pxZgEtcFmxv2FIi9TVVz6gTG9LdT+D8jVnTS+xuVhQv25oi1MmRtx
	 MApk4itS6BQ8wKlFguI6JFZb3yBRbjzDJjMLl8AssukIQ8/JFYGjzWicJM6pT8bsUVupF
	 bkLnZJEhleypah3oevqVxPja7IHUcfpyBTh50gCJVXSLIQLxaIfHL8dpbM6YwMG4J07bP
	 U2pduOwqSQszqmemrHM0sIopoiWJ2IrknuSi1RVFOrhovkgz4b0r37dlIRJw5LfTH0g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E72251F00899;
	Mon, 30 Nov 2026 00:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997654;
	bh=jktlY5ghzCqt+2MKSWvXB6baSdXedLSc+pEnTND1lHA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Hkp44c7k4qCJv6JVXm20D3rJoG9yqA8kwNb4grQ5Axnbn2d9NSDdN0pvRTJAiYY3e
	 FA1SAgM0VHElpvJC2o+XXRZ2BOYzkiZXyGTZWR8/vo19DUAacJKLC3MVi0/SEgRe4y
	 +RSmDAt7I3yMRPPMTzpmigsK1D/SMbMAoyaDShHsraW99DF3lF77c0K+AUtcM/0SIg
	 RiTM1JST59Weivnyl5sG1YajFtcUzjszRcxhIl38AKj3bf68/lbeMkMUwkPMhc9Iv1
	 ISbvcya/Ht26tPPdQbvc0aPQn4MQcsUrjawoOefiPbqMLSSFmO2wQc4sgL2ro5aCtu
	 rQgdlcz+eI1PA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73B294E5D8;
	Mon, 30 Nov 2026 00:13:59 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Mon, 30 Nov 2026 01:13:48 +0100
Subject: [PATCH v8 1/9] dt-bindings: input: Add Qualcomm PMI8998 / PM660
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
Message-Id: <20261130-qcom-pmi8998-haptics-v8-1-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 David Heidelberg <david@ixit.cz>
Cc: David Collins <david.collins@oss.qualcomm.com>, 
 Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, 
 Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
 Fenglin Wu <fenglin.wu@oss.qualcomm.com>, 
 Casey Connolly <casey@connolly.tech>, linux-arm-msm@vger.kernel.org, 
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 phone-devel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12302; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=WAfBnNt7UbC5lXoE7KezBX9/S+kco458s0kJeIcI7Kg=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrDL/F+yqjPhnPDD/YgggDRjDuM8GN768Q2hqi4
 iRoJvhVfY2JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCawy/xQAKCRBgAj/E00kg
 co+TD/9+YmS8h2f35QFVcFJbsdJWEe//P+RMGa2/3uC7HfDBjIi4cDQ07rbkr5k2sx2Hqfj8oak
 lBBLnflJTcNBpgtwh5mRhK3GiRrDEHfWlMYVftpm8yyLEtnyzAsQG8gUazuQLnW8obd0wDRNyhb
 XwXt626fg/Y6g4rWBNDKwS/2iCGsuoWmyY7tGNpRx3BSpJLULEHDsYhRLGR509rdbFQUCwY1bEh
 HIEfYd6OyeHuRcKAhanGQz2993XKOR/2ElDqtMM0aaJz6/+zKE/BPcBgdldiYrJbg801VIVGvwP
 i5Yw/kp8/jgnHmlzEww1a67m+ilL0ySSrPERAYO25fNND4BwmtwlD9xzeNHAeLv1irLZro+JHo2
 S7fgv+zkSUTsEwamXexTOLB8H+DE4TWB0W/XVRcWvao8JKiuXrGvnR0WPHBgqtyj0ltlFjcVqLH
 q66P3/PxPTQGYKbDCuESh0S1VYEntljbyPyss6gXacC0mcmFZWXXUjxmyUoAXSXHgjADvJPTi5d
 2YQqkUHo55Ag3E8qVxJxEQFmbIS17KNistRN/RrDHQlx1d4In8fllLtLGx2Pt7NVNJ/UjyvBVYG
 mN54i1JkTlTq11hFi4oR2vUqpVIyruYEUZrjXEkbJXgKFryN7BEfp/D+fpTh24XTelpbb0p27zD
 yaVVXggNfDpevOw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Document the haptics module found in the Qualcomm PMI8998 PMIC. It drives
an LRA or ERM actuator from an 8-sample waveform buffer, a fixed voltage,
an audio stream or a PWM input, and reports short circuits and buffer
completion through two interrupts.

The module predates the HAP530 design covered by qcom,spmi-haptics.yaml
and has a different register layout, so it gets its own schema and no
qcom,spmi-haptics fallback compatible. The resonance period and maximum
drive voltage properties reuse the qcom,lra-period-us and
qcom,vmax-microvolt names from that binding.

Add the shared constants header include/dt-bindings/input/qcom,haptics.h
for the actuator type, auto-resonance detection mode, play mode, waveform
shape and high-impedance options, along with properties for ERM sample
duration, repeat counts, brake pattern and accepted auto-resonance drive
period variation. LRA-only properties are required for LRA actuators (the
default) and disallowed for ERM actuators.

Based on work of Casey Connolly.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../bindings/input/qcom,pmi8998-haptics.yaml       | 256 +++++++++++++++++++++
 MAINTAINERS                                        |   8 +
 include/dt-bindings/input/qcom,haptics.h           |  46 ++++
 3 files changed, 310 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml b/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml
new file mode 100644
index 0000000000000..2a296b6096e02
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/qcom,pmi8998-haptics.yaml
@@ -0,0 +1,256 @@
+# SPDX-License-Identifier: GPL-2.0-only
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
+  qcom,play-rate-us:
+    description:
+      Play duration of each sample in the 8-sample waveform buffer
+      for an ERM actuator.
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
+  qcom,play-mode:
+    description:
+      Play mode of the haptics module. In the direct mode the actuator is
+      driven at the resonance frequency (LRA) or with a constant voltage
+      (ERM), in the buffer mode the waveform buffer of the module is played.
+      See include/dt-bindings/input/qcom,haptics.h for the available modes.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    enum: [0, 1]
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
+  qcom,wave-rep-cnt:
+    description:
+      Number of times the waveform is repeated in buffer mode.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    default: 1
+    enum: [1, 2, 4, 8, 16, 32, 64, 128]
+
+  qcom,wave-samp-rep-cnt:
+    description:
+      Number of times the waveform samples are repeated in buffer mode.
+    $ref: /schemas/types.yaml#/definitions/uint32
+    default: 1
+    enum: [1, 2, 4, 8]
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
+  - qcom,play-mode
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
+        qcom,play-rate-us: false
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
+    #include <dt-bindings/spmi/spmi.h>
+
+    pmic@3 {
+      compatible = "qcom,pmi8998", "qcom,spmi-pmic";
+      reg = <0x3 SPMI_USID>;
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      haptics@c000 {
+        compatible = "qcom,pmi8998-haptics";
+        reg = <0xc000>;
+        interrupts = <0x3 0xc0 0x0 IRQ_TYPE_EDGE_BOTH>,
+                     <0x3 0xc0 0x1 IRQ_TYPE_EDGE_BOTH>;
+        interrupt-names = "short", "play";
+
+        qcom,lra-auto-res-mode = <QCOM_LRA_AUTO_RES_MODE_ZXD_EOP>;
+        qcom,lra-high-z = <QCOM_HAPTICS_LRA_HIGH_Z_OPT1>;
+        qcom,lra-period-us = <4255>;
+        qcom,lra-res-cal-period = <32>;
+        qcom,play-mode = <QCOM_HAPTICS_PLAY_MODE_BUFFER>;
+        qcom,vmax-microvolt = <2088000>;
+        qcom,wave-shape = <QCOM_HAPTICS_WAVE_SHAPE_SINE>;
+      };
+    };
+
+  - |
+    #include <dt-bindings/input/qcom,haptics.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/spmi/spmi.h>
+
+    pmic@1 {
+      compatible = "qcom,pm660";
+      reg = <0x1 SPMI_USID>;
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      haptics@c000 {
+        compatible = "qcom,pm660-haptics";
+        reg = <0xc000>;
+        interrupts = <0x1 0xc0 0x0 IRQ_TYPE_EDGE_BOTH>,
+                     <0x1 0xc0 0x1 IRQ_TYPE_EDGE_BOTH>;
+        interrupt-names = "short", "play";
+
+        qcom,actuator-type = <QCOM_HAPTICS_ACTUATOR_ERM>;
+        qcom,play-mode = <QCOM_HAPTICS_PLAY_MODE_DIRECT>;
+        qcom,play-rate-us = <6665>;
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
index 0000000000000..7ac0d426a16d0
--- /dev/null
+++ b/include/dt-bindings/input/qcom,haptics.h
@@ -0,0 +1,46 @@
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
+ * Play modes of the haptics module
+ *
+ * QCOM_HAPTICS_PLAY_MODE_DIRECT drives the actuator at the resonance
+ * frequency with the drive voltage, QCOM_HAPTICS_PLAY_MODE_BUFFER plays
+ * the waveform buffer of the module.
+ */
+#define QCOM_HAPTICS_PLAY_MODE_DIRECT	0
+#define QCOM_HAPTICS_PLAY_MODE_BUFFER	1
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


