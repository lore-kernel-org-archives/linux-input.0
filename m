Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561200;
	b=o7lMe2q2YIMvBCafCkSi3O1jvQ25+f7ZrAAwXL5v5JP4FTlIP9DmSFdcvWYPKiP5TuJF
	 XTh7tHwg5DHMOkLfKbgVoQUTmMPW/HzA+EavBuxONY3ta48ZAFocsZusnJnhepfUifmTS
	 79KHg0CeI7EjJPETR493v446NrWHAVRLptLOQm5YKNBDX1/SCveg0v7MpNZ1Ia9xf/Mn7
	 UjBidKwwxqYr6zTdL8idztANHOw5sDQSCCWXM5FIpv8I1QNgs2/tBSKfYNNErup5V4Sei
	 YJAwk2jH6Sm1fMt1p2FsxnKiAHLh3EIH3huIF1h9hbXt3Uje1NWaIjjB1MjOSsHU2UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561200;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W6zWSJzZFinusSmMu6L/tsBygXSRE8TeceCeo0bhV1Q=;
	b=QW45zmbFoTG/OKT44oocEp08i/EX0M/gqU2V1+Ld8dwTKOompvAr+HQ/WdgAys+Tbqqw
	 PSDyBnDaZ37lTwdHn7kwURq7oKMo9xzW/Y0Zf8losjdBm4MXchCwpTOsi80sUfk5/PlEN
	 4YkzPnTcj0GanOlNC2Sw+36zvIUPX+FHTavyecdBiL3yOzBFAtEPXoTtpMdyQpsZJ1osG
	 Zy0tDbLrjqd7KIVFkPgxajFaRTfeGdkXOfPam1rrmu19JqFoxPsxBcHcSP+1gV8tgfNdT
	 erokq0XRLoOamIDSSLiOWGHowKYGPRe2LhXVLnyFp9BE+xG1n9co94Ah419Bgt1uxdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYYo8CQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D2D607ABFC;
	Tue, 29 Dec 2026 16:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYYo8CQK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561200;
	b=HAWF/HWq/aUyNMCu2QVAtalUi3L8GSYg6oYCzbw+brcNQXDiS97WLTa/NP4ECFMwJZOT
	 EzSRSP0QQLDZF/kzbcqMCTGW0pOS8Gshaztf/3esi802Fj9KPbLZIWhduFleOxvxO7ddc
	 26FbRh04nYzB0T4UZ/6YG6/ShMHd0F3HEu6lhnYB0h+IQ6F84MXUqF9IKI4tVH5+YXR5P
	 HhNkJhpoygSgGJropWYRUWyVozQpKjr7fwmlA8BUThCvTS1rB7Izvc55jmWcnWJ8YO2Fi
	 bhaJ2BeqoOkzxG52wH5th+bwC2xKDNUzg2n7PE9BdTYZ6ZX+QVVE092b9Ofs3tlRTYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561200;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W6zWSJzZFinusSmMu6L/tsBygXSRE8TeceCeo0bhV1Q=;
	b=lVlu28LyA6DopMapQUw9D1/+P7t3YRPp3IUmserq8NkkqkDyh4yZ6VRZ00I5Wk28ios6
	 1ImeBQa9LBl0NgH8kDY1FNmidjR5bV/fDyi3YVyYnpMak/Q703bk7cQg7YYPF93Ivo+QM
	 nG73lS/3SQa5tULk/W1PtACyeKi+bWvQP7TRt6HdBKOHL5IuknQhICeP4aYoPPvdGYAGv
	 85JX3bMmrnhrKlFikWhD9wUc4p33Qhdwi6pM91c6suFtn9VNxCNbmQjtvDDZZR4C7tHql
	 vvciMq0AGJR48VZ+2GRZer5jQbtW5FANLN8EpLwyvuJ2m3NiTOLL2NTwtroN3j6diqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0A4A1F00AE8;
	Tue, 29 Dec 2026 16:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561200;
	bh=W6zWSJzZFinusSmMu6L/tsBygXSRE8TeceCeo0bhV1Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aYYo8CQKaTi8MsCRZxhRmHELAAz/rdzTJyfyNk5jf8zRoJ3tYE7Ul0yLwpolfuJfl
	 tDnzfWMtb2C9LrEgnYeeAhE3Zn2BW90IlUDdHt7oYeRiDU0O7b/5YQzw1LyUgOWWxX
	 GMZA7mwGgjSbVUhOTcHWwdLq5cyrEz8iV68b8HnQum81npoBaGh1vR5uTxFEZDQMaS
	 c2eJG1KLpxOACxIxPPdnFD42FPSMLZUeNyLamyKDPkAIv/YlUPz7JPcM5WrbSonLXu
	 Dm43W1p+J6pgLoeLx6aEZhmoL52kkfNPGk7+coJAu5XPFh+t5oTmhq9fKFdDD09f2Y
	 L7BgohMmZrQ8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E56615880F;
	Tue, 29 Dec 2026 16:19:25 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:45 +0200
