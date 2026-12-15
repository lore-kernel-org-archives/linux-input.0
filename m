Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308858;
	b=J+BT+/rSUfqgnEUrHMfSwAaAoNmmFxCLWSC62o4m4S5TohAl8IGp22N4g/suSQRl8qeG
	 Vp0SXCFzn9y4Fi72RzTFMR/PVkSHhAKQDQgvQs2U1o34GaYO7tpZ3OsPGEkjZGj6p69s9
	 uXslDNB7iMcdMGakhCBUJtFrN8WpQhgvm5dvF2qi3QLwvkMyxvseamsp+xs5/bdBB25MB
	 Syw1ZM9JmourAM4WVTaPB+jaL04YMx1uKfivPkBu9wjbQL2+We7W3uOqcoVUmhcQglcrx
	 pTaMRAxWFgoBYNWIy+1lezXy/uWZUGLA1Fr8n7cYas+JOBi5MKce14/sb+vlTelfhJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=iTk8hmI+PSYLM2aQk576S5+y2pl91gySIVv7ANhzxDDof/LZW/2IPimTo4BUeHLwU7RB
	 22N0nOlRqmMYxfAJ2eeloVnEMlybKBIBK1tK5/6iyHFC+LvoKVn9g7aDGKS06lOrSd7SJ
	 J+KxlRxySycbHXU2nx34J6Cpr+E8aoPmc/TSzuM+kyX+DuzebVKc7+sCyrC9xbIlgJvzo
	 USAXY+IDDiUpXy/QFLAlrectfDt7Y6nJ//lfFRHbVJQXgp86Y3FiyMSUf2hBRXRoUZl+z
	 ZzYoH24K/SAc3W8/YH91K/h/4DVhjhuPkbNNg/XB/UwOiaRl/T/P/9gyWmr+JGUygFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B46606A337
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 04:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B46606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0zMNJfaE
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso2439425e9.0
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 20:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797308856; x=1797913656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=0zMNJfaEAXc5C0F/TXIo/IY4gbZjDZ0o7FVMpDyhGzqMT36C18cpFHoGGc35ZwxjWh
         ZN+cm3TzVeu1VO5iPg0pFvVs6DFcjUM02fDI9H7j27h0aYXdOMewWfwSZFOn6XKj22nb
         OX/7SMH8QtTp+HPwTEhzgLwlXoUNHkpyt+aim/8gHa8IwEv88MADQi8KSd8ej8fcttzu
         E5pYG/jCkv1ZgGwZazhgLEQYHcxiOwp8a1ql333jJSBtvNTdf/pprXk42CBb/UBTOdfz
         52UprSNWIGtaXDCJsEMZPA61jPZ69m+k6rDvJTTf++WRplk93t0NE8sbj41ncs53Tc8E
         HoZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797308856; x=1797913656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=xUxu0NDojifSTfXgEUkFidJC/a3xTYKR+IhCa3iPr+jCgC2wWGo04WF+Xqk4Ggb1UV
         kf2TAv1wKZzK0rmGR4Zr0vIIRd6K6bG/IqEtokuJOITPNQA+h1IUuAVjBOWO/w2hq2kH
         w+I8ZMgkLImqquC/rl/HbbdN6MxBXCoHRnBH1drkU2x5lDahYaptJTf2FR3uGfVJSCu7
         PA3qpvoRovg0iwURkO4BStiiKc+4XrM3Wv3mwJ3CmYqp7i9mxCFbyoK8i+zLcLm3BC42
         GcHtuG0dotjL238JIlCUjaljq4Lx6YoVXx+k4iTMvULQGvG6w6lZWCV/UJwSb6JXiEl2
         TaeA==
X-Forwarded-Encrypted: i=1; AL+hErHAejHX6Fwdh25dlOeGCnpuGIIQzZ33d0yBAPzNSrMzVM3OD2db/xh9E+2fyzni72TW7AUITPdiyViq7A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+YEc7LJwBhdYM3theZQrnbJIFS+VpKjDo9tsyUu1tAC2ZJt2FP
	95Tay2CQEbkRdbGFMELmsMBVxkUuymJaTrs+AL2/+biLSGCN/68aFfei
X-Gm-Gg: AZFdTZciNZSB9G3/t/JQxvHQh1oun+iGNe99sIZkGqVuH5BlgyMjz0msCQ4QWeTL5PX
	P2C2kM8fYh4G/+f/88DgKpet8uy9BEJfTCuyqSVx4dETJY4WsTD7c844yGVg+hlgQsTT+lrgNke
	lg4pbVpQ/80PrOuP12WnBTuc0dpo6nBmUMbY99Dz1O2ViWiYtJpWYw7GgI51OKxTxtU2jXh7USS
	FznTylckWh0GshsHsPkvO5vlvDqjp7hOL6TsMDGRRIm/2pKKv9ahA2Nw5dwR8yc/elgcfP0MPac
	r7+k7IWujLl59oL8vnyjrsJ2fXP7jNvFu2u6Aop8J19DcguiCO6wKI0huITJA4PrjWnv7/r2wqH
	DJCi1m5zwzMJ7MLJES8eDrAzQmHPa14kV+meve8WGcXWTiek2MVrSsl8TNLhMf1OxqFufQlalah
	I52EkiigMdaghf2g+Frz2nYOAiBLI5h06NEt7Y5q2I8o7mZHuH79p5aDPgD6w3s3IklAf8i5yFW
	/5qgHYGo1pvtA2bMFeyDCJrwxzTvHAFHZb5VS4VcLxsMfhorbDrLnRVzNwwrXrMhtUYPdxNssLo
	KSXtbEbHhbp1AQExV1e/1SHEPdee1hywqagwvkQqR5hqW1g8iS8uZAGPTwpgug60k2LqU8bFk0R
	pdx3u8AFGPED+ggMjFFO+Sj4=
X-Received: by 2002:a05:600c:3e0f:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bd8c2eea07mr12285065e9.18.1797308855541;
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-89-96.pool.digikabel.hu. [89.148.89.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9636ce9cbsm644756f8f.11.2026.12.14.20.27.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:27:35 -0800 (PST)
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
Subject: [PATCH v8 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Tue, 15 Dec 2026 05:27:24 +0100
Message-Id: <20261215042726.73674-5-rofikcoga@gmail.com>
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

Document the LG SW42902 I2C touchscreen controller, including
its interrupt, reset GPIO, power supplies, and panel touch properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
new file mode 100644
index 0000000000000..e8ef2d325635d
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/lg,sw42902.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW42902 Touchscreen Controller
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The LG SW42902 is an I2C capacitive touchscreen controller used on the
+  LG V60 (timelm).
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: lg,sw42902
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low hardware reset
+
+  vcl-supply:
+    description: 3.3 V power supply
+
+  vdd-supply:
+    description: 1.8 V power supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - vcl-supply
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "lg,sw42902";
+            reg = <0x48>;
+
+            interrupts-extended = <&tlmm 39 IRQ_TYPE_LEVEL_LOW>;
+
+            reset-gpios = <&tlmm 38 GPIO_ACTIVE_LOW>;
+            vcl-supply = <&reg_ts_vcl>;
+            vdd-supply = <&reg_ts_vdd>;
+
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2460>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a7dbaca40de64..b64e3ab9f81e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,12 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW42902 TOUCHSCREEN DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
+
 LG SW43103 PANEL DRIVER
 M:	Abdur Rofik <rofikcoga@gmail.com>
 S:	Maintained
-- 
2.39.5

