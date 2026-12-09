Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.112.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850799;
	b=BuurcW5ptF9lKpZib++F/q8Gf5ZzY/6qLDZfhsYvQu2MnnNII74DOUqgvIhoMW4k7SX5
	 4uWrIkBMtq9Em4CFpVIOGnmSUF7PCrSDy63IqYTXfLpFQS5c18c707GbW3EMLw+03SxU2
	 Tq0BAtbuvc2vISMEYmI3knaBqk07bOirtBA7ts1ZhMBZV7C13JIbt7IV+Lc2oxIPXCf2M
	 fb04xaq64SkeY4iT7/YRY4bAGYdg7oAlQ9uBlpRVYhLnDVc/XJ2Q8QW9da3DAq9zYPsKk
	 3/dCOTiMDrQdRP153LSWHM1UkW1cwuvio31NrHTDE1wt1ks6mbaZw6VEfVC3TL+Akbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850799;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=8INIRf6nhrEUuTK0Y/dFUYItmJuU3H6OvwfXSi9XCqY=;
	b=5rRWs1i2P9/fhnKT6plrVf1OT2+pfExU2nXbn1RZevNkvO5RxcxbDeOMlE0hdN6jOHH0
	 U+t/PXHqKnAaN5K1zn6ThgYVnLI21P66wCG75OgmcEbo9vxSqedQkf4ZBM5i80XX4Ea4R
	 g66Uega3OaPA/Myqnjx+WxCruGxUAvS9heHvpHfT7tehTHkNM43AiH60CvXleEPco8mtn
	 oD4IPNXhNu6bRyGbZDrfb/cixzm8z6GCaeadF7/EWu0qcl3BpS+pBCbsqboI68jC2HxGE
	 GUj8xc1ZSPQR7EkMfoywPeA+HVsKULChzq/rFqKpVVEIKXMo3gn5UY/1ZaINmTNRmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=naghdbishi.com;
	spf=pass smtp.mailfrom=naghdbishi.com;
	dkim=pass header.d=naghdbishi.com header.i=@naghdbishi.com header.a=rsa-sha256 header.s=mail header.b=PlRVxJqa;
	arc=none smtp.remote-ip=116.203.112.117
Received: from box.abkenar.net (box.abkenar.net [116.203.112.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE860606A323;
	Wed,  9 Dec 2026 21:13:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE860606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=naghdbishi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=naghdbishi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=naghdbishi.com header.i=@naghdbishi.com header.a=rsa-sha256 header.s=mail header.b=PlRVxJqa
Received: from authenticated-user (box.abkenar.net [116.203.112.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
	(No client certificate requested)
	by box.abkenar.net (Postfix) with ESMTPSA id 3C4AC3F52F;
	Wed,  9 Dec 2026 22:13:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=naghdbishi.com;
	s=mail; t=1796850790;
	bh=DCt0k11vZsfgptM/clW2vgu3CzWBBhFvUaWn1DgZQNU=;
	h=From:To:Cc:Subject:Date:From;
	b=PlRVxJqa6fPQkxvW0/3BCq9NRSeLrClQsXrefEm0GMlNwsKbZjG6vIvvgTQ96l6Zd
	 OC2vJrt4eCaIeT8frNZtNfxgk55pcSLZnJ0rpFUi4UMDjwgZqlfRlmhC0smhSwK5Hw
	 yXRuBVJvA1oTCRB6fjwdXYr5zG4ixbwb4g855aT+uJW28zuPWL9vfrAOFA9wpP4zzS
	 MPydvUGcO5ASPUx+wHCVaJjy8K42ev8jQMO6OC+3R1fBDn0h74YdelQYKz69Yk+Rq6
	 LwpBai821C3+ePiTH+kWxMwfRmFYj08PR4VO6jW46nSgguLP40F9Cqpd79MvYW7pQg
	 EZ4N5n/Z44ktA==
From: Hossein Naghdbishi <hossein@naghdbishi.com>
To: Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Alistair Francis <alistair@alistair23.me>,
	=?UTF-8?q?Myl=C3=A8ne=20Josserand?= <mylene.josserand@bootlin.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hossein Naghdbishi <hossein@naghdbishi.com>,
	stable@vger.kernel.org
Subject: [PATCH] Input: cyttsp5 - enable regulators before registering cleanup
Date: Wed,  9 Dec 2026 22:12:50 +0100
Message-ID: <20261209211251.22607-1-hossein@naghdbishi.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

cyttsp5_probe() registers cyttsp5_cleanup() with devm_add_action_or_reset()
before calling regulator_bulk_enable(). This causes unbalanced regulator
disables on two error paths:

1. If devm_add_action_or_reset() fails (e.g. -ENOMEM), the _or_reset
   helper invokes cyttsp5_cleanup() immediately even though the supplies
   were never enabled.
2. If regulator_bulk_enable() fails, the regulator core unwinds any
   partially enabled supplies before returning an error, and devres
   teardown then invokes cyttsp5_cleanup() a second time.

Enable the regulators before registering the disable action so that
devm_add_action_or_reset() only runs cleanup when enables are held, and
failed enables return without triggering an extra disable.

Compile-tested for arm64 (W=1); error paths verified by code inspection.
This issue was initially spotted and the commit message drafted with AI
assistance; the fix, kernel call paths, and build were verified manually.

Fixes: 5b0c03e24a06 ("Input: Add driver for Cypress Generation 5 touchscreen")
Cc: stable@vger.kernel.org
Signed-off-by: Hossein Naghdbishi <hossein@naghdbishi.com>
---
 drivers/input/touchscreen/cyttsp5.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/input/touchscreen/cyttsp5.c b/drivers/input/touchscreen/cyttsp5.c
index 82209bfdf82..4fd94a3a8d7 100644
--- a/drivers/input/touchscreen/cyttsp5.c
+++ b/drivers/input/touchscreen/cyttsp5.c
@@ -847,14 +847,14 @@ static int cyttsp5_probe(struct device *dev, struct regmap *regmap, int irq,
 	if (error)
 		return dev_err_probe(ts->dev, error, "Failed to get regulators\n");
 
-	error = devm_add_action_or_reset(dev, cyttsp5_cleanup, ts);
-	if (error)
-		return error;
-
 	error = regulator_bulk_enable(ARRAY_SIZE(ts->supplies), ts->supplies);
 	if (error)
 		return dev_err_probe(ts->dev, error, "Failed to enable regulators\n");
 
+	error = devm_add_action_or_reset(dev, cyttsp5_cleanup, ts);
+	if (error)
+		return error;
+
 	ts->input = devm_input_allocate_device(dev);
 	if (!ts->input) {
 		dev_err(dev, "Error, failed to allocate input device\n");

base-commit: 0d4a5266e498ac7c25511cb1fa40d5f3c0a600bc
-- 
2.53.0

