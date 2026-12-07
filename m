Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632164;
	b=uTs0tA+8rRFLWClMR9LtBsVz//eL1Oak7MlzH3Pm8iWY6staoRmCQLX4C8dfhynr8tQH
	 CIHt3f1gNtHV1e+WVNW/KOlmNvdRKOli31FU3bA3t9fdVTHaWFV5f34MQmNXwE0QJBtah
	 7LdK6YkHtLTyFHF/W2qI6d0qdZ2rX6tq99PLwn/KUMCGaT0PfSCEC48BkNMEQqbn8e+Yv
	 Y5ZHMULaIo9gY4n4MWVSZUJkPWpipeqlLL3KxAa2WbE/OpRJJT2cJQXQEIhXXxM4SWhUK
	 +MbR2jGcBLHNc/PBzQeNmKR9ZyhwFJt24UJnxl7VYvc+XY5OHa2YcbT+VLy39Tr01GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632164;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AU931i+/98N9eP024hKjmkXvpWW0lWVjXbjJkb8+w+A=;
	b=CP1R6ZRphBSg9qrElKibPD01nAVUbmJ36GPFmNUoOYSVS+m0nAPicCOmxcOrpR6hmDCY
	 1mREKPd8VtGJGmlKqFb8Lk3nN30OZKRXi2flyw/Z7rBtGL2aLgbkjf7VD6DFnpzYhOPlI
	 vjz/p6OQYORkTROiWDXxWF5nPIhgyxtbfoNSdJgCTpUtXphr45X9XAKFwPDGd/T9+0eFi
	 QxKgqB7tNTQdQX/hGR2Xo3VEC8GgZETeIUIEsIHzWUfUDF9UsYobZ7fww2R8xJV1bWCjE
	 tIheK9k6AjxmzALAv5n7FgJB1u+rsqvqM/ZbL1DkoUAlXr2HXxiA9haLvrjRB86Ctpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bx0yqfGh;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA173606A31F
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 08:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA173606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Bx0yqfGh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=AU
	931i+/98N9eP024hKjmkXvpWW0lWVjXbjJkb8+w+A=; b=Bx0yqfGhu2p8/lmYrG
	5sCMb4z0OIVN1HUod1cApDhlVyC7LkthmVnBYRly7SF+EpO5kkPFJeU5iIvVjPCZ
	D4ickxmFfm6eH5GenpAOq3mxb6ulX2oGQ74n1yaM09KDgfAf9AVZUtvgFQlEVNxK
	U5Ov3FBtjPhLoIEsytInuxynQ=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnv1xSbhZrxAxSNw--.54963S2;
	Mon, 07 Dec 2026 16:29:07 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] input: misc: max7360-rotary: reject a zero step count
Date: Mon,  7 Dec 2026 16:29:05 +0800
Message-ID: <20261207082905.18-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDnv1xSbhZrxAxSNw--.54963S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF18Gw4rArW3tFWUKr45Jrb_yoW8Cr45pF
	s8JFWF9Fy7AF48Cw1vvr45ZFWrt3W3X39Yg34ktwnYqwsxWF1rXrnxKFs2vF1rCr18Jw1U
	Kw4UuF1UZay7Gr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEo7KnUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RMQTmsWblMEtwAA3T

max7360_rotary->steps is only defaulted when reading the device-tree
property "rotary-encoder,steps" fails.  An explicit value of 0 makes the
read succeed while leaving steps 0:

	pos += steps % maxval;            // maxval == steps == 0
	pos = (pos + maxval) % maxval;

Both statements then divide by zero, and input_set_abs_params() is also
called with a range of 0..0, which advertises an empty absolute axis.
The property describes the number of steps in a full turnaround, so zero
cannot be a meaningful value.

Reject an explicit zero and fail the probe instead of silently replacing
it with the default, so a broken device tree is reported rather than
papered over.

Fixes: 229c15e9a69c ("input: misc: Add support for MAX7360 rotary")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Fail the probe with -EINVAL on an explicit zero instead of falling
   back to the default, as suggested by Mathieu Dubois-Briand.
 - Drop Cc: stable; a device-tree property is not untrusted input.
 - Mention the empty absolute axis range as an additional reason the
   value cannot be zero.

 drivers/input/misc/max7360-rotary.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/misc/max7360-rotary.c b/drivers/input/misc/max7360-rotary.c
index d262931..de193b1 100644
--- a/drivers/input/misc/max7360-rotary.c
+++ b/drivers/input/misc/max7360-rotary.c
@@ -129,6 +129,9 @@ static int max7360_rotary_probe(struct platform_device *pdev)
 					 &max7360_rotary->steps);
 	if (error)
 		max7360_rotary->steps = MAX7360_ROTARY_DEFAULT_STEPS;
+	else if (!max7360_rotary->steps)
+		return dev_err_probe(dev, -EINVAL,
+				     "rotary-encoder,steps must not be zero\n");
 
 	device_property_read_u32(dev->parent, "rotary-debounce-delay-ms",
 				 &max7360_rotary->debounce_ms);
-- 
2.53.0

