Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090988;
	b=TX0mHR3dedYCi5nz3kHk5rzQxXgIikr9Q0dKD1pgoE3M7Ly2LqlGkqIMxRjjOcisYAYU
	 T2q+KJA/1kDgYgP7v440OFYd74/F+w4EwjAZrV64u2jOb8aQ1prXT2FBp0qexqJ3lpEYA
	 fvsFEyzAfA/TIVSfxeP70zxAzPr2AhXclrSVuty4H7+2AfKqMxOHWi7EcBC3HAp7BK0vK
	 aF+MeGpYA1fjU6snXgIJ7MSHLBkfQJ2ZW1YsF4ZPz6mujpmKXhPH0Qx9/tzT25YA9Z1Th
	 4QXvR7SjFQruF1J7gG7qmCc9LGXlfoaVX+UmiiUc/IiRkHCNjVxFfCgz05eQuWe9atw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IOTIOJQ/uJhKGMrDyrovIujS5/50cZoR95Naa1hlk8I=;
	b=LeEb+f8P4xJUrmBISdtoMAi1W2izN2MUSYzl2rUveKlpn+tr4cS+Q5oAITwYgvUYpIKD
	 NjE/IxxV0DExW0sdfD7Vtz4AIlgtkv6D7UtV/0lHR2ibLX5lHMtY8esyf3+QBvoZoE2sE
	 xV7s0BJnZVac1KHJf8/mH8Q1Q2cgSR0K/2vQRUke+12Ma2b6GdWJCOHB1PBDy9JBjCiyM
	 bqLqhS63b/xZtgLOt73P4b/HUYUlGomQodPT6JPdzaIe5xJDWveJPaKA2Pq2HVQvW6LOV
	 6bGd5RHRIkGIRW+EKOU99MViTkSDXxSYa+zP0EUBhez899ecVonZBOVbjVH30UuxvaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od7xaogW;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D6E606A325
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 02:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D6E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Od7xaogW
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso6406015a12.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 18:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090988; x=1796695788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IOTIOJQ/uJhKGMrDyrovIujS5/50cZoR95Naa1hlk8I=;
        b=Od7xaogW4n2RIhfrWhPoMkGbQMID1lnvLXxErdcIL4/4g9eob1oo3e9D3bZ6Pthxmm
         nmO9awFSQnYXkfdQqQOE8bSS8kS4yZzUYCo2zowQnUIBf8aw8zSr4vk3Re3cSwgftwPz
         UY1r7XJFblmdaJ1QiFvznYGtp/j0BglCuVZlwWCm8VYCE4z+/XEsvWxQa3dSjnvd1BFR
         xyA2sUUiIqwHOU7vUnr+cD0HXp0ALDdUZjBfp2XXLc4n7ZzFIm2dmzz4mW2yfQTu3wbB
         ocq2CsXZIOWAX4ES7H7N02CraDBCzTpc8cJCFRSTP2ElY5RgX3+zAl70yTWF9MEEOvMa
         wKtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090988; x=1796695788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IOTIOJQ/uJhKGMrDyrovIujS5/50cZoR95Naa1hlk8I=;
        b=yaETHgFQAkOa94yoYyEJmSpsyQl5OJdBSix1UbOdFb6+OT/bcurNyDEqgMZiQlYuCr
         q/FyL2VUIh8wUc/gYSx7yMKjiACM2xa2PZ5dW3e1qa1DEjnUXo98vk/93myS2qVxHWv9
         NOZFMdaJcyB911Q2x4hj30tdNPSI10VanL+JmmOKRm+spmdaYYj5O2/rTiH6T/cy9c0P
         TFdyxl44EYjADQ9S6CqVgZ+1XQXkoONfI0m1FVelomsaLg5zwwzTvDZX6n5eN8X1RUPf
         CRb/v9iBYo8i6Dc5Kg+mycNF0MeWpk2plANxxqM2VmJJ640z1XKLUGwLlDVAUVhpGeq2
         Oz9g==
X-Forwarded-Encrypted: i=1; AL+hErGU5JdY5BjX+d1mI3ycAwPavrozyAEgvmA/J7Nzu43nUBUgLiGWQ+gacRz8e7j0z+nIWLOF8AmkVcg/Xw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+MhhyxPiCgADBEnZ3T+nhFJL2PohY0vMq1VSy7kqCi5Yygprhj
	IObIPag19YOwH2Im8bq7DsQAH67Brkh1GCcWiTylJFGHJ2Bmuh99GNWX
