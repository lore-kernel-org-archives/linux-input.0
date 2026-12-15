Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308854;
	b=LPYj0jZVHZ14Y/LvqYqdK3csjqt4tyiU/KSxahsMLEAbBu6PMfXwkQB1kje3PMLwx9eO
	 1OxVU9nPWlOMyb+kaBep1vAL7gvJyAJw/40fzQlFlE2jvFFnCLgcQ/WJB15yK+GKln3JP
	 WgEhDLunt971rHUT6PlIJTb1MeRVsr4oR7MbXPLxT7NdDxxw3WoX2dpukNbmcRzC+4cpp
	 KSXjXKOggHDavIlvjLULWs4CvExl20sqOa77RZLK/Q04G/00e1Xtakdkga3BhhZLMcAhf
	 QIhe3VWIqud3kH+HqKqhCULMc+wuwy8YgCjgM8NRb85mizuw2+QHF7engFof1947mAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=gaRbKUhV0RNcRITliAHMHF+Cozf0lrR2ZB5zVIwhRSRxoPQooE/gqstO1Cd6wz+RY+JJ
	 1hXZqen8A5G3JXde2eESUEUolUPCwQnFo3mOfo09tWE5wCujZh2bT06XsNhdftHU5sMuV
	 kiCKhFB4BHmEA9vbjN5KWX4jZ2mFCbDe0DFg12oGeZssPkSlmkRUJUzfZQ9ik3Vje/qw+
	 XkgpXppJJLtFVajewk372sQ0PrF1mBJ163K5toDlfwZUNaSXEC2RK45ybyi9E42Zsh8LI
	 xqfK6odOcxd0e7AFAkk6DC0Y85ebqc1XpZ6vxd0Yn26g+ltD5ZThvKIvd/kKZEbXp9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B27C606A689
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 04:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B27C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POfd4XRk
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so225390f8f.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 20:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308853; x=1797913653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=POfd4XRkLKCvl/KQiInrOMfoauJjfdQc6RcKyMhxboNu2wWavvkTsxrC1pSeaC5PsI
         s8w6OtY1WjI+8j4soAyAnaMoOnHVo/v3pNogTirvxEAHhI6KmSZND2ZRY7HBjNsK15Ht
         Jq/YYm4aeI821Xeh04syvV38BQlM40MKppuacCUqjs2k2VOd5oBjTQu6XuaBnB1pzTF+
         VAJDBZasd7b59Eoi7X9/Cr8S8RowhEtgi4a82weeil7PW7vV107c+cCZJiQtapKZwuYB
         yrH6/GoIXtPva/lfddLT8/RFq7Mh/9/FMXDYN68asDeJl9q0wjBRVgBOatXvDmSAkL3T
         m2KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308853; x=1797913653;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=22jnBYMCZzW7VZvVZ1Cs7E19CAa09vCO9DHJWSs/kDAizMEUDSW3hcRX9dxga9ofvF
         fFPOlIe+aWY25UD19/Z6RPqwZWP+bvBhLdbhF5uggjvcQo2bAM3SJkWZfFZTP3Bv7DfE
         fLwN4noF96BDQD68U+PG+vYCPylj+u73G2DCDeNeOj/BL/PWdQ396dMVkH4KOMBItQPg
         Y+dpOBlFD5ZtJyS2lE/FquzA5vWAjRKOES/tTNegz3toZhGYZ6FJgYB5gQnfenRIly5G
         zI7DlF0wUynQ4JxlFCCTztkWsM2KAPaPGqH5v5hJWuReiSvFHxqsVjD6Hljhdgl9Mw5R
         E0ww==
X-Forwarded-Encrypted: i=1; AL+hErGLNpeMDBo1ERY3iC6rOho5G4DHqu3kswDfqQaWZ8hgyoUkJ8vptlPtTVEFobspq7G1k7mviINQp1JBBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGaoVSUbcQzXpH1EtwFnycxi6XRZp6HFivkshrsTlTPamFhh/98
	PiqQsFg7QB9FJi+MH4evQPFI9gLt3rWj6VQCgjaxaTweSpAVn86H9vwfnl/5LtRmpso=
