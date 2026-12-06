Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796526540;
	b=ohqA5Tu3IeLtu7GVRbpxyjVJZrFxim34mYOxi5dZoaStubzdXiB4gyIwQaL+L94+m934
	 08WX1RoMNttg1uc41LD/rG/nXGm0fZ0xBcZIJZUOHQUwG4wPYZMNhJZHhP9Zk6D+WLs3L
	 qyshDOzSr0Vm+A9QFZbimU78VFxvALNpN24hFT5pnp73Sl5gdQLU+orJ82fKCQ8LaEEsh
	 hdC63QysIykNbCUxU46yyEgcUlDqm676FRmnwHhnq8B/KEN+P7hgypw+N9PdsYy1yyypA
	 tlg4Qi4UHAXF/kKp/ubf+MnJWqv00Efct4xxR8BZ9zttTR4LHdrL+J2elyBmtXmqiYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526540;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVhe+eTGwHbFqP/L1lng55OAtd8r4iOzADoQAY8wKT0=;
	b=kofmA79Uptu8TCi3SzH0PR6DXCumAog5Kh+gpkJBkj0ghOGPA2FNi99mwWokqMFIXr/l
	 0k+reJaQpgIyQI1+uyjZlDi2SeAgqBcU6QkjWMRVRR24AOaHMpGHF3ZpJqd1HNl3YsVAT
	 7r4W7U81BSsmbVF4lXn7hGd2oRCvvx1mlbdWO7l92r+gbvnNekUvrRg0ujO0ELLWbb0Gr
	 UHLNiROce3YoYI3eXm3BVKnian+KD2OWMEN5phZuUNurqM/iP+g74oVWxSJoZHP0VNjNr
	 2pmDiNigWuIxivsjquCp7BUaPzgQ7qIbJlTWQ9qanFRUOlNjDLwodsG9IOb2xnGV4Pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FalKX8YZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FAC606A33B;
	Sun,  6 Dec 2026 03:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FalKX8YZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796526540;
	b=0JjvCLFUhQ7JRA1k9wuXy19+urn/KzH7w51dyczzJo3MdEtkL9BAy2N4xB2OlwD+d1kc
	 QL+S5Xu1dml9rB5FmauB7Y/lrZPw/2oddZ5quqrJU9qUMPffksqBunDVsu0PPmn3BvlUJ
	 9oHtSWw2bPZ8xBMP9IsYMC2Ve/0wpLZNe59XzktWOsktOSCcHYer1gyQXjIHmxJZGphvk
	 bybHbNahIXuL+mziVxhCHbktVQ+BV+Cw5VXLOsBElcctOIjA8xUPrqwzFUbKBWhak7xfy
	 2bi1FHELFLwSJ3HMJG13/8nyvTkmYAtaFI61G7KczoWwk9AEQW6MiEfOtPJh1GUFeow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796526540;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mVhe+eTGwHbFqP/L1lng55OAtd8r4iOzADoQAY8wKT0=;
	b=EiLo8LAll8LPh9XJMV8fjc2q4AvmCjo4ibub92+tpoPF2waxYDCBErW1GSpz9qaD8thU
	 IKwYdwugE+0vDrkSLkcxpknFRbJUZ+n3z3Y60MVeVeSwJzFQ/mQxN6130VfQaNDRRU+Xw
	 6KvMOk9d+HsciSec6b9xl9PPM5vGcOb4Z4HJXJeoljpqZCAbc6uHxObHNJZDRdG3vOhw3
	 NUjht1bpzgGytDYcZuIFScQrg42TUKxsHLuvNqXRYcPZTIoCsMZtw4688uIaiTo/gboBK
	 30oJtYorTnvz8gbbrCaeIk/1PLK7zGVpQs/gAJYNH1R+TRj/iqgSsO9p8sGkWEslXPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 42DED1F00A1C;
	Sun,  6 Dec 2026 03:08:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796526540;
	bh=mVhe+eTGwHbFqP/L1lng55OAtd8r4iOzADoQAY8wKT0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FalKX8YZ4uyFxtvZPXCOKQkf/aqq9quIX1i9R2ujo1H/gdO70XSHAwJ4XVhD0i0Q9
	 0ehltZNQD4wnRtHEGE+FyuEHQNebpdWN9UHmP1brVFEFLtojbGmjFSm/AFciB4XFhR
	 quypb4Pd7KeG06xpmp2t0RC5twQQWoMInDNbWWZxfdnNwpTAVHml1DuYXnm60LiqE9
	 d3Z7LUk94XYC2atl6mkOm6uUnnGa17jn9DAImXMfVsRp5bMqoBvw7uiPSSqgKTN+FR
	 74Kh8LtqlZCWLluDexlfp4doX2PwiKbHKi9Wp9Jpedoy/egzuNeE/c/BfLgdlBQnbs
	 AQpTsTmepb0bg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F74C505B1;
	Sun,  6 Dec 2026 03:08:57 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+matemolnar88.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 04:09:00 +0100
