Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355751;
	b=NS64xaa7d82aJ5jxRENFGtO86Jp0fMcBmsujpmwmGpCTgSLldEO0C9ZAdC+1Dqrsh+jg
	 bnKxsOoaY5XalQ7hmrITeWE5sxTKyDLWe8Y6fe6+JTPaQ8JUzOerAr2b7IfLliW4tK6I0
	 iFg5akshY3T50rYhTm4yr6U6UpZ9nK+h+UsuwNs2AOc1r0ia3COOoU0/jeknMnvOoCdlC
	 oJZwiqogtrQT2FhVS/HGB9OwekSc+2zH+FPkVAXhzq/ZhKZyIqoCYUTO1n0a5v5em0Nhh
	 wcoNV0tanMR41gbEO/UV5H6gmBcYhe881LC3JymhQ2ShtmmMT5MibwuvwgAX/ou5MoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=MdMV8T9h2hnhrT34zoQhcgd+0xch44xaaQ7apoyANRixw6b/B2bhW7kfNUhbRhZiQNtu
	 WUzjKumGVl0lxbck7frwKNKaLewdJG4MyDcqWZVkM7LiGoqMrZnfsumixnHzje3IWDMif
	 aQVQ96NhjXt4N35/DVjIg5elGXd0AXorqK7Ru++lVnaCH25jSkybjrSTwU0jVK9xWLm1W
	 VIpOLluvdCMUMHFUiYV3X1i/8N6FPO2A1A+ghoUMwzuQuxvTzpwhsXcKIF85wnpyY77Rq
	 AqAsJHfc7ssotkU/p3RZbAo0FsIkoKcnqkoToZ59AZlPqIBifbSh0+IvHpyLAHRRM7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ED4606A687
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 07:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2ED4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lch004ES
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso30904105e9.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355749; x=1798960549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=lch004ESHOk1IRZHRgEpX+CME1y0aGz91k5Se6soph+sGTtmzRVvLU1B6Gdatk24KN
         SP1DKC79oQVaoJBZWc7WePe+lUmNC9jEgyG4Amw1PzlXZPm7BJeUAedEG8Rn+zKLCPf8
         +ndogKsRkdUiKtdK/GCO+MRDI9Kjb0haTht4+9pQPz48UQH+SiCJPB/Ebx1VzpybNb9e
         153EidGttL9KStdnkBXLbDgZxU5hRki047diSa7Mzoi1PtOA3rxnjAJQvw/d2bYmR/eC
         tcK6yZzs1DY+y6AsgM7Vd8P7w+rV5/jpgtKFYvVrgYqnyUgjreYJvcRapTlF/NRz8s2C
         iYSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355749; x=1798960549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=euLgr9Nb79neB3VK0POtYiES0E87q6Kdyhlt2SV2BLP0LlFq0LyZeKq8z2vIdmQCUp
         N6AaRaWzZmQzpakHH9tT48MUxRGqkTdMeyTpCV/en3uUH+GfDBkkOULirJU6fTvsbJ/7
         cp+6go55WCMJq4lLQZgm14VUkc1ZJmto8kWH9yEOa2U91kWu+Q0fZd/0/KgJGiCYznE7
         19fzF3JmdoITle7LOmX0+EWJqq17nw2oo6UmnUZbsrOreqwqRrYqlRU0+7JQzS7+KiwN
         bcSBcmvs0DZpMNJzi4GoZkBAM3qiJ20UDjOARFhCBfwUU6csvaDV5JwO9VFSrrpLo+LF
         SRIA==
X-Forwarded-Encrypted: i=1; AL+hErE8wrYRpidopnXRDBX6ogEcEzOHC94mPEvIPy+D0bkfGgI97dJc5edr2XIw/pogSv/RDwrzOAqz73AxsA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+BAwikr2zw6MBG9askgxTEd9kMXWZgg+UtTG/l7sq9Nvk9hms
	vJX2hc4kX8SbyQhohoQ0AM9osTOuXnzSqKUqM1Mg/OShAt0RVZAr+tas
X-Gm-Gg: AZFdTZcUskBBrDaxt11BLfD0to4Y4bLxdOSofRXAxhpH10BqNhsqn7s0QJrx39GZTpP
	yBursQo6Fho1VGndL4vzl1fgsouMjP+SWEWspPRXmF0U6KPHxKMKlaruHVMteXE0ACRrghjp9mH
	0sXDoqTnaB2TFtPfhuDXptfpHRuZg+yz+z+sDnERBnUXAIhlBDVKsTlIIsor2zvz+h0XuYYU/1C
	iG8YPIkz3+UMnAHtzqhXOuqz7ApgOnLB0QikHsmsoKL8pVE0fthCjR7DzqDq+qtjXm/RzYAUHLp
	s2qW5bgjWAS9lmcOrnZWbmMciwINNM517ciJP0sTE9mYJPZcvvWdePu+gAVKH5uJbFwOTg9gTOV
	ZfyER8IgR3Yb0spVULpxBQ5JXifkGcc7secrmi8py4Dg599I/pq5tI4ELFxPZ621DOlKh6pygHu
	2irIMZ21t5pPikYGj4l4TnvEO6VOcsqxFLVpSuwPDtvMXox7Fm7VfJGmbdtgpZAYKyM2JIDTk7m
	UzEEt1BTQiX8fa4aGnjJ/HZ7UyKevAwfuwpXjrgu5/YzzwalBk8jJuwWrSc/kK0WxIU//89+K70
	JSPd3WgNbOwlQFcT/ZB2X6k1vN+MTA+6/8nmZfCQro46E1xDot2DQOLJYX4B4uFt/UBn5nUo7GN
	EFGUysc0i6ReLkCq+plg3igpds+r6iNi0Fbh/SmtIofpU
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr267157965e9.34.1798355749130;
        Sat, 26 Dec 2026 23:15:49 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:48 -0800 (PST)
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
Subject: [PATCH v10 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 08:15:39 +0100
Message-Id: <20261227071544.11513-3-rofikcoga@gmail.com>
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

