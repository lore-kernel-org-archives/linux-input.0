Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470176;
	b=ei0q4Sogd7lmJn7mHzPjfEtHgDsANAA8XwZwVeOC82AY7bZO9pDwF1Z1IVupBu9LjBpb
	 PSihFXno/Pd23PjVWeeSm/e3exjc++Bk/A7SmCVoSPp+yf4SMfsVOsFD78oVvxXe1/4+S
	 GIcuWCjEQx4cXYl1X6GptaKvpo699lTGiMqxQPCNKRYQTzWOJh/pWMGcz+cq9aMvnnMlq
	 wudA5kqu4rWTimcABFP6Dj3KXpjOJvKTxX8ZpzgIWpkQkffcJ7de1S06icMU6Ejeau+Ki
	 MXOLVPIW/R0u65GG5YQ7m3NM7AN/M18Q8ZDYCzYeU/CBSHIphmjgO754CJQV39BNNnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470176;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5MR+hiVgkpKuHoaZlUW9ecw5lYs82VcmgQ2jD+oucBs=;
	b=fwp4sJMwdv+zzoLtDfIxJ9riHd1Cg+mqY/S+YR6J78t5iZmFFLpLUsurTwBUYYCcPsgs
	 my0P/KtFjTFcBzhIznU8wsOZdfMq4yDhqsNqXmbcl3oQkRAry5OJ3ri0EbPk0fBjyizve
	 e/pHQfULi5VC8OyEmo31ahw/cHBIoFf+MOzZFJNomn0lebknKixgxzN4ZHBVMiIBbrmkZ
	 AS0NiuQE2FlrS+nrS4K/sLubB2jhmx4jgit37MCq9Em5em4iX+oM5/3GFaZIpdtr0ysIq
	 FktBi52r0f/hv2+34puYAHLl6ib1jQpePSLyiFeS6WGAyP9mNIzAO3Uxows1mXPGo/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nT89EPe1;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21122606A322;
	Sat,  5 Dec 2026 11:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21122606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nT89EPe1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5M
	R+hiVgkpKuHoaZlUW9ecw5lYs82VcmgQ2jD+oucBs=; b=nT89EPe1ATzl5yl7wp
	yVFNhNCuypWPFIv+Xso/W50H6qUHRy3PAGPO2y5i1ZuMbCxMB8Jz6OmSD4ShdgeI
	xV/b99Gs/+lqNFZSb/FZRjK6bKXUax3IbClhRprWhkzitoq6hZ5RtsKaz4wvqp65
	RL5BEAfC0GaVEuMbuiKv9D+Qc=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3P8+N9RNrbx01Mg--.51231S2;
	Sat, 05 Dec 2026 19:29:18 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] input: misc: max7360-rotary: reject zero steps to avoid divide by zero
Date: Sat,  5 Dec 2026 19:29:16 +0800
Message-ID: <20261205112916.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3P8+N9RNrbx01Mg--.51231S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Xw1DGFWfCF1rGry5Jr1fJFb_yoW8JF1rpF
	s8JrWF9FW7GF48Cw4DXr4jvFWFqay3Xa9agas7twnaqwnxGF4rXr9rKFZFyF95Gr17A3yY
	kw1Dur45Ja9rGw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pij-eUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g5AfmsT9Y55AwAA3n

max7360_rotary->steps is only defaulted when reading the device-tree
property "rotary-encoder,steps" fails.  An explicit DT value of 0 makes
the read succeed while leaving steps 0, and the event handler then does

	pos += steps % maxval;            // maxval == steps == 0
	pos = (pos + maxval) % maxval;

i.e. a modulo by zero.  Treat a zero result like a failed read and fall
back to the default.

Fixes: 229c15e9a69c ("input: misc: Add support for MAX7360 rotary")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/input/misc/max7360-rotary.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/misc/max7360-rotary.c b/drivers/input/misc/max7360-rotary.c
index d262931..ad7416c 100644
--- a/drivers/input/misc/max7360-rotary.c
+++ b/drivers/input/misc/max7360-rotary.c
@@ -127,7 +127,7 @@ static int max7360_rotary_probe(struct platform_device *pdev)
 
 	error = device_property_read_u32(dev->parent, "rotary-encoder,steps",
 					 &max7360_rotary->steps);
-	if (error)
+	if (error || !max7360_rotary->steps)
 		max7360_rotary->steps = MAX7360_ROTARY_DEFAULT_STEPS;
 
 	device_property_read_u32(dev->parent, "rotary-debounce-delay-ms",
-- 
2.53.0

