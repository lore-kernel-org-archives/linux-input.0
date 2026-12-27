Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346793;
	b=q/GaxFa5tRnOqqgqNnJj03hEf2oqQG/xq+GgarJfSc0Pw++gJR9O/YFlM52hhXftGiRd
	 rvE7znsJ/NTS7MLf6z0RccgyQMuTA7AlcEZHri+W+R3oQVKRDk/aRMatUxztFX5RbHriV
	 WaTrvoiUxTzX+KpRxGp/EENps84E6xBWx2zmgyg7yv4fKpDXOxCB5mKMfFyEDL5yQRGmx
	 I3zTSw2fDWywsG+CslcIrqQISkucgvKUAkIN69Yphv1wNrLjx/CJaaER4z1r0b2sOZgOw
	 yWhnGb3kWtkxTPNz8alUiLOluihRz5ZeUlQqO5wU49/Ht2oSVHmQqRg120njHVylbQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=Z3DMBkPNeFiXT5kj7zCPYyWotEyI2fVcKS8+9UqLjn7a5I0O818PsdsOm61IODsEX8xi
	 AytKGDaaBVUNH3HhxZhJElPy8rLK+aF2X6oCdi8BFu8NDvMgr1AV0feTJ0CbQhRgBEGiQ
	 7IcThbwBUTX3nm85E3JtLc25inI4TVD7KAlCZCAihxSeJ+DErT0qu6Y4Z1JImLup/+BSK
	 D5PR6cF75d+nn4r6UY1FORbs9BvfZm+/HY+O9NVpSfjJUYs2XGJNg/oGM/GmPc56LJkqH
	 a2iylqgs+19/bk3UFX2M41BAobePVZXRZ1zuYhVKs80bZr2/YC8how1uLciho8ZLDZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB92606A695
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 04:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB92606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f16819c856so136275f8f.1
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 20:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346790; x=1798951590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=t7fBGRv8sUjdJMXCxe3R7KYbQauVpviY+EUjPDF2saZa7CzmS/TFCYV7icacyUh+La
         FAz/n4szMm4Wy5+m/MnCSoI5glUYkXFXLqOeEkbLe6LtUdDN2/+EyxO6Lem05KOE/SYD
         LQhxKkDWe7lBf6rO/Mwndfz32v608PW3fxHfMUBaTfMrE1kIuUxt6V2SHRWx6j7joPYm
         6+UCdDp2B7vy7Yo9STP2vz0qV9fNeWKeYg2j8+TV8DO7tGlMt69TzkxYhfNMJlzGXMtt
         XbvAChyZ/Xh6Tg77y1VpBKK8YfEzL4hKcXsXzjNSisL+pXwhU7v284ZhgWAzqmHniIkO
         3YsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346790; x=1798951590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=mNgkFEzKUvBYOZsatplPHjh9kS+c6M5/yfcGunpixft6Hbc0Dz3coyBCUUDbTeb9Hc
         lrYOc4fnZ6bsnuDzOUrUTDH/mgvOH4lYgPT897wzPixTzhiXZaOaNv+0DsY9oCYkCeew
         nN44KPtsEcthvwSq9FtIbyB7cCX979ZreFYRm+x4jF0I5ou/P7iMhz6ozTGT+4BNBBPP
         YYVYhK2MiVf+7w5lztVN/I5n+hZAay1xVBpxobPgEr7b1gIMXolNIc8SJ3W6MgALJXgO
         72eCon1vDjMVPhHDXAcR7ptuqvG1Q75FzLCafe83r7c/tbT2Roc5/uhqbkV0FsNP7TkQ
         3STg==
X-Forwarded-Encrypted: i=1; AL+hErG0N8fhNETysA8wEf9ZZFWa2rOqQJDR4iamewDuKcUi6A63QDE5a4QqSj0snKVeNJU2ZkRjQgvqIVTwWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEW7sl59MBgZvejwlrkKsTihiNbypaw5MqhfdYoyGaQBzF8aN9l
	Oo0nOHzt64cihMEVRLAVAHaqu+SIY+poTEHc0rWKjdnIlpT7lvXVG99+
X-Gm-Gg: AZFdTZfjn/Ggb6BsWrxf6Db8drJ+RKJFPaZTD3IaehxtXdZQpvaPCZG2wPkK8nMRXNf
	pT0EoAn1aExRySvjRGGG6Z7FVeu+9awiUmP8YqlDU2ojVrlqpen2J/16fuDz50gCVQCr1JqDro3
	NGhDYVsJBYIyg/oV6a/t3YJU5BzNnVV02s6Q3aoocxXP42eHTw/yHAnGSU4twLlyxTOQfhevr7p
	0Rgtq1hSCi8mT/h0WSp2ii483PLCGhgPHHzi54yJWQjtN0MerikzlnQC4oC6ECDC7TiyQ75qMWN
	D451p4J7oo8ex4LoTt3RQv2NTwssCsm9o5hY2+MREYgt46AuJu82O2QTgyWpe91CvQ4REDi7bou
	47hARI+AzZsdBikZcwgtZMsQ65lmeqZ0LGyne78xUzbbZUTEADXDO2FWioqeSSDO3TJd4nnuiTT
	L2f8VZDpC71QZvq+zY80QvV6+oOUyuUqX/V0r4zeUZyQSlf7jebWn/mmL18Va/rRdscaf/tJipH
	Ug4vR6ThHw5lzWr8jm4HpMCRifa6BtwdSBnd0I9zkLa6JS29KSu/Euwv/eQlvhsS4KVthljpK2a
	j7aFMf27jCtUVGdsYBl5Z9gc1KJLSQYaZpY7O3KpRgckKj5on0tYkf+lC6Dz41y1/pCWGuLikTj
	y41vjF4XLjXJRFzqdX8FeM5jvqsW/lXF4SLFxXimlh18Rb8Q1KHk7IJA1sA+iMv4ilw==
X-Received: by 2002:a05:6000:220c:b0:4f1:5fa2:f8f6 with SMTP id ffacd0b85a97d-4f15fa2f9cdmr7636942f8f.19.1798346790367;
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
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
Subject: [PATCH v9 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 05:46:20 +0100
Message-Id: <20261227044623.20952-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