Subject: [PATCH RFC v2 49/55] arm64: dts: qcom: qrb5165-rb5: Describe PMICs
 in the board file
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-49-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16525;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=NVud8DQUudjOCS8hZkYYdEMh9odf+JX0bwoGSp5jkeM=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bx3fxMn+SPsicWa/dePiruqBajM+3iGrvnE73iJZq5Z
 x990aneyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJnO1i/+93Sj+ho7zQvjMy
 S7M4KCv4OmtKhfXlK1nHLmhwJ+5++U30/rX6S3ckrvVV9qxlCPPku/HG8/gX+5Cv4d98eD3allq
 InEwVyr7cK9Lee/5Ay5qfyxOdVX23mh7hPlj+99we/oVP9mrNcZT4pvLI4MP6aTwJfiX/N9y5mP
 m7SbH/ybEUrf07HgeWqxYlVJxK8zWYs9NIiO/KlBcFn5k/7rma9OXT7TaBzMi7Xh80rmoK/e5K3
 LCg44euiWFeAGt+RMr8zvXbfiZmL3dQtn7ecuObiIDrAha7H72qFd1T3jSnHy9cU/ffr/KhXmlA
 ysrEe6K/nhyJ6GBYd3AKgzGfZ79x57S+XLmwlQrJkq6sAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Description of the PMICs is split between the board file and three PMIC
DTSI files, with the latter describing the internals of the PMICs and
the former overriding parts of them. It is hard to see which functions
of the PMIC are used by the board.

Switch to the new bindings, which leave only the board-specific data in
the device tree, and describe the PMICs in the board file. Thermal zones
come from the PMIC DTSI files without changes.

The thermistor zones refer to the ADC channels, which are marked for
monitoring instead of being described again in the adc-tm nodes.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qrb5165-rb5.dts | 668 +++++++++++++++++++------------
 1 file changed, 404 insertions(+), 264 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/qrb5165-rb5.dts b/arch/arm64/boot/dts/qcom/qrb5165-rb5.dts
index e737998cae4b..26c303360e6e 100644
--- a/arch/arm64/boot/dts/qcom/qrb5165-rb5.dts
+++ b/arch/arm64/boot/dts/qcom/qrb5165-rb5.dts
@@ -5,15 +5,15 @@
 
 /dts-v1/;
 
+#include <dt-bindings/iio/qcom,spmi-vadc.h>
+#include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/sound/qcom,q6asm.h>
+#include <dt-bindings/spmi/spmi.h>
 #include <dt-bindings/usb/pd.h>
 #include "sm8250.dtsi"
-#include "pm8150.dtsi"
-#include "pm8150b.dtsi"
-#include "pm8150l.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. Robotics RB5";
@@ -55,7 +55,7 @@ led-user4 {
 			label = "green:user4";
 			function = LED_FUNCTION_INDICATOR;
 			color = <LED_COLOR_ID_GREEN>;
-			gpios = <&pm8150_gpios 10 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8150 10 GPIO_ACTIVE_HIGH>;
 			default-state = "off";
 			panic-indicator;
 		};
@@ -64,7 +64,7 @@ led-wlan {
 			label = "yellow:wlan";
 			function = LED_FUNCTION_WLAN;
 			color = <LED_COLOR_ID_YELLOW>;
-			gpios = <&pm8150_gpios 9 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8150 9 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "phy0tx";
 			default-state = "off";
 		};
@@ -73,7 +73,7 @@ led-bt {
 			label = "blue:bt";
 			function = LED_FUNCTION_BLUETOOTH;
 			color = <LED_COLOR_ID_BLUE>;
-			gpios = <&pm8150_gpios 7 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8150 7 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "bluetooth-power";
 			default-state = "off";
 		};
