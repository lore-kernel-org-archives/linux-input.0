Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076200;
	b=wcaYLSWpq7GI5cOI380S6cMgUbloo00Jm/ydrvR9zufqgjefgvnv3fJl8WnoLIw9Y05e
	 LwaU158Dimr8cD28bm6jLltRt4rIlwbQ7TkXLj0I5u9+4L+sLHvi2Gyh6t0vaDfH5gsP4
	 2RwKuZt/XBXX29c47i+PHp5pbq2HQJ9R2xnpi/gVfCDL3w4y9ZuMY9ewbABWnFvxXEtwY
	 lVDh9hCDc5fV7jLGNFBGhiX/U9gbn/zN8yPEjIIKfoxDMBv5vdCUVvjZCWQ3RtA/UYIk8
	 2hpLaVlhfM8cDzzJnBAYxZ66+QXbPeDvig4J6b40nqMrQWGogXYTl+Pbep2Ac3+TAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=v5FXVpJqXfI5a6DlowpSgsLYkK96wGTwLURZc5jr1hA=;
	b=rsHsHJlUN+GyblpVvoEh4JTgbOyZhcVJ+6JvFRwpmaBwJysi/aNKvSn6u575nmUz/Mso
	 tDEvCuwY7ut1IX2f7dRr5gVey1XHb46OGuOIlKuyO0xUPxFuYyeaS6JsrKgsa5Z2uO613
	 6QJ8Humr3ruIRDQcgwf4HG964TClivkY27ogTI2juvigX+OE51vR37PMGHeuejnampNYl
	 78zW3fcKmeoZH4WwW3qAfm9YSldW23md7MThMiCa71Yr//NqAr4ULgKcNlEg93qhrrH1b
	 yDnzYCX5dTxoWS0dXkGfKRNRzm1eTyJijyN4YOs8R6mgMqQqIbnl5n6NjvwwgIFOEEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=fNid3cDY;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70786606A334
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 22:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70786606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=fNid3cDY
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so14973802eec.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 14:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796076198; x=1796680998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v5FXVpJqXfI5a6DlowpSgsLYkK96wGTwLURZc5jr1hA=;
        b=fNid3cDYKvLjRNlssKuLj/6dUenYFl6XLp/PCbi80yER8egDniBCPLt4r+rXAZhbwC
         TGA7ntZf0LNUNXL8C+3nb+yt7QF3YqsSs+kSEGX6alkkRyzJKTLa1MzMmoWB0kjSjYDF
         WcJeYiz4UVVdhKypA0r8xV8qnbvHSMqPdXnW7EIB7mgaALC46fy6d2n+DOCoopgbLsxb
         7egL8R2Ene0tU3QBlRSu0s9JCNP/5UogKd2cGPPD2vgxf8h/oCrimXn8dWLQ2x/oD4XZ
         rzL3tsFjhI+xM9ExzkwWQ0Nu0GoVLV41SNCXtKEzUvWGcAd27kO15wgx/1baaCh2s6lt
         7ziw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076198; x=1796680998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v5FXVpJqXfI5a6DlowpSgsLYkK96wGTwLURZc5jr1hA=;
        b=Qvf4e+8tsHieHHlEDtfyhPbCHC+7X8W2MvKstDyslR49nanSBDGiX9ylC6XhHIR8zC
         SJih4ItJwPEghFOXJdRFA6xSC9Fsenee9fYnFTSC5Dh5vtsXs4TpJe6YfDAQnM+1W2fh
         d9ovUelcnJHA6CMRnorGsdOp6TSsDeKmEVK7HVxgjnd5H+OQgap79v7a3LNVenzHBvW5
         ey28p77oBmdh/tKXLOofHxbsjJGhrO66POV1swbeUUTNLmP2HE9N2X6U7LrmxsXXi//p
         qOiuipFuIBkK8TdhW10Fwakx7CR9U2H9NJna3MuOPoONyme7NzoF67R26EqhFt7x8yws
         1jlA==
X-Gm-Message-State: APuU4Z/SehRUVmwj2CyKUShD/xHK46zrdqGLpdcZoW73eETh9GEaF+gr
	32e+qYxwcdYH2DPWavG6hQfpw5JnuzG8yaQB99yBQw6LOwgBaNCfLsCsRRJBd3sbpg==
