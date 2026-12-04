Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422404;
	b=La50br1aKvxRP0uZv0NktnTHc6+2d/qLORDRgvaB36UhzU8Xe8tmUYrD6dnBLvRdCVHW
	 e85WDTAU/rfALjllDbd14PB3GRlX2592p36tvUh2UpdXAZ80Q7Jf6n3OaI85/SlMjpBwY
	 bzKG9YKlJLfqddZWCvtbZ0p1nJf1iAF51iDBcocsJlMK+/cNRLEmCcKVufl15a7xCT9JT
	 DQuEkMvr/auzIk1pG4VjUlN2x/X6yx+EhGuoSBnhGktM639FPZ1imKMEOnRe71ETMl9+w
	 kPQodgNEgV/St6dwwYQCSrJ6m6GTPfBUCsai7rDgC2a6L7yF4eUoY0vDGIswXr+v3aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422404;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ay5nDYQEfFP6G6qANcI3C8NrU6O45ScCN2i8dnYO370=;
	b=15JsqVNW/fzfGLxYv7AvVrFLByMFGs4XnaGHKrZBwkhaZAnLrD2qTHChF273LGb+yJ/a
	 AeReG19aAFKuyzjH/Td8hg+FMD0UBzbxpNJKEBGOBEq59fPPQi+LfiL08yQaWKqUuerZ3
	 ZjiSaPK3r5qYgPQ5MgpCeWP2iOBsPUQipmyIABYoL9Fsn8hQxF/sdh9cz0oplBzOJRxb7
	 +Ug4QvdvFHZREzxGVVn+37SjPuaz5uB+D3cXEWJVvcm0xU+23i7Z/XRtUuR+byBx8NpeY
	 AF8r+GAxxVbH2GW61S0PqwuktXIMV+6zs5BhV95utZEBf9xCNUpeRACsVt7fTxCIsQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwfkpeUx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C5C606A690;
	Fri,  4 Dec 2026 22:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwfkpeUx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422404;
	b=m86C0hkRYcCfcgJQ2pUFcooNZV+r4rcDE9MqC8++xASmqhws6far4fNDrz6/k5vp6ZPG
	 /D1it6vqrplhE1oqQ1M6jRysTlIby5NMHGLFJPkkMCJl0TOdknr3uWRDBw2pJaWLtYZn8
	 6OIEnJXlxEBmwn8hRMp84K2fewH+m+jbKb4lL/JlolnBCjdq8yCbJkb3zHvnhkaHwUPil
	 RrrVkBHWPpIBN69ndQqoqMzTstHC+8WrJXPwxe+QqYQd+NYbtp0iPhIHikEyzpxPOsm/z
	 hBLa5/3D62jr4rubA2+lAtgRkbr/Uxvr7LnmV5Dt8cbO7XftrEf2wcumdRR48vqwXlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422404;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ay5nDYQEfFP6G6qANcI3C8NrU6O45ScCN2i8dnYO370=;
	b=Xyq0BQLb/Pl+bMdIMEFxZ58JejRFb0hKbvThHTUY39EM3U76Y0p6cnXLj2rAgtOEOHia
	 f5cNal9lzdK43EP1FV1WxVOmqIHWB0CRBg/Yloin8HZ5QqgQ0JFnz1XOIgK8/OrHL0qdB
	 +Pz2ZfkYWXKFaok4+/la1Obwj0dtea1qAsxrkaJwTpVArrO0arZSsdrTR/+QRpSy1acPL
	 kmskSuVdAtE5BpwzWwXzambs7UHdwkfKqy0wmMiRHRjIJ4NtDwa+1t0BV5oXXH+xFTXL3
	 Vi6Zi7y1k2gKY6Moox7b2zCOUyTEJnLkM1TnMyBUXgKPVzuIRz6mJuHCTAGPLxa6P8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC2321F00A11;
	Fri,  4 Dec 2026 22:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422404;
	bh=Ay5nDYQEfFP6G6qANcI3C8NrU6O45ScCN2i8dnYO370=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jwfkpeUx7X3mCWwOqJSwJvQPBmQs8mpHZiaVWhW3D/9BpUIm/LVuazHjxDoCUisMf
	 MaovaYdAVF94YpOsicetyQb3E16nwsIJBWaEqoLGZIx2k8/gBzJBh7iDjmSotl9NXG
	 pmV2vokA5wf3ZtbnQXQea9B5HWCMv5RnR04Z+RvlzhpEe+ZkoY1n3cZo6DZ5QB6PsN
	 GxibgLrBghrKNzHYqW/hMZ2coMiZ0fuj4PxnsNbhafGz9fBUWErK1eMGOnmeg4T2D/
	 BfXBEyQXgXdVPt1M4vRsuo6t2ec+NVd2dMZo0qv68V/dwI9snLDkSTHq6k0OaPp7yc
	 x43qJAmUtQt3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1258A5008B;
	Fri,  4 Dec 2026 22:13:22 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Fri, 04 Dec 2026 23:13:16 +0100