X-Gm-Gg: AZFdTZd9zABRL7wgsIoAq1O7eCp7Hems2WHx3Mab1YTukauLlTXYroCwNnUMKoXJOQG
	KRvJLPC9PEI0dTO+66g5wx4O/xWMiVj6JXPMZSsgxGHXmFSlAsHGcmnlpbbxqRzJnBoY9scqY7J
	D95KqXc9SY20h6g6YB3l3YzGGl1Yu8AwPUEpkfbsSsZJF2kUVbpsEsG4ZLqfUyGREqakzM5CSbI
	S12ZbYxe4TJlEhTclNVnXvWt+QvV3UdMa2FRU7eS/GCsUZfOLx304599IkG1X3cPzOXWhBLioci
	DtxwJ7m+DGbvUVCUaJDIJeEqB/szscXXZfthtZo+b9oC0NlIOgQ+I+O3Ms2v1fuXqG1zMWvddcN
	427tn8YytlOUlnJBzXkpV4Riw9c4qbSXJsaop3KiXwFLnumQiaiKnYBe/SFpppMbi3WFE6hFI/Y
	u2psOGaHsmynwWaGFmq6Sif+4ySYiwwgeKTOt7kpCm5v2dpzRLTm52N8lzhXiokK6EbIgVPvBl9
	pv21Zpy2picqMXeCsrZjt3Wg3JtHIJwbrdYk09+sdAWYo+Ymk7aCfKpHhDXloaAgxRlj9D5N7R2
	QxLgnqN15gjYlT339p3Rtse4q0nwkOvYeSfMvZPLw+OITZ78Icjynn4syFp9Ue013LspXryniLz
	gjzUJ+hwRKSZBOlAKx9njOKEhYl2Q8a3AUMp4dg4jfdKzSDsoi1X1Tr6o8KabzqiKeZR60qbFJZ
	LDhC5sEqxAdIQ=
X-Received: by 2002:a17:90b:4a47:b0:3a8:9d0d:ca50 with SMTP id 98e67ed59e1d1-3b41c8fe84amr37879667a91.10.1796090987710;
        Mon, 30 Nov 2026 18:09:47 -0800 (PST)
Received: from sanjays-pc.govzhome.govindz.co.nz ([139.180.95.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a34asm54705463a91.3.2026.11.30.18.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:47 -0800 (PST)
From: Sanjay Govind <sanjay.govind9@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Sanjay Govind <sanjay.govind9@gmail.com>
Subject: [PATCH 0/4] HID: sony: add support for new CRKD and RedOctane Games instruments
Date: Tue,  1 Dec 2026 15:09:19 +1300
Message-ID: <20261201020922.3552247-2-sanjay.govind9@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add support for the 2026 CRKD Gibson SG and RedOctane Games Gibson
Kramer guitars, the RedOctane Games Stage Tour drum kit, and the PDP and
MadCatz Rock Band 4 PS4 drum kits.

Rock Band 4 drum kits report a velocity for each pad and cymbal. As in
hid-wiimote, these are reported on the hat axes, so the D-pad of these
drum kits is reported as BTN_DPAD_* instead. Existing instruments are
not affected.

The guitars and the Stage Tour drum kit were tested in both their PS4
and PS5 modes. The PDP and MadCatz drum kits connect over Bluetooth and
were not tested, as I don't have them.

This series is based on top of "[PATCH 0/2] HID: sony: fix RB4 PS5
guitar battery handling":
https://lore.kernel.org/linux-input/20261201020704.3545243-1-sanjay.govind9@gmail.com/
Only patch 4 depends on it.

Sanjay Govind (4):
  HID: sony: add IDs for the 2026 CRKD Gibson SG and Gibson Kramer
    guitars
  HID: sony: add support for the Stage Tour drum kit
  HID: sony: add support for the PDP and MadCatz Rock Band 4 PS4 drums
  HID: sony: report the battery of Rock Band 4 PS5 drums

 drivers/hid/hid-ids.h    |  12 +++
 drivers/hid/hid-quirks.c |  10 +++
 drivers/hid/hid-sony.c   | 184 +++++++++++++++++++++++++++++++++------
 3 files changed, 177 insertions(+), 29 deletions(-)


base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
prerequisite-patch-id: 78a115ec515d2af27a1c66a4a2a6bb57460f2f5c
prerequisite-patch-id: acc666175320e698e0b990d2b90926936d57cf98
-- 
2.56.1

