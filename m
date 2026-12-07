Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647168;
	b=PbdT9ouMK4mrpnwzzZYF7C5mX4YQrb0bEu2mn6WKyA+BAp/TxSC5Iiv6T3EfxxcDube7
	 +3dEst8SCcIeXG96uQl4onT2OnF+J8ROoR2U/zz5RDiQY3nyJ/cWiCmvj5W8e1V9TMfG2
	 pMmtyuV4nbxjmIppF+ZH3VxtQJ8grEjbd/30gYSTOwOhEzvWCUxxO3zEvb7827zyYV9Kz
	 ntmQ0eWQw4AyyHO0j9FMIWUhD71witZqaElYV4x7OHB/Xl3cnutYRl7LjDAojmFDooh8e
	 NYxgL5DfvjABfqYdRdmTcnfr9dJ87Bi4uD/uHKKXdik0h42z4Vh2nnOPiSpeqyDft8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G4e5JEwvS/JRoHR7hw1qfYmHnQk6r5JL9PPNJygkEhg=;
	b=Mjq2yDtrFzIQxfHuXiycRWA0BeGZqgVMAV1kAz81Zwz0+z55Hvc045ylfUy0wSupuDrZ
	 WHMMaL5FKBZlnx7qvxl2RnUdvZgxE8WICxmGT1p6mA+6pHLzPh0kA2m/gABKhu31JJUCD
	 IzxS8xg027Yieo4g+tLbxJ/EN3tZzYWJCNYFjAImiZMqfLQB9J4YvZnrMjZdO+3nVBmP1
	 t88n6zYV69pjKsJp7RcywnSOym72DVulo76DkomV+NWtxSz5pulKXO1GFK2EtlYUusvtm
	 doaI+rDuVeV1KhySVWUo2EajgmTFk/zG3TTqQhaa77Xl5ZXcbtp/8LvbJE5R+mP7+Vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TY2u8q7/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D74606A691;
	Mon,  7 Dec 2026 12:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TY2u8q7/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647168;
	b=Bun/2t1yzAo6xoSuMDi/8VLfvR+hTS1kxWTBHJ8/AHe/HPjutuXEzZR086G73JTbLAQg
	 RpZ+0EzHYkayvWHFIyMTRPwHvcT5cwT3O4U9fH+zOPVAZGpeSwuuJxmKuK3R/MbnxZgoa
	 AAMHjeuvlG2yOIthkX5n1hPwD2cWJJr4quJBIaDfdfIn/IULgcDHqML6ijZPEcbq5++67
	 rjQsemkI8VxUALxW2JYLy35TyohefDE5rJRz6pLfCJi5q39xpLOGPG05BFmRNedr+lm+N
	 pj8viyw0xvhzMjKuYcYdSyL51XIg8QrEWsAvCeD+Te1jI0g14j/sX3l4c/lM/QW2Deg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=G4e5JEwvS/JRoHR7hw1qfYmHnQk6r5JL9PPNJygkEhg=;
	b=UJqZvPE5YL/mCYKQzp+I5FT6kGd1P5LD92kfpT+ZSaN0xTb5MMFJA8nW5VPpLx6EIjd5
	 EyKhGPxEDf77y42EGsQjnlAiaYn3obqhy9BvaR80WJxAWTwM3eD91TkV52DbQXmg2e/Gc
	 2k8XgpIKng6UKzxoY5bdLSu8TVU5UbjaIb1B3PsU4K7onaJf3FYQMpYcHa/kHhcZFIzPH
	 IjQjOVceMkmbHLxqhS4A+i3vNnsXvQQhE0Tg3UQH7ApChVFVv2NG/PoCYNKLIhkNBlC9N
	 z1uNSXmwhcYKYJfW1tsI7srismjL3MYBHrs35CdQn+SGkRaW5iGLQubb3ChOANV2H0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A8D81F00A1D;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647168;
	bh=G4e5JEwvS/JRoHR7hw1qfYmHnQk6r5JL9PPNJygkEhg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TY2u8q7/gYeaaADcxryeUVHxN5JnVhugtZNmqRILc1RMDtMMJWW3jhMMj4+g8X6FP
	 1FhTRhWxfV9PRlt7PKpp5Fhp2iV4czGaz2nMwM7eUFh/Wpesh14cAOzZNZ1M7nf2wg
	 kxr60oiYEKK0MOMREjiZi9vsdYB2oYYQqP8hPD8ddJ5L4RIa4/Z8KpK7dqrZ8AejW2
	 z+uXPI8XmrfGNiLuVkGoc7ZFJvhD2YFtI4n/0meNjShsErUy91UGjtEfH2i9t1krlk
	 +ThekVLNcQ24cWNq19W3fV1m7tiE90ymgFT+Jj678VS4x01w5LskiiK66od5r0l7e0
	 K6CTMe2VG1hzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D53750D0C;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:29 +0100
