Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346790;
	b=pDIcJYGiNfKSo1QT9NFR9oOtzbVk8yh5Wes3zKmYzlf5/Tz8YBlcEYhq7IvuZxZWEQW7
	 iS4jzIjh+pM07BTP20TJqpK64K1Rn8LbqTUwghN3NdixnIrDYvG4RoPNjuSP7BOHN6DxU
	 MLJxeCCkrXB9ej+tYqM4T6VBLKK/kK2vUsfbCqUv97lh1X5t+0XY/t7RGcRmBaVdZXMPL
	 Mhd8usVZJcw2eut04XVQb+GAuatl5aJAkZLJ165FjQLGk7SpELhq1yBXMWa4kHSWGbswl
	 f4AOnicEp8M2/qeSqgW9A7xJg0u39x+IAohQ9tjIjZ8AbR+gDCyaeobOBhr1LA9krBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=JmFYKp0AnzpmEwQIWQDyR/U6PshnqMM29lmH1bQBgo8zipFhDqfwWtHj653DfLBkE5V3
	 uyRVXbUpHUhcTiyefW+RHDECW0c+aQZ6RTYr3jYULBRaRHeoIo/LzhQOC6322IaQ6hbXB
	 s6rcAIZMwI8e6AVBwea9fl42pts3ZvxmqpCfRyyIhsGw+Qd2dZEdRPX4UL97urB/1SufF
	 xlp2OLRgWOTnfUjVz6kb6nxaMlVSTtYkIqH4iPHz/GQxADV5OCKiSBsGPyWmdn0s4UhbW
	 uC5VFdidT8YTlzdnb5rrm8Emgoalx8WlT+lUKMwnZZGJN+2RH6oZn4xiyNZAsOHOXfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F9B606A68A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 04:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F9B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vyDKn3vO
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so2117417f8f.2
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 20:46:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346788; x=1798951588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=vyDKn3vOoXZnVM8ohlAQrZYNAuVpNvLhfPbklcLtz4nIKjjFc8LcmqibVKakeDf7jg
         MF2leCleFlG197JklAtBGFXIpy7kZkurLLkBVpwUNJrEJGvLtYeTo7YfNrtTrUSAotMJ
         m0KMIOvuJH707t1QZhwu5ziU/d9sFq0YRzCqCO76slOySJNSAV4uv01ocFvP1useaY2M
         MNAyYklMQQmhDpNfgItDWPWJIyVwKyW4G/v3DzrHMxAb70gLGK4JeTXrLd/1ZjNimbAR
         1q5jBHy2c3UjD6iXGCllxK3agSEn3pbng/XGwTGOGb9G/pVFu0HTULnGRgZ8qaxy6b6/
         VrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346788; x=1798951588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=HaOqID86rxszrecsqzn4rjWOMneNCAZgdEpI+r40AStqOckonzYN361up7f1y3j1rC
         LP6/YZPjxajl9lru/B7uUYYYlIDE9mL1U5EzhoSndxfhVs4j9qEEhLnl/xyIOTFPSsXa
         8GbnnSI4G2YX59TOTBFSuuS0Y/sjMFZPCJzyj7xnGrIqSwouF0Nid4T80iqTV+wzKT1y
         W9jvNePU51sP0AJ0YoGAYm6OI8qLKxifDvJT31Ak2lMq80mXC0tcfvm/jNcdycB7z5sM
         VAcySrMZS5RaQFnfeiV97QrRsYrSWy7NwV+My40dUJOHxsygBvJLuIR/aQHwZ5s2iko7
         5FmA==
X-Forwarded-Encrypted: i=1; AL+hErGrDjDpQlxpmA0ObFvk02pB0Uf955GFGYea3DVKtBypztZsWb820LRJ40h3PW5uQoCQTyVyOHemoM/J/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGQsFfdoTvjtBpEWoC6UT5sKaXrgqZ82s5bdVhp8pCdYFyNpOlh
	DGFsTugdJybvGdNzpJDYy/NAkMRcvEBOzRgqdiOWM6KDL9KvacL/vGVj
X-Gm-Gg: AZFdTZfgNpm/hOthw8col3/2Hu4lMJQzUSfdIYJvxyXUcU+5GZP3lPuEpgpeTLs596x
	RRXJv/4tjSThojok61RnX9ruqyLo54J7n2aOFoxBJXOc8BQpTiOlGNBggaeZyD6QYaHei04hMHZ
	Sn33PQNCG0JF6jR/vJgMKzSb4XPsdsly4QZPOaUbB2nWlyzWj6P4pawWvR4rsoXIg8XBmMlS0HS
	/v1kbs/4eTPPljXGVZ+q+4YTJVv0E3yyR/4aQuMn5OLALbiKjL3lUSRAF+VV6BqczMG5CepUJPS
	/Cvyrbb/9e8D5jky92lcCTqLPXIcxtnjcfCipNEG2vPpeRhnpTjxsZQJlhNEICklYIp5OqnaMuZ
	nRyaXQulvHjh62p1/0i7dVxo3FQhKhvDAx0dDdopKKKvl6zGYn4UHxY2RxB1KLVdGVQUPeVVj8y
	n+qojdvQd/Z+HrKN6xwzdq34/7OtVFxd5u6XRJtK3idt7QeRuIgrATj1ly1sf4OZpAD+1TMW2MP
	BAf+F6h11q8ZvGqbQzy6qZgPqor95uretomqaGbF/yR8YhF+a3+h4Ou6WBcj33CePEDWsdvV+T1
	NzHlvCgFgoqF9whvBwURyd7NNHQtFYMKqZzFdNGuANwyeNDuUORQYLUoIARO6Q1dTFTwTEo0HRd
	/MUh9M1DTUXokj+r//KqUxm3NUuAH1XeqWt0NQBRk72yc
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr8262589f8f.8.1798346787987;
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:27 -0800 (PST)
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
Subject: [PATCH v9 2/7] dt-bindings: display: panel: add LG SW43103
Date: Sun, 27 Dec 2026 05:46:18 +0100
Message-Id: <20261227044623.20952-3-rofikcoga@gmail.com>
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

