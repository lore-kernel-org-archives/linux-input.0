Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561200;
	b=MAHvsiS1NZu6YWPDnKFjFbLvLmKYwJoWFWd1hPNsqKGA29+KPgNJg/Kwqypgfkyr9Jd5
	 KTxJQDOoeXPNVejX4zh9IgsFnrIvC5b9Y6V8FpI+Nvjbz3UuCj2OaiVHOKucLiGtoxQ/Z
	 nkRbP5P0sTB+L/bGURO+K6QuG83gqaMxz/mzgS2+BnEYWK82mdU5ulDQzP9U1jqS1Bpwp
	 l8kjUdHuWPj6YLlvLRjey5QaLylbUa/g4YJ675vaoet8gMGdMc//3U1e/hIyAsIxIGwNA
	 jKdPZNgIinyQq0p9aePL6P7bJpiMOqiU0VpTyyckLh7rWnIZdkncRoMV+bIH1F0O/SA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561200;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uVL/q2DYApgIllpWWAImUtnUlBWjP8IkbyE2cADyWo8=;
	b=BHbVIU5krK4QSLiimjY9aKk7jSeB8mXmB+Z8Myl1V2o0waEEqIuftoM0S9V3uAYssmQd
	 YgXno7nfN+xviqBZYcogvT+30Ga9ze50Clh8ZeV3tv6urKiLDPFDS3n5tXU0NiiUKzn/W
	 VSqsFC3nxrynWbsG8dcJYsVlS30oZqESVq3rFDpyspc6+gKxvnFtX75dlAxeheTxunVBz
	 x3gARIEA2IQrt3WUVNMGuTqYY486qT5yvd9dQ13Qwh+E9Ukp0Y+mP3y454bfE+9maZ90o
	 HUOrgMUU4E/hX3m+bPHgpRYlCS04I4xUFcy7PJew32tVT5oxqjtKNDGd8CRh/7zkcLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytl13yq8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4B7607B82E;
	Tue, 29 Dec 2026 16:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytl13yq8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561200;
	b=MCiWx505TG9JB1pn5AwmECYRWXoJoBwwyxdAUYQFU+BMbQDen0gSMBBhSjJISNvuetVv
	 iO8XQZoLPajhFa4M3kR74rgnEvL39fnRJWr15+nhacIGTvvu4/XLiTPQFH4Nx1SNFvjcY
	 NYMl83y1R9Na4s5kemuSQHD1p38ZEw/q4taujrYHrJ+Jv/sAPP8c2fWI/aO6GDp+kO4Vb
	 WKir/d078OVwuy+kXdGVhqgqZdUhot9oCgY31A7Q+NanqiVprzkCLA+IiIUBx64VZVHtQ
	 dOQ0cqAmGMjkeanTSYVy2fiVFUWfLlK4tSjgQu1J7LcikRdfl52GIgWkcuv+zGCgdIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561200;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uVL/q2DYApgIllpWWAImUtnUlBWjP8IkbyE2cADyWo8=;
	b=lxQr/nxGALBNIiRV5kjo+MuBg+rmwGkUOckuxFil8srQhAIQzldUm6UiE4L0/1G/TswT
	 y21CEZVpYcywsOmw+Zr41OW0tUxWlxQma2uDH7YOTn4c++MFhOrdsidr6y67DB4ug/vxr
	 YNHz/vtv1yjWWlYLSvaeq4v+diGAgDZYcLvLToofWPg2IteVCcBip4VaAfgismb5LWqGH
	 KLOsRtm7yNcTR04S+0TogUTRCiRRQB5OCAYrOQpTjSGmMl3eAcifSCOKa2P0HCTIJtu/S
	 SKX1eoKEmPaJ56Q6foc3QNJXuNqVsYNymCqNkpBNdDYMScrybVCRIoCCExQNGiOr/HQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EEE5F1F01552;
	Tue, 29 Dec 2026 16:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561200;
	bh=uVL/q2DYApgIllpWWAImUtnUlBWjP8IkbyE2cADyWo8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ytl13yq81VQE9wVv4fG8/otx0yq6GL2bO6H7wnz1wcPim0tiXuUZ6BE19FEszPqg1
	 O2Nx3iJooarNU91TJBlnARS+Namc5+Jubdf/8EapClCgMeXGwWSTRkKcCz/sM0DTPl
	 GLXmaoK5DN2nTs2hQpkLVT0xHZuJJvC/U3BC8m53S7TsqWvgjQXjwIfT2yDY2TwPdE
	 Ht6Wr2PyIj0XzneYfG/vvueRimc7yhhOXs41hrouk0fDjyjJhSTDtxXse72KM4hYb3
	 rEYKEqpIYiIYawbmUzFeX8EpdFPoCPvB4MCvBs8WJnF37wCrKph7P8+3ugyBz/glxw
	 DPOLNyt0ZTHlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9656558826;
	Tue, 29 Dec 2026 16:19:27 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:51 +0200
Subject: [PATCH RFC v2 55/55] arm64: dts: qcom: apq8016-sbc: Switch to the
 new PM8916 bindings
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-55-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4049;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vMlkqflWxWg4HOYzeuyUQn2SwIzjnJkJ4Rjdi/yQ3XU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM918gJ40TZO+7D6mpA52f7HZv/T+FFQAfPpOD
 +Dy0j2qu6mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdfAAKCRCLPIo+Aiko
 1bmEB/0asK0G/OuIFShALsvyK3eWzVc1OxmAppz3srFG+GxYbRHi/xJR/w6pUlgo4IADwN2nLSL
 yCGXGfno+GXrfUI2/WiHqQE+JwfOdt5GvW/+2cf4W1Ic1f5Z/7OR0nVJqZibdcaSlxPhVTCmuWl
 mJLfKddpi22qVZtn0tQ8DgujmbfkbiJBOdfOZAP1d67dFy5TAu9piPmjtiVcf2pC83qkQHWcpid
 a03lnKOFcyo0C5ExN4LlZv1wk9GBcGFTBXV6BGanJtyWj4xv5upQbDd0gXBzLuocUheUqBfQRX2
 DadfPHMARdCUHpSCdPKon01gAn5p+sBT22fcPs1sLcU7RKOt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

