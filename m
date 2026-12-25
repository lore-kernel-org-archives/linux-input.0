Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220127;
	b=Fi10mMIMEIhpbq3fd7O/KeEEV1AAWVxbcpEzYepmUoVUC8sMUJDxkmvnixCWwGOjYHfr
	 xHGu9qZCZqm2YJx2zWY5phGl2VZJzdnXeEtAntJBUvvSI2Y8u4Csjqao1rKL4Z7mIPCHj
	 DLpgK3Fk0A8vurAoB7cEoFYwrdPYbxfDq1s0u7RN/gpBonjdXIQuu1Ra3MRB3tPnQqKJK
	 wlDk0QHGAtQLbj6n8GlK2avn5AhUVWKQF9F6UKA8tfVue4Nbek5qhELPRwiKZX8AqUoYi
	 1u/W9tPphhlAgoTv0JgDktLxK+bhLOZy+H8OPZqGxyxyvBFowou7jymZG1m5yjysUtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220127;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=/B9BbKupHlTSRjmnJq6TdQTVR0SPUweI4cUABtPPTLI=;
	b=OcFGN6w/n6MFZrnD8J+gWf01xMY9UnQrpFlz0+EkJKqGGxCaR5Dskk/wKy2NWWs6uZVm
	 Sk8WaVYhn1kB8FxkN9kRXlITDkXnfpVPB9FmfiQrbBvB/M7gWvPbbioPiu8vgVENCFjTp
	 5+0ya/yR5hBNznONRNCMsZDu2s3UPvkzTrW/AkiEiJdeNScGT6BRPHzdDs3pP/O8gKyis
	 iZGoQJ3ssTSAyOA0g0jcE22F1CwTgai9LP1Nc0oNHsDX/bgIig6nV3T7EMrvw4wdKvjIF
	 +jjGQRbfY4RQBBabBufiE4n+tD7l6fdSKHq+qI/rAEHmThf97K09KTj/mXLQ3akjhOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=qFbewpNA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.18
Received: from sender-op-o18.zoho.eu (sender-op-o18.zoho.eu [136.143.169.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C74606A31A;
	Fri, 25 Dec 2026 17:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C74606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=qFbewpNA
ARC-Seal: i=1; a=rsa-sha256; t=1798220103; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=NAtwNMGJZfWCUNdPbq57uzXvgBJs96m4qplxs2u0yf0ChNeiKnrnBqwZnKb6yg+mjRC+Qt1HnpcWf6tGtDtazEWnDTNg8r41PBvUbfZnYDHn85xYgP2TTd0tNncWlU1fF0jcmcuowWs413pkud9u9LFEAsLBKCCYPBesM4CBBBY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798220103; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=/B9BbKupHlTSRjmnJq6TdQTVR0SPUweI4cUABtPPTLI=; 
	b=XdlusDl2pXxK0ekUG79SZqFdQxqInHWRB+g71OFU0LUv6Fw9Gjx36xGQyR1Srgi0rEY6Mdh6T2iJXgdx2ZNsICxXv+NSyFP2cO1EsvGV+kuwyTkO67UFQcmJPEJG+Vg+cPtwuYtNIVsLL0PAssa3ekaQQ7qgVyCH/1NGgihQSII=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=qFbewpNABJK35iWpOX1rk2P+wIxvSSu9GqzGaL3ByYFlGsr+AXsvavHr5XOiXNnjwYZRDXCHCKxsOX13QdLjZc38yttf3qLnbj4TV51+itw/N4iLee19zxkP3NtczD/BfyRTQYqP10Pz9GYeGrE1AaWlik57eQ9GShwCSPgCLLw=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=/B9BbKupHlTSRjmnJq6TdQTVR0SPUweI4cUABtPPTLI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798220102768359.86745170291863;
	Fri, 25 Dec 2026 18:35:02 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: dmitry.torokhov@gmail.com
Cc: linusw@kernel.org,
	clamor95@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Input: isa1200 - accept a missing "pwms" property
Date: Fri, 25 Dec 2026 17:35:01 +0000
Message-ID: <20261225173501.3334027-1-luciano@lucianonery.dev>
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

The binding allows a device that has a clock and "imagis,period-ns"
instead of a PWM, and ste-ux500-samsung-janice.dts and
ste-ux500-samsung-gavini.dts describe the chip that way. The driver
handles this case by treating -ENODEV and -EINVAL from devm_pwm_get() as
"no PWM", but on a device tree node without "pwms" the PWM core returns
-ENOENT, so probe fails whenever CONFIG_PWM is enabled:

  isa1200 0-0049: error -2: getting PWM

With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
on.

Treat -ENOENT as "no PWM" as well.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Sonnet 5.6 subagents.

Tested in QEMU with i2c-stub and a device tree node that has a clock and
no "pwms": the driver fails to probe without this change, and binds and
registers its input device with it. Not tested on real hardware.

Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
v2: Add a comment above the check, drop the stable tag (Linus Walleij).
    Pick up the Reviewed-by tags. No functional change.

    The Sashiko bot suggested to look up the PWM only when there is no
    clock, because a clock board still logs "can't parse "pwms" property"
    from the PWM core. I kept the reviewed version, and can send that as a
    follow-up if you want it.
v1: https://lore.kernel.org/r/20261224102310.1983759-1-luciano@lucianonery.dev/

happy holidays guys!

 drivers/input/misc/isa1200.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
index 8885c13c57d5..1c029af9ec0f 100644
--- a/drivers/input/misc/isa1200.c
+++ b/drivers/input/misc/isa1200.c
@@ -314,7 +314,8 @@ static int isa1200_of_probe(struct i2c_client *client)
 	isa->pwm = devm_pwm_get(dev, NULL);
 	if (IS_ERR(isa->pwm)) {
 		err = PTR_ERR(isa->pwm);
-		if (err == -ENODEV || err == -EINVAL)
+		/* All these conditions mean: PWM is not available */
+		if (err == -ENODEV || err == -EINVAL || err == -ENOENT)
 			isa->pwm = NULL;
 		else
 			return dev_err_probe(dev, err, "getting PWM\n");

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

