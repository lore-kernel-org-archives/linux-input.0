Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796646905;
	b=O6CaqhkaPaj6XsiflLcOar1bg4aVr6zgBX3M+URfyCjYmx3iOUvCab+vP8sUG3BzRNbn
	 2hSZ0cRHHeqC7n8/Df6W4y0NDbQOS9sE/tDlfAzyNIrD+twC4W9T6N0kQDK/UbLbijaDO
	 fPatJMioiVzBEVFvjo/5dI6W8vFuqCep+WR0AFN7dikpE36+K/Ma7n+qi4/NMatR64u9+
	 u/siTbbJGvU+etfGQxQQmpYaMmR2/X2yl9v3fk40QH72rxUHlhthrAIJwccJ9PVX49S5m
	 LxBDN5/WzaJMCZZ3wACuC7LDIJiKRU+u6e+mGdLcJSoSYFd8ZSOHS1doX8s+2S8fOeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646905;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mLnS8dHy95B3MjcCy42Lv0GWS+I7kA6/aQr9uz+bICE=;
	b=1kHetdS8wgsxjLleLsMX6et7gP9/CadEnypULyhdT7rhYr9JGCTwO5nCcllUanZJeN0F
	 MqNQPiocFlZy1DV/q0Ey7CKq4OGCXbHwCxFzVcVSKXvz/cSZdiCCw99L7URNqaSPd6stV
	 IdjQndIHmbHXCzwriALtQK59W0HamMNqxf/s/6s2zG7BIXeeX5/pFX+oqOqLZL8O69bxA
	 GcKS0QY9WaFUXe6IIvfp+KJt57fxKmXpiEoIHHtE5RxhE0W39zRvonv+g3Kv47yo0Q7TM
	 CjkFM4S4hP0q5Wx/bC3I3090r/rtMLNv1n72sDxzNSaxGmOZSBEjCcCGCFlXDoPQdfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9K5lLD5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D421606A33D;
	Mon,  7 Dec 2026 12:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9K5lLD5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796646905;
	b=EupIBMWR5A7t1ghqyx/VPmBG0c+Ojg13b07aqgcfdMGSyqdECJ7QGT/FLiXTMwUZSfUp
	 iWU/Jeqc3f81SOyBcwpDuvVjLkFOsILBwLIfAwVj/h1BUMXk3RtPssuhrdr3fg4J/HgSY
	 MsMYm3+FUIhYm3qq+QpS7l8umCnuPWo5LcyGElcH2laLhS2VUZ3GgY7C/BNAPbgCsdMUJ
	 W9JQqVaCBXYzPt5Uj+Wg7ZLcHaWhwgcYaHskEuZ23diuUbTw5nPxUHsDBU2i1PLjO0BvC
	 BQyDUcKVFP9kvXnrbnmzDOyx06QcVMx3sMINtOoPuKOa84O/DAmd9mSuOIMIUz2fOnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796646905;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mLnS8dHy95B3MjcCy42Lv0GWS+I7kA6/aQr9uz+bICE=;
	b=nycgfHcHGagi6DeZevJEZVsACWPtnZXPU7g2JPUS9KFwgw+aXOl79Ckk1PqgoTf1NpX5
	 SHGqe6Ed8qDq5OCazgcjLPIK+L5gWeoxtUDLlSzsmTMz6EV9pbQpfJr7gNzxMyQOmYI7F
	 dL0ZivGS6DvtiV6WmoyhDlxRhg3NvtZGV1uyE6dLYEFZUjy4+6E731pKtRfvsRDhJA1jJ
	 BHvYOkeXJrbEWSpSfmv9sA6VLFqRZVhsax6YkaSfMAUjc+gnSq6xQ7T+qC1IF9GV9Ow5U
	 pMdsespZgh5ugAlydNWAlh/W4862Y3JFAUSFyS9FTDtr9kMvBzItaBKJRX8FqrUMRAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8AA8F1F00A1D;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646905;
	bh=mLnS8dHy95B3MjcCy42Lv0GWS+I7kA6/aQr9uz+bICE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=e9K5lLD5bfPah8zyfier2khQZvimf6PG7iA7rkrzMTJXXGKBqHsKY4Glf6wS0RvOO
	 cBiN05BfoQQ2ikwowYEwRkAZA/CWib3O7A1ZnS4hNVp1K2IMo+JbcXvgPhWq7bU8ec
	 pc3nMeShgoRBnp1XOlHDmmou/6/1uI151lZ573Q+nn7Qih+X0cqZ0up5ZpJ9AgKvmx
	 HmfCw7hXXMrhsYYpUP2Ha5i63hDdkZikn/HW6XbYUXkLv33JZ5CIrrzgH+EkPElNV1
	 GQ6YsU2SPpF4ObrZOAV8ZUKM/x9vmg3sKom7avFfK5y2+EO5nHSh37o/9KijysjfHW
	 T7HoAA4zvIy5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 179BE50CB7;
	Mon,  7 Dec 2026 12:35:00 +0000 (UTC)
