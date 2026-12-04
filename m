Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796422403;
	b=JN+dprXmqdXFnznO0ogrkO4uE7dq/ZxaWMsVHlar/4q/x9OZrNJpNDxphgtiRu7YQfx0
	 q759bXllxxfx8nEPCNcGQat5yeAJkNc5WQY/P9VDXBsPEorQ3wkzOUz8auE9EkJOPLNqg
	 Z8HN0F/ltIDZeC7nssALjyf4tk0sb592rD6BdkMXuBY6ySYV47VAG0HZz6w4N0e2EPuTE
	 yAcIj+HiemaPtRnNrMdwhB5KBfo5Sx37NSAFiLIJ9rF9f119OAURIIX/oF+EXu5M377Q0
	 YLeOeWCmd36ABilVf0GHNFye3m7qNUN+r7L9j19ZmgfC79QtzouPrlI5YmGbJsR6s2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422403;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P89KW3ZW61PuyCVwTeeuPIxp98c4kK5EcPVOGLx0biI=;
	b=RHEkIGWHiS9dvseMhTv5xqaAGg8qGRq6tRqWZA/DpC1DHE/EHJL3bkZLgdUIoHMfOK7Y
	 tN4I75ggtwBS+Bxr2WPHthoh+WXsAMP70w4cbWI88ZAdgLnlUg40JKbtw2lZ3s/3N8Hen
	 Bb1DZRSdCMN3SVW0PbBMjXzFi7+TQdzK93uy7a9QtNl//DnJz33pjo6UJgqHnagp2bJRo
	 ehXJRo7t9qYY3FulZN+FxHjMuND3EjSUpE3LYP4j4ZFnJR6KYotwqoVAAlwEltxO9n2C3
	 WtKfKLuN1Qd69xjpeLX81swMQ7rsBxnR1IL2ueO+EqTGkJqSaLtArKbwSmPWUTlsM/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1A6SHJN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93999606A682;
	Fri,  4 Dec 2026 22:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1A6SHJN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796422403;
	b=HHUtj4HhTbfm4dQF73ibuOmuDjuW63+HZZgeCopdKoqoDvawI9dkMhLUpQ0IYAHWsF3a
	 r/Su/tc95Kb96GrUTYSLJvw0GVz1/j7NDy5gNCVd+yFa3vWFR+PWKiuxqoPVGqkZnUOqF
	 OFTtew5zGyl20c/SNK58PQ8V1TD3Z6Go1T+oWTHEy8li16Hmd2FB0kcyy4puyy1h1Q4ZC
	 92zAIIen+Zwnnm2IsL8h1JfSpTKgCcbEfHGSk0Fd5CRbiG0mdWLvzBi/Lt0d4cQ+6xVgO
	 kanrgEABAhQjZvx8v2s4Plj1p0i8onyyjcHluqYDn1nLncnfQ6DvKfigCqQOVzdq44A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796422403;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=P89KW3ZW61PuyCVwTeeuPIxp98c4kK5EcPVOGLx0biI=;
	b=QNRrXXZVo+qIMfj5HLAHZOQJOpZHWrW5XU5KoR4PadfrHCvsaB+9sNpnDTJ+cSdQDZXD
	 hquNVsWoav26eOxs4keUTBsoe8hyJ4kDAEu+n3iY2mdJnU0LVpSUeEBE8D5cAYwoL5gBh
	 TWJUIYP1wv7rBRJnLyJAvhSxhL9xmbkyKwM0YYvQkeECsu34PJLK3KBcguMq8icH8dkNU
	 puNtUckEICCYAH7tujUOG5z2cyu/fNgnGxZPAuq9CmNtfN0+CdjGz9C7w3OawPOOtY0xx
	 iDX3FG/ejJLroAmthM3mHI3txQIVA9bVkUzu4atQ7c8m7Gh/umHQO6XDeGdZTvlzr3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 349451F00A07;
	Fri,  4 Dec 2026 22:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422403;
	bh=P89KW3ZW61PuyCVwTeeuPIxp98c4kK5EcPVOGLx0biI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T1A6SHJNU3zjpinioUmz80qik8DUb2hpgiG+KwvaYnii7akq4zElC1s9t269nSRiN
	 wiPTfDgQyEn/sLVga5kOodq6F0T3UcAA3fKf9l2GuHUXtvt5h/p67ul5qHGO/lN08E
	 SEpj+UZe9ue7wzz5sjcpdl5fs0c72yiJq+ALcaqt2c/b4rol36ac9+/tCMfHNpcTEX
	 XVbqYvqtAQGEjHtRvhiq8bNkeiQhbpof/CtkDdZEqAHAjqpUfk34JqE7HJuFpb5ZrW
	 MQ9szEHgx4E6KLvsxOkqXz6/Sm/pbxo5+XDi/FUYjdq+vNFuT7LpzdXOOn7mP4Iata
	 FSeFVmzzbWJow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B921850083;
	Fri,  4 Dec 2026 22:13:21 +0000 (UTC)
