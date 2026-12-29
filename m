Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561168;
	b=h/BBv9GgztByyKkTlewIt9SDBrj3PJIJXguLKWaXb3Ws7YdxmBc06R+/5Yh81Yy6QJGs
	 zmHCpaG1ehKLypHGLZnijnMDWjT3DyMKW8UACa73/OZJ6+qZTUo0nfIVRIuI1f1cbdsOG
	 iZTKh1ATAZUizYkqwmAh7rO6kU9i7sU29D+ZTFwbJEFxcGj//epb8ebaOOaMbefVtc4H0
	 xzPVxMDlgH/qu3EcHbVKVaB2ntDCUEQaK+8e1sue7tz5bj4RQKPnWzyzw0XhcJesRxLtu
	 ZF0Wh6v7mSl+b36E8GHEkiAcbqXsxkfoJHSTRvCWhXi3JjTi2Mo5xe0YTHFMyAkArwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VgSECHU3FPSqcOc3D+op5F07PjI6jKOnXypx1ZlcHp4=;
	b=29fBEP2+3YYd88k1HPzN+oAJDJvwYBkWpxnrO37bHrNvieaURfL9dq0NZOmwlZO/1CYI
	 DK9N/XdIi1BxNiPPMws4PmSobYxDfePUVlbCU1Khfao8n+YZgd4igvtfbXqDRMtanufQf
	 Rh5HpYomnn3LJ0rngZEq8CKVMaYiNb9Ew1v1VX2oK31QZvh+ndg8Bl41PGZ88Uyiu6fSh
	 E0c6WAN6UD5omwM2s0WZA2M4PSzNp/PFuMkKUcm4YmEvphBZJR8ctyJvDK0ULs+XGm1qp
	 Cg4Gblgtt/bm+v3Xmhc6NmXjH8RyQ2DM/ET6U29WLhC8QcDe0lJPacBPJ7P70tODv4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1hziIYR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B2A1606A335;
	Tue, 29 Dec 2026 16:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1hziIYR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561167;
	b=n1tiCrNdyFPPOzC4ia7cTXtG6VNbqEMuhuBvtUeF6P4uJ7G4FhOfBfDM6/vPoK5rgmTW
	 akxvBRQWZcLCQIvRWf4xMaUSr+JSM7OtGqLaqGxQZsUya5HtmrZEHXD7h8WP03R/RqWQY
	 6XjTF+eyDLVOwn2b1A/s0ha53kQYpxEIClKlVLN0Q6iezsjX3gG7cqmAiY0RMyfK+7A/3
	 SBFUdCPT9SaXVgn4yEzznuh8wuuVmdhYK8XmE59jcrH+j4MYU00p2yqpL362v9ISXYqYt
	 py2VUBzkf0T61jSuuesyWyyrN5BEZK+1O9KSGpP1ro5ewzNaR/9BnyEiV7UZm1GK64w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561167;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VgSECHU3FPSqcOc3D+op5F07PjI6jKOnXypx1ZlcHp4=;
	b=CgOP45d5bNyHUKX0Ub4UzNqbME0iOZApqEyiBn05en8MS75YlHpq/aIHki6dX1wMBKA/
	 uej+/+1bqs/NJp71AaVwZOwrWmadioFcBWKVXMhFgpLEkGyA2cm0E348u7DHa0dbSitCP
	 oLC5IkVMmfYtbc/QBMgr59jt/lHswQ9BBG0+X4dLmZIwW3LKaHSCZ1Fq4UDuRS2s0gfwX
	 CcX11TchGQksqnjBch0v3eSvL0kHyJtDMSTsGRPJTAUs6o3ccw1kjRpKDVJKJf/evXQnS
	 uP8iRJPL6TbwDKjJ+mo3yIkpPM/ZLFpqV5VdjMwcdItE1CfndjHZxY42grBkXgiFs/w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E0BD1F00AF5;
	Tue, 29 Dec 2026 16:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561167;
	bh=VgSECHU3FPSqcOc3D+op5F07PjI6jKOnXypx1ZlcHp4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h1hziIYR5qRTd5sPAQKubxXBaKHQb306twaOGwVVbTq2aKS6QoSbIrNPxHX1XA2g2
	 5++975TKvQj72tznFmwLkGsGifmkHbfEeewRjvaTQqzP1zSFpVfun4zCIRCfUPD8Sd
	 ht0YVJVIVsPAMrhL7g6r3hDVlv3pTBzQB2Bpy1/vAhHDtV1ZopiE+vxUurd1pMgipA
	 cpnPWK+7Ufxtl0NJ6lx8CMqhJ8wIYjYL6AlbD/YFoNvR7UlaK2AdNevwhhkTX59Z8N
	 YQS8uE4UG7LgLzz/gCfJHIfTKUDgzMWf+ICv1i+TSB6TGhznRqFxifmL6Yvd76vEDh
	 AhYyOJZf7iHZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8B00358774;
	Tue, 29 Dec 2026 16:19:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:04 +0200
