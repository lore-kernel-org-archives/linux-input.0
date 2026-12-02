Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203388;
	b=pk8T8m5ZTUJj6ueDim2rEqsO0tDALyEw4rzfH7x1pBzM5jAZJIotZfhb+uKkxI4L88YB
	 htaKZ4NzfOjh+W6l9QYmh3uDrk3kBebljtQIBqXQX9FpCif5khnALjwmgiQvP36Jkv4o2
	 IAV1Zw37OplUXrZ4O803ZdypIt+nnuY+MtJp0vTWz+1gDCIF8IxG/CmqS8LboHUie5Xnd
	 eYOI0oiF2cYgsR7zSGxBHDURlAkcRZpBQ0FU4978QoFYwu+8tJ1hBQ8dxsWJwF3mTw15v
	 7/cDUT0Nf1hAdXk+urIPFxMNPv/xKsPhp+gOgouVSA6DKPBLogClSi+OGJbFuNDIzVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
	b=WqIy+iJ77NozTTyQN1maNcN5WZ0ffQvrl6QfCyFm8g9RCxYqQpRxnlhOxNMfiTdmXlBs
	 X319UHc8LQ5UGOhsW9EVh3Fn8mBVgkZ3V6w6cWeyH8mOXDu9C85Xu2QP4V27Uteyo64+L
	 eFCHdF14M7G/4W/7knPx6cS+CQhp65zynbCIflU6xDTvQT1SFoLyiWxqjzZxi8ih9TZHR
	 XFuQORfSrZo265n99DhpwFgmUVmkxITO1XNgpD63X68djqp6BC0ZpoeyMMLv5oNdVqsph
	 nWnRl2QMTPFp7IzWbhWsiwsFTOrutZhTiz7iNI7MV8Q2RoaTLfCk0hqT4IrI7u1lPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=knpr2WbI;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D9A606A325
	for <linux-input@vger.kernel.org>; Wed,  2 Dec 2026 09:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2D9A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=knpr2WbI
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1430eec0070so630631c88.3
        for <linux-input@vger.kernel.org>; Wed, 02 Dec 2026 01:23:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796203387; x=1796808187; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
        b=knpr2WbIJywSSOsW3I/JauwTJtRwBS9jmZ2aEGNnCI9K3R438HizGtm+8GjKepNBpE
         l3mKRIgTqe9CNZipqTYvn16p3DVp0Ag6yl7CCJEWOOdPtqcalrdsrnMqF3ajNZuP7tUk
         8Ed7xJNV6RxIh/T7MBX3udgLBJFYNwqFmX04LnWvx/+CfyoILpXtych4NR3OZ3AEgNog
         x0KU+7MkMeVixEpX3tbzxuQ9GQzchc2rMuRMtI2aUfaHOnEvTTw0PLiyt6QXiUM3ueZW
         VichmevNyXbOFlIDjkyymgia+ozgT99fWMUmSsEGwOLtH0NEBFQ3Yfbz6jEedplELPaH
         7aZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203387; x=1796808187;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kspCIt1fVObhUyAgO1n4EgSH4JGZ8HZaM7cXnC2YaPc=;
        b=1H01ACj/nn3yforDOYtGYWUiiArJ27DqbXQMLusYIARXljEWCQk4BRoR3cUlbcewQ2
         tTGSbaNOLTPgxUGNdfeggwYdoQQo/boa8lhe1L4d4LFBNL3XMWOH0jdAoe7xWpNP6Yyb
         L7VC3y6ebUddVC869SbyNCGhbkR4hG2znjWSnkThjcWezPtxJW9I+2XeWBOcnBKdL2Vj
         BC4LBQeJevRDrtlOiybfD0kcB3tZbHLNQclJWrCKn9Vu23nnd3GOn5UWx9fZnCPtRpMT
         kz5KmSTYb8yR8+tnKFEY4+27x9oC6fI5kYW7fcgsZCpLjUcsl1Je+idxHSWPkLDDK1r4
         /tCA==
