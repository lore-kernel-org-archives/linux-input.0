Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422403;
	b=34M6HY+Hf2MXr+r5aKLZg2K6WQPnSFQ6931VgJ8Trr1OVVekAmBxalYVWG1PLUaOClFp
	 YcpV9tLJ5kY0omYoDWy8RjdinYAE2/0MAfEjXN5HZdeaYNiP626YHFVhMp72vy4YKSx0m
	 DoIgCth6muwUn8YSK/kmM2fB2ULVhARlhoPJgUxcMyQyAlv/n/KbTUTPzpbxVEWa8aY1t
	 6tK1UWuqnMrVw/f38oK51ikMBYNQczak+5nuzyku6fZMBWNFcZKD4aBIp96LiNHbRJ61/
	 xrXdBrKjmHnPkTaNqd56azHmdUR+VeLOHUsdpE/CXqILj1UCfXY+s3+Q79nGfX1J+Fw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422403;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V+oZStK1dwuqdnizGNdvrEgmKTG5JsNldK4SLVkECNg=;
	b=dF9uQ9nis/2iAVEi9bsmhFvbBW/r6sntMBd9PIpRnfv0JNsA5Zrn1NSCXA0whP9Tu22i
	 HjAIxhcluQAmK/Gt4AjL9cIx/YdBgxnRm6aq5BxUZgxC6SRE6kFGTLTiwlLXWhypik+r2
	 vCWFIRX6BdFGN0P7CUlXl4V9wlAPIp6BSVCBSZx+iwsDLBJVjCYQ4Q5q5t705c1KzMlIp
	 mVwzhCkwaRLNl9F2elbVbAysqbYTD8rV+zWK27XPW4onV3MvagTZF4FNxRFbbCZPvD7d8
	 3vwiHaQKC3dughfACPVf0V1NG4nJmckRqsM0MRoXhV64/WsuI8OocrbOy9KbxMEG04g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5MrMV9U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1FD606A33A;
	Fri,  4 Dec 2026 22:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5MrMV9U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422403;
	b=yUA0AnSkcEYoCeAEc0WtwKebYAllfEXdpG3KPiT0mg4efXcyRtPw+N7caK9khpcjuW9d
	 xaxboEwf71+fVMOCLssmGAfyXiSsyoQ0WiB+EWdIh2lNNyZc7cc4EqX/TQ9luFgKk0wjQ
	 jKQs992hoj/pBm46wWVUvBtdCci0aGLcVsNduuziVJVnGOvNZITmqhR01Rxam8CjE1spB
	 CFtwkGSJS2nfMjAufr6cQNAyd+PmjmnGtCFt6UBqXUtM+mYi8YdTGn1BZWEBQ47LmFvfh
	 54Hr/OlQYNkKYh7i8SzASnCE5Y+JJLRmk5WvLlQVXH96GUs5yo56+aZF627vlADr6UQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422403;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V+oZStK1dwuqdnizGNdvrEgmKTG5JsNldK4SLVkECNg=;
	b=LvBtGRQPka0RmCt4uulJlKVgK9da2baRyRBKweCMA/b4CJbwAijx+r/04OvVwh2kM2PH
	 S7By0kNXnCXLsQfS7XMu2IEqzsL94HCQiUVn6XY+/U8inMYGQ+mM4EV7wAoc/Jtojqmn0
	 xSR6XGYq6LzxfryV5laZJRekMeunFdweY+BYBzcK1DSyVRSaG9dGG0aCyqjWXr2oKOKYY
	 v2O2bmVMalXzmhklvl3f1CCFgypD61Ggh/Ivu+W72AWLPxL6iCIorkGKGf7OBEXoEWlpR
	 MbujD4fJhgv830xXD9LJ4e0JZRh28LACzoc/Oh9J4zPyZJTn7sQvHypNmeM2U4b28+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E5B81F00936;
	Fri,  4 Dec 2026 22:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422402;
	bh=V+oZStK1dwuqdnizGNdvrEgmKTG5JsNldK4SLVkECNg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h5MrMV9UFENK01tAK8kvMkM1SixJSDyHnybseGlOFVKzMluotDttdkYy7omKMUoPM
	 lBdMRgnJ8RE+Fl2vrxOf9c8T7xk4sFqocei3ulMg7qsMmjy3xQ/kIqRM51osQgS227
	 pfUehK8wXLieA8giqCwCk3fFIV31OZQpvBC6zQg/cE0ZQ9607ZRwsVnLhmuA1QDgty
	 M0LVNFLPvGHqIO6D1Tf1Vm0NHKGiR5B7Z0YQ+SuzS80IXxOEpiluikAFWlOQahdKaW
	 KRmsxiTpX+OXxEZ6nciduNjkfbcWanisC91VvFYNyy3csAX4l4WBtpUaoQ6Fmi3XxP
	 dEJ+DvxPP2yzg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 928555007F;
	Fri,  4 Dec 2026 22:13:21 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Fri, 04 Dec 2026 23:13:13 +0100
Subject: [PATCH 2/5] Input: s6sy761 - Add optional reset GPIO support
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
Message-Id: <20261204-crosshatch_touchscreen-v1-2-9f76ff10eab1@runbox.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2183;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=1obWLZe8WcrcKNE9SH/ReI/ZDu5gsyriK2fSBj/Vk5k=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrEzr/2RWEBk5JtWdn12+BPQoGuRw3A9iT7hq44
 6Jt74mPonWJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCaxM6/wAKCRBzj5cqntfF
 x007D/90kM/E6+m1wYRJQWjNOCt3DcgjZ4UFIvYfLrRMXrhi9IT92+FgwoDyKYjhCwEjH7wocVd
 DHmvIoVBM6PO2WKdPpeSTWPx95VrIm++oA7FV1nHxJJ7EuhDLbLke+x8I8alOJN6M3ks+MrRqaX
 kN6ihtI9MHCh2a9LjoprVgSvwZDP9XWlhTFHsc/dP0/YG4obCB26kWzj1kro2YOi5RBkFhyYLzW
 7XUobpbV8sVDGFirDISXiwufnR2sYx3BZNYMJoQi3d8ZaAddnkLllb+NHOVwD1BUIIUyenp1ZqU
 yXet9Mxvb0dHbDkirkXmkajY2V4WUnwJrgWnqdVvl8F71b4NKUYMjyIIpRo73qM4dMGTpYP9jL2
 CK+Oahn/eQ5CqFM6UbV59bhI2odtNrIcDVboC+X0I6Znu9bHE/jeQKfAQoMMOl8ElNE0wgIVX3P
 VnMUhEn45D5fEmyg47o0vQGYXgyp7yy9B6aGXbFpNKcm7OdSFHtaNWRqjjD2iA7irY6turv9EWQ
 lwyzgRl1ZxVjbRYRy4n7qQ1g/KpE6u7iYGIHzHOG9asizASB2tzpum/i4aaTcWIXPos+FF8B4Oc
 w1bH1XUusX6Bjuts2pHvQYEcQ+pr/etpsAQyOmL20OwEKkNj/V+vcw15blEWk4rSSAGoZrscIu3
 I74e7xNvhFRryPA==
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
index c6cc5cba577a..5972a3194a7d 100644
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


