Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864451;
	b=Sbytvr3JsYCywK8mTfDwY5czz2eBef2bBgqht+n70/jKu73B6etkCHG1kGoqbQXHanTY
	 iN/SntJ617r8+vLNFfM2FtCcYyYWhS0wmeb9F+sul2o9GpbFC9GSmts6DBY0W+0kZ3Y5o
	 Xr5ueIXFT4btShRVOMn51of0Lt0jGfKXLZjfGO/dIw7YDwGJ0XfYl+CU7Ou2cUl90daqk
	 TLZRab+m5a1qZ3zMYy8cXlhEEV8U8nUEldDby5x+jOO5y1nhK/JB/w1evhtkUOhPNOMHf
	 jRJ6XV9eqmmAkTAcYJ5wyqKeicNI78VOBiAogDdVL+SE0WQciR9jqUVMnHSx52EtWrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864451;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OsAID6URvmKS0hXRZAzEFT6XhUI+ZzVx8zBbeijIIzM=;
	b=WjfBA854i8RMpUXyeEl6zs3q7xkTNN41sJlGh2bvg3HQRveVO9Pvfw1ywddFUxKUuHIu
	 QABp1vhC4PixINC/Ie0rBjVVAWgiORoN+InVHixjnYcs+R38PWHcVxSU+a1O63zzzJxjv
	 ALFa6EcCxZzmz9XZ+THB7bU+mh9HQmseUKRchPktMOFjBDUFc3y1Gr/AkPgp/fPLy68uT
	 nqrm4EHOXnxdx5Rq/34decaggx+f+j6rd3ghhatOIC81oCwwsUUiAq3ztg8L3X4ishQcP
	 nP7a8RUSVZFXMTB8X40d2Nb6dH5RYzp/wDsKorWmvq/KEOS0e8XlmoYkaF5Xixqe55A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hni6qO7y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E00D606A699;
	Sat,  2 Jan 2027 04:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hni6qO7y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864451;
	b=Sd4W1yAID4Dw6ZgVIfuN+MDqxsU90HMw4cgx/JvS3Cr/5z0p0d92+Xi4x8oiwEfEnzKm
	 LRIuQkc1EVElijmVuJ1VrQrrXFVN/mUUg2gKjfvkqOhAdlI9w5os7T5JxVqI+GRuyPbXj
	 65r7npEa6zym4VT0cJ+4kDnFDzyRvWWwMikt+bE7Dq+0Rrnal+iSY+/KDfQHweyI/LGf5
	 4Q0Sh2fcTE4NQjT/9/RC0udPG9C/zPYWnhuox8ql8wVRTRtGXOBNQtJlHL7zZWMUJ4i9J
	 hOiRgcdKGVmQdtasCfAjOaVd+S7jB3vdlyRgQ+yselxJkrRObLKYKdZnVHL60X7vG3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864451;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OsAID6URvmKS0hXRZAzEFT6XhUI+ZzVx8zBbeijIIzM=;
	b=kVDGjIHqrA7oFi3iV9h9v5DGGWiLDpHk5qbRdVXp8/NHX+xJTtY0SDvrIDqS+XkFCwHS
	 pqS+Yge/MvifABOU0DyXdbBFk0sFumy2a6H3dtzs7lZx4iG+267Fr61+bDBKhwX7/t9Yu
	 lGdJrEJvzddq18Sv1trRLnHWj+vWW4Mqh8FDnU8F/XnV9aqwlYeyngWlN4RXAMUMbnC4r
	 7cKwKcZepV01HBNJs4JFuSeoJQM3ITocC/RyUf3FfLLp+FRzsqxE1Ir2nefWwT6TK7CSr
	 n7AmeDjGXC8Q+6Itpc1GYkmEjGOugUZ64Te50ojr3TfhDDcB8WH9yeeAUTgntuAkXGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B10C1F000D3;
	Sat,  2 Jan 2027 04:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864451;
	bh=OsAID6URvmKS0hXRZAzEFT6XhUI+ZzVx8zBbeijIIzM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hni6qO7yzvQWA3VdMjFIzOXf94qIjDrdpVjYK8A0B6ne+L7Aw4KvZRMvIMeyZ10S2
	 r7n3xs78v0ixNzI5CW5qHV/i8r2ygzaNlKQ84UiBNEOAliV5wOuW6e+wMgshnxTU8T
	 vKhiU0hSkotT8pG+KPvlWGgUANHdweXJW18Z52618Xnav+ByRcVVyWqBOlxbljngV7
	 mCbUoc3XdQfBgrYZF+B4268tVm6JXII0ZFnRsPrf3cYrk/u3q7fayQmshg2GnVKrTE
	 Wwa7Jy6bL30cV8pL6e38O3wS82TdMCueUslPxZmvw9gG2bJdvAAmoKikfGgPz5CQop
	 I9RFq2dZXSuTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D881C59441;
	Sat,  2 Jan 2027 04:34:09 +0000 (UTC)
