Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343761;
	b=XeBvxYqLVAhd/+LBokDxeEE2G0yDCJAuSoDMdqwijeG2Dicl+FSTSzYM+b8hs/Rzz/vs
	 LKLP/8JdUs/3Tbl4XmC5QYkgvhg7slQLitXmxqANuBJbKM0x6eB7VTV3j+lVs14zIQOW/
	 ESi33W6pbTGH2JkWepC2Dnf8r5S/fdKl841Z0BODKiSbO7F7DW67EvS55E40Fv0KEQpZw
	 /42d6JxTSVFplU26a3kAEzFirer5PE7ziaNYbrHWLAbZ1aXXn4gqwWcmH7F+AsSjnVGyb
	 6XyaOardvKYKVhAYLM0NubeWiuYSyo22V321fUsv84NCdi68fUPuVqSYN/IhNyinqmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343761;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vKFvMCI+FH/FMW54RQifBiQTiHSDJXF8EG08Ww9TYGM=;
	b=fk4IQiLYpBOdPg+H3YvXd6vrUJDaLs7XghOd3C8+pW919LCx6rOYGcFDmMD1P28cug+v
	 Xc1z5+dZSC8UhB49vjBhRFMmqh/uVcDmkloUFqEbERPYWBE1LFldT9WkAIplC5jS+ikhn
	 7C3uJcR0Ib2wZT6PtXT7vnfCuFbO8tzw0Ks7N6lasm7iHghjFrPu1jFwxX9pMV8OVnecK
	 3yIjLb/gA91hmdCTXKVfn2fePJ6yG4P8/JJGHG2ObBhYIUpzS6SWCAdkdR2zACfFamqOj
	 Gy6OTrh9kwgq9SyucRER+QjIHJ62y9BOja1G7NN31IQHtEaZA6dAECQaFuwStxDtCoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X43rJVTm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBB1606A320;
	Sun, 27 Dec 2026 03:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X43rJVTm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343760;
	b=D0briJVpyPJGn3x2+7XHvVaDsodOjKhxSfnu2QntfClWfYXhxvXS/jcZucg7/+5AGEbb
	 n/RVmPeKb4C0dsLdE2CoLtjL42ySk+QoSzOr1KcdBxXQRernjndRBKBuSIvVmllZ2OnKQ
	 lsAyC+E7pCN9OSG+CA2cWlrLqgetOGkqvg8lrY2XmxL/oWk5n7lcq60ddEjPwKEMKRA6t
	 URt1WKFo6upJcVc3cAsJpSO+AhKG5Lu/6aNOHAv5FqKBVJhYkQVQdQfx4GxKlfGz6cfvd
	 hSXRpho1pwRkcINt3wyhEIaRqXss7nW38kY5OAMO1MqZwdl+DHrPi6GEdbD7r4EPN/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343760;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vKFvMCI+FH/FMW54RQifBiQTiHSDJXF8EG08Ww9TYGM=;
	b=AqCZiP+mAfVHW/hiw6mwz7MSgB8itDzw7Cy9Pa9wba0DnpANHknuBqMis1c+Q8FZ/swW
	 xLbp5ZtTxeLMHXTxXboHdoebfQ7GeccOVOgBbfLMKYFbzqcWnAZdJK/aNV1yyTIFRlVEs
	 RI1tXFgVsPvGyRcb0GcvPaFKmtXStcGZWLTMLC79FRH0BOZjYqYPQpUKZaVoX/a6ImK28
	 N1o0BbzTGBxZTOaMr3906BH0lWQuzqKGxuYtcDg0r2nYI0KyuBs0AJQsLbNl55jveB8Lu
	 Oj00UHfTedR+iMLj82gRdHcyOPLYF+/8FtcoCAMaMJZZnmzsKC8AnpnmzJbjJ7nT6/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A71C51F000DE;
	Sun, 27 Dec 2026 03:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343760;
	bh=vKFvMCI+FH/FMW54RQifBiQTiHSDJXF8EG08Ww9TYGM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=X43rJVTmx3xr+u7PGpb9oJ5JJGNJkDmJLbsX/Zgs77RJWX3CzeIXtuCXASVEn28fD
	 PWZKM8Xr3FwMVOujmVKaIODP37oqMvwXRWtklT6fIDnM8TrSLRGS7gK+obamPbi73G
	 Q06Yy8f2tMUieBXVvs62PEH1lz7yVpe68OQTmAFGg12VgsD1Uy4/DgyfuE1acfILRj
	 dNnneolhpDW9r/bITYzO7q9P4vheVWIlIszGmBOJT5wSn4RCt/hq5smmDeKcnY9i1M
	 b2antXDdOKvT1gzzARpW/evc1BVNOoPrzpu58Wws/qDaG/LEu6Gd7U64A6yjEdPvsw
	 aGXb7EjHaKUoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3321957F06;
	Sun, 27 Dec 2026 03:55:59 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:06 +0200
Subject: [PATCH RFC 02/48] dt-bindings: leds: leds-qcom-lpg: Allow using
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-2-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2832;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I/u15OLiBATCQosvxaOss6w2kmgCUPtte82dxqdy+Zw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIwe0UhrFD00BV0uB/JS7La8I/c8hwdVPZxab
 a8HfGFZAymJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMHgAKCRCLPIo+Aiko
 1WQoCACVYprXMdFbrd/6oyrsEB8nmiKvRxnfmh+Ne5OBLJ2fwsyF/SbOsiXGzQ9wRG7BBa/ieGg
 TQ9T+sIU2qSTqCCJ2Ff4C2IyhqM8XK/IRtpDixNhgTMn7Y3sbRgBsnjag19LepDk6Qbzntzlor6
 QQBTsTQ7CX/1IXCb8LnuweKqu8uKXswqXLI3AHnc/GdyKal68/a7Fw1unPIw38Oi2O7LrFP4Bpx
 oze4GQK1FWC/ME5EdW43rGgIL157QK30B6rtbjRz/gJlC3tt1oEORnXCE5auIObY237XJdtFC1E
 XAxyW7vlC3mFE/9ZqbRFg3JZZxLkaHPI5v3y01VCnLpkUiQp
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
 .../devicetree/bindings/leds/leds-qcom-lpg.yaml    | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml b/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
index 3da0fe532e74..893081907ce5 100644
--- a/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
+++ b/Documentation/devicetree/bindings/leds/leds-qcom-lpg.yaml
@@ -94,6 +94,20 @@ properties:
       - const: lpg_chan_sdam
       - const: lut_sdam
 
+  nvmem-cells:
+    description:
+      The same SDAM modules as in the nvmem property, described by the cells
+      covering the whole memory of the module (128 bytes). It has to be used if
+      the PMIC provides a single NVMEM device for all of its SDAM modules.
+    minItems: 1
+    maxItems: 2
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
@@ -165,6 +179,8 @@ allOf:
       properties:
         nvmem: false
         nvmem-names: false
+        nvmem-cells: false
+        nvmem-cell-names: false
 
   - if:
       properties:
@@ -177,6 +193,10 @@ allOf:
           maxItems: 1
         nvmem-names:
           maxItems: 1
+        nvmem-cells:
+          maxItems: 1
+        nvmem-cell-names:
+          maxItems: 1
 
   - if:
       properties:
@@ -190,6 +210,18 @@ allOf:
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
@@ -306,3 +338,22 @@ examples:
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


