Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798343796;
	b=KG0xiCGCEBD0M3y3zQlQaGZSPyGRDFH99315vIrgKCGleokteVH1700LsONykoLkuWJg
	 S3vMdZ1+DX6Dq8prrib3bRt9uBIytUzdWPZDv4g67CNt95Mur/yYsWQ5h0uqWP+eN87qP
	 v/Q8Gjdr7rcCzF1Z8F6yjSZ96HtFOCJJl0eVgtRA/CgzZLmFEBtIFxqMDRTskEV9L3co1
	 mCFlxs49e0ukLOsluqAw2I0O5TG6VQK69qE9Q8x6A9PfaacfSjIs5J+E2CwkETo3Q3+x3
	 VWyMFMCgFOivbPrnDm2NFCVgHbTcnp0CQPFmysey+ev6xYPPZtyIVp4F/NebNVq/nOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343796;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YTEkcm5ohM5avzSROE9YQ43w11ie4fbQwJbqpzH9/xc=;
	b=P0Fpr64YcSf0dob35cQOAD1ECGYQqAKVC3Py47enx9VfFu9JJcdOy48wOxmtGG10Hocu
	 tC1xPpoANbp8r/Lmg7GL1J9IWvpXamLsSaOhh2pba8OZTZmEE8x+O8tB9/XtMbRNuOuTG
	 0tgWx3K3Gn0uV5O+6OyTzrViy0ryCtYPmq6CGAJw+mNavF267x4ycPi+53WPRQfeDEYiu
	 9CZzBGL7jpsaQymbsfIkf/TCgRGUKt93Zeh8jKkLdiDvKyfTHhAwMwlr/ED3qGgfJg/IP
	 yCmP6l17prpanNK1Ko6Oun+8FP2JtL9o5ZUdr7wByOUekBilzOfPcL7nCuElQj+6UXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKX9heG9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA16660768D2;
	Sun, 27 Dec 2026 03:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKX9heG9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798343795;
	b=yEPr4jrTR8XO7adz3KQj/p28LhBV5tiEYb3l42s+I/PqQpuIdxft1YtMOQ3qMPsRSDUS
	 KMvFVTyDqI6TnQkEGW///j8uRc+7pgPwjyBDZupIChpD0X2wkSWKW1r7FUDYZCiyIqx1z
	 BgDrJRnd9bl2uPQZ5UoRzkRZobHSVxZHR1TdIWcdqQ7olUzD3UGJ4uvHBu1kTt6HuzFYv
	 4dQ0vwU04Csw0Y6LTsWeU2r9ZR25uajyia1cTyE0RUlcK9xCGvdgIWcK84QVXmKmszpBf
	 zXCXvBP1ncd1ThL4seP4pTM0YBlO4Gs9de3eUAth2+YCEpmCyRCtKLFOlfZ3Jqa9PSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798343795;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YTEkcm5ohM5avzSROE9YQ43w11ie4fbQwJbqpzH9/xc=;
	b=C/FYygHE4ioPukntmJt2KgeRkzGBGKzRLlGfSDN27Kh4RbLdvV402OoOuFXfueMm/kFp
	 Df+56x0FmoqR23Ufh5uyAVXdlwPhkcx6r9FyhveB9GZrpoE8JmMTR+W+8okLJyKlWHZu9
	 wg9Z7LqWFVHxVtz6cVNX7la0PCCovv+NPmxm3QX8uCkidnfji1H/hiApDulufSnmuQ/Z4
	 XKI+ErnB+0gvlJ2t0yy4Ye63Hf1vJUOioWVE/z+uFuH3DADXbBXQtvdstmFuwfJfqgq46
	 ehr69+so9hydfR8WTHgOefslT7y14kTw7n/85nzjKSbTKi3qIT42N3a0jWFiipcEO6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 879241F00AFE;
	Sun, 27 Dec 2026 03:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798343795;
	bh=YTEkcm5ohM5avzSROE9YQ43w11ie4fbQwJbqpzH9/xc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OKX9heG9C2lbTzsIQ2l7cHuJ+Een4Dwni34BTpHSCegrpgjNKo/rj1s4xKt3rVM7N
	 3Y8uz6oCWVkKCdJd9alXrE3f22b9QF2gvMa0+uvwa4iqSX6/M4dHSbwBKa55tupBDW
	 N6MBweZKOmqc0pd+U9TB25bcaWQZk6agUUMS8SCArrfaC782r6RbTe9jpyn5bWPPqL
	 kWwi9ex7xa1w6kGHN6v0FMDS8k8sV+htNtsuE6BPMCPjpwRBW2PaHbwiQtgk9cPFRk
	 3bapOje5VHg5zxwyqCKKtHKsURXaXMjmaN7jIn+Z0buh4SWPQGQ3noVTi46rStboef
	 UybhPcoW6KwBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CFA357FB3;
	Sun, 27 Dec 2026 03:56:11 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sun, 27 Dec 2026 05:55:51 +0200
