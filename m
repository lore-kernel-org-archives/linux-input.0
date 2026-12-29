Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561200;
	b=vG9YU7s0zYdGQI0orkCwaToZIgOBNmeFmqreYQdX7msc9RhsAu8JXV3INQlcZqx0m8VS
	 LbYBpcgv4RfSuEmV6bZg5RwlMj9agLPu4brTdXesbCd6q7xg/LOOmW/6iGfBDx2bvlw8m
	 8708BurYkDU5bnbGZ5njEhKSVTB+DmrMDGTLZ/XTGd7fW+1XJfFWOiULQG/8P3kzE2QrV
	 sQOEoMSuo5x8y9wkb2kFKm0dlVDV+Eidd4JNkKk0X48y2OlZ9KERsdNdwtnd6vmwRVk/1
	 teo3LHri6yVHKxV8zRQ5/YC8m/Gaq4yyfcG1aOLxoyw3goP4KsM1nw6H3dxMmtgzm4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561200;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EeB7xOERNJMc8DdrzfeOmIQC6Hp+I8bzxSOYi8ffmqE=;
	b=UTiWPoawTKIoXugFbZwQqGysnp+4kOzT6pYjRVPV58KTWveHrm38ObvVtfWbnYTxNMpE
	 wYw50aFrOFa4Mo2FEY3jzBOzBBgHdM8vOJJakDkxpvdK6IAAJqfXzEi6EZkjyqLQ11mfZ
	 Lap4Cpy5m9sC9KfjbmJp9olCBsEI4dwPtC9hsoZVAVU7H9h6fEV6VP6wJOlj7UPsS1okC
	 diW90CiBkSz781//zNhETna2trwe6htVDFxnW9Z3CwVsjlhhlfW3P7qYkr3tq/9TqSACF
	 2ejm+5PE/Rh9MXwZTmWLk6gTk3jZIznMeb44WD86qTufzuGtCe7ON6hM9TBb6Ubc08g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fL4fSaEs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3C92607ABD7;
	Tue, 29 Dec 2026 16:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fL4fSaEs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561199;
	b=qa8sMq6iF7YJvHjOnxbp+/jlvfZY8oxchWmuVi0ojj9NqueqeS/jaBzEeN4ls3jpItEa
	 ZOeuI84B6dIDFpCNaz2eqlVFxiupFIHDZqciT6/vZnCg49uoomIuE2p5keJskHQLq9oVV
	 xusSQezwZ6xItsrwzIcugjd6ZbhQuTAqpADQFQY/JitA5+D0GomH7/JKwM8jNd2p4DldL
	 84oBTlVvyWBemIbidPLJ0EAfRwP0tLPfhoum+EXHIaEsZwnfE+daqjeFw0cYjO7QveXAL
	 VabHU4Yw0CljdYLAnt/KD+mkn7S4GXzbpIAYhCVg0mLvPdbN86EIPuXC0oW/c+YnnaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561199;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EeB7xOERNJMc8DdrzfeOmIQC6Hp+I8bzxSOYi8ffmqE=;
	b=PncftdHPMgLfzMlOaU0T0Dguv7zZ0pGS9shioJJ4WO9MSceBbLiKoSOyvuC1N+QoLg9g
	 q0W2vRpUGuLYEmPNvQgsMpv5lot1NrnGEQbJTfaP+0J0nY2XRme9W3O9v8eUHMvCsLsom
	 1RyMBV0wqC4RAVVCQ3RYnTYifmDAZeKCpxWM0ktuo81HL2JPTa+Pddz0UgltHdAZO6lU1
	 f+P3axVyRCzaBUCh8kVvZwojaLIVMnNvD32KBtlR6i7yK1ILaP92m+9hedWIudzplqYEp
	 Qf+pgKtlln/hpt4FH2Ml7LKHGd2UcVon19GM/6k88cfc0XMiydyhaj2wbCbiBMVlYLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 916901F00AC4;
	Tue, 29 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561199;
	bh=EeB7xOERNJMc8DdrzfeOmIQC6Hp+I8bzxSOYi8ffmqE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fL4fSaEsU/D8nbclYhQloRWgVqzfNGOvOuVOTWrLw+Kc0rbil4AKVh7lbV2ukW75M
	 Xp0pme/lDYNfGgezosrjx0obDWIGfZvhHdjwS3rClG71i/f9rJtw3oGGMPnUIsLeZR
	 HeAgs+IvHfwtB6YWkrVPaY0tsKQfkQaFwBycBnuHu5ZCrgF35IMWT1xiMMhgQsqglM
	 JXpR3WcLiGAutsxCy4cB4eQIAreJzCiS1xvqAzlJ2iTd1FEu4vlb7X2ttottkAMc/f
	 xDe+CrodSd1UIl7wM7fHvOIfVKY2x7f5IEt2DY1R6lpbN80Uxu0IAIOVXicfdT0gq5
	 Z6ZLRQOeBrwGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 092895881E;
	Tue, 29 Dec 2026 16:19:27 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:49 +0200
