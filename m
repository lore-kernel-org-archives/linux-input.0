Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046694;
	b=O+FdCNqDTekpbsOV8BNbGmmP2XfjC541QaahIEt4zYA+2+rrxgNwomHstt+ZItpF6foE
	 3Qvr9K0OAKI16/T5k7t2qs2ffvPFV0qUOopC1vbhg9/JwBlLwW6bb/PxURxAfZEB2zhYU
	 3SyqVXwVEtEYvt+BFvjyFEoATKPXAhKdZcEaAax9Ef9mJz0u5/Sjv4b8Wy55lLHwofIPl
	 M9U7UbPL4+4ea7RNCfvL368VyEK+7rhJ2Xi4ByrWQgmzC04KbgQmnCqTFWFODWnGwxit1
	 6r16rf+AYMYEN7JSEzNvRmlZ4L172Q0j/HMUV7B6JOzj3a1hx4MRlWhALhRuesBDtAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
	b=KEsCdCcquGhBdWn7ujH3U/dDOVNw68D9MtG6whDM5HaXuTE2xIHxS6ZvtOOFrMq5HM3t
	 MvgQoUHdck9LLY9xEJX2kw+oIYkdKImdw7+0IwNyuBsl0Q1tsQ70BsPNGF+iRmpAnnMu1
	 JyloOo1xAfQZyWWxkZ1vzjpLncJI4/+Ra2QoIKPCFUKPVQZ7iw+FtuLW/vNxPAxNa9JQC
	 r23bwjycpHWGle+f9ewfr8OoB6PMk27617PpCrqQCxOlAqGLHaYR2zuTpAFesOGmlzqmE
	 w/xZKAmHKlyBvJ/t4aAy9VX2kiNreAYT7wsgJAd+5cmNmE5bZ/YTnDbi2P7pwIc96zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED7E8606A698
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 03:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED7E8606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uROUsi91
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso12029825e9.2
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 19:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046692; x=1797651492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=uROUsi91cp3qUP4lQTF28Hz7Lc1IMjH03czO8ioO5uectJ1TLWlv0jolamXCN5x8JU
         41ct7g4toXo7AWtMO4K6lbnt5Taj0QZrVjM+4IlBOVEG6haPZOGs2NuqA15l0CtEBI5n
         DYV2/AtWNJawO2o/NxjBWgy3C0hCO+6q7egKHgKeIk2riB2CSJSIHCZWBks4Hnj75SAW
         qR77jqrgeAveuBQSxoQ4C5W2w8PFAeqMyuSKT9oSbCINp2LVmc4bnNvbsfhGxSQVQLEc
         jwN483e8hGkXsg13LeoMlvbb+egCXMlZ6FAuyFDoJaOqacwYvSWtd0KrWKEQSVqa8WZn
         jJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046692; x=1797651492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vUUVUgB/HSgaayzJT/LF592re9RofY3vymiaeHicwNs=;
        b=XxJ4GLA60VqoQa3vufUhA0nJT4bNOZ3W0NUv9ukFLiR9CXzPeUeHycBsiyDr3CeQux
         3n0x/ggDWZi8NjICTVx22ocu6/Vh8A5/YMwwijwmJFHD+KrjUYXbY7I7wumwOV+V9EAM
         wliI14OCQ0xh3vmg7mBLrbF3P2u6OOBthAS8AMqT0a9kh8IZEv9W0VyNCEcC4ox7Fdmn
         Km4a8R/mGsvENLFKAR4nXu0D3IkO8bCqB7htz7KUM8c8BQf/VMEiEyfRZ3wmeEriSEoi
         7XqW+b80Oc8TybGe7Ch2WvHsmznFVgz2h8BetaZOxk3DC8Jn2r9eCTiwXSCbSa1E/tCv
         CdQw==
X-Forwarded-Encrypted: i=1; AL+hErEXbGTCxck6F8mtCM0BVhrQIVzIcaIv/egOAHP6R54+m5ZN4AUeaC/sipTdm1Z7ID9GFK4FWbg8IcTnQg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+q22UJlrI/eYVLvR940XrkqTvquV8Eijshx5Ps0+N/PCcfvKit
	aAUdEB7xFLDzjuxSsQrKM9gAGuckIB5MezDyLYUFyglxcnuRZ2PHngCRPlT/AMCs
X-Gm-Gg: AZFdTZcoVM/B39br2iEdhaOQHobr3Fw3rlvt+Xxha7cZeNsDiKv7QI4ARes5ELAFF1M
	wffoc3SBCWDmSe9vV9bvuvDp1NHIzUvydOyNSlIpKs9BYlUkmCWZWjGrCe0sWYDrAQMZw3U4Jec
	NDxF/kX8PwcNC/QLKpaoS4DmJZ+DejQRABCGLmAdUZZImx523XPJSZn7FGghDL51flv4+f30QEH
	zzG7xpzzVm7j3mWUPnKtW8HCuuP1zF66/VNvQlvaKZYT0kTWBAsG6trYpX0s7xNm2OhOa/WZyPq
	aCIAY4Nal+dO21W9OSR95B37TXl75DCpdXCTd2xcu0ewDUYYljnUXRdvflvqqZ6/ji9/rRJGj+M
	1Qe11I++mUPRflSGHN7cQyhpXejZJIbW940vZJETVggVg1onMUt4MpylMxotueqYPiEvV67Fu9W
	/zXJ0W6SeVx+az9KIICn/a/UvpsZYC+qUARucqQliIPKrSP6CQNrGLIbvWd+ik8A91L0VMR/9SD
	gvGmt8FcwkCw1lZiCT8BTBvxBdbCyNHlAU6p7Y0wqQjIdrNU2b+fbubQhK50j2q1qAhb1QHJQtt
	dYYRjNxzbderZ7vCxW/vRW9FF+hZujPBZVS57plmN1uNCefI5/oP+xqQk4yXY/jZ8HvsNUqudr5
	1Cnj9nAVW2HihthouAElT2pK1cg==
X-Received: by 2002:a05:600c:468a:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bc34d8c542mr5698795e9.29.1797046692411;
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:12 -0800 (PST)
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
Subject: [PATCH v7 2/6] dt-bindings: display: panel: add LG SW43103
Date: Sat, 12 Dec 2026 04:38:03 +0100
Message-Id: <20261212033807.32422-3-rofikcoga@gmail.com>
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

