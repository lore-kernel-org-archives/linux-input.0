Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=116.203.112.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854032;
	b=sqXpka867ib61dF59Avbs1Ua9nWEX33sLopNN9KqLJJNSb0QIMT0uWKL7VG8Ylz7m60W
	 nw8HYidbFf195mOUe+IVgH2OWOs5667UETu8PdZgaadpn71Ibt4ynLWvF0SAex/6AGwWA
	 4LB7+spnuFvKVvmRQYwtjg1OQkOxP+cVwsqsRLmDlYnqEww34EzNbIv5Zj0gpdtZ8/OV2
	 f8BCXd9yF3dx/F+XtigeEi+21gxdiLpuWD6AMMbjbndc2fMOfYRW8Tjs5/158GWJB6eCf
	 MneVN3CXrg9XYly4ZMLM1wXWCaD8SvwjeVFeYw/vqZWKBCfI7nmlZlASXJP9hjJmHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854032;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=qYKkt1eRVcCgDLShEO9XWeDUYos4HEwu2B79uvJsPTA=;
	b=o6EWiRk8hjRB8yqQUC6BVYBhSYTouqhVyy+Eq1GGyEFPBVtjd51FtgcuyyPg0/fM/Fox
	 femSax4IR5ncLU1sEoNBmEYSdc9MfP8hoj7ZYlhcDZRmijwYu5Ol0ZMnmrZ8XY8dNzrPG
	 epUydDP895pZHhK9W6BHMzUytKaO/QLpby03tVo6/8c15o9aW9bCMXuXijS8YFFs8u9eE
	 nG2NKAjl5zTuGjSe4YvqMxGmKRyfH3TMvQYXxpS3RI6pZrx2Bj8sLqrEGYUXP69lYQaqi
	 /4bZo/jVyngK2FbeuHyazWIE2ocsl6J0E7BQZENsB+l0/J3eV8FNdbqQUSjhqL+2BSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=naghdbishi.com;
	spf=pass smtp.mailfrom=naghdbishi.com;
	dkim=pass header.d=naghdbishi.com header.i=@naghdbishi.com header.a=rsa-sha256 header.s=mail header.b=N9sGtYXD;
	arc=none smtp.remote-ip=116.203.112.117