X-Forwarded-Encrypted: i=1; AL+hErHFBQe5R6TmSY0tzTLaFWCyUS+G4NkAIOGR70ceTx2mtF0gwTo7xDmClWr3HSuVuHwMs63SKrDYthSoYA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ClEkVaNRvwD8c65Ai9EbltHcDp6PHbCszkb3RHEGFI6gCDz8I
	72j1AWLXrcjw1690qNsHVRU1ElScKvkHrv3nNjg3IujeRDahHyCXiB21Aq/Kic8Ccg==
X-Gm-Gg: AZFdTZeuZNZ19DPC4unr+/XtsRs1lVDlbi/Uu62DHT8ZNVIG/N/eXFqSZsHfY/S4qjh
	G/Wv4pvIVX/rhXhyuK5XcR7Avj4mBfIWsRQzQNtPVeXaWO9+ERLu61thEllMv8VVY1FsRVHZq3v
	R3xcYrnl4I6e+OjyU5cemStDrBv3VkmQWgn8Ln9Z2m6XSjC6gDihGE7Ui/dJVpqDQ7U+bqtWk0r
	uazdFz3vPGEJW5mIHY7xY/l/gePT8ghiIGnHsFq7O58zIPhya4u8WpIfePHuzAPE+tpWJDRawbt
	t/MyP61V596bUmSqIx0DBQ5djbahVJPHc+/xSxpyOjkisDmEAb+xgAQ1xycnPgrIduDnhaJJfsy
	xfkSFKL0UWMAlRxWlZ0MDnbpRyysOjpfB9JpXhfLiSuDKn2hj06WTOBhYwQVWW7PbQGjH0K8xkB
	6XBWd9HsykU0oYqH1AMZb+FTnBpwdxRwlx6ZZuPje2g19cS0LmxVlLZUbiZychlLOS5CVp6ZOCm
	0qknARfJ01pxrIu3yo86q2Bd9JwrnKUr494MG5UKbRwYEQ1RPfTjcaxHHimiL2mxlLpTl4ThNzg
	oy+c/O0b/jfnpcMvFS0=
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id a92af1059eb24-1b556850c86mr51246964c88.1.1796203386514;
        Wed, 02 Dec 2026 01:23:06 -0800 (PST)
Received: from 06-sysrq-toggle-double-register.eml ([2607:fb91:4185:7cd1:cb94:a89d:255b:5c40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c1142sm88879971c88.2.2026.12.02.01.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:23:06 -0800 (PST)
Message-ID: <6b0fe37a.fa539071.2f0826.409f@mx.google.com>
Date: Wed, 02 Dec 2026 01:23:06 -0800 (PST)
From: Rahul Priolkar <rahul.priolkar@asu.edu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, linux-input@vger.kernel.org
Subject: [PATCH] tty: sysrq: serialize sysrq_toggle_support()
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026120242-corridor-chase-3d79@gregkh>
References: <2026120242-corridor-chase-3d79@gregkh>

Hi,

Thanks for the response. Here's the patch.

-- >8 --

Concurrent enable-mask updates in sysrq_toggle_support() can both
register the static SysRq input handler, corrupting input_handler_list.

Serialize the mask update and the corresponding handler registration or
unregistration with a mutex. Both callers run in process context.

Fixes: 97f5f0cd8cd0 ("Input: implement SysRq as a separate input handler")
Cc: stable@vger.kernel.org
Signed-off-by: Rahul Priolkar <rahul.priolkar@asu.edu>
---
 drivers/tty/sysrq.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index f4571d05b..882d7ae43 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -1100,11 +1100,17 @@ static inline void sysrq_unregister_handler(void)
 
 #endif /* CONFIG_INPUT */
 
+/* Serializes enable-mask updates with the handler (un)registration they imply. */
+static DEFINE_MUTEX(sysrq_toggle_mutex);
+
 int sysrq_toggle_support(int enable_mask)
 {
-	bool was_enabled = sysrq_on();
+	bool was_enabled;
 
-	sysrq_enabled = enable_mask;
+	guard(mutex)(&sysrq_toggle_mutex);
+
+	was_enabled = sysrq_on();
+	WRITE_ONCE(sysrq_enabled, enable_mask);
 
 	if (was_enabled != sysrq_on()) {
 		if (sysrq_on())
-- 
2.56.0

