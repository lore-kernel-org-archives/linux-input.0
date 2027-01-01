Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762682;
	b=OtX28VpSWw1y/i4ifGKNZVa0anHXIaRMurV5iJWHQfQIW5usQLYQD2B2yxGy18Dm7Ff6
	 aoCZxWNjWsr4SV8qYj1FMz984O6CfxHyi9XRYJ9Mtbx2q0ol+HCs37dxdbf0/3paNb1rk
	 SjcplcXBBOcK+NCfXLT+apNkqFazEKERkNXSQiTRk8v4g7GNKjXohzdQXUlMIbYsnRvms
	 3DWthZW8GDJR2oe6nvr8LTpyDBCqzDGvROOP/NmNo2XCT0+N9xd+haOMFvv1XQJOGBq2H
	 kIfX0ipxAy1YCdw8TtOpI75I2fwYVta4q70pa8Or3ERXwX+1vHkDIv9fmxDONo1dhog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762682;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x0eFp5KWi2JAV5o+WEN2EzmVi5N8zhehqVHVjzG/Xto=;
	b=iz/wMhw28ficq79OfYOlPE1f/Wqf9HQqL1yAVTVPWir2sRKFBGs7V7vXofaRb6ACbiJi
	 o+PsTlcqQJLPIatyiZ/d56MMbXqnSBI7P8eddfDF2+hb37qI3LCZNDxBYg7lYnnZaR2J0
	 h0KjQzYW1XP9nfGVZgC3CfvBBQPE067PgXHrBgOAuEdW/gwxdHtTjvo7xh68Pqe/+yTCn
	 m3fdrw0LvUakiuEEN272i7d8VI9rfBCNReLwrM7fCdJsW838jPldXSnP5yH8KOmC2FHr7
	 agtn6gsDBxwhCI26BnsPfSj2H/Q6Dh4E2GwHSbIfcvXHCWI2/0n2b1FjIc3+rOoUfeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=invUbTgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F51B606A31F;
	Fri,  1 Jan 2027 00:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=invUbTgV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798762682;
	b=WTr+mK1qD5LbwlkHkw4oQdq6E283DbLN7ndtRCX30A+0ZWLUBvXXbV5XM/yBn8wXsCmZ
	 fgJFCBSNU5O7+Btu1uJp03ZbjLO5bPymAPObo0L2/bKEoSwjYJOE/0W6Vu51/I8Xw63mn
	 a3lNYQl7gc9tqoOwTrROxt+hqKjakR82ITT1u8nD/L5PNg9rrJQwkdrAumHUEOLQehl5m
	 mMNqgUEVZRnMT2DMj4cUbNzNFFUohxmzBW3Ny618i3rduu6ObwsnTVUcpIzufK4bAq7U+
	 2FDzXMfjlg+3zjUn/b2/Q1JBgFXgoEPOlH1sln8gxxbJdU32oQi8EWqk78ma6VCAehA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798762682;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=x0eFp5KWi2JAV5o+WEN2EzmVi5N8zhehqVHVjzG/Xto=;
	b=c2JsAGH39j3MtuWjAwqkk3ST0jaTuRUpW2KcdjVxSkgCj57HCHjsDdN2G3FdXMoJhmuJ
	 qor0mZPlEOW4MF6oiCTlGYbq2FZG1tvVItharqqbjrDCsdTSANNipc+xf+W/YS3LwO1H+
	 cOlqMtXHZnX+pdaOu1gWZs1BT1gGYthBK3fv5ZOPN+ZBpsa2BLowNDt0goRN4Ofnx5+16
	 FjJ6saDy4q+7EqHD2eIz2tDsmKo3gu3qO7eB/yC0BvvaqMLf++xctAM6KdzlG1Kp15sw7
	 tWKKAhdAzNoOC8AtZRGYZDX0uCAZcIAKclb1A1bHy2xIID+p3bHNyZWmfmysVMiNUzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C34F91F000D8;
	Fri,  1 Jan 2027 00:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762682;
	bh=x0eFp5KWi2JAV5o+WEN2EzmVi5N8zhehqVHVjzG/Xto=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=invUbTgVaEdNB5ZVXTdtunP6ZTMiaXT1QC7/gDUG7T2EmtWYUGH1kvio3IE6sUlB9
	 b/6k4X7Nquq99OGD/kAgmFYo1IDHXS6lUNMFgpU+ZcKXaex2xaaxIUR2HbBDM4n6cQ
	 4/QImUAnjrG0WL9C1dTo+ei14kx1In5OOu/D3Rqs2VbtfiwS3zeSDYRQbfCTOhYXUC
	 D28xvrOr0szDPEY5XFw7s9DkqSUoCEMVJTzNtEE2KeJzJOANEfUdPRx/DUE/qDZbBs
	 ueii9AFSwE4zK0BswJDSekex0S1+OF7VgnkPrhRpxgNa4S5tLDH1xWXjEC9BJXWQ5r
	 2WvU3LexNQztQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C44854F56;
	Fri,  1 Jan 2027 00:18:01 +0000 (UTC)
From: Mikhail Nezhinsky via B4 Relay <devnull+mikhail.nezhinsky.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 01:18:01 +0100
Subject: [PATCH 2/2] hwmon: (ntc_thermistor) Fix the ncpXXwm474 sensor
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
Message-Id: <20270101-ntc-wm474-v1-2-fee10c8b1ae1@gmail.com>
References: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
In-Reply-To: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762680; l=4621;
 i=mikhail.nezhinsky@gmail.com; s=20261230; h=from:subject:message-id;
 bh=dvux4eMyOaTh1iHIfrlfhrVnj6mI3q8MzMLee6MLZBg=;
 b=T/Bg3b9ckleDpk9AiyXl6xbJn3Q6fLvRCSEjg9ef5s2lYJSo5O8N51vKdbqVKgXUv09xwJpD4
 KVWy9gPz5jeDL4bFCDklLoCoCwid8sZFUYT+BbswvmMOxpaNZyfSW92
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

AI agents found the problem and prepared the table and this text.
I have read both changes and take responsibility for them.
Only the numbers in the table change. The temperatures above were
computed with the driver's own functions, after the previous change.
With the new table they are exact at the entries and within 0.3 degrees
between them, compared with Murata's values in steps of 1 degree. The
driver was compiled for x86_64 and 32-bit arm. Not tested on hardware.

Link: https://pim.murata.com/asset/pim4/ntcForTemperatureSensor/NTHCG204_TXT_NTCFORTEMPERATURESENSOR
Link: https://www.murata.com/en-eu/products/productdetail?partno=NCP18WM474E03RB
Fixes: 13e6612fd333 ("hwmon: (ntc-thermistor) Add Murata ncp18wm474")
Cc: stable@vger.kernel.org
Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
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