X-Gm-Gg: AZFdTZe7tacXwhVQV4mD8ocgBJTCHXOxrcTanTUQtR1N1F9a/stGiiKf6z5SKr64wSq
	qWZ1kUYBUDb1mq8P3MwnHwguJg7tVynHYQIeZj3EpBQVckbRXCtxrb/SPxBjuGTx1sXTpNNSpqs
	vXddkyv8iPVdKH8bBASxRoozwF7DpzoMgFhquA4bpeyZBnqOhAoZWrR8AX4L2zsFmVx9grYUWww
	ohj2yRoX3ON4sU4FPli5td8Uoy3WQM44PPq8c7Xy+U6TiO4jpDsR0fZr8RzUggSSP/yxMHuMoWm
	zUUm+tTOSBOJ2ca3zj4VC79mCRaZ8BvVo0dFDbiCFkcfIG8siYRmSgGL0bXYrIsxZ8WTGkLARCV
	TxWdJhZHU4+mBxaT0w+OdFwkD+IZAQv9SuwoqZ4pSxaTfRlKGLbwIsLJehE3Mu4Uv7TVqDfc+34
	cU2an3v/MuEEF12vG+e2FAWi6M51UUp+SXOXnCo6cCoa3Mt8MdU2QAnXIIJg/TI3Eo3xDmKl0LE
	cYlipKOIDBpx5xcdp/wqNm7+eG/Lv6QIIF79kv1nE4Mysb3XS4jCynsN+TCtl1x7l0f6uR9BGt7
	jrSDe/1PPHBEsxdKq9X3KAyVAYdKB9s3sMSCtDk7+YlUMnBAA6xKVP7sIaCTGkyFm0WaWOzlCW1
	4WzXIceMHSpI4NygOnhHPpP8=
X-Received: by 2002:a05:6000:2992:10b0:4cd:b144:5cfc with SMTP id ffacd0b85a97d-4e559d473admr10344768f8f.33.1797308852542;
        Mon, 14 Dec 2026 20:27:32 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:31 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v8 2/6] dt-bindings: display: panel: add LG SW43103
Date: Tue, 15 Dec 2026 05:27:22 +0100
Message-Id: <20261215042726.73674-3-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215042726.73674-1-rofikcoga@gmail.com>
References: <20261215042726.73674-1-rofikcoga@gmail.com>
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

Document the SW43103 FHD+ AMOLED panel used by the LG V60. The panel
uses DSI command mode with DSC and DCS backlight control.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../bindings/display/panel/lg,sw43103.yaml    | 67 +++++++++++++++++++
 MAINTAINERS                                   |  5 ++
 2 files changed, 72 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
new file mode 100644
index 0000000000000..971547c48bd6f
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/lg,sw43103.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW43103 1080x2460 DSI cmd mode panel
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The SW43103 is a 1080x2460 command-mode AMOLED panel used by LG V60 (timelm).
+  It uses Display Stream Compression (DSC) over a 4-lane MIPI DSI interface.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: lg,sw43103
+
+  reg:
+    maxItems: 1
+
+  port: true
+  vddi-supply: true
+  vpnl-supply: true
+  reset-gpios: true
+  enable-gpios: true
+
+required:
+  - compatible
+  - reg
+  - vddi-supply
+  - vpnl-supply
+  - reset-gpios
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "lg,sw43103";
+            reg = <0>;
+
+            vddi-supply = <&vreg_l14a_1p8>;
+            vpnl-supply = <&vreg_l11c_3p0>;
+
+            reset-gpios = <&tlmm 75 GPIO_ACTIVE_LOW>;
+            enable-gpios = <&pm8150l_gpios 4 GPIO_ACTIVE_HIGH>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&mdss_dsi0_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..3b8ba73aa2bca 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,11 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW43103 PANEL DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/lg,sw43103.yaml
+
 LG2160 MEDIA DRIVER
 M:	Michael Krufky <mkrufky@linuxtv.org>
 L:	linux-media@vger.kernel.org
-- 
2.39.5

