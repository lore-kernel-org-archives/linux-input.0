Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820402;
	b=MbczZ6srhW9vyuHLuaQyMn/ijaAxIhWG4j3fD6ohvZBKvi5fDCOj82/IMO9Mj0Vmfqtx
	 3WOE+X3gMcp3QgZqQisQXFh+/hnp2z9kjZP9TxzznWNru2zDXhBiIT5jCVWlT9I9lsib4
	 mR6GPuKLm+HjORlEjz3le3p37GHw6Ma0+b5Fb//X6KX3xpzLjfpNmc4ed/ZaTg7eW05JV
	 +lzJxw9BRZBO2xKmilJIo+1nk36r5gEnIkxzwWx8eD2Fl6yKcREM3S0MbaauhW8P89v3A
	 fneotxdHx+q1eoLjjkmfDkKFfhOEjwxgxc/l6UhEYTEvSV3MJGfsGaKJseFDmhSh+mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=02xOXNBA8n+bxobYb5r+hMMr4ef3X7aCXCCTesADJTQ=;
	b=E9TeDhuzdrOHINaWw2OBaRhVwmokU2CBcfkqf0+4CAziTSDi0CtIePrdYt0xtcyS/jPX
	 QNjXquVv2BRRCIApCmFXTWYCxbkpNild8gL7iOS4CxdS9qrHybdm63CIX366sIxUmSEtX
	 3IW8OXEVTczCiEZn7HP7F1dcQRTG9Rk0tUDVD3Rx8q15ngzGR0eqbEeMmLOWg1xXl1aRg
	 wogH4i/3WJpDapUtCidSjsFy4B6WEUbEHJ7ztmhkHLG5OsRyb4znobDWF+vcgk/dubtzD
	 YeExr/GCPpkU4cvqpGEN9xSKGYmwCnj07y4ISHn/BmBCQPBYQC0MRo7m5820CZ22RIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqGMktjW;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C805606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 16:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C805606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqGMktjW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5681550f8f.3
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 08:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820400; x=1799425200; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=02xOXNBA8n+bxobYb5r+hMMr4ef3X7aCXCCTesADJTQ=;
        b=TqGMktjWrbXRW0XRM8SAYWxOArcKPYyWd94ivnqzm5AxFdLbeRn9MNJ//i2so/vJ2N
         o26miW/FpLtK8x7WE8VK43qVHR5zuf4NQGrNU880TdDYRh79Nsl1NkWI212e39x2MQ4c
         6kVFnZlkRPOka+fkIUUw7kw5V/7ks27US7YGnM7pltgMsxBjZs+U3VSgjBm/jKwYqlY8
         3dvzYjEJzWVHoKPsMeeuSK+q0rP6yD83rA86Kr0VKYE4jeu9bL0D3Z6tJblSQZaTcuww
         FqDvXuqyzx6dGxCPc8bS+V6DxY9Qriad54umCq0dBzl6rHvEv7cDwp8Al4YJW/TLqQY3
         BK6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820400; x=1799425200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=02xOXNBA8n+bxobYb5r+hMMr4ef3X7aCXCCTesADJTQ=;
        b=CaksIwwwoGR5oVGWXRacDhpLot+1IuHouDZ9xevErymEUBY6NdmDfoRrz9WJyVpi2a
         pIim+SPqIhfubsNhgOqAzm4ko61XyEWvtNLu5G77WvQFbVbOt5LUqRbv//TKdlS/w0w9
         AwgOlvGV79GlGBw/NF4BNKsEpJJV8dr1tg4Bna1ZMhY6GHGAhrTnDQd2CCnxZ1IIh7z4
         2fqvMm+3aLwBm/R6KWlgu0L/hn1mRZpyaDxKH5Z7s5J8p9kJq3zIR11C9sjqtNVV7PRt
         I9Bbsuv43/x+zE+O4FHqPtQKoRw1VPJhEw+T1wLdecm8FRdLHhlC+pz/RKveikhLUNWT
         3+mg==
