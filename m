Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959486;
	b=J3owPXBgXHY7U3k5YclBcxSsBeXAaMnQ1S0jQ8Wx5Lz68Djyv/VodG9DDeldouX2MlfW
	 x/DFPFY7D4Mu3w3rIGsP1fbPTeSDVeUvzRVgVLMDWFYeHkboUDaYvboFTqFEXI53XZJno
	 NFO/5JpU9de9v+qRgQBAAYD+ZhEMAY4i6+dUjvvLLn8Tg9CYNcoyjpGkLwf9SR8pIDE9w
	 WLVDFXEhV1UysQ53HQcM2SQIRZk/AgNeM8tghtALtThEUnfRiSiB20of4+lvvCQmBivgq
	 efRSCy5znSEC2whxkS+DapDSk92tIu4nbxdOZv5kHjP2ddHXYGhvjPIQnkrvzs67gGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959486;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=whR506WrJlV9eAjvG1Hh7cw6VzGl62wnAY7UNDPHA8s=;
	b=qjJY8O5lAxF/uo3qqp5CDNP1ZXWaluJXGrXOv5bFgWOfGGRjKptU9eEOdxEhp04fVCZu
	 khsP0y5omcvzsfczW4VtBLMSY+T5cJmxCkUTobAOQlmwCw+td2lmDojYDduzrdQ9GmJpR
	 kbuf21XxtViNwOPirY7NeNQHmvwTWmr66r5qEW7Ahl0QZv8gG9ZjXvHrxBJ44Gkot54uD
	 CV9swXrKT46WJVQf3g6x+LYlG+eWXotQcC8KkxvGsT1khaPQ17iB2fsK+UdQKOTDhkhE7
	 eJkB5nTieCCYq6LiIgr3rC44o4jHts5oYNPXZIqSavYFP5SISBb2ZFcJbIqpPmsX71w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=R7n6SJON;
	arc=none smtp.remote-ip=203.205.221.192
Received: from out203-205-221-192.mail.qq.com (out203-205-221-192.mail.qq.com [203.205.221.192])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15932606A331;
	Fri, 11 Dec 2026 03:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15932606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=R7n6SJON
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796959482; bh=whR506WrJlV9eAjvG1Hh7cw6VzGl62wnAY7UNDPHA8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R7n6SJON+G01OhRMxppWy6fjP84WFcBYOrdr4k6LoAXXuKp2jAvB+y/mzYz26OFts
	 3y0nMr009n+e0tSZpLjOJ7jP0ZjXJ5NEGO18nIuIKdO8tO2SvJn7RVAA/ppsGuG+NY
	 HMrEYQw/UDOFUxEUKFXVGmIR5ZlbDdEy+eTzqcNc=
Received: from HF ([183.15.201.1])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959478t6soxqpaj
Message-ID: <tencent_387E145A897CE311E63CC9FF86A18E8C970A@qq.com>
X-QQ-XMAILINFO: Mug/EHxampThPYP7+feESs5rx7eK2SWrrnmsHf+0SDJk2lh1o4vW2ac5iUzNzR
	 YaqpNO+3ZJd306Qx7H3zTQ8OoFqXZ828eYZrrsDDc+xBcqLXi7AILmKjnRznt8jC37s8sHvTD8M9
	 FjfaIpx8xSsxyNMgKkeG+brd4IyymZPOCIX26LVuce8Wcd4Z6Sk8qboQAyN8cATBBHzlNxKgCC4C
	 HVuCGDjyjZxuE73ZtKh39JjoVC/cywVna5aOPXH+Oovcn8RxVXo0OHtABsDBfmIy3HNzy3u6CydW
	 HiITsSk++Re53eeZtghI3sNhA7hLhmAKSG6PinBi+wL3MQfXY9/XQgTs3yiMLs30eJgc33wYRnz8
	 c+smtmRXc+i7L3+VeYayc+0sMOj2eUwsuu7iaSR0j8Xd6FZ9SUgy2F68kKt5LRy+0nzWmVor3pJY
	 ouKKBUcyqdudW9BD5UMT3MLdL6ADskSL/sRHvjuCn5pUAKcmddA/GoJz/d75nWT1AgCmN67fR+zw
	 C3IKSLgffx6hYrkH1GTACkeyzSvDpSJZ8Pe6UNjHDNijf8HZgAN9di/SynkAH+9kAPc7GaUMlPA+
	 WrxijYJM2Tw/WdDE9g6lzk4PmpbKSm/8HthF44GDe2r/bp41lZluxy0e+Z6Mc5/ZQSNrTThq4uuN
	 2vgm/XXVph8DEaCOoLzdJzWIkUE/IfHDIztPnl0Rdais6IJ0O46ohFmGw378Qsi8pISfexcH2khY
	 V553Njxv0aqjtauyAQMjICZr79pwuGAnf9g3ZFDdh3UWEtbOn501poNxzmAMhbZWKkqzMvUE+aLE
	 yr4xCoWyp8WfA9KjSO2QsHPELQkx/bm+TGgnL0sGTOr7P0912cEzQzMOJlWOWhqr+bS1omtuJdkC
	 8JvCRDDI5mjky9LVjt32mfupexQlZpD/Fl2zbn8w8i3Kf3rAuhyPRuyzerdePlFzgWY1T34AjJBC
	 u1DyBuZrKkC0F8/1WBhR4FVkXYXv/R5x52ZISCO4HrEPTLOPSbKLsPMPBxOoGugGDs3VYH97bUk6
	 V/iCgDjjCSIX01MXiMI9rQM04DOA1GPFLwwp/veLwgYuvQyFRGodW0P1wvdVlw43457Y82s14jyd
	 XxEBZU
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dmitry.torokhov@gmail.com,
	lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	griffin@kroah.com,
	rydberg@bitmath.org,
	deller@gmx.de,
	3066883572@qq.com
Subject: [PATCH v7 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C backlight
Date: Fri, 11 Dec 2026 11:24:28 +0800
X-OQ-MSGID: <20261211032431.586-3-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261211032431.586-1-3066883572@qq.com>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
 <20261211032431.586-1-3066883572@qq.com>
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

Document the I2C backlight MCU on the VIEWE 7KF82 module
(address 0x45, register 0x86, brightness 0..255).

Signed-off-by: Hefei <3066883572@qq.com>
---
 .../leds/backlight/viewe,7kf82-backlight.yaml | 46 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml

diff --git a/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
new file mode 100644
index 0000000..e65aa4c
--- /dev/null
+++ b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
@@ -0,0 +1,46 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/leds/backlight/viewe,7kf82-backlight.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: VIEWE 7KF82 I2C panel backlight
+
+maintainers:
+  - Hefei <3066883572@qq.com>
+
+description: |
+  I2C backlight MCU used on the VIEWE 7KF82 DSI module. Protocol is device
+  address 0x45, register 0x86, brightness 0..255. A discrete MCU part number
+  is not exposed on the FPC silk; the binding is therefore keyed to the
+  module.
+
+allOf:
+  - $ref: common.yaml#
+
+properties:
+  compatible:
+    const: viewe,7kf82-backlight
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        backlight@45 {
+            compatible = "viewe,7kf82-backlight";
+            reg = <0x45>;
+            default-brightness = <200>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index 335f80b..56135e1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -29587,6 +29587,12 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/test-drivers/vimc/*
 
+VIEWE I2C BACKLIGHT DRIVER
+M:	Hefei <3066883572@qq.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
+
 VIRT LIB
 M:	Alex Williamson <alex@shazbot.org>
 M:	Paolo Bonzini <pbonzini@redhat.com>
-- 
2.55.0.windows.5

