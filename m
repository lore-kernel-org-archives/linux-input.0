Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959490;
	b=CtRSNqIauHsSDpXfTqMYsEFujbZJl1+42NojVp3wyE/OWts/+KSGKKZ8Hr/T9k5ElXmb
	 maEQ862AEx9+ehfZH0uc1XqXk7pE++emEcVRjUe8vH32/tboJV1C9oXAyoRAFAv1bsIVf
	 xiJofjCFscFOPrxzDSB+BHZN1SyKzgqQ+HoA9XBnoKritzaqqGX90TvuJVSYi3KC1G49f
	 H/C3I1y9T6Li71vJuGzoea6b7I53tPlOi0Sh21bz5CI8wWAnwNDzFIsFsJ+VlihWQf834
	 4fGsvXAiyoMXFbjgdeRaRcJQ88fOgtuDFmIaTMxXfZ1JyjJoboxK4JLlKXISpoxfZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959490;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N+YZhqzQFNIoKhGU5DEPvdiAkAYFPWyjo2VGtAQu49U=;
	b=pfZb/LIFEV2w+Wh80AU25CFBCMXtWTRUbLaQAM3KSKCLNXxa//yayL8W2+AqnwHO413E
	 qyyxWKwemx4X+KplkUZZGZox+JilsTwPd+rv6/5OZU7YFonXCDeroUUTuBQM1YPzXw76j
	 JWNlJVDq1KCJOYOFroU3nYlYcAA27IWChjja8DhFyGcfAxArogpRM80XWSomBO37CN6i7
	 Qdewc573VriMHb8w02uMXhExbATwsG9T+lWun2UCRJmg2m+hKZW+YI1h7MDsLpqZYK5rW
	 Xj/07oAqXrr6e/4AVavjeDuK75w6TJeTm9gwfxWcPMwtSB54vKhvQoI0kf7EUVcdVKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="Ivaf4/hp";
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723B9606A33C;
	Fri, 11 Dec 2026 03:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723B9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Ivaf4/hp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796959480; bh=N+YZhqzQFNIoKhGU5DEPvdiAkAYFPWyjo2VGtAQu49U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ivaf4/hp6UbvdSYqxYB2iJy8sBb38gS0u1yD0px2q7MNS27emqncjtHkFACzXjHz3
	 OnGv542p6224H8UsW55W+eyKTYPdar3s/pFUdhxZ+PEPd8iMsJRZ4uRBv7ASClnyYl
	 OFl46wX2fMNVUGvNEyYJb3KjpXFZ8EMNc3M2ehqw=
