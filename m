Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797099813;
	b=wWFJrnj+Aul82UapAheHLFuDJ/6m8igDFJRUSwgBlhvC01qlztJSE4BuIiDf2Fes9fgB
	 LN/w2GZ4SwL72RZ83xnytt1X+iZs8sWorfKhQjmKcler7Du+kcveLdkdp+uEhDCwL8KIZ
	 OXqbCqWJQ000d0eNCtNfbTlE3H3QeXG5MWOsnoj6EV55/36ePUvELXv+Ntbeh7shDwFSU
	 fduAy6yzQG4PgGvaRoELrCmHxvMOqvm4e/Vx+7Xx5yIqdQ3O2rY0SBwTQCnR2PrHVCRbd
	 BArlKld4DB/fdTvF9xGyJrYZVdOvaoOrW5Z2LD3/XITOKJaHGScIDrcta4TdANhQlyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099813;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uIQ/2ujZw5NY/AY0Z/dmwEJSlcl/MiTeQqxl82N4uH8=;
	b=B96JEh4PjwOMXZt6/2h/4ujiQ8CDvXQveSy/8fi7Z+R1yqZYETkjiXW6VleLAc2VfACC
	 cwhNo22qr7METPAzx5uPxEzo5t5vl0tfj98RYNTBmTMO4UqIjQ82k2jKhKlevwiYBIQ+6
	 6dzNNWTyrzs6iXgEDZqOyHTatkLeXQ5W4GqkCNG+IIrET+wwD0V9mSzvxNNAVH/R2+UTX
	 JAxovEyMVKeBtKfUw7BsRllX0wuP7Iq/Z0NC95rrvk1fukm+f2NzK9yITN8MscaMhMxFB
	 d3pIa2NjMsmSznequy2mFhkxum/f1Az9NjzWOdnbBwZvRLZNRCWosLu0CXwWQC2AXRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMmfu1yw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152A3606A68B;
	Sat, 12 Dec 2026 18:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMmfu1yw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797099812;
	b=InhyMmDEJA1Eqc9/L/Egw4/YnOMLJsGKZkH4pWmv5Q0L1YG2e39tqXJcLe9CoZS3hxBH
	 a+spHq7gpD351+Bm6uQz3UGiePcqT3hblZtlBnGMDtNgrWJlz47j0819A57hDkeqAU6k8
	 r9K6ZjY4g69rdGVXutLJT+LV0mh+cJIBuUcrHHuWN+CBntUs4pM9pEqV0HU4Lqrc63ec3
	 y1RLrX/ZPvoM1oPyg/mgS84CjUsVwmP1sSYIK9dzI2xhqyRsAV3jI4M0aCOf5puClKW4g
	 5f8MWXCJCUBPOTAJ1b0gnJkrz0WiOXX5SzhzbteEOBo1uO0VZ2RGAmMjD1rLiPbcArw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797099812;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=uIQ/2ujZw5NY/AY0Z/dmwEJSlcl/MiTeQqxl82N4uH8=;
	b=XWcywNLCq24jgYtd1wZtBF7t2dvYudoVXoraTs1CRGwOoaASi25xVSD4jivtkA9lSs+V
	 RvLfpLDOtGnB/ZLViiqAc0GzeNNjgXwMji6YtchTA/pE1ROVxr1ay1zMWDyqyQl8HTE/M
	 XGVmvSuNu+cczlpYeHwvPori9zxQqBYbmtbD7VNVqRqED6u4vOcKu9A9CnNtUba0sPMQv
	 oTjHn4Ta5MRbJHfgaJuV6037zB4gxz4gH9wmJaWD2ZOhBZ14g20dd40hTFsegY7h7J3yZ
	 BG792Ej/xSFQEiewTHKzZMwcZxONSPlz+P5zSaU8j65VjBeqXCnccx2Vtg5e9FVBhZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 11B561F01565;
	Sat, 12 Dec 2026 18:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099812;
	bh=uIQ/2ujZw5NY/AY0Z/dmwEJSlcl/MiTeQqxl82N4uH8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FMmfu1yw3iOcHoQg5ihGmH1JCA0OYRGYCktbH1UEM3srDK1lLYaqaxQxpDqTm8wV8
	 qJN+3Pmi5xf/ws5SNToFdm+FB0WDfGn8LIkF4vvXZWxiBHZmMrdWxKS9z+TbTBR+If
	 InEDhGz2uB6LnmLmTVr270IQqJNX4i1IBi5vMkU+J/GIwxti3lQjThF6cYZrhvtZ6H
	 aUoc3jKbxVbW8V+11UhEWGLcoej6g4wU4gCb4eSUlH9+WAR9Uzv1VBH61L3D8tPhG8
	 n4M6xPFFrSmyKBlDPhXTxAPfGH7ZxC6cMbB9WEul8dlSrqerhojHC5TGV0QFr+92nm
	 MULxXxOZgOalA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FAB552FFE;
	Sat, 12 Dec 2026 18:23:31 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Sat, 12 Dec 2026 19:23:19 +0100
