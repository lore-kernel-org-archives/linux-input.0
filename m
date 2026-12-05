Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796470144;
	b=whqEmsvX7XZrZSWquyP4VHldk5a+2V/nvCfZ0E8v1J0xc62buZoKz+7RNsyCYV+zqSJD
	 6evge4kQLtqxHrsEgZ0ek8PogM0TvpK+Fr7nHyOBjj0d7cVFeB32tY5ivAM9zPOy7HjGa
	 8NRm/hFXZADkG+bTGNdPznB774Ck9b9ABMqzV8o6A2l/ey/HzrC/7PwYv+GjZ7+ZdPeIo
	 llWJ4+rXKHai+oWE3hhqU236yQmk6Na+4cY4fXyYv3lxZ4iRfGVzIVBQ+CPppii9+Cykf
	 3zR2P+KfXAG++yYQ3iO7S1uIeFMJgsRDhAcWttN2WIob06IXs5vKwe5NpiFMAolOGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796470144;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=KX0ZsKVrXd5/64lsCdEvH6K/U1nIOaMIRe0J8GeFous=;
	b=Z2AhINXcEsyXDx0QDdHRzTlKEYOY+QUpok3Cmd/5sjier2f126NRz/svaEmVKOWk3OJS
	 L8O8mKuXWCJEPseSZQ8xq8qBN4jq1+ipn5DS6Dq0B81H/BeK3Bglcgx1Do1RFLLJYWSDZ
	 t9maxxpmTyBcL84g+1iVWX9c7Ase/lhlCPIYrGRB2tCt8ezoa+bFrruKjGLAdQmwzGgml
	 F+84mBT1N8bT2Hw1JOgQaeJB2WRUr1k+fI2dtaFAh3M2vviR8Z08j5E86yLnWQr66XLlX
	 Tjs6t3yEY2QrhdCTVwhg4yh3dKBi9zgcBigBQiOZPpNPeWE72CPTTei9P8pnEUqr42w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cbfPuVfj;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE5DD606A322;
	Sat,  5 Dec 2026 11:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE5DD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cbfPuVfj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KX
	0ZsKVrXd5/64lsCdEvH6K/U1nIOaMIRe0J8GeFous=; b=cbfPuVfjOeF9vF3kIc
	0zKCDvpmqsLx4H2Fwq9ygzt1pJfL5UqGzZ2x3Q9YlMNL8wv5eFXv0Jiefno+lDQ8
	UGsq6niSCXxi2oq/ET7WOcDcuU5D0J9cu7BFfMB3q1SzSxzjkNw0wkLN9AzmMUxZ
	YBbKnrO2Mtxw4mqdO77mH4GYM=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD334V49RNr0jwCMw--.36737S2;
	Sat, 05 Dec 2026 19:28:57 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] Input: rotary_encoder - default steps to 24 to avoid divide by zero
Date: Sat,  5 Dec 2026 19:28:55 +0800
Message-ID: <20261205112855.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD334V49RNr0jwCMw--.36737S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFWUKw17CF47ZF1xAFWDArb_yoW8WrWUpF
	4rAFWrKr15Jr4xAw48Xr4YyFWYg345Z3W3K34jyws2q343CFWrtr9FyF1DWF1UCayavFWU
	Cr1Dur45Way7Gw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piEoGDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hk7eWsT9Xl3KQAA3f

The driver reads the device-tree property "rotary-encoder,steps" but
ignores the return value and applies no default.  If the property is
absent (or explicitly 0), steps stays 0 after the kzalloc'd structure is
filled, and the IRQ handler does

	if (encoder->rollover)
		pos %= encoder->steps;

i.e. a modulo by zero when "rotary-encoder,rollover" is set.  The binding
documented a default of 24; honour it and also treat a failing read as
using the default.

Fixes: 80c99bcd2861 ("Input: rotary-encoder - add DT bindings")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/input/misc/rotary_encoder.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/misc/rotary_encoder.c b/drivers/input/misc/rotary_encoder.c
index 6c932e4..440ac27 100644
--- a/drivers/input/misc/rotary_encoder.c
+++ b/drivers/input/misc/rotary_encoder.c
@@ -30,6 +30,8 @@ enum rotary_encoder_encoding {
 	ROTENC_BINARY,
 };
 
+#define ROTARY_ENCODER_DEFAULT_STEPS	24
+
 struct rotary_encoder {
 	struct input_dev *input;
 
@@ -191,7 +193,9 @@ static int rotary_encoder_probe(struct platform_device *pdev)
 
 	mutex_init(&encoder->access_mutex);
 
-	device_property_read_u32(dev, "rotary-encoder,steps", &encoder->steps);
+	if (device_property_read_u32(dev, "rotary-encoder,steps",
+				     &encoder->steps) || !encoder->steps)
+		encoder->steps = ROTARY_ENCODER_DEFAULT_STEPS;
 
 	err = device_property_read_u32(dev, "rotary-encoder,steps-per-period",
 				       &steps_per_period);
-- 
2.53.0