Subject: [PATCH RFC 47/48] arm64: dts: qcom: msm8916: Describe PM8916 with
 a single node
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
Message-Id: <20261227-b4-spmi-pmic-flat-v1-47-b3488aad9392@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3335;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1SbpVqb6IFRMkgd5/U2QPcDB8V6fEgOMZCF0m14E4gY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMIxKLsDCNoNFiTGnlPDSKhEce8iW38ud/3dKt
 YtTq+Opw4CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazCMSgAKCRCLPIo+Aiko
 1dqKB/97/iTWmYuAFuc06Lf/22kPazs3hmKXLzAMDhy6YaPgT57ZcLwbUDYV3SFyNkFVNdGYbDc
 rVuF2w9e2BUJJ/V8l3ZG6hiobDnrEmfO7KCyFrUCmwoF1Czrnc6z+jLDEtK5KAusmW7fknbNLLq
 ttQS27yNRGv68I/8n5duCOj7dD74xd/MScYaysmx7/W9fG9k2GrIvjSnCGyyERh0mUolGDyIHIb
 PfCv3gepDFKkaRIp/NiLy1rqLj+nOXIR0FJCjQp5Y/qeB4IRDooVT13UHNLVuZ31TV2e2/Vyife
 iAPsPtdqCqkdFC5gUKtMtdzqwyvh9piTpwpXPFfrIzpsHf/k
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The devices using PM8916 have to use pm8916.dtsi, which describes the
PMIC with two device nodes and a subnode for each function, repeating the
register offsets and interrupts, which are fixed by the PMIC type.

Add the PMIC described using the new bindings together with the regulators
common to most of the MSM8916 devices. The audio codec and the reset key
are disabled by default, as they depend on the board.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi | 130 +++++++++++++++++++++++++++
 1 file changed, 130 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi b/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi
new file mode 100644
index 000000000000..d81d9758a633
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi
@@ -0,0 +1,130 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <dt-bindings/iio/qcom,spmi-vadc.h>
+#include <dt-bindings/input/linux-event-codes.h>
+#include <dt-bindings/spmi/spmi.h>
+
+#include "msm8916.dtsi"
+#include "msm8916-pm8916-regulators.dtsi"
+
+/ {
+	thermal-zones {
+		pm8916-thermal {
+			polling-delay-passive = <100>;
+
+			thermal-sensors = <&pm8916>;
+
+			trips {
+				trip0 {
+					temperature = <105000>;
+					hysteresis = <0>;
+					type = "passive";
+				};
+
+				trip1 {
+					temperature = <125000>;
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
+	};
+};
+
+&spmi_bus {
+	pm8916: pmic@0 {
+		compatible = "qcom,pm8916", "qcom,spmi-pmic";
+		reg = <0x0 SPMI_USID>, <0x1 SPMI_USID>;
+
+		gpio-controller;
+		#gpio-cells = <2>;
+		gpio-ranges = <&pm8916 0 0 4>;
+
+		interrupt-controller;
+		#interrupt-cells = <2>;
+
+		#thermal-sensor-cells = <0>;
+		io-channels = <&pm8916_vadc VADC_DIE_TEMP>;
+		io-channel-names = "thermal";
+
+		mode-bootloader = <0x2>;
+		mode-recovery = <0x1>;
+
+		pm8916_vadc: adc {
+			#address-cells = <1>;
+			#size-cells = <0>;
+			#io-channel-cells = <1>;
+
+			channel@0 {
+				reg = <VADC_USBIN>;
+				qcom,pre-scaling = <1 10>;
+			};
+
+			channel@7 {
+				reg = <VADC_VSYS>;
+				qcom,pre-scaling = <1 3>;
+			};
+
+			channel@8 {
+				reg = <VADC_DIE_TEMP>;
+			};
+
+			channel@9 {
+				reg = <VADC_REF_625MV>;
+			};
+
+			channel@a {
+				reg = <VADC_REF_1250MV>;
+			};
+
+			channel@e {
+				reg = <VADC_GND_REF>;
+			};
+
+			channel@f {
+				reg = <VADC_VDD_VADC>;
+			};
+		};
+
+		pm8916_codec: audio-codec {
+			vdd-cdc-io-supply = <&pm8916_l5>;
+			vdd-cdc-tx-rx-cx-supply = <&pm8916_l5>;
+			vdd-micbias-supply = <&pm8916_l13>;
+			#sound-dai-cells = <1>;
+			status = "disabled";
+		};
+
+		pm8916_mpps: mpps {
+			gpio-controller;
+			#gpio-cells = <2>;
+			gpio-ranges = <&pm8916_mpps 0 0 4>;
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+
+		pm8916_pinctrl: pinctrl {
+		};
+
+		pwrkey {
+			debounce = <15625>;
+			bias-pull-up;
+			linux,code = <KEY_POWER>;
+		};
+
+		pm8916_resin: resin {
+			debounce = <15625>;
+			bias-pull-up;
+			status = "disabled";
+		};
+
+		watchdog {
+			timeout-sec = <60>;
+		};
+	};
+};

-- 
2.47.3


