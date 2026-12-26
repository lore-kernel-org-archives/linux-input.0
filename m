Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798288516;
	b=coVR4G1XMWqWVeOMhpYObSLtwtD/gEnxuYiTRaNcExv+hzlx/kU7/JzaSENOe8VjdIvc
	 0Iu8aipvracS4nxQgaRsq4RfGkGWx+tkCDe5t0awdbZyvsn4m0EsFpBUhfITF3g2A60hV
	 bnB+Xe11X7b+Uc/HdgznHwePe0vdnBmVi1eRGFW+U5wXAoD+sA4VyqmohzTO1jkKqZIG9
	 iqDmsSObLcWjRmGAt8MbiyfO5CcRhbK5hqnP4ir7Stl+aa6saqmyeaKIu+3qHRSfcgh70
	 qEAMxenH4WZlnEr6FQtq1CBnwR6XsQHWryQqVSPvM/zR4gQ+9zuMBm/kzrLiEelk1KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288516;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=kIdQLSW6JbFoVHce7g2DOrCDXMIosYyLqqhxf+G4Sas=;
	b=RAjAWH9LeJ5Fae5GYbcQjeVCIp3uzxl5V0fVMBuJxZ57aCT6Vjeavvgm0VOOHxHNkwBM
	 6Fx1+g6/Qk8ddjDu5gX8bleaWh8cHsAmajwuDHAqen9l3PkiuplCZvW6xnv1EI5gU4cL1
	 Ggb0pPFSHDFhGHTj2ufOahIZLCbRFSzxGQs478jZbwQor1tGg4NZ2gmvNbhr4Lnil/YPO
	 de22Kachq953z8uKSdW5v7q5x+YFPvFl4yj+qjA3Ce6qgCfpWrvTzBUIgdEsUHshMEsqR
	 +XslPiMns1ubnIvdpYKOWLN0DomUwBd1VVr1mMyCxZNro7ZKoSt8v9+SjCb/SfMi/eA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=L8biggPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.18
Received: from sender-op-o18.zoho.eu (sender-op-o18.zoho.eu [136.143.169.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4476D606A31A;
	Sat, 26 Dec 2026 12:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4476D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=L8biggPi
ARC-Seal: i=1; a=rsa-sha256; t=1798288507; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=NIe8i7ka9Ml7zg4xIcRiTGDKDlRx1bSUk86XXctkXJ4UUtTX+pO2Tq4icDU2JcZQ82NKzpCLlayX8MgnNlnfQCH98MHArlzke03OSazNvzc+dtcABXAsxCG6faShbFgK6AhGNQif1DpECYOTMr56f4FdxyTY/HtI0yv2MOzdgJM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798288507; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=kIdQLSW6JbFoVHce7g2DOrCDXMIosYyLqqhxf+G4Sas=; 
	b=fHxMIKMTRlLqYRiQTPeDumq4Oe1mBCxEaL8ZRPV8x7CIKp7rZlc+8bYf/MdnA0DUSmnXqkc9YTyM/dgfuyKJ2kCvqdExHFmrfTvTPahZ9GiakQhO29cnJUBAFe6yU7lKacEw8ktgoQbxhHEBrlFPXFlbJz9pMzcJs4cXMyXC6Ko=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=L8biggPiKdbvstcvx9y9xp/6faQ6lOAtuMKZUD8vy0h4F7FoxLFRQan150l6ImWyon45DyxfV3tmF+pDmyrQBQMqoSlTx+ouKeD88tjtDW+nrv3tI6CqZjMKEeJHoxeFoxeoAoetpuBXrkqolR4z6hXJEaKh5cPX4uXdSYdLf60=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=kIdQLSW6JbFoVHce7g2DOrCDXMIosYyLqqhxf+G4Sas=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798288507563164.15378046782325;
	Sat, 26 Dec 2026 13:35:07 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: dmitry.torokhov@gmail.com
Cc: linusw@kernel.org,
	clamor95@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] Input: isa1200 - only look up the PWM when there is no clock
Date: Sat, 26 Dec 2026 12:35:06 +0000
Message-ID: <20261226123506.111265-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

The binding describes a chip that runs from either a clock and
"imagis,period-ns" or a PWM. ste-ux500-samsung-janice.dts and
ste-ux500-samsung-gavini.dts use a clock. The driver handles this case
by treating -ENODEV and -EINVAL from devm_pwm_get() as "no PWM", but on
a device tree node without "pwms" the PWM core returns -ENOENT, so probe
fails whenever CONFIG_PWM is enabled:

  isa1200 0-0049: error -2: getting PWM

With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
on. Neither enables this driver.

Look up the PWM only when there is no clock, and treat every error from
the lookup as fatal then. A clock board no longer depends on which error
the PWM core returns and no longer logs a message about the missing
property, and a real lookup error is reported as it is.

If a node has a clock, "imagis,period-ns" and also a PWM, which the
binding does not allow, the chip now runs from the clock and the PWM is
not touched. Before, it was put in PWM input mode.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Sonnet 5.6 subagents.

Tested in QEMU with i2c-stub, a fake PWM chip and five device tree
nodes. The node with a clock fails to probe without this change, and
binds and plays an effect with it. The node with a PWM works before and
after. A node with both runs from the clock with this change, and from the
PWM without it. A node with neither, and a node whose PWM has no driver,
do not bind before or after. Not tested on real hardware.

Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
v3: Look up the PWM only when there is no clock, instead of accepting
    -ENOENT, and drop the "clock or PWM are required" check (Dmitry
    Torokhov, also reported by the Sashiko bot). The subject changed
    with it. I did not carry over the Reviewed-by tags from Linus
    Walleij and Svyatoslav Ryhel, because the code is different now.
v2: https://lore.kernel.org/r/20261225173501.3334027-1-luciano@lucianonery.dev/
v1: https://lore.kernel.org/r/20261224102310.1983759-1-luciano@lucianonery.dev/

 drivers/input/misc/isa1200.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
index 8885c13c57d5..c2042edc87f9 100644
--- a/drivers/input/misc/isa1200.c
+++ b/drivers/input/misc/isa1200.c
@@ -311,19 +311,13 @@ static int isa1200_of_probe(struct i2c_client *client)
 		return dev_err_probe(dev, PTR_ERR(isa->clk),
 				     "failed to get clock\n");
 
-	isa->pwm = devm_pwm_get(dev, NULL);
-	if (IS_ERR(isa->pwm)) {
-		err = PTR_ERR(isa->pwm);
-		if (err == -ENODEV || err == -EINVAL)
-			isa->pwm = NULL;
-		else
-			return dev_err_probe(dev, err, "getting PWM\n");
+	if (!isa->clk) {
+		isa->pwm = devm_pwm_get(dev, NULL);
+		if (IS_ERR(isa->pwm))
+			return dev_err_probe(dev, PTR_ERR(isa->pwm),
+					     "failed to get PWM\n");
 	}
 
-	if (!isa->clk && !isa->pwm)
-		return dev_err_probe(dev, -EINVAL,
-				     "clock or PWM are required, none were provided\n");
-
 	err = devm_regulator_bulk_get_const(dev, ARRAY_SIZE(isa1200_supplies),
 					    isa1200_supplies, &isa->supplies);
 	if (err)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