From: Michael Reeves via B4 Relay <devnull+michael.reeves077.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 12:34:57 +0000
Subject: [PATCH v6 1/8] dt-bindings: mailbox: apple: Add DockChannel
 mailbox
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
Message-Id: <20261207-b4-apple-mtp-keyboard-v6-1-5981a5a9700d@gmail.com>
References: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
In-Reply-To: <20261207-b4-apple-mtp-keyboard-v6-0-5981a5a9700d@gmail.com>
To: Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
 Neal Gompa <neal@gompa.dev>, Jassi Brar <jassisinghbrar@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>, 
 Benjamin Tissoires <bentiss@kernel.org>, 
 Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-input@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796646898; l=4106;
 i=michael.reeves077@gmail.com; s=20261107; h=from:subject:message-id;
 bh=g9DTNmWFl5NeCmtAAKO5LkmwVAD9ApfGF280J12Dq7I=;
 b=Tt+37LJ9LXHKeTw2Jw/3wL8t6UZeuOKhJvtYV0j7ndgWoKxLmvceLXttjTWysHxCyVRyzCCX3
 xPNX482auNUBZIGOB6kKTL/R2cqQyshXVKx7ibNgOMWBXiOpsSRxIlF
X-Developer-Key: i=michael.reeves077@gmail.com; a=ed25519;
 pk=ykwkLcuByJYb/cdLc2UuoYP03pIzwrscEZg30+4tJL8=
X-Endpoint-Received: by B4 Relay for michael.reeves077@gmail.com/20261107
 with auth_id=1442
X-Original-From: Michael Reeves <michael.reeves077@gmail.com>
Reply-To: michael.reeves077@gmail.com
Content-Transfer-Encoding: 7bit

From: Michael Reeves <michael.reeves077@gmail.com>

DockChannel is a FIFO and interrupt block used by Apple coprocessors
to exchange byte-stream traffic with the AP.

Describe it as a mailbox provider for HID and serial clients. The FIFO
interrupt pair is configurable because MTP and DebugUSB use different
pairs.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Neal Gompa <neal@gompa.dev>
Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
---
 .../bindings/mailbox/apple,t8112-dockchannel.yaml  | 88 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 89 insertions(+)

diff --git a/Documentation/devicetree/bindings/mailbox/apple,t8112-dockchannel.yaml b/Documentation/devicetree/bindings/mailbox/apple,t8112-dockchannel.yaml
new file mode 100644
index 000000000000..9afd58613074
--- /dev/null
+++ b/Documentation/devicetree/bindings/mailbox/apple,t8112-dockchannel.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mailbox/apple,t8112-dockchannel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Apple DockChannel FIFO Mailbox
+
+maintainers:
+  - Michael Reeves <michael.reeves077@gmail.com>
+
+description:
+  DockChannel is a hardware FIFO and interrupt block used on Apple SoCs for
+  low-latency byte stream communication with co-processors.
+
+properties:
+  compatible:
+    oneOf:
+      - items:
+          - const: apple,t8112-dockchannel
+      - items:
+          - enum:
+              - apple,t6020-dockchannel
+              - apple,t6030-dockchannel
+              - apple,t6031-dockchannel
+              - apple,t8122-dockchannel
+          - const: apple,t8112-dockchannel
+
+  reg:
+    items:
+      - description: Interrupt control registers
+      - description: FIFO configuration registers
+      - description: FIFO data registers
+
+  reg-names:
+    items:
+      - const: irq
+      - const: config
+      - const: data
+
+  interrupts:
+    maxItems: 1
+
+  "#mbox-cells":
+    const: 0
+
+  apple,irq-index:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    maximum: 15
+    default: 1
+    description: |
+      Index of the FIFO interrupt pair in the interrupt control registers.
+      TX uses bit (2 * index) and RX uses bit (2 * index + 1). The configuration
+      and data register resources must describe the corresponding FIFO.
+      If absent, pair 1 is used for compatibility with older keyboard nodes.
+
+  nonposted-mmio: true
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - "#mbox-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/apple-aic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        mailbox@24eb14000 {
+            compatible = "apple,t8112-dockchannel";
+            reg = <0x2 0x4eb14000 0x0 0x4000>,
+                  <0x2 0x4eb30000 0x0 0x4000>,
+                  <0x2 0x4eb34000 0x0 0x4000>;
+            reg-names = "irq", "config", "data";
+            interrupt-parent = <&aic>;
+            interrupts = <AIC_IRQ 850 IRQ_TYPE_LEVEL_HIGH>;
+            #mbox-cells = <0>;
+            apple,irq-index = <1>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..0460fa60b458 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2719,6 +2719,7 @@ F:	Documentation/devicetree/bindings/iommu/apple,dart.yaml
 F:	Documentation/devicetree/bindings/iommu/apple,sart.yaml
 F:	Documentation/devicetree/bindings/leds/backlight/apple,dwi-bl.yaml
 F:	Documentation/devicetree/bindings/mailbox/apple,mailbox.yaml
+F:	Documentation/devicetree/bindings/mailbox/apple,t8112-dockchannel.yaml
 F:	Documentation/devicetree/bindings/mfd/apple,smc.yaml
 F:	Documentation/devicetree/bindings/net/bluetooth/brcm,bcm4377-bluetooth.yaml
 F:	Documentation/devicetree/bindings/nvme/apple,nvme-ans.yaml

-- 
2.56.0