From: Mikhail Nezhinsky via B4 Relay <devnull+mikhail.nezhinsky.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 05:34:09 +0100
Subject: [PATCH v2 2/2] hwmon: (ntc_thermistor) Fix the ncpXXwm474 sensor
 table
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
Message-Id: <20270102-ntc-wm474-v2-2-cafc57b2c2c5@gmail.com>
References: <20270102-ntc-wm474-v2-0-cafc57b2c2c5@gmail.com>
In-Reply-To: <20270102-ntc-wm474-v2-0-cafc57b2c2c5@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, 
 Emil Dahl Juhl <juhl.emildahl@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864448; l=4624;
 i=mikhail.nezhinsky@gmail.com; s=20261230; h=from:subject:message-id;
 bh=X8mQ28+138QPhya+643Z+aG6iDdraJwZVuoO/opZzZI=;
 b=ctBX4uJ35INw4smXhHHHwMkq1Y7XsRU1SWqGpRmW5CC8bxkzkemQ0yL0uCBLgr02JrXn5O8m4
 o8PeZD2wgSBAZ6WJ87rTwZfqUWZfnRIj6mB8j5dEd+JC2Ja4nIr0i0q
X-Developer-Key: i=mikhail.nezhinsky@gmail.com; a=ed25519;
 pk=GPXxywd0/I6QsnzylsA6w4lYLXfW18h5IFahcmpO55w=
X-Endpoint-Received: by B4 Relay for mikhail.nezhinsky@gmail.com/20261230
 with auth_id=2051
X-Original-From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
Reply-To: mikhail.nezhinsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>

The table for the Murata NCP18WM474 was read off a graph at a few points,
with straight lines between them. The resistance of a thermistor falls
roughly exponentially with temperature, so most values between those
points are too high, and the entries at -20 degrees C and below are too
low. As a result a true -15 degrees C is reported as -12.4, 10 as 15.3
and 35 as 38.7. The error grows to 11 degrees near -28.6, and below that
there is no reading at all, because the first entry of the table is too
small.

Use the nominal resistances that Murata publishes for this part. They
give B-constants of 4500 K (25/50), 4571 K (25/80), 4582 K (25/85) and
4614 K (25/100), the same as on Murata's product page.

Below 5 degrees C the new entries are more than 429 kOhm apart, so this
change needs "fixp-arith: Fix overflow in fixp_linear_interpolate()".

Link: https://pim.murata.com/asset/pim4/ntcForTemperatureSensor/NTHCG204_TXT_NTCFORTEMPERATURESENSOR
Link: https://www.murata.com/en-eu/products/productdetail?partno=NCP18WM474E03RB
Fixes: 13e6612fd333 ("hwmon: (ntc-thermistor) Add Murata ncp18wm474")
Cc: stable@vger.kernel.org
Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
---
AI agents found the problem and prepared the table and this text.
I have read both changes and take responsibility for them.
Only the numbers in the table change. The temperatures above were
computed with the driver's own functions, after the previous change.
With the new table they are exact at the entries and within 0.3 degrees
between them, compared with Murata's values in steps of 1 degree. The
driver was compiled for x86_64 and 32-bit arm. Not tested on hardware.
---
 drivers/hwmon/ntc_thermistor.c | 66 +++++++++++++++++++++---------------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/drivers/hwmon/ntc_thermistor.c b/drivers/hwmon/ntc_thermistor.c