DB410c uses the deprecated PM8916 bindings, which describe the PMIC with
two device nodes and a subnode for each function.

Use the PM8916 described with a single node. The GPIOs and the MPPs are
now lines of the PMIC node, the MPPs following the four GPIOs, so the
LEDs on MPP2 and MPP3 become lines 6 and 7. The MPP pin states move to
the pinctrl subnode, and the PMIC node holds the default state of
MPP4 instead of the former MPP controller.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/apq8016-sbc.dts | 49 ++++++++++++++++----------------
 1 file changed, 24 insertions(+), 25 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts b/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
index d3520696168f..d39c7a8dadc7 100644
--- a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
+++ b/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916-legacy.dtsi"
+#include "msm8916-pm8916.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
@@ -46,7 +46,7 @@ ramoops@bff00000 {
 
 	usb2513 {
 		compatible = "smsc,usb3503";
-		reset-gpios = <&pm8916_gpios 3 GPIO_ACTIVE_LOW>;
+		reset-gpios = <&pm8916 3 GPIO_ACTIVE_LOW>;
 		initial-mode = <1>;
 	};
 
@@ -112,7 +112,7 @@ led-3 {
 			label = "apq8016-sbc:green:user3";
 			function = LED_FUNCTION_DISK_ACTIVITY;
 			color = <LED_COLOR_ID_GREEN>;
-			gpios = <&pm8916_gpios 1 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8916 1 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "mmc1";
 			default-state = "off";
 		};
@@ -120,7 +120,7 @@ led-3 {
 		led-4 {
 			label = "apq8016-sbc:green:user4";
 			color = <LED_COLOR_ID_GREEN>;
-			gpios = <&pm8916_gpios 2 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8916 2 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "none";
 			panic-indicator;
 			default-state = "off";
@@ -130,7 +130,7 @@ led-5 {
 			label = "apq8016-sbc:yellow:wlan";
 			function = LED_FUNCTION_WLAN;
 			color = <LED_COLOR_ID_YELLOW>;
-			gpios = <&pm8916_mpps 2 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8916 6 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "phy0tx";
 			default-state = "off";
 		};
@@ -139,7 +139,7 @@ led-6 {
 			label = "apq8016-sbc:blue:bt";
 			function = LED_FUNCTION_BLUETOOTH;
 			color = <LED_COLOR_ID_BLUE>;
-			gpios = <&pm8916_mpps 3 GPIO_ACTIVE_HIGH>;
+			gpios = <&pm8916 7 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "bluetooth-power";
 			default-state = "off";
 		};
@@ -280,6 +280,22 @@ &mpss_mem {
 	reg = <0x0 0x86800000 0x0 0x2b00000>;
 };
 
+&pm8916 {
+	gpio-line-names =
+		"USR_LED_3_CTRL",
+		"USR_LED_4_CTRL",
+		"USB_HUB_RESET_N_PM",
+		"USB_SW_SEL_PM",
+		/* MPPs: */
+		"VDD_PX_BIAS",
+		"WLAN_LED_CTRL",
+		"BT_LED_CTRL",
+		"GPIO-F"; /* LS_EXP_GPIO_F, LSEC pin 28 */
+
+	pinctrl-names = "default";
+	pinctrl-0 = <&ls_exp_gpio_f>;
+};
+
 &pm8916_codec {
 	status = "okay";
 	qcom,mbhc-vthreshold-low = <75 150 237 450 500>;
@@ -680,13 +696,7 @@ msm_key_volp_n_default: msm-key-volp-n-default-state {
 	};
 };
 
-&pm8916_gpios {
-	gpio-line-names =
-		"USR_LED_3_CTRL",
-		"USR_LED_4_CTRL",
-		"USB_HUB_RESET_N_PM",
-		"USB_SW_SEL_PM";
-
+&pm8916_pinctrl {
 	usb_hub_reset_pm: usb-hub-reset-pm-state {
 		pins = "gpio3";
 		function = PMIC_GPIO_FUNC_NORMAL;
@@ -726,17 +736,6 @@ pm8916_gpios_leds: pm8916-gpios-leds-state {
 
 		output-low;
 	};
-};
-
-&pm8916_mpps {
-	gpio-line-names =
-		"VDD_PX_BIAS",
-		"WLAN_LED_CTRL",
-		"BT_LED_CTRL",
-		"GPIO-F"; /* LS_EXP_GPIO_F, LSEC pin 28 */
-
-	pinctrl-names = "default";
-	pinctrl-0 = <&ls_exp_gpio_f>;
 
 	ls_exp_gpio_f: pm8916-mpp4-state {
 		pins = "mpp4";
@@ -746,7 +745,7 @@ ls_exp_gpio_f: pm8916-mpp4-state {
 		power-source = <PM8916_MPP_L5>;	/* 1.8V */
 	};
 
-	pm8916_mpps_leds: pm8916-mpps-state {
+	pm8916_mpps_leds: pm8916-mpps-leds-state {
 		pins = "mpp2", "mpp3";
 		function = "digital";
 

-- 
2.47.3


