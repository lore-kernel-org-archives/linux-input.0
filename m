Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099812;
	b=AZhpdmfLE2nzQjK4KIDExRfhZSfWs+1/4q+UIfzQvwk8iQKDva4VpEpFVLZ2gaDiwyC3
	 QxEQ5dU/hkOtQnljjosXee4sPqwOV9Fky+6C3xFlVow1ImtnslPwgqXXW2u7ESVbeg/Fh
	 ooxYLQr2wl1VtegL2l1OG9nMdQ5hHNnc89zHO/NYF6nzS/AT7s6lBucJMrdIkOBLh5QFK
	 h6t02QSobODMSMSjZoOf6Zqf1jdOEOwOVbskhnSP4Cn5F4VXzSauJFNW1Km6l2yPZIT+6
	 jYzcweA5hKAZ4vDH6HBELWzAZL00vQeb4Mc8TQ/ufHXnw0vfPCtn739c/LLXST8H/Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099812;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GqtU2dIK3kl9vPUtjjs1hOh8V+ySymoZXrWuAl5yFN0=;
	b=w9o1hjn00VxTS3I3ZDPT00rpbTJjBL8XyU0TBB2l049q9oNAQW7LSGSM2OMV0FfQvje2
	 gh1P+f9fCn7nhs6fiPqRsqm3YiSenccCUqlsHARmpDUWQBwFeJ+Qa72J17/waJOUcvt4a
	 xL9o6LvcDlHAyQrpHi0TcwUKr/Q2f+TMU91YvxqZ63+VR18mE37C+pgW40z1R04qNwlWR
	 O+ZtgajW4T7YckjWhaqqR8qby/nRzumyuV5/CxIcizntzYWMpujarg12/6mmb3usiDU/Y
	 PFB8BTUTx9nOXBHP2VrG+I7Csca0k07uLQtmMbpK9OXU0KymVXp+/Kc9efbgNCM3sXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GA2a9GDM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A585C606A32D;
	Sat, 12 Dec 2026 18:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GA2a9GDM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797099812;
	b=x424tyAk4pFGBvoBTj8FdOH8TzFq6aEieczPaCEJQSjNjT929uzQGUxP2xCQlHrOY5nH
	 WC+xDiR/YqGvwKjKurh/w9FlnR92p6lekLTKo+tggp2vrhmEbxKrhXbQTidYlTrL04rjw
	 KV4eenXBYDN47x/nQTxZtZWlJR558RxjdqTRBTCJVhKMtsFhF+lLpkUCbaFdjvTH8GlY3
	 lcXZWJ+TycbE9JzUORJ/G7LgVjpTd8vq0kT1cbUfWAtUzMDWkAzWrj5tId1gB4tiLaY5i
	 Z7cTRwxqkXPV+9ADyBwnD2VF/xS7YunK0jw4khiaBVtyI31MVzLzkl7jYBSkXNHKwrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099812;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GqtU2dIK3kl9vPUtjjs1hOh8V+ySymoZXrWuAl5yFN0=;
	b=vPPGSTB/cnXxBH5hvFAGAAYoWP7I8sHgccavKTpAtfUrzU84WmyZ6z8YXkUK51YISMna
	 zfzVTaJsBsgWEGwG7Fuh0n9bBBGc3hiL5Xn8PZrZ6Ar+RGIMsHMd3zL0fNTKw3JGcvYhL
	 +eypeVZ2MGmTzIlswBqnhPWQdkzI5aKyQ5hgu7AbtRL580X7+QA/AA7zPrgAU/bjx1z8R
	 bV/qhe2ttKDcNGDJy8xg7xEh6GU8B1qd2AUZOMu4j10wFWV3cNERUpfdGdlbIa3P8mo+W
	 NbiGIp66x5i11Iw9Ml7pBHSGA65IWjHr3Z6xkcHm4Gc5h7293xk0Ku/3L6n2mpiU6Vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CDDF61F01562;
	Sat, 12 Dec 2026 18:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099812;
	bh=GqtU2dIK3kl9vPUtjjs1hOh8V+ySymoZXrWuAl5yFN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GA2a9GDMJNbs82KVn7WgRuu9jwQImrmi8Wt46m7TMgQAPt9YKWRGvFl1eQAovL8lV
	 NCWio8kr1SU1l7kxs5+v13JLVljc5oYGDh0qSDf4ae7pK+GEJpBoVMwlNm4GOzu2z+
	 v4XJIO1NwitP8KWgQwS3SbPqKxzPz+78mugniObmudO1EDhtSJ6vmUagsgzYxccMlZ
	 ubAkbvzccjyvQ9F5wvh3t/IwTmxRmYEkNE1bILir+lSnf1NO8A3/wmcCt0P9vtrYwh
	 4Duekbu6QU4Ub2Pb55+OZQ/V0dpcfQrc+blTZbcd10BncjS4IX1giSxspBbh57armK
	 6ecKsUEwUqg+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A1FE52FFA;
	Sat, 12 Dec 2026 18:23:31 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Sat, 12 Dec 2026 19:23:18 +0100