index 3ed5048..204a123 100644
--- a/drivers/hwmon/ntc_thermistor.c
+++ b/drivers/hwmon/ntc_thermistor.c
@@ -220,40 +220,40 @@ static const struct ntc_compensation ncpXXxh103[] = {
 };
 
 static const struct ntc_compensation ncpXXwm474[] = {
-	{ .temp_c	= -40, .ohm	= 10900000 },
-	{ .temp_c	= -35, .ohm	= 9600000 },
-	{ .temp_c	= -30, .ohm	= 8300000 },
-	{ .temp_c	= -25, .ohm	= 7000000 },
-	{ .temp_c	= -20, .ohm	= 5980000 },
-	{ .temp_c	= -15, .ohm	= 4960000 },
-	{ .temp_c	= -10, .ohm	= 3940000 },
-	{ .temp_c	= -5, .ohm	= 2920000 },
-	{ .temp_c	= 0, .ohm	= 1900000 },
-	{ .temp_c	= 5, .ohm	= 1614000 },
-	{ .temp_c	= 10, .ohm	= 1328000 },
-	{ .temp_c	= 15, .ohm	= 1042000 },
-	{ .temp_c	= 20, .ohm	= 756000 },
+	{ .temp_c	= -40, .ohm	= 24751661 },
+	{ .temp_c	= -35, .ohm	= 17127169 },
+	{ .temp_c	= -30, .ohm	= 12014762 },
+	{ .temp_c	= -25, .ohm	= 8524305 },
+	{ .temp_c	= -20, .ohm	= 6113811 },
+	{ .temp_c	= -15, .ohm	= 4435437 },
+	{ .temp_c	= -10, .ohm	= 3249216 },
+	{ .temp_c	= -5, .ohm	= 2403515 },
+	{ .temp_c	= 0, .ohm	= 1794358 },
+	{ .temp_c	= 5, .ohm	= 1351294 },
+	{ .temp_c	= 10, .ohm	= 1025870 },
+	{ .temp_c	= 15, .ohm	= 785018 },
+	{ .temp_c	= 20, .ohm	= 605252 },
 	{ .temp_c	= 25, .ohm	= 470000 },
-	{ .temp_c	= 30, .ohm	= 404000 },
-	{ .temp_c	= 35, .ohm	= 338000 },
-	{ .temp_c	= 40, .ohm	= 272000 },
-	{ .temp_c	= 45, .ohm	= 206000 },
-	{ .temp_c	= 50, .ohm	= 140000 },
-	{ .temp_c	= 55, .ohm	= 122000 },
-	{ .temp_c	= 60, .ohm	= 104000 },
-	{ .temp_c	= 65, .ohm	= 86000 },
-	{ .temp_c	= 70, .ohm	= 68000 },
-	{ .temp_c	= 75, .ohm	= 50000 },
-	{ .temp_c	= 80, .ohm	= 44200 },
-	{ .temp_c	= 85, .ohm	= 38400 },
-	{ .temp_c	= 90, .ohm	= 32600 },
-	{ .temp_c	= 95, .ohm	= 26800 },
-	{ .temp_c	= 100, .ohm	= 21000 },
-	{ .temp_c	= 105, .ohm	= 18600 },
-	{ .temp_c	= 110, .ohm	= 16200 },
-	{ .temp_c	= 115, .ohm	= 13800 },
-	{ .temp_c	= 120, .ohm	= 11400 },
-	{ .temp_c	= 125, .ohm	= 9000 },
+	{ .temp_c	= 30, .ohm	= 367480 },
+	{ .temp_c	= 35, .ohm	= 289186 },
+	{ .temp_c	= 40, .ohm	= 229014 },
+	{ .temp_c	= 45, .ohm	= 182485 },
+	{ .temp_c	= 50, .ohm	= 146215 },
+	{ .temp_c	= 55, .ohm	= 117828 },
+	{ .temp_c	= 60, .ohm	= 95420 },
+	{ .temp_c	= 65, .ohm	= 77718 },
+	{ .temp_c	= 70, .ohm	= 63584 },
+	{ .temp_c	= 75, .ohm	= 52260 },
+	{ .temp_c	= 80, .ohm	= 43166 },
+	{ .temp_c	= 85, .ohm	= 35808 },
+	{ .temp_c	= 90, .ohm	= 29828 },
+	{ .temp_c	= 95, .ohm	= 24961 },
+	{ .temp_c	= 100, .ohm	= 20955 },
+	{ .temp_c	= 105, .ohm	= 17668 },
+	{ .temp_c	= 110, .ohm	= 14951 },
+	{ .temp_c	= 115, .ohm	= 12695 },
+	{ .temp_c	= 120, .ohm	= 10824 },
+	{ .temp_c	= 125, .ohm	= 9259 },
 };
 
 /*

-- 
2.56.0


