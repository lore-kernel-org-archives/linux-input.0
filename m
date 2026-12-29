Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798561159;
	b=pn049u5NZyKmXNsYrb8lqpr6IgVVx/oGv8k4j/7dTC8CjAhd1mQC60meTxMmPl+DOg53
	 FS+4TXGPKBL5rmUMEQ6ie6cxhM/Xn62g3efnNI+JnnjLZ+cB4YsEij2Nu5mcQ8vDurI1J
	 SySbb2nnudGXFhVUAHaxhrDQKfSAwu9hmpqsHbqEgfgcRU9SFIwpLSg4E3kWhBKXEsBv1
	 2cRiK3qga/zDDU5/8/zBvRZgMLhOwCaUH2OlTm7gIbEWgZ5VdPesA+Sk/IUODnnGnOeQ7
	 RDWZMFKcNFosYoXak6i3WVUybO5QLCLgO1nLaCJcKuCY0qRDJ/4HXyUNaJvhhc6Orjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561159;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4c3AjXzWDP5p6bOWLiQhVK64Twwh90G13n5LnytGKZE=;
	b=EaQ/64SxvaSsusQqDbL/SEPduc+g7cFXk0nuJ3ju3Nh3gR/oOUkPvQcPhGkOaEPE/cb6
	 /SwJmfHlMP5TaPBj1e5OajSR6aJLkWwBsnUUs2EWvKvgYgaxRlJPtqb9wJA5bAnU+ufO3
	 LKJWPmJIXjyWC90Hr0weHKLh+OJujGK6CtryoINWvFtBfrrZZvIM1Gahy1qwJCnWGZWA2
	 Gs4wSG0i2a6MelapPUBYNeEdWEuLkS9aCftYXDsAj+a6HJw2R8W6cM74HhWzPIts0qyN1
	 +iHHAP2/YoWCMhV/D9phaGawqh4pGP6Ap/yQB4HULzDUiS/WgC9af4Q+n7KqjG8NrJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofO8v+J0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256C060A2622;
	Tue, 29 Dec 2026 16:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofO8v+J0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798561159;
	b=aLXNnXzTr7T7sby+kZP2FdWYfLooDFqFQeqgGVMVan5fR3ZLEsJbxR+/YS+tTrpgDWBr
	 N/CSz0YGXPqK6BFeP7nelBf0m26gkFE7i2aCq7B/W3BZr5wJMsduXQlNQ8ZhtsSwdIuwg
	 3nq5xXjPQyWNwTAxx17tSGmJ7RvpdUdc13d7SQVw3QAtbhXeDvRhPvT5rIp97C9HgROIt
	 t3pkEmfaiy/M9xidasBxKwyHJQs/2vpOow8lE106HVm8zVe8de72WDAznwX/xs1j2zcMH
	 tIKgG2OFHM0lgWVPZcGuiYmb0VDrhqbHCb1pNT0FtNcGZyzx4xftGNXoieIaTNyx/Ew==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798561159;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4c3AjXzWDP5p6bOWLiQhVK64Twwh90G13n5LnytGKZE=;
	b=k+pc2xfa2Hi98Y2ndKdmBbjZ54IboDr2DKkGF33tga/tmLV68YR8WmYsRIE2vhmA+cfe
	 D2DHSP8OYdiiNlJogjyeTz+DMx777mYcEeDwpXyUOB8YrgCbeWRnmDw3A9hJ0txaIR7Pu
	 JPqfHLkwNGPQoSSl7JwB2N3MMSWgrRGjqBRP9jA6VKo/lfp1RgGJs6k9sTmWNXR527ACI
	 IpmlukMo7v8Eik0xdDle1pkDXKoR7whGZ6Yp7WCp/rHhNMOu0STwKJ17XUQVGWM7LCXhJ
	 /w1kOUIy2xigJ6w9J8oP6yiYyFtb1v2dzdRbexvwpeOVyyAnTrgd2f3qAjRIVulNUQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F2B21F00AEF;
	Tue, 29 Dec 2026 16:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561159;
	bh=4c3AjXzWDP5p6bOWLiQhVK64Twwh90G13n5LnytGKZE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ofO8v+J0T3DEMx+SxP4p1BfLF+Yk8KFcxIRhX9/OczCbF7PBQl6eOwUHTHYWRGvt2
	 eXy7FPyM4YCWo4qw+G8+yqfG1wkiTTHj7q2Rw1ABlWUJMyA2wKVKXbddLMZXo8gdqL
	 eEehCUWgzkQCG36Cl57DG352iqXI1fVnKk34SKoUtE0W5i/vodsIk/goJB8H0bp+u1
	 B/yaPrZdHy74gKjCGurQI7XocVd4hNeB4K8NczGVJjL9JTWC1pPY7+fhoYyE2wbEH9
	 ygXDS++xnpYE7N3AqAjNkQCT8WYKvUQqglOYY6ing+5kNcQ9eIVnEv711w/VhTZKTa
	 6oT4tVXi28DfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 45AC658770;
	Tue, 29 Dec 2026 16:19:14 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Tue, 29 Dec 2026 18:17:03 +0200
Subject: [PATCH RFC v2 07/55] dt-bindings: spmi: Allow several user IDs per
 device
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
Message-Id: <20261229-b4-spmi-pmic-flat-v2-7-93df25316059@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1514;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4QP2aCnrFa4mJgWddC5iNJ5iMEaVBS2aS0EftJHCMjw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bxXQ3umJBLahqTriQxCV54aa+kJ7jYMenevidhmyeze
 lQ7bLboZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBENB3Z/2f6OpYdrklcX5CV
 bBW8aMdk22M3g77/vF5e80awU+PvnJWflZK+/3gls+lSh2TUZb0LMq4Trt3OfdHSLsLCXy+Qw38
 rNur6kxeZtbwcmjrXV+iuEHReoqk2b66ozs9L/6fvEolwUkqK/zKTr5J/u8d05yUtgmvDGPcKXp
 GdOdFKfP5fz7NPSpd0qe1l+n/49ZZsr3zL21VZ6mx3/+r6XzD0+LneNSxVXEW4J/pqaNrzgx4al
 hXftT5d+cYi3imRcVvpCFvF8387ix4ttv90gmsuX7XmkZK8j7dWGJqLWu1T70+fYlPisakv29q3
 bLtio0fI8V9e0Yrqf5Xanv4wuOKsaln7U0SRcwbj8d0uAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A single SPMI device can respond to several user IDs. It is common for
Qualcomm PMICs, which split their peripherals between two of them. The
schema permits just one reg entry, forcing such a PMIC to be described
as two unrelated devices.

Allow listing all user IDs used by the device.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/spmi/spmi.yaml | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/spmi/spmi.yaml b/Documentation/devicetree/bindings/spmi/spmi.yaml
index c1b06fa5c631..d65e74f79eb9 100644
--- a/Documentation/devicetree/bindings/spmi/spmi.yaml
+++ b/Documentation/devicetree/bindings/spmi/spmi.yaml
@@ -37,15 +37,17 @@ patternProperties:
 
     properties:
       reg:
+        minItems: 1
+        maxItems: 16
+        description: one entry per user ID the device responds to
         items:
-          - minItems: 1
-            items:
-              - minimum: 0
-                maximum: 0xf
-              - enum: [ 0 ]
-                description:
-                  0 means user ID address. 1 is reserved for group ID
-                  address.
+          items:
+            - minimum: 0
+              maximum: 0xf
+            - enum: [ 0 ]
+              description:
+                0 means user ID address. 1 is reserved for group ID
+                address.
 
     required:
       - reg

-- 
2.47.3