Subject: [PATCH v2 3/5] Input: s6sy761 - Add mode-switch support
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
Message-Id: <20261212-crosshatch_touchscreen-v2-3-fddfb2c4ab62@runbox.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1634;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=UXQW47q91HuojzmHcLtOaT5usWsZ3KybwEwpwCGk2TI=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrHZEg38hlklltfOmuETnHkaLVjplzf5LubbLDb
 cLbDmDCW6KJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCax2RIAAKCRBzj5cqntfF
 x7RJD/9+HDmhSex6dEtlHF7r9f/iD8HhbnDcIp+VXuG/SDweidx8o6Up/TU0FkevmgL1z9XIdXO
 SfYi8kwKGEVGYBpUZghnnW0DFDD8lNVkibjB37cGH6Z0TxqT6JXvenSBFc9AFwgY2h0Pbu8Q+LF
 Sj4Mj7lNm0binwFcCLzi0aV86OCH4Mp+DKwaMREDVFP3f7Of2ci1HDd/V5APn1vasewuIgKB5c1
 P/pvCdwcXEKS2sDK0yMlqLjd5uWWXI9JDwun/MbwDe+Yjn8yMqC746LwDMWS/WXIkRjUWWnEdI5
 HOLHLQYX20W1YR0UjQl+fSmiqYlP2hz7dKQ4xC3ShozTy1UrmPLL3P/pQHyvgXbNqysaDHbEWqA
 7SUNdOJV68WVrHE2Ch5ErTW1TbDX0F3YYUewCkK6BPcdNar5gHZGy1JwGxH1D+esSNcZY2Qgpff
 p8YbntRebaKH7foQpgnPgjFzv8+vgTpVOGhuem15twMEU/EP2PyufuqjjUYycXee8btQfRS28a7
 P9DAhQsGh4O21Z96bxOWoMc4ZLpUeTqeULFQnVqpqtu2NcNtucknoHXjDCcirR+5hY7vV9XkpqU
 IbFATmwzYfAkEG4fYD4M8JTXt0YSQ/cdk9CSRv/JuGff/ijt95levLvcQi5CAR9LGrhAsNjKJhw
 /sh1WVdP/xZj4CQ==
X-Developer-Key: i=marco.mattiolo@runbox.com; a=openpgp;
 fpr=1AD0BEE8E4221961E6DC3531738F972A9ED7C5C7
X-Endpoint-Received: by B4 Relay for marco.mattiolo@runbox.com/default with
 auth_id=1746
X-Original-From: Marco Mattiolo <marco.mattiolo@runbox.com>
Reply-To: marco.mattiolo@runbox.com
Content-Transfer-Encoding: 7bit

From: Marco Mattiolo <marco.mattiolo@runbox.com>

On the Pixel 3 XL the touch I2C bus can be driven either by the AP or
by the SLPI sensor DSP, selected by a GPIO. Take the optional
"mode-switch-gpios" line and assert it at probe, before the first I2C
access, so the AP owns the bus. Handing the bus back to the SLPI for
low-power touch is not supported.

Suggested-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Marco Mattiolo <marco.mattiolo@runbox.com>
---
 drivers/input/touchscreen/s6sy761.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/input/touchscreen/s6sy761.c b/drivers/input/touchscreen/s6sy761.c
index 5972a3194a7dc..7f2730e306999 100644
--- a/drivers/input/touchscreen/s6sy761.c
+++ b/drivers/input/touchscreen/s6sy761.c
@@ -407,6 +407,7 @@ static void s6sy761_power_off(void *data)
 static int s6sy761_probe(struct i2c_client *client)
 {
 	struct s6sy761_data *sdata;
+	struct gpio_desc *gpiod;
 	unsigned int max_x, max_y;
 	int err;
 
@@ -436,6 +437,16 @@ static int s6sy761_probe(struct i2c_client *client)
 		return dev_err_probe(&client->dev, PTR_ERR(sdata->reset_gpio),
 				     "Failed to get reset GPIO\n");
 
+	/*
+	 * Some boards share the touch I2C bus between the AP and the SLPI
+	 * sensor DSP; make the AP the bus master before talking to the chip.
+	 */
+	gpiod = devm_gpiod_get_optional(&client->dev, "mode-switch",
+					GPIOD_OUT_HIGH);
+	if (IS_ERR(gpiod))
+		return dev_err_probe(&client->dev, PTR_ERR(gpiod),
+				     "Failed to get mode-switch GPIO\n");
+
 	err = devm_add_action_or_reset(&client->dev, s6sy761_power_off, sdata);
 	if (err)
 		return err;

-- 
2.53.0


