Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046696;
	b=WtBzu11NCjb6MEkNMQFF5+MSovVbr0IiuUpt4uvNef7BF2Tj6YVlpck2eorOG4b/8KVj
	 T1Q5xJ97AWR0qbTp+3o3RRrdsqkVA5bVj/URmka2Dq8OXGZ5jWwFHM1mBsU8mrz4Y5oJ7
	 AioEYgnhCC/Z1tJ9Bnn0Hpey3WMUkZjEPI8kOYPRDJgoE6M3YRSHhmlJnQ211UYwVLe7o
	 GjzvcA1wIP40KXuXeCRfBM3FYhr9b/VxMsr5fUCMaTxrFGXHEkMvpYtMdx4+w4qg/s38O
	 RxMdifkbWGNwzkTnk1LfIp28F2VxzmmoHfP9mtqjtIhEpGvgFR5Nd7UIZDIDMnf7R+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=eZtp8s1M5/Jj1ZiTxO7emc6J2pHKT5BA6turiedj7dl5WW8UloXp1hSM9pu3ZRT+Hk2B
	 40EZzqDlMoF/rn+pyNAqWBLajIQEM4hgOA53EcuZExjhmH0k8Zel8KWIWn7dvtkOkjP64
	 MBbUY40FYRvUV6WpQx89CWkGJkN1eoeSbe9kobJasIfTZn3ZIpO1bSNBBV7ciwKBZN32o
	 mtcprKsmyrmLVAtOyZmo+dRrbn6P/ARBBjaHOw5IScVaCbp9843yV0krdicYXteIwwmT8
	 NQsCe1H8ICdzH4X8o+r52g094QNnBXoo41+6qxO9jMmCpJB9drAGkjiy75/fEJ5084g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6871D606A6BF
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 03:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6871D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so14960445e9.3
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 19:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046695; x=1797651495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=CcRdu7Nb6uHCrIZxLRTTLGiFDFtWS1h84i6x31zVw+ORdk38V7vNFHT34IQ+vuw3pm
         KhOedWkZs+LYSmx+k3J8RGI5rYL8YqWukDzyYtoRsIB4fTbLHRdthCdT6dwLNfveW2Bl
         1xfFQWpc+aRDoA5XyDobsAbur/BCzvkOdBybvmBrNfzPA9VKXXOSEJkxsb1bcNvsT+ep
         Eca15Y4u9MDtFw+A2ZQtbt/5zcCvhDEoGU7w2I0a9Mt4kUfSw062lYmsmaIsebrCBECW
         arlaNW0vENcCjR/Wm0adPPDnPVg+sZ1eOKuEDiz59LUtL/hqnIINrmhCPoJHWzzDisMX
         9MMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046695; x=1797651495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=1H6EmT4mbJF1t4ecTBnGtGkqcDxxMkFGtZqxmxVubj3cC7qNQNX3yfbmaCbxmnnSAo
         WXFv4xXxVt6h3IBRKbG8X3ss0diz0xsv1vFA3Fdup10GWmlMc/C6Vn4OlwAENFBWxZO4
         5UHQSr7KjicqhDdC8xiWHTU+jo1Oyeg3+ySbuO6NGKOu/hN/AUiUUSaO1mgRK2JnosCj
         fOYS0SanGIJoVltWFXvZ9pcMXoElY3OnenttEz1Mv/v7hUkoKVAoI1Sy0UI1Q9HduiAu
         w/wwPKL6huH47wAWTDC89bz98bCKxXJdH3iJRXBtKpZ3JN0MbQjzKlzVSPh4/h9zb3Iu
         gs7g==
X-Forwarded-Encrypted: i=1; AL+hErHGc+DDbF4WXj8CHYW/8kqlXmMfgdc2gUXHZdNOb05ACQ0T9DNZS1gic1zNWaREqEHNz169R1byrw9/Jg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9jaoxEaMkCG7FixAdepS+oxVL+OJcSr5ssP1i4k91YcLIZi1jB
	t+qaRsfmZRlDgP9z6QWIgAAp6kLHGFYEZh6OMffBBaZ5GqyUXT5XVR/i
X-Gm-Gg: AZFdTZdpr+pPtp75QLMc9Dh7SP2qMJZy3JvmOSIM4u2IwftA58BBC8Xha4DiUpfN3A7
	fC3vpl0tC34qbHeRw6RmPrbZnpik1RKaOkfRPnFs6lS9CWl4kFG6yriPcOKHGroE3a2qtEIJUsJ
	fMQO9E8KjS+ovKN1EsU9gNF8/S7XJ2ZAiauA6sDb1C4Q4RqxvHxdgIwPCahLl1nsYSoAwrYKlZf
	H33B8ffL/3C9aTMFsIYfUNBdCo/SoIwuKQ/D/YlFL6iCB0nmFyAFKAjWxyqkJwE3CWAHzlHVWo2
	7NVGLjFTQSC8Ntj2LY2oKPOAeTsPEjwtjlwyM6NEJCDSyBui6n19qVOGaOwojjpBKyzEzrEnjW+
	09bk+iHALHoDgrvMJ1kwt0ij0SIBxVwqbNWSuXKBttiAkeCxl62kjGkI2X8dBN/A5qxImn73lOu
	PyVyMP63SJX+9VrwxjBYwJIGvlZHxcdyGF1PE76btMuEr6rTWkKd0pq7fGS2Giz5e3ndbWyFBI/
	gG1Wc2i7DdFz/OhYuMO3W6gbvzS5ehCVozqaN4UfwiYcys8ov1RZA+cKNbO7uysEASGLAlF0M6C
	qYDeduY9JksCXXPp9ur9zUkxq3iIzkhF8iW9rkneUZxTzF4uLmXjIaIJVgN4viw4FXG/gN0AEC2
	H1R78dcmTPuaE+3gO9r1yyzbFTw==
X-Received: by 2002:a05:600c:a110:b0:4bc:1aec:986d with SMTP id 5b1f17b1804b1-4bc27a0d90amr83605535e9.7.1797046694826;
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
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
Subject: [PATCH v7 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Sat, 12 Dec 2026 04:38:05 +0100
Message-Id: <20261212033807.32422-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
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

