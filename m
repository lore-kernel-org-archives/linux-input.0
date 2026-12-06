Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532197;
	b=OeSN3SpV/V9gF2hXqTItvHUW63udw5L0Mch82uYo72f0wGsRAOZBkfeXesc+5a4NUEk6
	 ajNWUBRGZKUZ+0sKLpyICGw7sKhV5J0mOqbK4e477S/xOZyrGbaWHqobKyl9n8GAXnnuP
	 gtW5iZ14dq4Gf+A7teuZ2GJ8oKFahZasxYS4SIeFT8e3NXc1c7CKOgl9tMfSHDJaQJiiJ
	 fevaRoizamMaCEppG2L2gyUPXIoUHn9CXPspttbzHF/1J8i+62VntLFTbpZtsC4OgsKce
	 LojBGJcCks9KM18Tw892zjkS7nywF/JPzp3z0QPaph42pHWnPZwNRaeZtJ4uzF29yTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532197;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=9K05z2vAh2A0hNcA2rRAo54FALsAnK/VULZbPGt3ZUs=;
	b=hkpURLtl0KG+B8H0e3n4nkM62Tqo5zA1UQ18USzW0QtuhDkLppIqWIlOouPeT+YMb8/h
	 MYWNtJs/nuci8mcHksMPYquH77g/Hm7ouo9JbwC7pA1rEDcv9F9Heudbzdx9t8Hn8AwaJ
	 iJsSZYKPm1V9QhvpvvKYY7eK5nWR1GFCPfYVrXQHVXNTg4dz0iCtOyB/MWo9D0vWDzbFJ
	 y/lm4gxQvfOzig7WFuMcfI3gJYPG69i86pk0D4/Be3AokMb0Cuyl1CwZOR9txwG9/0rk/
	 LZ5e0rDxT10c+qFh2fubJDL+mOhapuHdWzi/f9K/VMuyA/MX63kSARlT3GutVutOfJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZI8fBa95;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4579606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 04:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4579606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZI8fBa95
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9K
	05z2vAh2A0hNcA2rRAo54FALsAnK/VULZbPGt3ZUs=; b=ZI8fBa95X4Of4NCE5r
	EgYQ5V7mxXNOgEHUo2Q2eS9x1e2FccjGqvkjndRUqLBn8Qnq63v89+C+18e1Pqfn
	yE83hGU3Lon0aUuk9nVfacXibJQAwZ3QgmFx7s0brNd6GJEmW+FKHwwm8FYDUoaO
	oBHyXSR33emmR62QrxY8vKzRk=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3F+7W5xRroaKkLw--.58362S2;
	Sun, 06 Dec 2026 12:43:03 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] Input: rotary-encoder - honour the documented default step count
Date: Sun,  6 Dec 2026 12:43:01 +0800
Message-ID: <20261206044302.30-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205112855.18-1-shxzhaosr@163.com>
References: <20261205112855.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3F+7W5xRroaKkLw--.58362S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1kXw13Xr45GFyrCF4DArb_yoW8ZFy7pF
	43AFWYkryrWr4xAw10yr45AFyYk34Yya15Ka40yw1Iq343CrW8tF9IyF1DWF1UC3WSvFWU
	Jrn8uF43uay7Cr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_eOpDUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RcPTWsU59f7TgAA3C

The driver reads "rotary-encoder,steps" but ignores the return value.  The
binding documents the property as optional with a default of 24, yet the
driver leaves steps at 0 when the property is absent, and the IRQ handler
then does

	if (encoder->rollover)
		pos %= encoder->steps;

i.e. a modulo by zero when rollover is also set.  A zero step count also
makes input_set_abs_params() advertise an empty range.

Use the documented default when the property is absent, and reject an
explicit value of 0 because a full turnaround cannot have zero steps.

Fixes: 80c99bcd2861 ("Input: rotary-encoder - add DT bindings")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Use the default only when the property is absent and reject an
   explicit zero with -EINVAL, as requested by Dmitry Torokhov.
 - Drop Cc: stable; DT data is not untrusted input.

 drivers/input/misc/rotary_encoder.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/input/misc/rotary_encoder.c b/drivers/input/misc/rotary_encoder.c
index 6c932e4..9bf5472 100644
--- a/drivers/input/misc/rotary_encoder.c
+++ b/drivers/input/misc/rotary_encoder.c
@@ -30,6 +30,8 @@ enum rotary_encoder_encoding {
 	ROTENC_BINARY,
 };
 
+#define ROTARY_ENCODER_DEFAULT_STEPS	24
+
 struct rotary_encoder {
 	struct input_dev *input;
 
@@ -191,7 +193,14 @@ static int rotary_encoder_probe(struct platform_device *pdev)
 
 	mutex_init(&encoder->access_mutex);
 
-	device_property_read_u32(dev, "rotary-encoder,steps", &encoder->steps);
+	err = device_property_read_u32(dev, "rotary-encoder,steps", &encoder->steps);
+	if (err) {
+		/* The binding documents a default of 24 steps. */
+		encoder->steps = ROTARY_ENCODER_DEFAULT_STEPS;
+	} else if (!encoder->steps) {
+		dev_err(dev, "rotary-encoder,steps must not be zero\n");
+		return -EINVAL;
+	}
 
 	err = device_property_read_u32(dev, "rotary-encoder,steps-per-period",
 				       &steps_per_period);
-- 
2.53.0