Subject: [PATCH RFC v2 53/55] arm64: dts: qcom: msm8916: Split
 msm8916-pm8916.dtsi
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-53-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14875;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=oJ/w7+2uJrXPsgmhT5r2cWywfkavUxTm8TB/98QCjJ4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrM914xF4yFzVpDe0Q5RQdfjLo6Ak4fULWurj1Y
 Mk0BPTjyp2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazPdeAAKCRCLPIo+Aiko
 1c88CACbTx5MIqE+1pvqxqmXmiUCGa3YN8t+/zitFgacetTkEuZIiwVfqqWSbzZVfskcA6C6YfK
 35+ue++129cpJgBlIJRNALschNz6R0El7PhrpCmFr2hQ163eZQacS40B7ebKxIxj87t2a0wkq60
 So1moOiyrcCSWGQJIUKAbhGo9wMAv6pxQGq6SKWQtQcd/jFjtmxvbPGnH5gff81cBPxp6JPjfwI
 aMFlcWoSxREUrTPz9NvKHMDuDZG9LNbEHrjb2CorLuH/mzLEbQVJTFAG5EmxVHER3uIp0+loS4a
 i2Yb+t9p6gTbnCb3irCsedD5Q3TnQeTucOj1sVxrRB/1NIRx
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

The msm8916-pm8916.dtsi file includes both the PM8916 device nodes, which
use the deprecated bindings, and the regulator configuration, common to
most of the MSM8916 devices. The devices can not be switched to the new
PM8916 bindings one by one, as they can't use just the latter part.

Move the regulators and their consumers in the SoC to
msm8916-pm8916-regulators.dtsi and the rest to
msm8916-pm8916-legacy.dtsi. Make all devices use the latter, freeing the
original name for the PMIC described using the new bindings. There is no
functional change.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/apq8016-sbc.dts                 |  2 +-
 arch/arm64/boot/dts/qcom/apq8016-schneider-hmibsc.dts    |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-acer-a1-724.dts         |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-alcatel-idol347.dts     |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-asus-z00l.dts           |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-gplus-fl8005a.dts       |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-huawei-g7.dts           |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-lg-c50.dts              |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-lg-m216.dts             |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-longcheer-l8150.dts     |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-longcheer-l8910.dts     |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-motorola-common.dtsi    |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-mtp.dts                 |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-pm8916-legacy.dtsi      | 16 ++++++++++++++++
 ...sm8916-pm8916.dtsi => msm8916-pm8916-regulators.dtsi} | 11 +----------
 .../boot/dts/qcom/msm8916-samsung-a2015-common.dtsi      |  2 +-
 .../boot/dts/qcom/msm8916-samsung-fortuna-common.dtsi    |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-samsung-gt5-common.dtsi |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-samsung-j5-common.dtsi  |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-samsung-serranove.dts   |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi                |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-wiko-chuppito.dts       |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-wingtech-wt865x8.dtsi   |  2 +-
 arch/arm64/boot/dts/qcom/msm8916-wingtech-wt88047.dts    |  2 +-
 24 files changed, 39 insertions(+), 32 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts b/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
index 2b6eb7b6db55..d3520696168f 100644
--- a/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
+++ b/arch/arm64/boot/dts/qcom/apq8016-sbc.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
diff --git a/arch/arm64/boot/dts/qcom/apq8016-schneider-hmibsc.dts b/arch/arm64/boot/dts/qcom/apq8016-schneider-hmibsc.dts
index c5ced9b06a2b..8ee65940cca3 100644
--- a/arch/arm64/boot/dts/qcom/apq8016-schneider-hmibsc.dts
+++ b/arch/arm64/boot/dts/qcom/apq8016-schneider-hmibsc.dts
@@ -6,7 +6,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/leds/common.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-acer-a1-724.dts b/arch/arm64/boot/dts/qcom/msm8916-acer-a1-724.dts
index 3a6eba904641..709a47cf0ba9 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-acer-a1-724.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-acer-a1-724.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-alcatel-idol347.dts b/arch/arm64/boot/dts/qcom/msm8916-alcatel-idol347.dts
index 2de8b6f9531b..d1fa72f10574 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-alcatel-idol347.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-alcatel-idol347.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-asus-z00l.dts b/arch/arm64/boot/dts/qcom/msm8916-asus-z00l.dts
index 29d61f8d5dc9..88fda2da2982 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-asus-z00l.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-asus-z00l.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-gplus-fl8005a.dts b/arch/arm64/boot/dts/qcom/msm8916-gplus-fl8005a.dts
index 742a325245c5..c06785e499db 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-gplus-fl8005a.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-gplus-fl8005a.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-huawei-g7.dts b/arch/arm64/boot/dts/qcom/msm8916-huawei-g7.dts
index aa414b5d7ee4..8c6e11ce441e 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-huawei-g7.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-huawei-g7.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/input.h>
 #include <dt-bindings/interrupt-controller/irq.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-lg-c50.dts b/arch/arm64/boot/dts/qcom/msm8916-lg-c50.dts
index 22bc73b94344..aa1ff13b5187 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-lg-c50.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-lg-c50.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
 