Subject: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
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
Message-Id: <20261206-axp192-v7-8-0200fc77da53@gmail.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
In-Reply-To: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
 linux-input@vger.kernel.org, mfd@lists.linux.dev, 
 Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, 
 Alex Bee <knaerzche@gmail.com>, 
 =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796526534; l=3029;
 i=matemolnar88@gmail.com; s=20261206; h=from:subject:message-id;
 bh=+KawJarnPsmhvG1dFfaATe5aO5ZoWuT3oKIkM/GrjZ8=;
 b=tKd0LqbUNpW/7IuD4+SAUllEIzMT4GHVmrREbqEHo9WNzOIK0jjxdsN545Aac//+1lXNYoqeg
 grTB18G4I64AqQTrlD+TzTGHJZZlmsAyYVm1O5KahCpg2SJxjdG4QWQ
X-Developer-Key: i=matemolnar88@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for matemolnar88@gmail.com/20261206 with
 auth_id=1759
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <matemolnar88@gmail.com>
Reply-To: matemolnar88@gmail.com
Content-Transfer-Encoding: 8bit

From: Molnár Máté <matemolnar88@gmail.com>

The AXP192 has no rising/falling edge interrupts for the power key.
It only raises short-press and long-press events, after the key has
been released. Add an axp192-pek variant that reports each of those as
a complete press, so userspace sees a normal KEY_POWER press/release.

Set the variant info before the input device is registered, as the
interrupt handler now uses it.

Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
---
 drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
index a02cdabcf..739da57ca 100644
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
@@ -78,6 +83,14 @@ static const struct axp20x_info axp20x_info = {
 	.shutdown_mask = AXP20X_PEK_SHUTDOWN_MASK,
 };
 
+static const struct axp20x_info axp192_info = {
+	.startup_time = startup_time,
+	.startup_mask = AXP20X_PEK_STARTUP_MASK,
+	.shutdown_time = shutdown_time,
+	.shutdown_mask = AXP20X_PEK_SHUTDOWN_MASK,
+	.press_events_only = true,
+};
+
 static const struct axp20x_info axp221_info = {
 	.startup_time = axp221_startup_time,
 	.startup_mask = AXP20X_PEK_STARTUP_MASK,
@@ -200,6 +213,15 @@ static irqreturn_t axp20x_pek_irq(int irq, void *pwr)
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
@@ -311,6 +333,7 @@ static int axp20x_pek_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	axp20x_pek->axp20x = dev_get_drvdata(pdev->dev.parent);
+	axp20x_pek->info = (struct axp20x_info *)match->driver_data;
 
 	if (axp20x_pek_should_register_input(axp20x_pek)) {
 		error = axp20x_pek_probe_input_device(axp20x_pek, pdev);
@@ -318,8 +341,6 @@ static int axp20x_pek_probe(struct platform_device *pdev)
 			return error;
 	}
 
-	axp20x_pek->info = (struct axp20x_info *)match->driver_data;
-
 	platform_set_drvdata(pdev, axp20x_pek);
 
 	return 0;
@@ -393,6 +414,10 @@ static const struct platform_device_id axp_pek_id_match[] = {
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