From: Marco Mattiolo via B4 Relay <devnull+marco.mattiolo.runbox.com@kernel.org>
Date: Fri, 04 Dec 2026 23:13:14 +0100
Subject: [PATCH 3/5] Input: s6sy761 - Add mode-switch support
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
Message-Id: <20261204-crosshatch_touchscreen-v1-3-9f76ff10eab1@runbox.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1632;
 i=marco.mattiolo@runbox.com; h=from:subject:message-id;
 bh=/WrbT8U1lP9CLM/QZ5gmBYkZq6lh2vP0iPmuTUrWTBQ=;
 b=owEBbQKS/ZANAwAKAXOPlyqe18XHAcsmYgBrEzr/OqaXi6oU2O0AFKTXQ4TS8owxTx5+LG5r8
 8pbFq7fONWJAjMEAAEKAB0WIQQa0L7o5CIZYebcNTFzj5cqntfFxwUCaxM6/wAKCRBzj5cqntfF
 x+k5D/4zteHnDj+w8eiH6mwa3Y8qSMSpuHqV7DGMxVVwdlmi+W3XTW3mX5m+FbkZxH13EQiex4Z
 BRzSopFJCi11UraQyxdWphwldMpn/aO1HjbkxeBmG4P7IAyBNqQ1+oTjz3pkqGBYBcTmH+OSsgs
 5rFBiYIX6V04N5UOqlH1bVydD1ooq+lZEU3tXhisJESZ4sn8LzgqoXqgFsgR0aPGKCEEWG32jYB
 Oejnc/Xza+VYQ0z0xD0DWR0VFpsdrWEU+yq5UCLAN9myMH3Njz/bLeC3wEbbc8GEScef8ZLl9Vm
 Cp9JpJBIOY8X1KeDxF9YIVB81l1zgBKgu5FxNjQdwaLUUaVxXbLh9NE6nu9+gxYxNqeiwy7oxFn
 Gny1ePSkAG2JfokRIM3oi5oSXwM2eN/J0zaIIOzSeJww5QtCuzr+T5ZbkX7coENsGcDgfS15MUo
 E/WN/H+NyvTtfpknf5tWVG8xQaGylWTYwNpl8+KSb76oICaF6KLjJxzlQBVyZaDyfNReHKfiHJs
 RIe1DOzXm4lgQ47RGJSp0Tp6iGAMRpCDHB/RQCk2GN4kskLfdmvAOLnhxHwdc3Ck15/1OW+0gR/
 PR3j2u4GNUE9gYeyjp52lO2d3ApgLTFBN5dnTFQsenWwCzdOwtvYb7rGIfB1aqeuhCpomCl1lvI
 hidu9+1kMY+vXGQ==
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
index 5972a3194a7d..7f2730e30699 100644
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