Subject: [PATCH v2 2/5] Input: s6sy761 - Add optional reset GPIO support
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
Message-Id: <20261212-crosshatch_touchscreen-v2-2-fddfb2c4ab62@runbox.com>
References: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
In-Reply-To: <20261212-crosshatch_touchscreen-v2-0-fddfb2c4ab62@runbox.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 Marco Mattiolo <marco.mattiolo@runbox.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2185;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=v8IL2Pfch7klV0BxDHtlrGQkhtvc4Xd8g7a/vZzzYOY=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrHZEg8DimIHNjVu+N+p2qQkTExwb99D5VazFUB
 OIlnkIeaeiJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCax2RIAAKCRBzj5cqntfF
 x/IiEACoDLbLYTy+ZeJdzLo4q6g1lBUMli7tvh+Znp1SDQBKFJ2J7nMivYU4XvdcTOXNF1U5s1q
 9rv1fSejMZPbWRSHwaWLv6uGTIrfVyk7Kdp7oC2CbYsdOTBpnC+MDaE9h4VWQGXbQFrjvwjzmgI
 Tb5+jPT0a73OO940FR/YiZ3ux5JLfzXvh/+5x7s6ypQyiunVC/m0GfFlakiCG2WYFserF/VQwsi
 dSz/E4dUtrgEv15Ypnd4Ws1LFUnuGcbOFpcL8QGy2QR7GyQofmA7uKnwRnW3wzqAZysKon8JZuP
 wpSl1JSL/zkln4NHPuf3EkNfo95EcmkoeWWdWbVV8T+llfdXrnFknzlOGgti5L+oKlWMB1v8t/y
 s66jyfpG93MeakzNoh8an0l+9AWITeBVeehWKa5BYTEF5SfEOTFFAOYCBuTpoLPBg2/J9PpcU/a
 TMThe5oYWjGcPxT5e0X/RxTP7lhTEck5DrFQJ2Gra3uyvWS5+RmrZ9Az390YNLEpzKdyl1+9TZR
 1SKOmwkSCZstcC/InICPtDuqB3pT9vGHlQ33st8r+GxQd+S8b/UA+k971X0KqMzzNFyGWqOWRs8
 rbrXQsT///AdAhg1XeHWRShQ3uTp47/N6hiHzHFokwBcpZsj3CvsC1YwUKNLT32DUOkjKemNt5Z
 ICYo0ZxC4tKkx7Q==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com
Content-Transfer-Encoding: 7bit

From: Marco Mattiolo <marco.mattiolo@runbox.com>

Add support for an optional "reset-gpios" property. If present, the
controller is held in reset from probe until its supplies are enabled,
released before the existing 140 ms boot wait, and put back into reset
before the supplies are disabled.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
 drivers/input/touchscreen/s6sy761.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscreen/s6sy761.c
index c6cc5cba577a1..5972a3194a7dc 100644
--- a/drivers/input/touchscreen/s6sy761.c
+++ b/drivers/input/touchscreen/s6sy761.c
@@ -6,6 +6,7 @@
 
 #include <linux/unaligned.h>
 #include <linux/delay.h>
+#include <linux/gpio/consumer.h>
 #include <linux/i2c.h>
 #include <linux/input/mt.h>
 #include <linux/input/touchscreen.h>
@@ -102,6 +103,7 @@ struct s6sy761_data {
 	struct i2c_client *client;
 	struct regulator_bulk_data regulators[2];
 	struct input_dev *input;
+	struct gpio_desc *reset_gpio;
 	struct touchscreen_properties prop;
 
 	u8 data[S6SY761_EVENT_SIZE * S6SY761_EVENT_COUNT];
@@ -301,6 +303,8 @@ static int s6sy761_power_on(struct s6sy761_data *sdata)
 	if (ret)
 		return ret;
 
+	/* release the optional reset line, then wait for the boot */
+	gpiod_set_value_cansleep(sdata->reset_gpio, 0);
 	msleep(140);
 
 	/* double check whether the touch is functional */
@@ -395,6 +399,7 @@ static void s6sy761_power_off(void *data)
 	if (!sdata->powered_up)
 		return;
 
+	gpiod_set_value_cansleep(sdata->reset_gpio, 1);
 	regulator_bulk_disable(ARRAY_SIZE(sdata->regulators), sdata->regulators);
 	sdata->powered_up = false;
 }
@@ -425,6 +430,12 @@ static int s6sy761_probe(struct i2c_client *client)
 	if (err)
 		return err;
 
+	sdata->reset_gpio = devm_gpiod_get_optional(&client->dev, "reset",
+						    GPIOD_OUT_HIGH);
+	if (IS_ERR(sdata->reset_gpio))
+		return dev_err_probe(&client->dev, PTR_ERR(sdata->reset_gpio),
+				     "Failed to get reset GPIO\n");
+
 	err = devm_add_action_or_reset(&client->dev, s6sy761_power_off, sdata);
 	if (err)
 		return err;

-- 
2.53.0