Subject: [PATCH RFC v2 08/55] dt-bindings: leds: leds-qcom-lpg: Allow using
 NVMEM cells for SDAM
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-b4-spmi-pmic-flat-v2-8-93df25316059@oss.qualcomm.com>
References: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
In-Reply-To: <20261229-b4-spmi-pmic-flat-v2-0-93df25316059@oss.qualcomm.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Sebastian Reichel <sre@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>, 
 Guenter Roeck <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
 linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3108;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EkWItfkkXVWbC6z/G5/nsEe7ikEd5DoMjTHl3S5AppM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM90pTPlYhyPeJtz6NvgteRhU/ao4huQoxnDDm
 64GQ56OOxqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdKQAKCRCLPIo+Aiko
 1eQ9B/0ZA1ViV5AWmRL2yZQDRuGQkQSec0YLyO/FySNwP7dQbrIVASfDDksvn5i/s9yvjMCpC2o
 0WeQtEAAvM6PQsBnw/au2I29ExiqieyT8pkZZ1y8mrZUlm3eA4CU4vGLmxTaZ2PP30B7z4Es1if
 +GT6ytvq1NGefZy+kS7iTxUlLXwox3QLapOgdy/1v2Xu0zwpRj1swWN3qkNWd/yONSpOI4MQJV3
 qcKjMecgL/OktrmNL58CdM1ZhxCu7e1MGswdyKzdNtCu6iXcDGS5GEbIM58xDFVzFm2WSAES363
 sIFlffbpl2/WUElj0atqMD7MY4BzBq6tBfcRGWTLecQuYo1u
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The LPG uses the nvmem property to refer to the SDAM modules with the
channel data and the LUT, which requires each module to be an NVMEM device.
This is not the case for the PMICs described by a single node: they have
one NVMEM device for all SDAM modules and the nvmem property has no way to
select one of them.

Allow describing the modules with the NVMEM cells instead.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/leds/leds-qcom-lpg.yaml    | 56 ++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml b/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
index 3da0fe532e74..f350152779c7 100644
--- a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
+++ b/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
@@ -94,6 +94,22 @@ properties:
       - const: lpg_chan_sdam
       - const: lut_sdam
 
+  nvmem-cells:
+    description:
+      The same SDAM modules as in the nvmem property, described by the cells
+      covering the whole memory of the module (128 bytes). It has to be used if
+      the PMIC provides a single NVMEM device for all of its SDAM modules.
+    minItems: 1
+    items:
+      - description: SDAM module with the channel data
+      - description: SDAM module with the LUT
+
+  nvmem-cell-names:
+    minItems: 1
+    items:
+      - const: lpg_chan_sdam
+      - const: lut_sdam
+
   qcom,pbs:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: >
@@ -142,6 +158,9 @@ patternProperties:
 required:
   - compatible
 
+dependentRequired:
+  nvmem-cells: [ nvmem-cell-names ]
+
 additionalProperties: false
 
 allOf:
@@ -165,6 +184,8 @@ allOf:
       properties:
         nvmem: false
         nvmem-names: false
+        nvmem-cells: false
+        nvmem-cell-names: false
 
   - if:
       properties:
@@ -177,6 +198,10 @@ allOf:
           maxItems: 1
         nvmem-names:
           maxItems: 1
+        nvmem-cells:
+          maxItems: 1
+        nvmem-cell-names:
+          maxItems: 1
 
   - if:
       properties:
@@ -190,6 +215,18 @@ allOf:
           minItems: 2
         nvmem-names:
           minItems: 2
+        nvmem-cells:
+          minItems: 2
+        nvmem-cell-names:
+          minItems: 2
+
+  - if:
+      required:
+        - nvmem
+    then:
+      properties:
+        nvmem-cells: false
+        nvmem-cell-names: false
 
 examples:
   - |
@@ -306,3 +343,22 @@ examples:
         label = "blue";
       };
     };
+  - |
+    #include <dt-bindings/leds/common.h>
+
+    led-controller {
+      compatible = "qcom,pm8350c-pwm";
+
+      #address-cells = <1>;
+      #size-cells = <0>;
+      #pwm-cells = <2>;
+
+      nvmem-cells = <&lpg_chan_sdam>, <&lut_sdam>;
+      nvmem-cell-names = "lpg_chan_sdam", "lut_sdam";
+
+      led@1 {
+        reg = <1>;
+        color = <LED_COLOR_ID_GREEN>;
+        function = LED_FUNCTION_INDICATOR;
+      };
+    };

-- 
2.47.3