Received: from box.abkenar.net (box.abkenar.net [116.203.112.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6072606A329;
	Wed,  9 Dec 2026 22:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6072606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=naghdbishi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=naghdbishi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=naghdbishi.com header.i=@naghdbishi.com header.a=rsa-sha256 header.s=mail header.b=N9sGtYXD
Received: from authenticated-user (box.abkenar.net [116.203.112.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
	(No client certificate requested)
	by box.abkenar.net (Postfix) with ESMTPSA id 5F10A3F949;
	Wed,  9 Dec 2026 23:07:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=naghdbishi.com;
	s=mail; t=1796854029;
	bh=yo0kRDu5NXm71v3M319YnYk3+0Xy+bICsuTCLk1KDLw=;
	h=From:To:Cc:Subject:Date:From;
	b=N9sGtYXDJ/e/wbfwpWBZQuw1NgLTcb8fGNoWQ4rhjFTK34qHBXuY3Tbowuv/+Sv2v
	 yOOaQLgYBJ0faYVsASDMl4uKdftv0bpyljsV8ZX4HtxywB4B9rwuoCoQayouwlEQG8
	 EUsDUd44N9Xp4LuL7pWU+xzuoIsaAU3lifyE6oqGonHKKOA0QzZsKLbCWtyLcDA8Nj
	 aC3DoiJt1BjXonZ+bPmsKsY7RX/A8QhdhPlLYCMZHxnIfFU6WGvsCJLM32zjp0Y9Nr
	 HlLtQAC0R0G2xB6hLd1yk0nCyOqKm6Kw5z0HvncX9KQX/5px+QFaLp5siefw4V7bO8
	 6H6XQ93PKiwIw==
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
Subject: [PATCH v2] Input: cyttsp5 - use devm_regulator_bulk_get_enable()
Date: Wed,  9 Dec 2026 23:06:05 +0100
Message-ID: <20261209220605.24283-1-hossein@naghdbishi.com>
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

Since ts->supplies is only used during probe and cleanup, switch to
devm_regulator_bulk_get_enable() and drop cyttsp5_cleanup() and
ts->supplies. The helper enables the supplies before registering its
devm disable action and unwinds partial enables on failure.

Compile-tested for arm64 (W=1); error paths verified by code inspection.
This issue was initially spotted and the commit message drafted with AI
assistance; the fix, kernel call paths, and build were verified manually.

Fixes: 5b0c03e24a06 ("Input: Add driver for Cypress Generation 5 touchscreen")
Cc: stable@vger.kernel.org
Signed-off-by: Hossein Naghdbishi <hossein@naghdbishi.com>
---
Changes in v2:
- Switch to devm_regulator_bulk_get_enable() and remove cyttsp5_cleanup()
  and ts->supplies, as suggested by Sashiko AI review.
v1: https://lore.kernel.org/r/20261209211251.22607-1-hossein@naghdbishi.com

 drivers/input/touchscreen/cyttsp5.c | 26 +++++---------------------
 1 file changed, 5 insertions(+), 21 deletions(-)

diff --git a/drivers/input/touchscreen/cyttsp5.c b/drivers/input/touchscreen/cyttsp5.c
index 82209bfdf82..79f48863346 100644
--- a/drivers/input/touchscreen/cyttsp5.c
+++ b/drivers/input/touchscreen/cyttsp5.c
@@ -206,7 +206,6 @@ struct cyttsp5 {
 	int num_prv_rec;
 	struct regmap *regmap;
 	struct touchscreen_properties prop;
-	struct regulator_bulk_data supplies[2];
 };
 
 /*
@@ -813,16 +812,10 @@ static int cyttsp5_startup(struct cyttsp5 *ts)
 	return error;
 }
 
-static void cyttsp5_cleanup(void *data)
-{
-	struct cyttsp5 *ts = data;
-
-	regulator_bulk_disable(ARRAY_SIZE(ts->supplies), ts->supplies);
-}
-
 static int cyttsp5_probe(struct device *dev, struct regmap *regmap, int irq,
 			 const char *name)
 {
+	static const char * const supplies[] = { "vdd", "vddio" };
 	struct cyttsp5 *ts;
 	struct cyttsp5_sysinfo *si;
 	int error, i;
@@ -840,20 +833,11 @@ static int cyttsp5_probe(struct device *dev, struct regmap *regmap, int irq,
 	init_completion(&ts->cmd_done);
 
 	/* Power up the device */
-	ts->supplies[0].supply = "vdd";
-	ts->supplies[1].supply = "vddio";
-	error = devm_regulator_bulk_get(dev, ARRAY_SIZE(ts->supplies),
-					ts->supplies);
-	if (error)
-		return dev_err_probe(ts->dev, error, "Failed to get regulators\n");
-
-	error = devm_add_action_or_reset(dev, cyttsp5_cleanup, ts);
-	if (error)
-		return error;
-
-	error = regulator_bulk_enable(ARRAY_SIZE(ts->supplies), ts->supplies);
+	error = devm_regulator_bulk_get_enable(dev, ARRAY_SIZE(supplies),
+					       supplies);
 	if (error)
-		return dev_err_probe(ts->dev, error, "Failed to enable regulators\n");
+		return dev_err_probe(dev, error,
+				     "Failed to enable regulators\n");
 
 	ts->input = devm_input_allocate_device(dev);
 	if (!ts->input) {

base-commit: 0d4a5266e498ac7c25511cb1fa40d5f3c0a600bc
-- 
2.53.0

