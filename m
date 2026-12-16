Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408383;
	b=Fw1EENfHmE8SrXwyyF1WX5LzxAZZnLum60tKZdE7QU7ZGzrPs+/mpF3d39mwX9Ao1yjw
	 qGRflF0quNgDhc4OM+VRoYvT9WzH9qIzIQWn4ZBl/2k3Ju+nlFZSCXgeIzrOIFc7GEHbt
	 ghaYggVOrvBie7Z0ZbnLoyBRwx6GzkSPfzmOiJi8YskZJesi+X5ukLF2w3xZS8RKv8shh
	 eyJbTGFQhToK1iBdvD/MFvJxx5jpN6alLIjr7sdInXLiz0D3kyVxporNmON3H0YI91Qr2
	 K8XLgSuLFG5KV7Y+tUSUrGDI0goK9VFGqp5ez0WfuRol+65wywt/mqy8lA6rPJzHpgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408383;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PkMKBYL4Dwzw9K0umDiQw0IZLkAxJeeRc1GH96Jt7QY=;
	b=e2s/B+pG4n91VpYn3zdJ0ifwpCLWObOWE8PBMicgpNKl9W4UC6yrQR0n/wd/1gwCc4mS
	 7olmToCB/3SF3fkaz6nZfjXf58tziSc6s9xRiUh7ZFD0K1GMAyCli65995BZHRwbhuaHh
	 FME6qxE4JqYpzoJMOikeZYkDp2qoMmCDeIAGLhLbqdorucU8qF3frzUaBYbr6/xD2qPug
	 J9Gotnsprkn7JOCBtbpaH370flnPAirC4c9kWHVW14jtX0bJJWi0lAea0QWk+ETchOy7X
	 CsUGPxlzcB8sjZJuk3UGzrkwZTQRwA+tT8iRWUO1XC3FVEpdBlvtQ6Ez+Jt4eSG5TRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ewSTmQ1C;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F98606A338;
	Wed, 16 Dec 2026 08:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F98606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ewSTmQ1C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797408374; bh=PkMKBYL4Dwzw9K0umDiQw0IZLkAxJeeRc1GH96Jt7QY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ewSTmQ1CyP/cJNJ4jIqV5Mh2aTfxCz+yj4Us9TQRh+APlatqXOjM8T7JZ+NuTeX9O
	 sTwFI9kMXedGEEP8X0XuUKo88/78aLzavIFr6AHjUbTOzE7PjtWQFEPKfkqe4kq8z9
	 Lz4DGnATcvZ/r6VTraZ7X1SVz4ssyXU9ueJhQfjQ=
Received: from HF ([183.15.201.1])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 184A8ADC; Wed, 16 Dec 2026 16:06:04 +0800
X-QQ-mid: xmsmtpt1797408370tcklpcvjs
Message-ID: <tencent_8E2CC2AF27DF5F1AD4EB719B0F6CABE4EF07@qq.com>
X-QQ-XMAILINFO: MXzpxT/vcbSg46dyBnqi3wbvNombmyQxgNnTGVc5DspjwHH1A+ehiJCroqI2Yd
	 QOZmqdXcB7qSlrsyWtARzKoKOZxSSTWRh5K1y5SrL16n3FbEVogggShrabVOXUC+82tm627MU8hs
	 6v3xTzVBEk1kpCQLlESkIQrpwslEYWd/hsqyNxXw5hCTUHNkHTF2uEHzWq0t77AxBzS4/RpXciHR
	 YBtgA6/XmcU505XuRX6jZBQoSLtTVSyUxb1neR+DYtEt9WnKd/wYHr1iDX7Zu21iWuRGykmfOsVJ
	 aeNVB9A1KPgXkHOd1J5AmA9PLYrcmF/pwfdbjTQnAPxII391dHXiXtxhJWuO55mO45llQ02F+jC7
	 cu/BiGkDH3A2iZ7Npa6Oi09+ORA0ttPlqvoxhuq1Lx5qQyda5389gp1fkxtKsx+rpo45ZWX+9SpW
	 3FlebVAmSXF2Wco0vhbR5KfacO3u7gSD2njwQbqkw8H4lX1VW456Pg7xomQvX/VBWPMTxvd7bqPQ
	 VtwB3z1oVugAQF5cu3GbpcW7xDL05R6c4VcZXhKOOCXyqUzR/myDrVii4Nqan7eq5QOu3YcspWdB
	 oakfPRv2TxYK3hN4zEK9Yju/xe9QVzNZFf0tVKLazn1ZuzlZo4RFbuLFxwD8JmGHiAizNUkF3KZa
	 4G7Oc2z1t+kHUXnZ03rfD9FHGeMj/nd3LYQAnJ4o+8evEPnPxhkXOyLgOf5jyA/xCbW9YetmPUhO
	 kQevntI0vXNrrmWum9Urr8G1ITtiSnOmC2m/lShhGHm0cFYXt0WYpdNakTd1C1cABMiZ4IEVS27v
	 iAeAV+O0iVyzucTEwvSCzYw/+1Ztgrh52KCcj4+Zkxt/bjP6eZncmdrzFUBD8BqkpP9g2TmBHtbX
	 q3pmNIu75rsXEk0WThG0a+Nao7FwwSRcenIqIY73oiQ0pg+pe7tbSKLoILKJ44n0d6gG/SviVd2Z
	 /MPbsFplvdoGpQ/nHZAwIhxyQzBT6WGv/lUkZgFrU/tbmrKBAuRgYWtF/37frF5USprboi0y+C9k
	 rBNXjmstmR5PgPKp/HJs24Plcou4ZSZPbH3h2xudZIshPk/ELLKPdwsamvlHUmEfH9/V8c8lV+Ip
	 GudDHDG8wCsfH6CsvBVkSxhd6A4IGnSnlOlZHw39Os9hcJHzX9r71MRj8ic45lprnwvYZm
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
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
	3066883572@qq.com,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v8 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C backlight
Date: Wed, 16 Dec 2026 16:06:01 +0800
X-OQ-MSGID: <20261216080604.1798-3-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../leds/backlight/viewe,7kf82-backlight.yaml | 46 +++++++++++++++++++
 MAINTAINERS                                   |  6 +++
 2 files changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml

diff --git a/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml b/Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backlight.yaml
new file mode 100644
index 0000000..a39e984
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
+description:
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

