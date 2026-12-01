Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098383;
	b=snEzdAySs5dL9D0r5gjieqllo5kzwX84N2lQXltgQW8D8WkXky4YkLyO/PW3r3Ud4cxF
	 4Trh0vNrcxF1MzwGCVULb7803xnLifdv1I0nKAEaOd+mccd5hKwRRUoHm6MeHbr8Kxg3N
	 3VPkzbMMZaJVXpe6k2X3L9nDThDV0vpmybPz/ImHsNbtMWxgwKtEagcvFVjD3QmtET32c
	 IfG2FsGGISqavsNeLKfRiGPJ5pQs4ldlEQ5QBtEzUd5zwOxae0IUHKX0BhICQVF1eOasO
	 DU+VpQuXFnCJ4OZSxlrjkU2xyiKG6xmtRjjhvJ0X7jd/hZmAszHZ48vEHdCHkEJeMlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098383;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=htUqwdusLJ7+RAb7IbSdY894XJZ2CgzvM/ZA+Gnk0S8=;
	b=09BPQ+qtlxR1TOXItNxmza3kqfxbOsfo9FfG1wUvfKn9CQHfUo6gN6Rb0w+Oo2K5T8Pz
	 anbCK6Kvy/S1LROf1yBv+R44VI0Xpe12pQxWKs1/6ggTRJ49ajDjlAsv1Mj5V6eVtQzNj
	 4hkroj6XyPomtj9c/XSd7GMSVcwd0OZB2Z7l6569DHI37+cYBU8BEMgOAcmU9Wbn2Vfem
	 Mv4G9lkI4bXt0Ke7sNWdAzFtApP3wKSJxzPv1tp+cMtBXa5vhcVuzq1JlQofBA5NqQEsp
	 /ziwRXrSPqu3H3OwggROrCVNHgr+1gtPYoneOHQxCHHy873qQgRE9mDPWhxFTQlnf0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=Ff+HdMJl;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=DRaKSsM6;
	arc=none smtp.remote-ip=23.251.234.56
Received: from e234-56.smtp-out.ap-northeast-1.amazonses.com (e234-56.smtp-out.ap-northeast-1.amazonses.com [23.251.234.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A5A606A31A;
	Tue,  1 Dec 2026 04:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=Ff+HdMJl;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=DRaKSsM6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098381;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=pUZWzuiHOMMbYoYBH1FaZn0sYYmT7txdrkodBSJJCa8=;
	b=Ff+HdMJlqRZ+imKP3qjoMoEwaxcWnrrsdB35jxgjVJWSRYPYXCXCDVENM9OGUbJf
	pmmawenT291wLzqmdnpBGg/r4jvI0WdGmDHO7p8JYaKDHPzX1Ip3K9DTeArgS5ccr1A
	gWddTe20c6xwNNZ7Ab6zldqYGJA7h6a+hG6cHB5M=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098381;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=pUZWzuiHOMMbYoYBH1FaZn0sYYmT7txdrkodBSJJCa8=;
	b=DRaKSsM6+8ZQZMMG2XeAwj/sP/MNWMB3nLtmw6c0UKZr7sPUVeyFyBRkk/hobRj7
	zaFxV+UscKIeeIWmmQhnX3yEAS/MxVlRJ57C1BXlI5j1T8GX/UpIcgQtO2wp93wOi+F
	ob9zc/7+HRpHVR0wDkDZQ4A9O2jXeZb5UyWlTKXA=
In-Reply-To:
 <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
References:
 <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Jingyuan Liang <jingyliang@chromium.org>
Cc: jikos@kernel.org, bentiss@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	daleyo@gmail.com, broonie@kernel.org, u.kleine-koenig@baylibre.com, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Subject: [RFC PATCH v4 4/5] dt-bindings: input: hid-over-spi: add the
 Surface Laptop 7 touchpad
Message-ID: <010601a22fce55ec-27ce3ea0-6cf4-466f-ac88-58a7b4669466-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 04:13:01 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.56

The Surface Laptop 7 13.8-inch (Romulus13) touchpad uses HID-over-SPI
with quad address/data transfers. Add its compatible to the common
binding, with both bus widths fixed to four and a 20 MHz clock limit.
The existing supply and active-low reset properties cover this device.

Keep the G6 digitizer constraints unchanged. Pinctrl properties are
already permitted by the common schemas and need no local definitions.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 ...=
/bindings/input/hid-over-spi.yaml          | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bi=
ndings/input/hid-over-spi.yaml b/Documentation/devicetree/bindings/input/hi=
d-over-spi.yaml
index bed0746f004c6807239922cec0fece353c35fcb6..=
ec8c72493d1021da50a02e32df637f387b516477 100644
--- =
a/Documentation/devicetree/bindings/input/hid-over-spi.yaml
+++ b/Documentation/devicetree/bindings/input/hid-over-spi.yaml
@@ -22,11 +22,30 @@ description: |+
 allOf:
   - $ref: =
/schemas/input/touchscreen/touchscreen.yaml#
   - $ref: =
/schemas/spi/spi-peripheral-props.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: microsoft,=
romulus13-touchpad
+    then:
+      properties:
+        =
spi-max-frequency:
+          maximum: 20000000
+        spi-rx-bus-width:
+          items:
+            - const: 4
+        spi-tx-bus-width:
+          items:
+            - const: 4
+      required:
+        - spi-rx-bus-width
+        - spi-tx-bus-width
=20
 properties:
   compatible:
     enum:
       - microsoft,g6-touch-digitizer
+      - microsoft,romulus13-touchpad
=20
   reg:
     maxItems: 1
@@ -73,3 +92,24 @@ examples:
         pinctrl-0 =3D <&ts_d6_int_bias>;
       };
     };
+  - |
+    #include <dt-bindings/interrupt-controller/ir=
q.h>
+    #include <dt-bindings/gpio/gpio.h>
+
+    spi {
+      #address-cells =3D <1>;
+      #size-cells =3D <0>;
+
+      touchpad@0 {
+        compatible =3D "microsoft,romulus13-touchpad";
+        reg =3D <0>;
+        spi-max-frequency =3D <20000000>;
+        spi-rx-bus-width =3D <4>;
+        spi-tx-bus-width =3D <4>;
+        interrupts-extended =3D <&tlmm 3 IRQ_TYPE_LEVEL_LOW>;
+        vdd-supply =3D <&vreg_ts_5p0>;
+        reset-gpios =3D <&tlmm 120=
 GPIO_ACTIVE_LOW>;
+        pinctrl-0 =3D <&touchpad_reset>;
+        pinctrl-names =3D "default";
+      };
+    };
