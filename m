Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796647168;
	b=K3iQkqcqyhCxqLU+9Q9X5VzV3YuNjwG3JmUEu11XPo5oF6tK2OIlGlCURCyEtQwOIBFS
	 XfmHzbS2ZsduVyXBQLMRHwpmXBsH3aGbk3ppmCtwZgc0K3/PN5Msf4uLIfNuh6sAORjbD
	 tlB173RS2ICqjK72zyEaR8TJqWs9f0UJb+MT6X9YJuCqwT6pJansSWrWXpsv6Fknfaxcz
	 iK901vbu1Us7HebNIqqWjVItZmUBvJ7pr81uDIIt5322IA3dho0KKWYD0pbS5Qah6W8zz
	 nzvcMaP7sEkw073Ml0/Are70PpiLI40DwDYa2nmDCP4n/j6XIXhcnr/6OSP7A6JIa2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647168;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D+UrJxfv6XgvULGSYVclfF7b1+ksXsOn0Wa4HDEnEYI=;
	b=uyDlN7DpalkHYoI/zmS+w95vY5up/+LQE+/29SEOWhjJoz5OXpHDZN1tW4/enaXiksFp
	 PjP5/jCfGKQLvSHZ/Qp7UMU2ItCutEEJq1LYVBKx7VW5PVQYE9TNhGPsxDrnnz3261Pto
	 YRW7O0txqKl3AMWLeezXT3vQq0tXN0/sU3Y7F68AVBWYWh+PJctdiHk3HZLlsxvSjC+0n
	 pNxCQgVBijbVf+2sqplHohQiejKrzL/TL50nM5DPEINfnHY57Cszm4gaGHVBVyf/FA7S8
	 SGYBdOIAu7q5BHLWkllbBDqCUWAr9prBF6JJSFoUkw7aAAcVT/+iAK6kxKED9VTH+IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlveV3W5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DE960A261A;
	Mon,  7 Dec 2026 12:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlveV3W5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796647168;
	b=OlTsD56irXSzShSzDxJ6hdGdljZ19ekBuuxU79co4Ch2GIS4kEtngFzTIV6STOMnMd9h
	 jSkBElgX4c6xZxlVsCz+rTwwrrGHXAvEjTvBJHfBwPTboXhZmGTWB2X/xZs0j5vxS6mg6
	 fhYG7m2cgPWIBlPOf+tRRibJtCCJfRL2brw2wlJOksGajmbdfAhO1exEcsUmGQu0cD3jB
	 XHn8KmlOcJQ4i6z+l6Gec80ah2ro8HuDAYqX9pkHuXVd69ESvQka1ufS9c0LWksjDkSrZ
	 koLdMrE70HiSyJqeGzBd/GeP0e3JamMQSrJu9FozNw+9VLDChXRceOksTLv3TQYA5AA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796647168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=D+UrJxfv6XgvULGSYVclfF7b1+ksXsOn0Wa4HDEnEYI=;
	b=WJyWGiziKXmtoZtQqVl3U0MtH/thnc0o+BVsyWF+Kaj9Y4Q4jO77dfLFJzoBM6sgmj2k
	 ph5FJ8p8wVkx1AQ1U+g4PdN8xwHwHjr7BuCqahhXb2+kJtffM4ZUFSFq8/HlKBKGvldcD
	 DGf5U3bwXMdn7N73yzGYcYZ+WBOkRVj2cknX2+O/LveZ/4gObjPmOt6hbQJ21t8RV1uO3
	 ensJimyfjujv360zwjaaHl8/FedoHG6eAdW9jE0cfcp0+d1mRUuLYMzG58E/tmZBjDWRE
	 seFlncrnCicJLhBN7VpoISdvCs5t/U1pEs1ZrH5nem41peC/B+/o3hq8Wbc3QaGMhvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF4BB1F00A25;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647168;
	bh=D+UrJxfv6XgvULGSYVclfF7b1+ksXsOn0Wa4HDEnEYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LlveV3W5DG4pb9FJ7ARvG+HhcRaikxKYPqBayydTaW8jEzV67bgwJ9tmdOxFAz0nr
	 jA7lMKqjKGPH/aECKKmFq1+0erMoVVOZqj649WLc4GOdNED9lWRePxvawVL0MC5ESa
	 ZhUh8xUcI5sVEza6VIr7qrzjAQNJHMTsxUfoRMbpElbiD1y4ryIDWW7fdFu1JtsLOO
	 C9x+vjORPdPnE8hBt6lIi3AUQ3yK7zbnfjidn0UEO0zYKI7UBXb64uSHOYpf7nyNqI
	 rINphJNykdwbK5Sf7mQC2vrJF483Beht+iDe9Lo1fj8p773tsA+aGEe52vJgezzUTq
	 rqLm85kyCP34w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 388A750D0F;
	Mon,  7 Dec 2026 12:39:25 +0000 (UTC)