Subject: [PATCH 5/5] arm64: dts: qcom: sdm845-google-crosshatch: Add
 touchscreen support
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
Message-Id: <20261204-crosshatch_touchscreen-v1-5-9f76ff10eab1@runbox.com>
References: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
In-Reply-To: <20261204-crosshatch_touchscreen-v1-0-9f76ff10eab1@runbox.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1280;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=A/mIpOH6q3GZRayGPmGnL6X94IaX0oV37B7faMDObrI=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrEzsAfAWGorP1zG28xCcOKEsjJ0hfLSNbWHsMp
 isHLhr86WWJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCaxM7AAAKCRBzj5cqntfF
 x77PD/9bhbbjv5WbLWxcpW9QKiikuVP0SMaohOZy/5JFsf5et5O+ef/kial0y9Y5JPBCZv/YV1K
 zGWGTR64kdYF0lmWoaDk8nQ21B+RvXpWeEIJ5HY1E16Cz/7kxk8GiPFaQnldjk3oiInwfbBsVZI
 btVjpndW1tZWK1dUp64MGmrkRHAdlzbh0XXENwgPl5KHJILU/mDAfvJ2dRdptZa3d6qmuZvoTYu
 2FfsUo8nBYhRoH6xZel8WepVt3Hx6l7QmXPOQAwv69mYSh5cqmyooMBAnu+NBEUt0hHGqQwAOQv
 W3BTrD+IP1whEBdtaz5f1wke5OEcDK9zh9h7VriFoS8sYQPQiIZWCsGXZ9v1NK1U+N5Unwq7BVn
 YJMQMyENVvGDkzhx2l8N47SwYxcyrMlvmwGLtxuHnvKKWECp5H8Yyxwpdz3JrYGUDHBJ3Ca2BoR
 5j/Hzw4V5Btnk8IiyRl04L59htfKCmar2kmUKZPuA0rZcKLhPWq88pGYSZ6bnGqcutYJFiQHRic
 GDKcO7ETHpCWHVbkTB+u7yp4bxB822Qh9woP+al7yCR7Dymf+E0aY3UIZs535xnxp0Qx9e/ffQc
 3n7z2+UdowDu4QC2luu+EjDaQ+5qzDPMJEWpSNh4Mmbh6tMEnyKhAIqkzPg9y94pRQ5P+fhNN/q
 3NUhLdWQqF2ZgOQ==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com
Content-Transfer-Encoding: 7bit

From: Marco Mattiolo <marco.mattiolo@runbox.com>

Add support for the Samsung S6SY761X touchscreen controller connected
on I2C bus.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
 .../boot/dts/qcom/sdm845-google-crosshatch.dts     | 23 +++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
index 2a81ca1d00b1..7550a0b1041d 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts
@@ -26,9 +26,26 @@ &framebuffer0 {
 	stride = <(1440 * 4)>;
 };
 
-&mdss {
-	/* Disable for now so simple-framebuffer continues working */
-	status = "disabled";
+&i2c2 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	touchscreen@48 {
+		compatible = "samsung,s6sy761";
+		reg = <0x48>;
+
+		interrupts-extended = <&tlmm 125 IRQ_TYPE_LEVEL_LOW>;
+
+		pinctrl-0 = <&touchscreen_default>;
+		pinctrl-names = "default";
+
+		reset-gpios = <&tlmm 99 GPIO_ACTIVE_LOW>;
+		mode-switch-gpios = <&tlmm 136 GPIO_ACTIVE_HIGH>;
+
+		avdd-supply = <&vreg_l19a_3p3>;
+		vdd-supply = <&vreg_l14a_1p8>;
+	};
 };
 
 &wifi {

-- 
2.53.0