X-Gm-Gg: AZFdTZcopuqwAlb3s7KPpUeCQt6hHsAEbhORQ5sXzjoqPCNbEatYYbsfM6w2qNIxZWA
	uS8sdoBiyOOhRUplt3HZgLGnvxzVPHCMn9Wz2EcRA9gNHDioiewj1i+BrVL5OaUUCd9UNPenigl
	5CRiLz7zDmWbVruszHcsMrAUh5ciiXwVA2hWdaKISmpik9DRlXDAofjKCa18ThCBtJVj9hS2kMs
	tbTduUqsYIeozMLqA7WhwCXaFw4GvQhVpfTjxsjmMhSGy7C87zaoZsZGl2OCL7hyodr+F9picyS
	o+5M5fUQGg1Lz51PeA47/ZjeuLD+d17mlmNAngt+WjR1SQxQOqnRjAZ2A6AmdQTEuWVEuA0mH9y
	nsMefTppPWtNkoiucRf/2FFx4yy+LjhAgziA5cg0FQ/NSwGo4xVQWkJzZGAw/cGQPWz0H3Ze7B9
	HtzXOZ85bsME/CgEsJbnZn+Q3R4CK4y6BdbkCXXhTNQObSDPrIJ8XbLhpKrpdAYZrid/xFDAajR
	G+xtvDT8TUlcaZUA0PkGtop0Lo7cixdhwd5s2IsHA46HM7euQmgY3//h7YtJVY+KYKQBfQ6r6Cc
	D2xUqEYdykBMNBdRgwdrlsVomf+SpwVmKte8pKi1oSMpD6r8sfRCYYRDKhACoTYHYUkBlA==
X-Received: by 2002:a05:7300:1c95:b0:385:8851:fa4a with SMTP id 5a478bee46e88-385885211c2mr33894469eec.6.1796076198403;
        Mon, 30 Nov 2026 14:03:18 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm28885641eec.27.2026.11.30.14.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:03:18 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	co+86678873d3803945@bugs.sh,
	co+9a1ebd50dd939705@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH 0/2] HID: bpf: fix stale device_event buffer reuse
Date: Mon, 30 Nov 2026 15:03:13 -0700
Message-ID: <20261130220315.659533-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

hdev->bpf.device_data is allocated once, sized from the report descriptor
parsed at that moment, and then reused: hid_bpf_allocate_event_data()
returns early whenever the pointer is already set.  If the buffer
outlives the descriptor it was sized for, the next probe binds with a
larger descriptor and dispatch_hid_bpf_device_event() copies a full
report into the stale buffer.

Two paths leave such a buffer behind:

 1/2  hid_connect()'s "no listeners" exit returns without freeing the
      buffer it just allocated (KASAN slab-out-of-bounds write of 1024
      bytes into kmalloc-64).  The leak was also pointed out by the
      sashiko review in [1].

 2/2  hid_bpf_reg() allocates for an unbound device, whose report enums
      are empty, so the buffer is ZERO_SIZE_PTR with allocated_data 0
      (NULL-pointer write at 0x10).

Both are reachable from userspace with a uhid device and HID-BPF
struct_ops programs using ->hid_rdesc_fixup and ->hid_device_event.
Each patch was tested against its own reproducer on a KASAN kernel: the
crash fires without the patch and does not with it.

These fix the buffer lifetime and are independent of the pending
change that bounds the memcpy() itself [2]; that one is still needed
for uhid reports larger than the descriptor allows.

[1] https://lore.kernel.org/all/20260908202056.698371F00A3A@smtp.kernel.org/
[2] https://lore.kernel.org/all/20261102112630.53400-1-alon@botanica.software/

Xiang Mei (2):
  HID: core: release the HID-BPF event buffer on hid_connect()'s
    no-listeners exit
  HID: bpf: don't allocate the event buffer for an unbound device

 drivers/hid/bpf/hid_bpf_struct_ops.c | 2 +-
 drivers/hid/hid-core.c               | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

-- 
2.43.0

