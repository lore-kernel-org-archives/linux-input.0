Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746448;
	b=G6x4T6KXfXeEO/yW1JahjDTTQ0/P+3vs3QPpGxbsZlJPwZyPpVEFYYujO34qCVihy5ub
	 IUkhtr1vBHKCcN0ouqqQeW71IeWmCERDwhiRVuCtGslyEAMseZjXlIHdKAjrrcsicvoXN
	 +rItaFssKE+IGMhEWG3a7FRm69jxymdoDYGJmdMUF+UoXOva2FnfQh+AD3x7xpoJj/V7T
	 dqXl76GAMBBRGNBstlyrFPcJyO9fnp+4BsltFc0npMiCWpEh02D1L6DXbFIqGAnOhPYuR
	 kZJz8+qqZEBgmeVc2kLr8eNq98sktUlr2b8574PnohdpNnbAYVOTtyhvADxUo3Z9cCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746448;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type;
	bh=jpzQbhgWHETCIMmwpXTU0t7p5y6g2cPNOg8AXfBCXPg=;
	b=XeAouAcf7KtdnhKnHfovLnQABXJkMqqyNr+yJRyxnogwG5F9il5JagGFnOWmOl15Uhio
	 ic+yW/p3tU6y+FqnwhWskcCmekbhHyqHMcaddCzWGcchrg7Ku7LY/PzIW+6gAwylvemaU
	 4Jdn8hA/DVvasKgSLjHZB3eGP20e6Mo3Z+qQ6kNC9D7YLYZ0fRw79HRw25weWlAd4kl/L
	 xiob7lnyi3MwFPf4UgAlb5d7OQnBkg+tw3uwJTgINOJ2EfbSh4ubmT+slH7iqKeBzEEU9
	 PjV5e4cmsivT0Zjj3P/STThnBW0Q2sEm4tdpePRVz/lD997MJ1moz+cgvJVtEbs0iGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lkUusuKJ;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B09606A31D
	for <linux-input@vger.kernel.org>; Tue,  8 Dec 2026 16:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=lkUusuKJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796746445; x=1797005645;
	bh=jpzQbhgWHETCIMmwpXTU0t7p5y6g2cPNOg8AXfBCXPg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lkUusuKJCK3pf0t0SSmIMZdXWmAiKAZKc72733TQX4Epyy1IJ8cWrocDrD/3tBjWp
	 U6aY08POxpE2LmDXB6wH/33pJp+6FD+hujSDGxBZ/ya4wrcsm0k7t6DUiP7NVg7XEy
	 LbyoppYUqKh8krD9TWF3/NNBjZyytvbun+XoRjP/rtS8N8ik6UXmd9tewU86RESCAe
	 iH30ISXcn36cEyp7RRmulZqniHBuekEN2SFnJzUHyt2FyaW/r7GCzNFoc826G0vcrs
	 TnCnJJ7wPNM1OU3+186/RYsXLpeU2m42dboaOLRPsjhkaWlIZzXpQIhquZ1YCe979n
	 AbIs3QOHNEvvQ==
Date: Tue, 08 Dec 2026 16:14:02 +0000
To: jikos@kernel.org
From: Benedek Faludi <faludibenedek@proton.me>
Cc: bentiss@kernel.org, srimanachanta@gmail.com, linux-input@vger.kernel.org, Benedek Faludi <faludibenedek@proton.me>
Subject: [PATCH] HID: steelseries: Fix battery reading on Arctis Nova 5X
Message-ID: <20261208161359.97848-1-faludibenedek@proton.me>
Feedback-ID: 192294384:user:proton
X-Pm-Message-ID: 52414adcc607c58cc4433248561c0ef30ca1861f
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha256; boundary="------59b6541d5b5bf461e0b330314f7b589d14b8a9464c98ee9d85cc42a1effbf311"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------59b6541d5b5bf461e0b330314f7b589d14b8a9464c98ee9d85cc42a1effbf311
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
From: Benedek Faludi <faludibenedek@proton.me>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	srimanachanta@gmail.com,
	linux-input@vger.kernel.org,
	Benedek Faludi <faludibenedek@proton.me>
Subject: [PATCH] HID: steelseries: Fix battery reading on Arctis Nova 5X
Date: Tue,  8 Dec 2026 17:13:59 +0100
Message-ID: <20261208161359.97848-1-faludibenedek@proton.me>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0

The battery reading on the Arctis Nova 5X may incorrectly report 2% or 3%.

This is caused by reading the battery capacity from the wrong byte in
the full status packet. Read the battery capacity from the fourth byte
(data[3]) and the charging state from the fifth byte (data[4]) instead.

Additionally, only update the battery information when
sd->headset_connected is true. Before the headset is connected, the
status packet may contain inaccurate information, causing the driver to
report 0%.

Fixes: 83e70ced0d16 ("HID: steelseries: Add support for Arctis Nova 5X and Nova 7 families")

Signed-off-by: Benedek Faludi <faludibenedek@proton.me>
---
 drivers/hid/hid-steelseries-arctis.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/hid-steelseries-arctis.c b/drivers/hid/hid-steelseries-arctis.c
index df61fa33d4c6..51fb5912d798 100644
--- a/drivers/hid/hid-steelseries-arctis.c
+++ b/drivers/hid/hid-steelseries-arctis.c
@@ -211,11 
+211,13 @@ static void steelseries_arctis_nova_parse_status(struct steelseries_device *sd,
 
 	switch (data[0]) {
 	case 0xb0:
-		if (size < 4)
+		if (size < 5)
 			return;
 		sd->headset_connected = (data[1] == 0x03);
-		sd->battery_capacity = data[2];
-		sd->battery_charging = (data[3] == 0x01);
+		if (sd->headset_connected) {
+			sd->battery_capacity = data[3];
+			sd->battery_charging = (data[4] == 0x01);
+		}
 		break;
 	case 0xb7:
 		sd->battery_capacity = data[1];
-- 
2.56.1


--------59b6541d5b5bf461e0b330314f7b589d14b8a9464c98ee9d85cc42a1effbf311
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wqsEARYIAF0FgmsYLMoJEHmtxb8gjD0ENRQAAAAAABwAEHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdOhWkCGXLSTQ8sqbZLhdhlFiEEXD4Z308xPYDZ
EXDZea3FvyCMPQQAANTrAP9OuSdsqwpxOwAHDqcTUhLHtUUzeiyKNYTL1jS5
MpvEEwEAzt8HBYHusIFqDPBQxd9NwuomQ2cyusDiaM/Gkc6LMA4=
=W23j
-----END PGP SIGNATURE-----


--------59b6541d5b5bf461e0b330314f7b589d14b8a9464c98ee9d85cc42a1effbf311--