Received: from HF ([183.15.201.1])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959475tccg4hfsx
Message-ID: <tencent_5D0711763EDDFFF2A1E28C577DF859497F0A@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+wDIPPzpoFjv2rP+I+2GQl4Yk6RoI4jEDXqtLmIjFkRPrbtpePx
	 RP7Uo2q8I5t0RtIv4SYM++FrH8jQuGM0klzGrdg61MmldcLagKGrhhWMts3mVtt9TtJWMS5mOEHL
	 TuFlpFHRPn6bY7kkVLlhOKkC5BsdPAwbOyzSG1N/MtgsKPZQAkc4PakKRhlol1GCPM0CZovs1Jtg
	 b8Z4CTYuBUxaz1Uwj3kbT3tLLyHSwIo+YqdoZXY2AYagbtE3H0H6FTM5Kpon627NZFiHPe9znZ51
	 13DO9d+weFnVvsi1zYWckVbtk9g2z5LMtLa5bdreqcLmCBaRX8o2rCog7oz77KAHpStH6ZHb6a3o
	 K3Ky0w+aqTqe3pTie8yev3FrJ7bg45KnwilXFhCWS3Ga5R7TzT6d23vcv2sTDuJOQHm67nGV22sz
	 aFm+qZH4/TZ35hPTrrJzllI2VHrti9zgx07nlBrpSbHYiqdcWaifCrC1H6xm1adxe0Z8hSZD+niL
	 u+I1dJbiJbDXtL2RelT6iyZnDYHO+QqvTS3rFuh+Rt2F6WE82XP23Qh9RIYVjsOsRUOy/1HsZdpD
	 AqD24BSdSub/fHoUwD4Wu0moizx1P4MX/1ZL09gRum4cyCoRKVcNBU6p4Hji16Mz/hAuqCkNSQL+
	 hdjcDpW4yPS+kAsvkDEt1RhF7s6aZ97G5jLBSipUn3LmK8W4TQbOb3Pou085u5ce58RzSynNk5qH
	 OjPDA0oaiNIeVZ2ZjxLzV0hjAxnBZy9XlElHazotOy1rZF14B5hWU1UCIGqAZ5pJbLDwtgo0V1XK
	 hhETiSHTberH8dqQFVufnZ6h9B+oFrBzkC4w0s5Ciqe5KljraPzxzkdSE+qd47OQlNQO3d8yoeV8
	 h6l9Iycy0zktkt3kM6fadkR8UC2PV0XcFxmFoYBoMDThMW8P6bt2jE2xtQwcgqPomYgiqv6/qpSR
	 BgfGZ2Hl7TDQU50Vf6WO4CnR2i6O5VwKUgQtA5oPJK/JRluLYc6uxQrjzrmYU1g74sZzWlPLJxN6
	 2eF49XOk5acs2o+bJcIiMNLg8Ys2rA8Qkfd/OKZ7YGxMdahVBh7ojVKobpwa9P2mSUUSZC3pJToz
	 R5mffspzLHgHXMlOZOFoCP7S8b2Q==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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
Subject: [PATCH v7 2/6] dt-bindings: input: add Jadard JD9365TX touchscreen
Date: Fri, 11 Dec 2026 11:24:27 +0800
X-OQ-MSGID: <20261211032431.586-2-3066883572@qq.com>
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

Document the in-cell I2C touch companion used on JD9365TX modules.
Many FPCs omit the interrupt line; boards may still wire one.

Signed-off-by: Hefei <3066883572@qq.com>
---
 .../input/touchscreen/jadard,jd9365tx.yaml    | 63 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
new file mode 100644
index 0000000..a49a558
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
@@ -0,0 +1,63 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/jadard,jd9365tx.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Jadard JD9365TX in-cell touchscreen
+
+maintainers:
+  - Hefei <3066883572@qq.com>
+
+description: |
+  In-cell touch integrated with Jadard JD9365TX DSI panels. Many module FPCs
+  expose only the I2C bus; some boards also wire an interrupt GPIO. The
+  touch controller is commonly powered from the same rails as the panel.
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: jadard,jd9365tx
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  poll-interval: true
+
+  vdd-supply:
+    description: Analog / touch power supply
+
+  iovcc-supply:
+    description: Digital I/O power supply
+
+  reset-gpios:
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
+        touchscreen@68 {
+            compatible = "jadard,jd9365tx";
+            reg = <0x68>;
+            vdd-supply = <&reg_vdd>;
+            iovcc-supply = <&reg_iovcc>;
+            touchscreen-size-x = <720>;
+            touchscreen-size-y = <1280>;
+            poll-interval = <16>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index b1a5568..335f80b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14316,6 +14316,12 @@ L:	netdev@vger.kernel.org
 S:	Odd Fixes
 F:	drivers/net/ethernet/jme.*
 
+JADARD JD9365TX TOUCHSCREEN DRIVER
+M:	Hefei <3066883572@qq.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.yaml
+
 JOURNALLING FLASH FILE SYSTEM V2 (JFFS2)
 M:	David Woodhouse <dwmw2@infradead.org>
 M:	Richard Weinberger <richard@nod.at>
-- 
2.55.0.windows.5