@@ -162,7 +162,7 @@ vreg_pmu_pcie_1p8: ldo9 {
 
 	thermal-zones {
 		conn-thermal {
-			thermal-sensors = <&pm8150b_adc_tm 0>;
+			thermal-sensors = <&pm8150b_adc ADC5_AMUX_THM3_100K_PU>;
 
 			trips {
 				active-config0 {
@@ -173,8 +173,60 @@ active-config0 {
 			};
 		};
 
+		pm8150-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8150>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+
+				trip2 {
+					temperature = <145000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
+		pm8150b-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8150b>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+
+				trip2 {
+					temperature = <145000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
 		pm8150l-pcb-thermal {
-			thermal-sensors = <&pm8150l_adc_tm 1>;
+			thermal-sensors = <&pm8150l_adc ADC5_AMUX_THM3_100K_PU>;
 
 			trips {
 				active-config0 {
@@ -185,8 +237,34 @@ active-config0 {
 			};
 		};
 
+		pm8150l-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8150l>;
+
+			trips {
+				trip0 {
+					temperature = <95000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <115000>;
+					hysteresis = <0>;
+					type = "hot";
+				};
+
+				trip2 {
+					temperature = <145000>;
+					hysteresis = <0>;
+					type = "critical";
+				};
+			};
+		};
+
 		skin-msm-thermal {
-			thermal-sensors = <&pm8150l_adc_tm 0>;
+			thermal-sensors = <&pm8150l_adc ADC5_AMUX_THM2_100K_PU>;
 
 			trips {
 				active-config0 {
@@ -198,7 +276,7 @@ active-config0 {
 		};
 
 		wifi-thermal {
-			thermal-sensors = <&pm8150_adc_tm 1>;
+			thermal-sensors = <&pm8150_adc ADC5_AMUX_THM2_100K_PU>;
 
 			trips {
 				active-config0 {
@@ -210,7 +288,7 @@ active-config0 {
 		};
 
 		xo-thermal {
-			thermal-sensors = <&pm8150_adc_tm 0>;
+			thermal-sensors = <&pm8150_adc ADC5_XO_THERM_100K_PU>;
 
 			trips {
 				active-config0 {
@@ -580,7 +658,7 @@ lt9611_codec: hdmi-bridge@2b {
 
 		interrupts-extended = <&tlmm 63 IRQ_TYPE_EDGE_FALLING>;
 
-		reset-gpios = <&pm8150l_gpios 5 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&pm8150l 5 GPIO_ACTIVE_HIGH>;
 
 		vdd-supply = <&lt9611_1v2>;
 		vcc-supply = <&lt9611_3v3>;
@@ -700,40 +778,6 @@ &mdss_dsi0_phy {
 	vdds-supply = <&vreg_l5a_0p88>;
 };
 
-&pm8150_adc {
-	channel@4c {
-		reg = <ADC5_XO_THERM_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time = <200>;
-		label = "xo_therm";
-	};
-
-	channel@4e {
-		reg = <ADC5_AMUX_THM2_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time = <200>;
-		label = "wifi_therm";
-	};
-};
-
-&pm8150_adc_tm {
-	status = "okay";
-
-	xo-therm@0 {
-		reg = <0>;
-		io-channels = <&pm8150_adc ADC5_XO_THERM_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time-us = <200>;
-	};
-
-	wifi-therm@1 {
-		reg = <1>;
-		io-channels = <&pm8150_adc ADC5_AMUX_THM2_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time-us = <200>;
-	};
-};
-
 &pcie0 {
 	status = "okay";
 };
@@ -781,163 +825,6 @@ &pcie2_phy {
 	vdda-pll-supply = <&vreg_l9a_1p2>;
 };
 
-&pm8150_gpios {
-	gpio-reserved-ranges = <1 1>, <3 2>, <7 1>;
-	gpio-line-names =
-		"NC",
-		"OPTION2",
-		"PM_GPIO-F",
-		"PM_SLP_CLK_IN",
-		"OPTION1",
-		"VOL_UP_N",
-		"PM8250_GPIO7", /* Blue LED */
-		"SP_ARI_PWR_ALARM",
-		"GPIO_9_P", /* Yellow LED */
-		"GPIO_10_P"; /* Green LED */
-};
-
-&pm8150b_adc {
-	channel@4f {
-		reg = <ADC5_AMUX_THM3_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time = <200>;
-		label = "conn_therm";
-	};
-};
-
-&pm8150b_adc_tm {
-	status = "okay";
-
-	conn-therm@0 {
-		reg = <0>;
-		io-channels = <&pm8150b_adc ADC5_AMUX_THM3_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time-us = <200>;
-	};
-};
-
-&pm8150b_gpios {
-	gpio-line-names =
-		"NC",
-		"NC",
-		"NC",
-		"NC",
-		"HAP_BOOST_EN", /* SOM */
-		"SMB_STAT", /* SOM */
-		"NC",
-		"NC",
-		"SDM_FORCE_USB_BOOT",
-		"NC",
-		"NC",
-		"NC";
-};
-
-&pm8150l_adc {
-	channel@4e {
-		reg = <ADC5_AMUX_THM2_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time = <200>;
-		label = "skin_msm_therm";
-	};
-
-	channel@4f {
-		reg = <ADC5_AMUX_THM3_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time = <200>;
-		label = "pm8150l_therm";
-	};
-};
-
-&pm8150l_adc_tm {
-	status = "okay";
-
-	skin-msm-therm@0 {
-		reg = <0>;
-		io-channels = <&pm8150l_adc ADC5_AMUX_THM2_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time-us = <200>;
-	};
-
-	pm8150l-therm@1 {
-		reg = <1>;
-		io-channels = <&pm8150l_adc ADC5_AMUX_THM3_100K_PU>;
-		qcom,ratiometric;
-		qcom,hw-settle-time-us = <200>;
-	};
-};
-
-&pm8150l_gpios {
-	gpio-line-names =
-		"NC",
-		"PM3003A_EN",
-		"NC",
-		"NC",
-		"PM_GPIO5", /* HDMI RST_N */
-		"PM_GPIO-A", /* PWM */
-		"PM_GPIO7",
-		"NC",
-		"NC",
-		"PM_GPIO-B",
-		"NC",
-		"PM3003A_MODE";
-
-	lt9611_rst_pin: lt9611-rst-state {
-		pins = "gpio5";
-		function = "normal";
-
-		output-high;
-		input-disable;
-		power-source = <0>;
-	};
-};
-
-&pm8150l_lpg {
-	status = "okay";
-
-	#address-cells = <1>;
-	#size-cells = <0>;
-
-	led@1 {
-		reg = <1>;
-		color = <LED_COLOR_ID_GREEN>;
-		function = LED_FUNCTION_HEARTBEAT;
-		function-enumerator = <3>;
-
-		linux,default-trigger = "heartbeat";
-		default-state = "on";
-	};
-
-	led@2 {
-		reg = <2>;
-		color = <LED_COLOR_ID_GREEN>;
-		function = LED_FUNCTION_INDICATOR;
-		function-enumerator = <2>;
-		default-state = "on";
-	};
-
-	led@3 {
-		reg = <3>;
-		color = <LED_COLOR_ID_GREEN>;
-		function = LED_FUNCTION_INDICATOR;
-		function-enumerator = <1>;
-	};
-};
-
-&pon {
-	mode-bootloader = <0x2>;
-	mode-recovery = <0x1>;
-};
-
-&pon_pwrkey {
-	status = "okay";
-};
-
-&pon_resin {
-	status = "okay";
-
-	linux,code = <KEY_VOLUMEDOWN>;
-};
-
 &qupv3_id_0 {
 	status = "okay";
 };
@@ -1107,6 +994,320 @@ can@0 {
 	};
 };
 
+&spmi_bus {
+	pm8150: pmic@0 {
+		compatible = "qcom,pm8150", "qcom,spmi-pmic";
+		reg = <0x0 SPMI_USID>, <0x1 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pm8150 0 0 10>;
+		gpio-reserved-ranges = <1 1>, <3 2>, <7 1>;
+		gpio-line-names =
+			"NC",
+			"OPTION2",
+			"PM_GPIO-F",
+			"PM_SLP_CLK_IN",
+			"OPTION1",
+			"VOL_UP_N",
+			"PM8250_GPIO7", /* Blue LED */
+			"SP_ARI_PWR_ALARM",
+			"GPIO_9_P", /* Yellow LED */
+			"GPIO_10_P"; /* Green LED */
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pm8150_adc ADC5_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		mode-bootloader = <0x2>;
+		mode-recovery = <0x1>;
+
+		pm8150_adc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+			#thermal-sensor-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_REF_GND>;
+				label = "ref_gnd";
+			};
+
+			channel@1 {
+				reg = <ADC5_1P25VREF>;
+				label = "vref_1p25";
+			};
+
+			channel@6 {
+				reg = <ADC5_DIE_TEMP>;
+				label = "die_temp";
+			};
+
+			channel@4c {
+				reg = <ADC5_XO_THERM_100K_PU>;
+				qcom,ratiometric;
+				qcom,hw-settle-time = <200>;
+				label = "xo_therm";
+				qcom,adc-tm;
+			};
+
+			channel@4e {
+				reg = <ADC5_AMUX_THM2_100K_PU>;
+				qcom,ratiometric;
+				qcom,hw-settle-time = <200>;
+				label = "wifi_therm";
+				qcom,adc-tm;
+			};
+		};
+
+		pwrkey {
+			debounce = <15625>;
+			bias-pull-up;
+			linux,code = <KEY_POWER>;
+		};
+
+		resin {
+			debounce = <15625>;
+			bias-pull-up;
+			linux,code = <KEY_VOLUMEDOWN>;
+		};
+	};
+
+	pm8150b: pmic@2 {
+		compatible = "qcom,pm8150b", "qcom,spmi-pmic";
+		reg = <0x2 SPMI_USID>, <0x3 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pm8150b 0 0 12>;
+		gpio-line-names =
+			"NC",
+			"NC",
+			"NC",
+			"NC",
+			"HAP_BOOST_EN", /* SOM */
+			"SMB_STAT", /* SOM */
+			"NC",
+			"NC",
+			"SDM_FORCE_USB_BOOT",
+			"NC",
+			"NC",
+			"NC";
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pm8150b_adc ADC5_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		pm8150b_adc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+			#thermal-sensor-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_REF_GND>;
+				label = "ref_gnd";
+			};
+
+			channel@1 {
+				reg = <ADC5_1P25VREF>;
+				label = "vref_1p25";
+			};
+
+			channel@6 {
+				reg = <ADC5_DIE_TEMP>;
+				label = "die_temp";
+			};
+
+			channel@9 {
+				reg = <ADC5_CHG_TEMP>;
+				label = "chg_temp";
+			};
+
+			channel@4f {
+				reg = <ADC5_AMUX_THM3_100K_PU>;
+				qcom,ratiometric;
+				qcom,hw-settle-time = <200>;
+				label = "conn_therm";
+				qcom,adc-tm;
+			};
+		};
+
+		pm8150b_typec: typec {
+			vdd-pdphy-supply = <&vreg_l2a_3p1>;
+
+			connector {
+				compatible = "usb-c-connector";
+
+				power-role = "source";
+				data-role = "dual";
+				self-powered;
+
+				vbus-supply = <&pm8150b_vbus>;
+
+				source-pdos = <PDO_FIXED(5000, 3000,
+							 PDO_FIXED_DUAL_ROLE |
+							 PDO_FIXED_USB_COMM |
+							 PDO_FIXED_DATA_SWAP)>;
+
+				altmodes {
+					displayport {
+						svid = /bits/ 16 <0xff01>;
+						vdo = <0x00001c46>;
+					};
+				};
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+						pm8150b_hs_in: endpoint {
+							remote-endpoint = <&usb_1_dwc3_hs_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+						pm8150b_typec_mux_in: endpoint {
+							remote-endpoint = <&redriver_usb_con_ss>;
+						};
+					};
+
+					port@2 {
+						reg = <2>;
+
+						pm8150b_typec_sbu_out: endpoint {
+							remote-endpoint = <&redriver_usb_con_sbu>;
+						};
+					};
+				};
+			};
+		};
+
+		pm8150b_vbus: regulator-usb-vbus {
+			regulator-min-microamp = <500000>;
+			regulator-max-microamp = <3000000>;
+		};
+	};
+
+	pm8150l: pmic@4 {
+		compatible = "qcom,pm8150l", "qcom,spmi-pmic";
+		reg = <0x4 SPMI_USID>, <0x5 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pm8150l 0 0 12>;
+		gpio-line-names =
+			"NC",
+			"PM3003A_EN",
+			"NC",
+			"NC",
+			"PM_GPIO5", /* HDMI RST_N */
+			"PM_GPIO-A", /* PWM */
+			"PM_GPIO7",
+			"NC",
+			"NC",
+			"PM_GPIO-B",
+			"NC",
+			"PM3003A_MODE";
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pm8150l_adc ADC5_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		pm8150l_adc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+			#thermal-sensor-cells = <1>;
+
+			channel@0 {
+				reg = <ADC5_REF_GND>;
+				label = "ref_gnd";
+			};
+
+			channel@1 {
+				reg = <ADC5_1P25VREF>;
+				label = "vref_1p25";
+			};
+
+			channel@6 {
+				reg = <ADC5_DIE_TEMP>;
+				label = "die_temp";
+			};
+
+			channel@4e {
+				reg = <ADC5_AMUX_THM2_100K_PU>;
+				qcom,ratiometric;
+				qcom,hw-settle-time = <200>;
+				label = "skin_msm_therm";
+				qcom,adc-tm;
+			};
+
+			channel@4f {
+				reg = <ADC5_AMUX_THM3_100K_PU>;
+				qcom,ratiometric;
+				qcom,hw-settle-time = <200>;
+				label = "pm8150l_therm";
+				qcom,adc-tm;
+			};
+		};
+
+		pinctrl {
+			lt9611_rst_pin: lt9611-rst-state {
+				pins = "gpio5";
+				function = "normal";
+
+				output-high;
+				input-disable;
+				power-source = <0>;
+			};
+		};
+
+		pwm {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#pwm-cells = <2>;
+
+			led@1 {
+				reg = <1>;
+				color = <LED_COLOR_ID_GREEN>;
+				function = LED_FUNCTION_HEARTBEAT;
+				function-enumerator = <3>;
+
+				linux,default-trigger = "heartbeat";
+				default-state = "on";
+			};
+
+			led@2 {
+				reg = <2>;
+				color = <LED_COLOR_ID_GREEN>;
+				function = LED_FUNCTION_INDICATOR;
+				function-enumerator = <2>;
+				default-state = "on";
+			};
+
+			led@3 {
+				reg = <3>;
+				color = <LED_COLOR_ID_GREEN>;
+				function = LED_FUNCTION_INDICATOR;
+				function-enumerator = <1>;
+			};
+		};
+	};
+};
+
 &swr0 {
 	status = "okay";
 
@@ -1480,67 +1681,6 @@ &qup_spi0_data_clk {
 	bias-disable;
 };
 
-&pm8150b_vbus {
-	regulator-min-microamp = <500000>;
-	regulator-max-microamp = <3000000>;
-	status = "okay";
-};
-
-&pm8150b_typec {
-	status = "okay";
-
-	vdd-pdphy-supply = <&vreg_l2a_3p1>;
-
-	connector {
-		compatible = "usb-c-connector";
-
-		power-role = "source";
-		data-role = "dual";
-		self-powered;
-
-		vbus-supply = <&pm8150b_vbus>;
-
-		source-pdos = <PDO_FIXED(5000, 3000,
-					 PDO_FIXED_DUAL_ROLE |
-					 PDO_FIXED_USB_COMM |
-					 PDO_FIXED_DATA_SWAP)>;
-
-		altmodes {
-			displayport {
-				svid = /bits/ 16 <0xff01>;
-				vdo = <0x00001c46>;
-			};
-		};
-
-		ports {
-			#address-cells = <1>;
-			#size-cells = <0>;
-
-			port@0 {
-				reg = <0>;
-				pm8150b_hs_in: endpoint {
-					remote-endpoint = <&usb_1_dwc3_hs_out>;
-				};
-			};
-
-			port@1 {
-				reg = <1>;
-				pm8150b_typec_mux_in: endpoint {
-					remote-endpoint = <&redriver_usb_con_ss>;
-				};
-			};
-
-			port@2 {
-				reg = <2>;
-
-				pm8150b_typec_sbu_out: endpoint {
-					remote-endpoint = <&redriver_usb_con_sbu>;
-				};
-			};
-		};
-	};
-};
-
 &usb_1_qmpphy_dp_in {
 	remote-endpoint = <&mdss_dp_out>;
 };

-- 
2.47.3


