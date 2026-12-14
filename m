Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797259943;
	b=aFJr/O/VwaKVvYzZh9YnzNHTcMOcTRJIyqT++nrC8BDLp/wANT08DgUaSh+BRfJcoQDd
	 LSYyhQPcRn2y/Q37wJeqSyn8jh82vlBoZw+xH6qC6WvpDMJev8qDL0ED/MkL41bFT3ZKu
	 nSuvJA6Pg4/M5mOUB+L64KuClWlRuIasfrLlTglAOdyZZojiGUvfXq6SjePclzv9s3Vy+
	 dKUVLb5hBLg3wWZLjMnL8OoIFCUF/BhcaaCsjXV/ULPEjjoxHbtCDJDznBed8LjH+zTaz
	 bZL/iWQtUalMSVdzLEyAxObFAdsSqWySHTVKNUyXe8AFsON1R9EBJ8LHa96Vd6GSmew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259943;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=6TklVzQrL/eHRqqWZdRKEufs8vlDdDk9WnEab06uokw=;
	b=dyfYOiWmPne3CtYMsbTomJ7FOK8mq0NBFsacMi3EgmvG/ZvNzdtv3D8QvECs0RHll+xK
	 GfppB4TyaJb/WVCR03PDmYs0c6wxFy4CZ85XsMQGLjR7HLYwMJJRQYsfaaNZ+oaxUoSCE
	 bg74jPGgbFIcnZpZifXp0CYRXpP7DcmTL72d+yAEz6XyASC+l036FYekADBUHzci44wAC
	 JUea+IEfHYWIH6RgG+gMwLMaKUULbLspVdqVDi2IsGLmQnuxdWsJmEIlN4xGIYoJ3TlQl
	 YdkjkwLBmDbznxqzp0Madn3UQFHGFTvxulron3Cnu5RviCM4N4jZfQZ4Oej0HGeEB/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ommer.net;
	spf=fail smtp.mailfrom=ommer.net;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=j6PBwdEI;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tIDT3sjU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D98606AD97;
	Mon, 14 Dec 2026 14:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D98606AD97
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ommer.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=ommer.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ommer.net header.i=@ommer.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=j6PBwdEI;
	dkim=pass header.d=ommer.net header.i=@ommer.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=tIDT3sjU
ARC-Seal: i=1; a=rsa-sha256; t=1797259934; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=j+U1m25dJN1yDqgQtZqS9OkDwpuCPDNj8MDVzJMw0S4RhCB60Wrc+QQvQFKvVrfw1X
    bJ+mpJk9iNN/qFvtPY9uSxPMgGLUuui+TzhygtD/WsiQY76LXhfRRIlM6XiP2eOyMybD
    momLrdwadPGy6sJhBjPSCWY/RHdrjQHl9y/CAlZr9egiKV7POOrjcahInazNpG6JZb7S
    qXJLQhbn2dARv2jelZo3KvfcNSYaEm2fP5pjv8LtnVgqbeUx+MS3rC97HGmbbrsS/ZzF
    z0RZNkUvfp5PioGYuh9mdmOf3DNemnHLNyvfiZMkGARiMh6almZxbkzmgMs+L4APrXbe
    TwyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259934;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=6TklVzQrL/eHRqqWZdRKEufs8vlDdDk9WnEab06uokw=;
    b=eMvhWMuKh11grLeTJDpMtVxg5eFIGYYiZrEb1jMz5Pl44Oyptnenou/XPeQ40iUyb8
    3U77TRCsFr8u14I9DN6FSTrx6i/R5mDRYByQtRdl/kLBeFwGijT4NT9UJiJ2OmNpFoFu
    /NlEFTDBYJrwotCORS33l78sAqqGQZu4ntSs4XwD5DNEQUsXK0dkeWAQMepW3Jq8zs9P
    DuMeLpkW+3tyeC6lIaB6TvpPalwwwm1Htt28r8m4Mzd+d6ieUtKgJY3uJq2EtqbAAFMw
    s7tgEExOgd+wAF4aH0LeDuPWzG9B9QPUeO7YkbAIE/yHeKn5KCt3QNPe7y3PuCQnj8By
    5lfg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1797259934;
    s=strato-dkim-0002; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=6TklVzQrL/eHRqqWZdRKEufs8vlDdDk9WnEab06uokw=;
    b=j6PBwdEI1MT2fpN2HQisGSvXR6LQ41x08nQHKuEabgImVosJHkPADSkOy/EhFg2zFC
    FIjT5zoxgXBIo7X14NiFHBli+cScaDk1OKPO9UOGsfCOUtm938LaauG3THFLtUy9URRu
    lSXnlE7CDrdI9+Q5d+zA4YsIbMpEAzvZRwnDAqC+KJ0vDMQwfSEIuibYbRgqc2gJ4P9N
    oMpkq3sy07/kuJto+y20kaOyOxNoQOPALuOngwb3Oo+Tht/ylHTQmzjmia4XRDzN0zy4
    vTinzvT7ELLOKEF6hng8ecxZursQlzPZpxSuvVsf1mJbuXc3PE9cn3X+nfYPdZOLMeV8
    0taw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1797259934;
    s=strato-dkim-0003; d=ommer.net;
    h=References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Cc:Date:
    From:Subject:Sender;
    bh=6TklVzQrL/eHRqqWZdRKEufs8vlDdDk9WnEab06uokw=;
    b=tIDT3sjUKWLeEGI76Vqy3QHuM/2yI3bj/Gi0YjEVSxtXSxsKmHiH+Dvl3HIOdgp/W2
    KpBdJjcKZrsfrIcQOjBw==