From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9_via_B4_Relay?= <devnull+r4nd3l8888.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 13:39:30 +0100
Subject: [PATCH v8 10/10] mfd: axp20x: Add the AXP192 power key cell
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
Message-Id: <20261207-axp192-v8-10-26fc6a4890b4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647162; l=1490;
 i=r4nd3l8888@gmail.com; s=20261206; h=from:subject:message-id;
 bh=NZefMWe4d2AUW9bBG0f5XrUcyOJeMcgTQF/liKfZ/TA=;
 b=3/LUi6XmdSfT/nqocHZptOXm/XRQUSias6Dte96qvNnXA1kzJUFuxRmI/ImYoeOfqOOE9UaOV
 qsk2dX8NJk8DZ8bkwTJ9S1gL6KNoIfygUXAIUfyMhOp/5eDvT9ApmD9
X-Developer-Key: i=r4nd3l8888@gmail.com; a=ed25519;
 pk=o0eaP3d+Tu4uOuWOIB+3z9PU2PVp44IJx39jgd4q4F4=
X-Endpoint-Received: by B4 Relay for r4nd3l8888@gmail.com/20261206 with
 auth_id=1775
X-Original-From: =?utf-8?q?Moln=C3=A1r_M=C3=A1t=C3=A9?= <r4nd3l8888@gmail.com>
Reply-To: r4nd3l8888@gmail.com
Content-Transfer-Encoding: 8bit

From: Molnár Máté <r4nd3l8888@gmail.com>

Register the power key for the AXP192. It only has short and long press
interrupts, which are passed to the axp192-pek variant of the
axp20x-pek driver under the usual PEK_DBF/PEK_DBR names.

Signed-off-by: Molnár Máté <r4nd3l8888@gmail.com>
---
 drivers/mfd/axp20x.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mfd/axp20x.c b/drivers/mfd/axp20x.c
index 4d770e718..f9bf06ddb 100644
--- a/drivers/mfd/axp20x.c
+++ b/drivers/mfd/axp20x.c
@@ -363,6 +363,12 @@ static const struct resource axp288_fuel_gauge_resources[] = {
 	DEFINE_RES_IRQ(AXP288_IRQ_WL1),
 };
 
+/* The AXP192 has no PEK edge interrupts, only short and long press events */
+static const struct resource axp192_pek_resources[] = {
+	DEFINE_RES_IRQ_NAMED(AXP192_IRQ_PEK_LONG, "PEK_DBR"),
+	DEFINE_RES_IRQ_NAMED(AXP192_IRQ_PEK_SHORT, "PEK_DBF"),
+};
+
 static const struct resource axp313a_pek_resources[] = {
 	DEFINE_RES_IRQ_NAMED(AXP313A_IRQ_PEK_RIS_EDGE, "PEK_DBR"),
 	DEFINE_RES_IRQ_NAMED(AXP313A_IRQ_PEK_FAL_EDGE, "PEK_DBF"),
@@ -956,6 +962,10 @@ static const struct mfd_cell axp192_cells[] = {
 		.of_compatible	= "x-powers,axp192-usb-power-supply",
 		.num_resources	= ARRAY_SIZE(axp192_usb_power_supply_resources),
 		.resources	= axp192_usb_power_supply_resources,
+	}, {
+		.name		= "axp192-pek",
+		.num_resources	= ARRAY_SIZE(axp192_pek_resources),
+		.resources	= axp192_pek_resources,
 	},
 	{	.name		= "axp20x-regulator" },
 };

-- 
2.43.0


