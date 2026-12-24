Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798107805;
	b=sBKRkB/6IBc7iBnnLc7sd5rrWfnQnZDDr9XZFriW1f3Xw7Vr4gnVAJlVn9M4rS3ZonUM
	 bgSub1gr3LLtnh2OUNg5MoyfGis5j+p9bapnpz4Qzew6XUmt1D4LQo23xPDgVV2f+cvKH
	 2ZFAGMI2x7ex8UnGyh09oAGpiJO14y3JOYOTCQL0mvIavOdO23jEq6dzmdAEhwe2WiOb+
	 wroFXedKh3ty88GMJE/cTc2IVUOd2JZUDXp8cQ2w8XAK/vMS8LucNjM+qfSEQ0LfD/te1
	 /GezDMsfC5Vd9xvXGDcHx2ZQuKqf1Mub2vFsdPcy8iMwgCl9vvj8kApQoX7Qgsuofow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107805;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=XBGRSFiL0u+cz+ot93Q+ap06tobPqSIv2jonOX/48gg=;
	b=Kuoqq08Ji/9RDhRTLhA66xhs+glsAMNHnyIz3I3jhxfbX6tSvpkvTXCVk2X/ZPi7w4bn
	 K2zH/f/M/zy/dae85j3yAFAa2ncJpEi41NeEQTcORV4G0WR56UnL9EmCy9BznrDejd2I4
	 tfXtJZJQePUkGMS3/xRS+o6E0b/UFGe0/No0XMYVgx0X0uQayORrWkgv6pKa/3WbnxwNs
	 5oJK3EIh3c6YmfKhRJVb664Sh+78OCBshQoPDJBoXo3stHw5SgEMfwNMq8VIJAgTkHATC
	 3a2x0Kdi1CP8RtBBZi7t2xLbpfsPLhTO6n1OtXJ1zjsX0219oJdRRIPDZZaEUbJCjgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=Os2SozJo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22DF606A31A;
	Thu, 24 Dec 2026 10:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=Os2SozJo
ARC-Seal: i=1; a=rsa-sha256; t=1798107796; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=YPQDWOmPXNTHb46CR5T2f+6KwB9LM7/nh0lZxNBvj6yg0rRpksohmbfHeqv1zvyHJky8boFBD14R0RqtovIWHT4NKMka6M5c8RnwhFFsuhbrVDTyS2AJF8EhxQcoJtnbe1FcAl5diGb+AyA/VTuy0rnkYKJq3V0Q+Pmaex9KuX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798107796; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XBGRSFiL0u+cz+ot93Q+ap06tobPqSIv2jonOX/48gg=; 
	b=idpKr3Oji6KCBxCUQfh0k9aXh+C/6PKUTVE5maa/pkHY36Qaq53Q4KVEoZaSpOScqtl6aj6i+IK0BZjK7VSG84f82t2UO0rjGo3TXZommYw8UgVyvkmKscJC+gep3DnNRv9kV08jd/LKvOpXy7TyDxrMXXsuQX1FzIgn7RzNGpY=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=Os2SozJo2Y4cV7OAzUq/neYzyFjOQPP3NLjGoVzKWbL8PqoYiq5QHx3oskxl2Qg18+bRcb9hTLesoF5WwZgpWjBDcxHjc/ZOOsbOYdKoQv3+ffbkcRRwE/l6JxGkN7qrzRDGETTVpl8n7Q6vrUSsfvk7PgeSZ9VFo61BhcHaFtI=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=XBGRSFiL0u+cz+ot93Q+ap06tobPqSIv2jonOX/48gg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 17981077942749.966185935747262;
	Thu, 24 Dec 2026 11:23:14 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: dmitry.torokhov@gmail.com
Cc: linusw@kernel.org,
	clamor95@gmail.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Input: isa1200 - accept a missing "pwms" property
Date: Thu, 24 Dec 2026 10:23:10 +0000
Message-ID: <20261224102310.1983759-1-luciano@lucianonery.dev>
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
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
pls dont judge me for the AI, I already got another model, but I didn't
want to throw away the limits we got for Christmas and already had

 drivers/input/misc/isa1200.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/misc/isa1200.c b/drivers/input/misc/isa1200.c
index 8885c13c57d5..5d1477acdc60 100644
--- a/drivers/input/misc/isa1200.c
+++ b/drivers/input/misc/isa1200.c
@@ -314,7 +314,7 @@ static int isa1200_of_probe(struct i2c_client *client)
 	isa->pwm = devm_pwm_get(dev, NULL);
 	if (IS_ERR(isa->pwm)) {
 		err = PTR_ERR(isa->pwm);
-		if (err == -ENODEV || err == -EINVAL)
+		if (err == -ENODEV || err == -EINVAL || err == -ENOENT)
 			isa->pwm = NULL;
 		else
 			return dev_err_probe(dev, err, "getting PWM\n");

base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
-- 
2.47.3