diff --git a/arch/arm64/boot/dts/qcom/msm8916-lg-m216.dts b/arch/arm64/boot/dts/qcom/msm8916-lg-m216.dts
index c50374979939..9597033b99cf 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-lg-m216.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-lg-m216.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8150.dts b/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8150.dts
index eb449112a226..7ef0fab2a9c5 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8150.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8150.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8910.dts b/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8910.dts
index 93d5ea279cff..5e603fc3d56e 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8910.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-longcheer-l8910.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-motorola-common.dtsi b/arch/arm64/boot/dts/qcom/msm8916-motorola-common.dtsi
index 4e202e7ed7db..d6871a596db6 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-motorola-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-motorola-common.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-mtp.dts b/arch/arm64/boot/dts/qcom/msm8916-mtp.dts
index 36e79b3888e0..c939cbf74da7 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-mtp.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. MSM 8916 MTP";
diff --git a/arch/arm64/boot/dts/qcom/msm8916-pm8916-legacy.dtsi b/arch/arm64/boot/dts/qcom/msm8916-pm8916-legacy.dtsi
new file mode 100644
index 000000000000..0f15bebbe281
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8916-pm8916-legacy.dtsi
@@ -0,0 +1,16 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * PM8916 described using the deprecated bindings, for the devices which use
+ * the functions not supported by the new ones (charger, BMS, USB detection,
+ * vibrator) or which are not converted yet.
+ */
+
+#include "msm8916.dtsi"
+#include "pm8916.dtsi"
+#include "msm8916-pm8916-regulators.dtsi"
+
+&pm8916_codec {
+	vdd-cdc-io-supply = <&pm8916_l5>;
+	vdd-cdc-tx-rx-cx-supply = <&pm8916_l5>;
+	vdd-micbias-supply = <&pm8916_l13>;
+};
diff --git a/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi b/arch/arm64/boot/dts/qcom/msm8916-pm8916-regulators.dtsi
similarity index 92%
rename from arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi
rename to arch/arm64/boot/dts/qcom/msm8916-pm8916-regulators.dtsi
index b1a7eafbee31..145655fa5e31 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-pm8916.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-pm8916-regulators.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * msm8916-pm8916.dtsi describes common properties (e.g. regulator connections)
+ * msm8916-pm8916-regulators.dtsi describes common properties (e.g. regulator connections)
  * that apply to most devices that make use of the MSM8916 SoC and PM8916 PMIC.
  * Many regulators have a fixed purpose in the original reference design and
  * were rarely re-used for different purposes. Devices that deviate from the
@@ -8,9 +8,6 @@
  * the necessary properties in the board-specific device tree.
  */
 
-#include "msm8916.dtsi"
-#include "pm8916.dtsi"
-
 &camss {
 	vdda-supply = <&pm8916_l2>;
 };
@@ -28,12 +25,6 @@ &mpss {
 	pll-supply = <&pm8916_l7>;
 };
 
-&pm8916_codec {
-	vdd-cdc-io-supply = <&pm8916_l5>;
-	vdd-cdc-tx-rx-cx-supply = <&pm8916_l5>;
-	vdd-micbias-supply = <&pm8916_l13>;
-};
-
 &sdhc_1 {
 	vmmc-supply = <&pm8916_l8>;
 	vqmmc-supply = <&pm8916_l5>;
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a2015-common.dtsi b/arch/arm64/boot/dts/qcom/msm8916-samsung-a2015-common.dtsi
index 6f75707b6f9b..5b236c8fce3c 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-a2015-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a2015-common.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-fortuna-common.dtsi b/arch/arm64/boot/dts/qcom/msm8916-samsung-fortuna-common.dtsi
index fd62e82075c4..baa3e8d83851 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-fortuna-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-fortuna-common.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-gt5-common.dtsi b/arch/arm64/boot/dts/qcom/msm8916-samsung-gt5-common.dtsi
index ff9679d3f664..d8d338ecfc81 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-gt5-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-gt5-common.dtsi
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-j5-common.dtsi b/arch/arm64/boot/dts/qcom/msm8916-samsung-j5-common.dtsi
index 697f25d51d9d..452881d52bbb 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-j5-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-j5-common.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-serranove.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-serranove.dts
index 65de798201eb..982aea8ce716 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-serranove.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-serranove.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
index 5719933fa8e0..83525e192d77 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-wiko-chuppito.dts b/arch/arm64/boot/dts/qcom/msm8916-wiko-chuppito.dts
index 262d9a959e6a..52515832f5d6 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-wiko-chuppito.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-wiko-chuppito.dts
@@ -2,7 +2,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt865x8.dtsi b/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt865x8.dtsi
index ebe85cd85ddf..9c2433c6b4e5 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt865x8.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt865x8.dtsi
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>
diff --git a/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt88047.dts b/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt88047.dts
index 68c8856d4c2e..3bddfe4ad4b6 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt88047.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-wingtech-wt88047.dts
@@ -5,7 +5,7 @@
 
 /dts-v1/;
 
-#include "msm8916-pm8916.dtsi"
+#include "msm8916-pm8916-legacy.dtsi"
 #include "msm8916-modem-qdsp6.dtsi"
 
 #include <dt-bindings/gpio/gpio.h>

-- 
2.47.3


