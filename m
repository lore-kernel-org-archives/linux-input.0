Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871416;
	b=ondgPD00blS4p0lZw0fZT4NcMAYTej+3ewjQv1HXquhYO/4ea/PMHCKGig3lwggk4L/x
	 Ena7tyKMhvYzPnVfeNtyXDoPlIsuwmyuM+CXZaRsv5ImD25kUYZUE2/1CdTeJamvALbJg
	 14YAXX4MN8DSdcmS650qU45uuCxThLbd0Rlu+AqnJ6bXaqJTytjVdi1Q1V+tu1VGppfjv
	 3/ioAC0GDgk8bIYSZh1aFA+b4FnXV+HgPw7SVhVgZTPUVWbjeFrjpj0ucNdFjQhrksRvk
	 vLCPZVf+cLwd9BMfZS/avg8LPXl49yhuMeK846DwMlsaEDBmWdh1kYzFR4+vr4h2KCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
	b=u5YL2EZwXVlKhDZxBcwE9KR/iJYxQM4jL7p+svwA20Ka1zzKfxAKxjg1jYLVjVDZ/RFi
	 KYfKht281h4sVaEQdTIBMK0w8w+hImcSMEDeX1Cj4qE5/qsiJJgyB2DSXHWFzF4DozzBc
	 2ppE8AMEN66s8Ib6sE6O3+2qVrCYpjrDYNKrRwNs1F49QimGHMjkP2jg6RZzQXKoWz9Hf
	 16w+stRY5b0kS3P2F0zcqF3ULhnlPLSrHoyVmLStDT9Vi6mSQQrsod7cekDBtO8KpN9Ij
	 Q1mA6ma6LcZHnz3E8XCVtpUoac8Mmf80NFB+mZ9wATW8z/eJanPSOhfQ8/L+dgHNZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B3F606A330
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B3F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so275231a91.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 18:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871415; x=1797476215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=LM9Yq3COC2yZxsiruV+gyDEHFtgx0bDCKF7oYln56DBGvoJq+NUW/dEY/TKQfWoeL5
         A/9+W3uG1Iosgsllr+gMVCvT5aXgUBgdKhaqYN+ykyXDd5JbUq9bNLe4efJlFQEtHwep
         IfaCenCBXJc7qPai94hC11iavf2gWJECEyoy1FzJVqvdL7h/peF5U7vXQQkEAdIVH9l3
         Y9jAuWe9xuzKauH4Fa5j/mJLVrEPzs1vVX8JYHe9VVWNtsSdZAaNGDDU7tQEM0hc3ABu
         AgxByUTVXHveFzAxDUeTS5Di3ir11KFw8lpYU2o+p8YioQX2z25VKuGGbZR9lPXTQidu
         /2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871415; x=1797476215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=yUb4WKuHi4TLVtNBNDEFq/J87thg5zi/9Oy3E7lCwoZ7R0jQ6FjiEB+WDg9fxUysb6
         Gnh/1Ti/EWDjN08qmBQIpfH+UU335nRWPU5lgXv3KEOgnHXoi1F2wpAKgJraILJYf1Sk
         s3gxy5ZQ0w/Qh4eh6ykZdYH2AAREhnGEMNJn6VyptrIMhy6Cw5cGhqluRmM6/wP+JuYv
         Y5TNuMlzIe2dwWcy8CdQ6JrCEH5Sfr7kowwMCxd2J5UT6hiJSp8xBMVlnE8TyYmgvwJf
         yiSeCPTRZsfhE5t/lFCQMelqPPkBNYtgvinO/0oT8tmYWuC/5NljUmnxf5xqgTYnUDWB
         kHfw==
X-Gm-Message-State: AB4q+uFwea4l6Wbv6J+iclBBMwIXs8gj80xlw4YSB9yG+VnMd8LRpBDm
	qBXVJgKtuh2xNm142K/MUbIT7ucPK3dRcp5NyQYro4+3FN0/7axHV4zBecqs1g+cBEDTkA==
X-Gm-Gg: AZFdTZdWWOOS2y+p5u4ER5YLTN1QKnfLMS52Rq+olH/TSyuW8jKLhRVVO1KXBBcYVzN
	dEKcf7RD+Z3CSDU5+Shy6OwMT4Ne6Ptitkrx5IEXOXSxAijNTwhvnKKb+JwoNgK5IefCsSODwJy
	1Gd4N/8rgpO+hj11jbpN/lK7Tmp1RsKGHwe4PshzM5hMVSTcXFuPabNdlh+RoSabgkdY0BJznvJ
	jhlAco68GAf3MBTAwyNJRs8xQ27GpBsRoG+v1TqfnySvBIV/cYuMPNrz3j/pKoKtSwwc4tqgnlb
	arRXW9EEcxi8/5fyc3hApGnuZLzPSxYNIc0A7i48WFFt67rJiKAnupeFRNQErPZFG9jKqKr/iYL
	IdVZfHzk1Nn+fpTPcNBSlJh3plK6d8Pav5junFFOJr6P4B1NShxr+jtoI+zwOWtJoodQOVr9emJ
	Hl6CzTEmWuNTJ2q6+lo82WM4+IsNJZPFWR1Ec/9/skCjUNkUiThDqJBaWYCocqacE4Jaf91ntnQ
	QklmJRBGSsQjA7TAtBu2RqJWJcHJZwTHk0iW9yL8My7qztWgcUddEP0xdfCeMu+EJ9XNHHqDgbJ
	O0jI1AmPubefZO3FA6RwDzyB0IOzfiEG
X-Received: by 2002:a17:90a:c2d0:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b88144af01mr4755365a91.6.1796871414944;
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 10 Dec 2026 10:56:09 +0800
Message-ID: <20261210025628.3190701-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

The Xiaomi Mi Pad 5 Pro connects its detachable keyboard cover through
a WN8031F MCU hard wired to a USB host port. The generic USB device
binding describes the port but does not define the MCU's supplies or
board signals.

Add a binding for usb3206,3ffc that documents the two supplies, the
default pin state for AP_SOC_SLEEP_N and the optional notification
interrupt.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..9d675197f2887
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/xiaomi,elish-keyboard-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xiaomi Elish keyboard MCU
+
+maintainers:
+  - Jianfeng Liu <liujianfeng1994@gmail.com>
+
+description:
+  The WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB host
+  port and connects the detachable keyboard cover to the host.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb3206,3ffc
+
+  reg: true
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  pinctrl-names:
+    const: default
+
+  pinctrl-0:
+    description: Default state that pulls up the AP_SOC_SLEEP_N signal.
+
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+required:
+  - compatible
+  - reg
+  - vddh-supply
+  - dvddh-supply
+  - pinctrl-names
+  - pinctrl-0
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            interrupt-parent = <&tlmm>;
+            interrupts = <83 IRQ_TYPE_EDGE_RISING>;
+            vddh-supply = <&vreg_kb_3p3>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            pinctrl-0 = <&keyboard_mcu_default>;
+            pinctrl-names = "default";
+        };
+    };
-- 
2.47.3