X-RZG-AUTH: ":JGkKZ0mIdPJLfj3rk5MOrv6kH/tvwFubxUqMvsWOyVXJkOABZnPqvKUss3I8QV91KLjBa47ZlsRjeCgMjo/lM7i3mRhdRA=="
Received: from localhost.localdomain
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id n2f42d2BEEqEPyC
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 14 Dec 2026 15:52:14 +0100 (CET)
From: Henri Ommer <henri@ommer.net>
To: dmitry.torokhov@gmail.com,
	job@noorman.info
Cc: Frank.Li@nxp.com,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	linux-input@vger.kernel.org,
	phone-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Henri Ommer <henri@ommer.net>
Subject: [PATCH v4 2/3] input: himax_hx83112b: Make reset optional
Date: Mon, 14 Dec 2026 15:52:06 +0100
Message-ID: <20261214145207.7626-3-henri@ommer.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145207.7626-1-henri@ommer.net>
References: <20261214145207.7626-1-henri@ommer.net>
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
Content-Type: text/plain; charset="us-ascii"

Some versions of Himax touchscreen chips do not have a reset GPIO. The
vendor driver only resets these chips for firmware flashes (which aren't
implemented in this driver) so resets can be skipped.

Signed-off-by: Henri Ommer <henri@ommer.net>
---
 drivers/input/touchscreen/himax_hx83112b.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/himax_hx83112b.c b/drivers/input/touchscreen/himax_hx83112b.c
index 345ece27fe74..edf651976f2e 100644
--- a/drivers/input/touchscreen/himax_hx83112b.c
+++ b/drivers/input/touchscreen/himax_hx83112b.c
@@ -132,6 +132,9 @@ static int himax_bus_read(struct himax_ts_data *ts, u32 address, void *dst,
 
 static void himax_reset(struct himax_ts_data *ts)
 {
+	if (!ts->gpiod_rst)
+		return;
+
 	gpiod_set_value_cansleep(ts->gpiod_rst, 1);
 
 	/* Delay copied from downstream driver */
@@ -349,7 +352,7 @@ static int himax_probe(struct i2c_client *client)
 		return error;
 	}
 
-	ts->gpiod_rst = devm_gpiod_get(dev, "reset", GPIOD_OUT_HIGH);
+	ts->gpiod_rst = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 	error = PTR_ERR_OR_ZERO(ts->gpiod_rst);
 	if (error) {
 		dev_err(dev, "Failed to get reset GPIO: %d\n", error);
-- 
2.56.1