Subject: [PATCH v8 09/10] Input: axp20x-pek: Add AXP192 support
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
Message-Id: <20261207-axp192-v8-9-26fc6a4890b4@gmail.com>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
In-Reply-To: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=3591;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=izcHx37Gw+1LAUKwsshqNIu1t+ixc9AHz+Xuk5CWeV0=;
 b=FNGQ4GmJuR+bm6GzSWUINkyNJoK3aqj/b86e5ZNoK2k1P53McbZyE7JFuadgXbufItHVy1TVe
 B0x8iZpjPd0B9tQQ7YK9kSKSzpnAkecQcbvDZb892FlnCGadh/dpamd
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com
Content-Transfer-Encoding: 8bit

From: Molnár Máté <r4nd3l8888@gmail.com>

The AXP192 has no rising/falling edge interrupts for the power key.
It only raises short-press and long-press events, after the key has
been released. Add an axp192-pek variant that reports each of those as
a complete press, so userspace sees a normal KEY_POWER press/release.

The AXP192 also encodes the power-on time differently: 128, 512, 1000
and 2000 ms, so give it its own startup time table.

Set the variant info before the input device is registered, as the
interrupt handler now uses it.

Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 drivers/input/misc/axp20x-pek.c | 36 ++++++++++++++++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
index a02cdabcf..0a53d4ce8 100644
--- a/drivers/input/misc/axp20x-pek.c
+++ b/drivers/input/misc/axp20x-pek.c
@@ -35,6 +35,11 @@ struct axp20x_info {
 	unsigned int startup_mask;
 	const struct axp20x_time *shutdown_time;
 	unsigned int shutdown_mask;
+	/*
+	 * The PMIC only reports short and long presses after the button is
+	 * released, not the edges, so each event is a complete press.
+	 */
+	bool press_events_only;
 };
 
 struct axp20x_pek {
@@ -57,6 +62,13 @@ static const struct axp20x_time startup_time[] = {
 	{ .time = 2000, .idx = 3 },
 };
 
+static const struct axp20x_time axp192_startup_time[] = {
+	{ .time = 128,  .idx = 0 },
+	{ .time = 512,  .idx = 1 },
+	{ .time = 1000, .idx = 2 },
+	{ .time = 2000, .idx = 3 },
+};
+
 static const struct axp20x_time axp221_startup_time[] = {
 	{ .time = 128,  .idx = 0 },
 	{ .time = 1000, .idx = 1 },
@@ -78,6 +90,14 @@ static const struct axp20x_info axp20x_info = {
 	.shutdown_mask = AXP20X_PEK_SHUTDOWN_MASK,
 };
 
+static const struct axp20x_info axp192_info = {
+	.startup_time = axp192_startup_time,
+	.startup_mask = AXP20X_PEK_STARTUP_MASK,
+	.shutdown_time = shutdown_time,
+	.shutdown_mask = AXP20X_PEK_SHUTDOWN_MASK,
+	.press_events_only = true,
+};
+
 static const struct axp20x_info axp221_info = {
 	.startup_time = axp221_startup_time,
 	.startup_mask = AXP20X_PEK_STARTUP_MASK,
@@ -200,6 +220,15 @@ static irqreturn_t axp20x_pek_irq(int irq, void *pwr)
 	struct input_dev *idev = pwr;
 	struct axp20x_pek *axp20x_pek = input_get_drvdata(idev);
 
+	if (axp20x_pek->info->press_events_only) {
+		input_report_key(idev, KEY_POWER, true);
+		input_sync(idev);
+		input_report_key(idev, KEY_POWER, false);
+		input_sync(idev);
+
+		return IRQ_HANDLED;
+	}
+
 	/*
 	 * The power-button is connected to ground so a falling edge (dbf)
 	 * means it is pressed.
@@ -311,6 +340,7 @@ static int axp20x_pek_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	axp20x_pek->axp20x = dev_get_drvdata(pdev->dev.parent);
+	axp20x_pek->info = (struct axp20x_info *)match->driver_data;
 
 	if (axp20x_pek_should_register_input(axp20x_pek)) {
 		error = axp20x_pek_probe_input_device(axp20x_pek, pdev);
@@ -318,8 +348,6 @@ static int axp20x_pek_probe(struct platform_device *pdev)
 			return error;
 	}
 
-	axp20x_pek->info = (struct axp20x_info *)match->driver_data;
-
 	platform_set_drvdata(pdev, axp20x_pek);
 
 	return 0;
@@ -393,6 +421,10 @@ static const struct platform_device_id axp_pek_id_match[] = {
 		.name = "axp20x-pek",
 		.driver_data = (kernel_ulong_t)&axp20x_info,
 	},
+	{
+		.name = "axp192-pek",
+		.driver_data = (kernel_ulong_t)&axp192_info,
+	},
 	{
 		.name = "axp221-pek",
 		.driver_data = (kernel_ulong_t)&axp221_info,

-- 
2.43.0


