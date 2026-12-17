Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797468306;
	b=FHx4LsvLIlTtJeR8C1GgZXNJi6zawK6o4cbWmKOpR/YgepGAA3tMYo5CJ3lvt5n4IYQ1
	 Nn9Ji/TLYnt/mkf6jk9mU3dbWUxR6z1TsjmBvYdhjLE5QoXeLBZwIcfCyheJU44xwLabV
	 zAEdGrY7qfWaA9sjlow8kN0KJR0vp0+OXhj2TZfzSN6Zq47GXwAsORoaTPL5ws9vfzgXf
	 tx1QhXQFDQb7XO9pi3KHz9g2bJhP1oKy2pSnPYEAl8bl04vzTZ0sVsM8eBCXTFYMWwEnX
	 bBzCSeAxgnKkIr/Of6t7igay0nZOu9tTx2y2iqu1ibopk/LWk/wEK1gW9x+N2/7/8fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468306;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RMHIPb3DbnRov0/3J+PpWlw4vbYEf1nAMwPAUckwIhg=;
	b=gEGKi8iuOM5VbSH/EUXv1z7CslC9nRXsDAqDt9kn2mp9FlkIrWdzlQlfzeyChgM5bLpn
	 HvWHN+8FSjoNXemfJNP6qUiBRrByw9zSAL/IysL1GK+yBvSnxvJVOmCr+MvdSZq/HtF/g
	 FiRW/jgICWnhq7xhqWYiXr9GUuvifiJrPLYX/oOUHNaS3qNFwctZ/b52wZUdXSSRfBNQ1
	 wHXbrKLcnOu2TKtnqZuLyfmOoLBy2S99NwFd0wosg/v1lLxhokWQ52RXUaO9JUQZhAYe4
	 WediIiKR/mQoS4R1H+y70LC3RY2rBg87C8EcRRo9y+NlJjbyXVuTyXQyCithGcwDqCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4WRB2zT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A394606A327;
	Thu, 17 Dec 2026 00:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4WRB2zT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797468305;
	b=ZEfokoAnGU10QgewRPk7aqn67gXqZxfpNWxnQrLRkMlwxd8k52FhrwRItopog86dst4l
	 C8n+cR0ixlGxWpQQAGF010dYy/CDVaH0HfOLj/ULag3gZNo9dsCUVO9Dro2YSM3GB7wps
	 zbUg3PSCGAbVHE3icPFmE0PvoHDVBXoCtrKFhDYgmhHvtCzwYcf1S3KOGG/H17ba0qHAp
	 7OtOBXzsnEKw0PDKhDm05y5iskTxgJL4+i2H/jIgXsI4bsKrP+bqGG+slOgIWHTBwOCRB
	 HH/P6fNYiSM8hQJDDuWQkSF8eWOxiSjgUZmy5n1CTt/vOD3i58scxt8A2+GrHWwx1qQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797468305;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RMHIPb3DbnRov0/3J+PpWlw4vbYEf1nAMwPAUckwIhg=;
	b=IfK/z9u51doNqOMBz1C2N5P5TypV1OkFxgAEod2BtoeVLisLNppQnfRJzp2yaxVpP/CU
	 9eggwirbBKKR/ysOf14GZjHQ0HRDoz5tVLdl48kCWqO9isrtU6D6FqiArcdEYcKshsLGJ
	 6r8/o+QKHYEk9SsE6aXgEkua4o4iyJyJBWaqqVZAJYvMmOU6U/3xatNn7INBLFIYbrs6h
	 A6ATNCB9b6sCsrwV+0ajV7wRZukuXvCKyqu27blo6odmARiUTE9LGThUwnt199GLLxAO8
	 kmbV+UsoLnMYjrMuXxUyNmMORIODE0sykPyJ7ndklwzoVlRzOkYO7+htNB9Lt5ASQZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1AD521F00936;
	Thu, 17 Dec 2026 00:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468305;
	bh=RMHIPb3DbnRov0/3J+PpWlw4vbYEf1nAMwPAUckwIhg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Q4WRB2zTlCVjmKuVjklvyFLhnfbW21cp1ZLfftJALUb6AOvG+YQC8VTGxQneXj00j
	 78y+OyrHWsaiYYvbC98OFVHTkmkZh0irRQSE0Ebi33f2OiELRR1InTwrZN0ZEa0ABO
	 gh1m2UML+9qYtr1vm1LqScgUl9ksVPN5NwC5lqbBWI1yrkGEO4I+hM3LApRedF8gTf
	 cWrxhH8xV38NVhpcJvkm+2n15CtpddPx5IMW7UXOMaGOa8nMiVKk0CK5GR1YVHoxBc
	 LK0kSYjYVNZmYOaFmtEb6ryt3B1EAnOC2BtDRnSI8zJv1E7oYlH4YgO2W0B05TgToU
	 Eiug4INHClzwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 899A9549B1;
	Thu, 17 Dec 2026 00:45:04 +0000 (UTC)