X-Forwarded-Encrypted: i=1; AL+hErHYRLXzm+0ub68Ge9f3BUWpyqtVna6o0jhmScQ5M9a7RbdYmdiUxf1X479b5IIITKedeeGQknlyz7GgPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuD0KAsbOjn926Qd/z19XL8hOgcoA4GY54FkkTDzFouxDrb5pl
	xupCDByMqp8MOSHwrhq2uJPE2GitJSagWWG+ACjCooIzTFpDueI1LPXY
X-Gm-Gg: AZFdTZfywjn2f/AivXffw7tfCDQfv0kvZXyf/R8VmEChUEMFLEGS8MkpS8tGN5KTOH5
	+gFB4JCHvfVyq99rCfxscSoWEBwBhMrdxzOBP8zWGfGQg7fop+EGQQBksGfzkhlDXoySmEvVc64
	O7NoJ5PkKHIbnZ3asjESpsVFW6D9bGRlgg6BeS0j+vui/rjJnygWKQexbuNw77fwTFDF5u4aSub
	rm+q82uMtAB1du32IRNZCJrWkccx76T8DFutuksQ0sdD4ps9dJ4NPMDjl2pyPFjHLNFo2RT5mYD
	jybr6S4kxfGR03TQeEyKdmpnPuDCgd024zrcBRpDJ6G9MXVKE1DwC354UGwb8vAZRT851p0+GN3
	ud7Np7hZhIRdwu/IpgPeyRJYbod1oMZYNQJDHqvfBO6IruBUTcbNaWEN2ewKKzXuQaAEdyrTKB+
	NCm5j0zPdyKLhlHdEX01CEuk52IqftNaNeznQ2Zvb6dQs6lE0M7tWx5GTQ4AAHyQR/9FX653V50
	9tiXc23cwaSn2FsNOp50wQ0s9qo3+SOcb2/ea9MDUm7Xz8v+G9Z927oR3sPyim3QTtA5tglyktS
	eLwgLp+owJLEXv7vx3aAgpkYEDjW8tjwru0B/rYuuCsXU19dy4s4Tmroax6HjUI7kiRanR+ksR6
	O24wTz/xSlb4vADSPhuPMEmfRVhI=
X-Received: by 2002:adf:fc47:0:b0:4ef:b417:8a91 with SMTP id ffacd0b85a97d-4effbcc94b9mr39557840f8f.38.1798820400237;
        Fri, 01 Jan 2027 08:20:00 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm57809595f8f.39.2027.01.01.08.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:19:58 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v6 0/3] HID: logitech-hidpp: native K400 Plus touchpad support
Date: Fri,  1 Jan 2027 17:19:53 +0100
Message-ID: <20270101161956.110928-1-dmitriy.geels@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The K400 Plus reports up to two contacts through HID++ TouchpadRawXY.
Expose a separate touchpad for userspace gesture handling and keep
the keyboard and physical buttons on the original input device.

Changes since v5 in response to Sashiko's automated review:
- Add a Fixes tag for the shared MT slot lookup fix.
- Publish the input device and its configuration with release/acquire
  ordering so the report handler sees the initialized configuration.
- Drop incomplete, spurious or oversized K400 Plus contact frames
  before updating any slots. Keep empty reports as releases.
- Release contacts before checking link status so a quick reconnect
  cannot hide a disconnect from the worker.

I tested the v6 backport on a K400 Plus (WPID 0x404d) with a Unifying
receiver on Arch Linux 7.3.11. Powering off with one or two fingers
on the pad released all active slots. Tracking resumed after each
reconnect.

When I kept one finger on the pad through a power cycle, the cursor
felt sluggish until I lifted it. The device briefly reported two
contacts five times after reconnecting. The evdev positions and
contact counts matched the raw reports, so I left these samples
unfiltered.

v5: https://lore.kernel.org/linux-input/20270101140911.72570-1-dmitriy.geels@gmail.com/

Dmitriy Geels (3):
  HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
  HID: logitech-hidpp: skip touch reports without an available MT slot
  HID: logitech-hidpp: add native touchpad support for K400 Plus

 drivers/hid/hid-logitech-hidpp.c | 251 +++++++++++++++++++++++--------
 1 file changed, 191 insertions(+), 60 deletions(-)


base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

