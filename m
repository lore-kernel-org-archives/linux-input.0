Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355753;
	b=2hb1CW5pFj8si/HU3YFtqdpvj1Ys2xGvFt79SDj8YnuMpL5JrR5ro/nQ4wFy8tMmL6nD
	 7siF1T+f9Q6ydw7V9RN/b7ZV94NWNg9W294cDllm4AruL6GFYno3zgClHaBqoeUH0xaMs
	 xOWEb00TAI13nuWRhbaLTMsh7V8JVz/cynlr/BQQdiqasWAoeX8DAq7T2eeRKSiIoMKvD
	 /gpsVqzcS48sxz9JG9grYPDgxvXhA31pKXkUaBwNAllCkYnPTonvpwLpjD7CNRlPNWcq7
	 CKtZmiSePoZj10WlZm+LKd5PbnKyjG2S6XSipBHEIOsrhVesuRziUu0YUFN5jfL8Vqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=xa2vv4eXH3/3atRv0b0Uc257YKye7k6aZO2DqIvdMhDxoyn4pEvK4ClumOxxqjJw8EHk
	 CKOZMlX2/vC/3iMwgItakcna0FhwVMgaTIfOsjXFeJAh3hyLT1y0gF5H7SDWV4JYzeqq8
	 AtBsBtDPnT0oCmUkfFxOBYGNkLkfUBkJCavNK+D4JJOIp6Uxq6slLo/ykFqJv3BFJmYpJ
	 LIASnwCvk8lAd+sERcXUELuRw24WWSLU82F5H0R1gKZMjXNQzU25S/DuyJX/gIZQp3guu
	 KhBuX7XhdRNGAe/j7t9i+kOQz5z+qcMF6PrrPsZC/b1f16G96qdaJoDskAxRVKALVEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A62D606A682
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 07:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A62D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso34558545e9.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355752; x=1798960552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=cXcngflureHr7/4eVrzY1iohXg+ysFq/+nX8sG3blAoc0npOQQNyzSZk/YrltqlphS
         9agfGu3XNh0uOmUY6WRk4dP0DiAmKjpXlL/JTLrsyg1Oeyx9x8xdk72DaFbTQcWXm48t
         F44mJqWV6bWr2jS3lLjsTts1s7AAhs31/kfM2ewhk8URhOvfnDasjb3M7vbJooJ1tt2A
         iM5nu54k8sZZlUaihO2oIKtFTskYbK1+Sd8S5+DhH8Q+fX7z53NHqUoUGgjsBB8Pfpc+
         PkEK+XI1PXYFW+9/KGk77uGFU21uBl1va9P19mUINIAaRjKUpd5c/TtXzeV3vUT/lD+E
         is/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355752; x=1798960552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=LX8hGs+FSeB4g4Yv82ckMQhEsH+tcrH8NlfZv9B43Fi9LtE9V8C+rOPaytSAxZdpDK
         +h3Eu5K2Wh5ZBLz5INvuhXwlVnLJ4VwU7+lP3mZBxYcaDjPu21CL1YTbSrPVb9jFQASj
         7xsff4MnPHtydLH8mbWPmySof07bF6H3yHUUCbgAn7242xwHXOxrnNe9kt88lso0YglP
         unOG4XYX0nK+sMgzNHco+2V9/fm5+/eriABaHZMTLgNSmPBmz1xi+j9Yq0IrI3LZuQ2G
         PpMcEdb7Llkw9KAwSsrJvbe02yS9ujBBjl/oW/vFPwitmhP4WuDithkHmuW2QlXNQslm
         rA6A==
X-Forwarded-Encrypted: i=1; AL+hErE5elEkpjyVZgR6P4TysNI8p5d4NfG6O8SF5n/J4Lpu8jX2mUdkK2bRGv8+QCDiqFAoQCwM06GKrsxq1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhexWyawZguPabY4tYomrDwRCKl5AHmB4C10vxfkjzuYjopvyX
	ocoyuy/ANNYW2imCvwmdoIvZ4OuxNu+q2mb3cVCYi96kE3tLSZU2mfqe
X-Gm-Gg: AZFdTZetTou+lWUxFXclH6S7hKvKa7XbWOAe3+D7qo8Li3uEy4QTFlIzgMciGwq1FBy
	OYN60gkyI5SdL+kcg3Owiws/HvBD10Dq+7vygP7WM+2bRpxigmU1lq6AhcAIArsnubg3C7V5I8W
	7bQBpTEpaGok//xvW7RKh5VBt9GXOOFHhHdqr9SwAIMPImFg2Te4VlvHNovf5GVseSZnc6ipEKx
	qeIOOeLG8Ivwc1UJe+xtm5g4/2rncffJTLC1vd++NTSm5AYJD2n40gfDFI9OJlvadzMR8tvTrXR
	4Glpq5jIgpcOwWfW2Vbc09Thuv+zvOM09qAP4o8KIOJOvUpd9qlpxkkM5h/QVHEFQIvlhSgbbtI
	pL/rgPRqTO7g7XHqPvS4m2lkWzGzPNIlKSEYNvlEi/E7xuV3mUiF0QZN/jsxSuuvKtSVaAKJF3B
	GDapkaOzAL/rvzeiIrMYMG8qf+tsKmyLXg7cd/i1IO10iyBGEQ5TSmqe3qKLgjYN1dufGD82d1z
	Dn4S0dRe8Z4Jdw4oYFSSjyV93TyGqjod2eZKNPynk3KoqOeBv4wSVSQabAXzPhGJeE5LTUPAHRV
	QWbYOsjHSOvsdBQK8o/vIr0N8KcEObmyoI2iu38SxoSOiKJCuRk2ij0nD5+gs20+PJ5Z7p+YvY5
	mr84Fd2jppfyyjYWUuyiOc9+APhM4jYYs8WQvK+xg85YR
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr250668785e9.4.1798355751758;
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 08:15:41 +0100
Message-Id: <20261227071544.11513-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