From: "Fardin K. via B4 Relay" <devnull+fardin.koochaki.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 01:44:40 +0100
Subject: [PATCH] HID: hid-appletb-bl: fix out-of-bounds read with negative
 brightness
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-appletb-bl-negbright-v1-1-031b16862de0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHgwI2sC/yXMQQqDMBBA0avIrDtgoih4ldJFZhzjiKQhSUtBv
 Htju3yL/w/IklQyTM0BSd6a9RkqzK0BXl3wgjpXg23tYKwZkXp0Me5SCGnHIJ6S+rUg99Yt3dC
 xGIZaxySLfn7n++Pv/KJNuFw7OM8vHbKlNnsAAAA=
X-Change-ID: 20261217-b4-appletb-bl-negbright-c42af363ce1c
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Aditya Garg <aditya.garg@linux.dev>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, "Fardin K." <fardin.koochaki@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797468302; l=1941;
 i=fardin.koochaki@gmail.com; s=20261217; h=from:subject:message-id;
 bh=jGrAc404Rdu4cyd3oWgpP+yhSYZ4UZu8R9oIS0WOsQg=;
 b=0N+qWsQK8H1A560kIBKqMmwy5WPRQ28Jlq6awdlA4A1rUdiuvy0LZaPx0R5EjhZ32DsmkDbEC
 FzsMt8hfY/cCfD/2yFrTKAGsr09UULKfxP36i6bDWpRELn/BGfly6V1
X-Developer-Key: i=fardin.koochaki@gmail.com; a=ed25519;
 pk=MKTHlVnYM+9svtEiZI2LLPZ0RyoZ8K7OpfNe/XjjcKA=
X-Endpoint-Received: by B4 Relay for fardin.koochaki@gmail.com/20261217
 with auth_id=1902
X-Original-From: "Fardin K." <fardin.koochaki@gmail.com>
Reply-To: fardin.koochaki@gmail.com
Content-Transfer-Encoding: 7bit

From: "Fardin K." <fardin.koochaki@gmail.com>

The "brightness" module parameter is a signed int, and probe uses it as
an index into appletb_bl_brightness_map[]. Only the upper bound is
checked, so loading the module with a negative value, e.g.
brightness=-1, reads before the start of the array and sends whatever
byte is found there to the device as the default brightness.

The index was introduced by the commit in the Fixes tag below. Before
it, the value was only compared against 0 and 1 and never used as an
index, so out-of-range values were harmless.

Clamp the index to the bounds of the array, deriving the upper bound
from ARRAY_SIZE() instead of hard-coding 2. Negative values now select
the nearest valid level (off), just as values above 2 already select
full brightness.

Fixes: a4fa2e6bfe6b ("HID: hid-appletb-bl: use appletb_bl_brightness_map instead of magic numbers to set default brightness")
Cc: stable@vger.kernel.org
Signed-off-by: Fardin K. <fardin.koochaki@gmail.com>
---
 drivers/hid/hid-appletb-bl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-appletb-bl.c b/drivers/hid/hid-appletb-bl.c
index bad2aead8780..19de2690ff8c 100644
--- a/drivers/hid/hid-appletb-bl.c
+++ b/drivers/hid/hid-appletb-bl.c
@@ -142,7 +142,8 @@ static int appletb_bl_probe(struct hid_device *hdev, const struct hid_device_id
 	bl->brightness_field = brightness_field;
 
 	ret = appletb_bl_set_brightness(bl,
-		appletb_bl_brightness_map[(appletb_bl_def_brightness > 2) ? 2 : appletb_bl_def_brightness]);
+		appletb_bl_brightness_map[clamp_t(int, appletb_bl_def_brightness, 0,
+					  ARRAY_SIZE(appletb_bl_brightness_map) - 1)]);
 
 	if (ret) {
 		dev_err_probe(dev, ret, "Failed to set default touch bar brightness to %d\n",

---
base-commit: 9843ef699fc675e79a469bef1298a6bd8bb437ae
change-id: 20261217-b4-appletb-bl-negbright-c42af363ce1c

Best regards,
--  
Fardin K. <fardin.koochaki@gmail.com>


