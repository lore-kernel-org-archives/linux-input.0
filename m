Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812555;
	b=f74Sm5iIYmc1lGqYC2WyKngLyFWdWyMUjlyLh6VMxZt+ctJfpEk5KP058SOOiyHn/OVM
	 PIo8f4mmT9VFsAkl9Y3mBKlhAavVu181vjUzQUMO7uEBQpqztqUa/ihy2XLvm/wcZGCBp
	 8cO7D6/2MRCNG1KgMIo2eB5jkOKq9Wul+qvNxNj2uXrpZ/EJLsCCfl6NNWFX7YxrJJGKf
	 tzjcGHWGWyz9FJ5B2B483nnY9iMDxk2dkQD6qU+GNMA+M4sG+DGgA08rWiS9yB/dMEmre
	 XqHetJXuix+uUlW5TbFk8mvqD4gzeBxOtS2ZgrhB9lUmAn4vFgDIHwuSCpIqRbiib/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qDB4ZdFi5Q0/be8BiTENVlF7orlInC16SNQgbk1rCXU=;
	b=OSr5IDS18dpyxwViGNE3x4IStiLrXmztQJ5imcMr3iMhX/J6jpVAVijGaKbTa0Tq+dQi
	 R6xyD8rIjt9KRTN20rXI+X9uMkYrnA3xT/pOm33B/Wwc6IMlDpT0syb8WB3yRhyVl33ux
	 xonqRTP09HRpJ25ut+qwZEHmVT1TyYb6LdHlX8wRrErbMmmS5CwjcSBbCCVNmMd2S2Nr7
	 GHG861KKrVr4P+LFO+CkzWqNXXUDPMSfr8QfVHbgLErnFOBczp8BiCM1KzxsmErTEweZv
	 POFYriMEOHSNKiYzxFHIrKi660Y2kEZ/h8OkUiF3zKb4k5HJWyl1EAmwr+37LVAnFGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZmf5tQW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF85606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZmf5tQW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so58911405e9.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 06:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812553; x=1799417353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qDB4ZdFi5Q0/be8BiTENVlF7orlInC16SNQgbk1rCXU=;
        b=EZmf5tQWxL4nIn3jWUlkSZxjn+U0Iv01E15FB4X3cGfQk1ZxZ4XK8Nw74wIWOTqX2W
         RdQJzCtXhxHmcHzVuk7SQL1PBFdnTfKrTsfkCiS50pbSwe7Qh1FVceJJWxJG8NI8om3e
         Z3NVQ++Xkk0fBWAnaCWZkmeggoVUsEVrbTeYBsiZjbnRyAoVZNrdGmFQCnAkpQzadM06
         tz7vppoJ5Rb8RyKrlsvl/GyI4RIuQvW0tsoEKHT7tdDma+i1xpyvL7G5faWvFgh+BUDi
         towvQpgIjsN+fj2Ar0K6U/5nr1sW5JYLdtFwSeCa/pGM48+t6lQt+jEl0gW1l+GPo12c
         OmSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812553; x=1799417353;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qDB4ZdFi5Q0/be8BiTENVlF7orlInC16SNQgbk1rCXU=;
        b=AeCrheX/CAPmAeuClpa5/ZJbKMfl653XYChc/GCNLQHrgl+7UMy/whh4i7GabVkbv5
         6RyjB2KZw66DTzsuaQDVGZq14AGVQd5OFzZZZBlSToHYyxJIHe1nYH4VzKBWRU4F3fHX
         6w1xuAlo9Hu8RXEJoSx+twfAI0ODcC9YJk94mF4NvokOPDc9VnXB/ktTxW9pKyK+yM9t
         l3LCtGc53mwO96hP3PThYry4TtYhv+1ON0o8U6ZLipn90xtc+wkJ+v98FT8+U6qWwvIy
         M/E++qkj4D7PRg9qoJkQDloWcOyoNXRYUpSRn4IBt9jW3IguhhVj5Drzfm+3XumqjYxA
         dpbw==
X-Forwarded-Encrypted: i=1; AL+hErFgX5Rkh3zeuHMbDegZc0FocOjHGeN0n0u99uQCAmg4r6DBwqPrTb2+MOahLcVU2EMtyFX+1yXQonCdaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQXNxIkfkGClHStkVXICDUi1S97L8y1VHgKP7WuQULA3NHRIHR
	yMn//a8/TlptGawktatk1I/LWRiBjKtv6wLO0nBq5RCzC51PBUnybVBf
X-Gm-Gg: AZFdTZfRyME7NIRqgyfQwep5utmjIvH2iQt/DNO6p/qu3gx2BFsU6SdwHTlN3OXBact
	enjP40+4OZYDDiE9KE8HuL1Atm6+Twdp4clohaUm6P6XUpM02gBT98Nr0BlATM9WlSXdkBvJvdD
	imvARWj+2JqPhzmSXgfFyqZ+93xk+5aTZfG5FtYf8fakEp08jDiRfrkweasdRswM283BS5IvHSx
	08+8XQ8vl7lV8Z/AGxa34tYbFKbuFTmlikCiAi/fy98jPh6qrGTCxoryxcFi5X+b43+Po1D/r9r
	e6MST1x9aj3J+kF45t3WcW3KitAn1RGfluRT0hOxSA00qsgAKOycIs/Z7tveTTfe1yPrva5rgF1
	E0R27S3DCWYhS8udiDidlDzA8tFUkBv6nXc6Srpc0GzSf4Xp3HmZymUIdmOAK1JIxmGBFnbrdA0
	f5ukcAvCXU/Ue62SR2rADEupK5bERenXadyPOgAsl9SdWnIuNqBVsidWG4AW35wtYxsaCZwhhtv
	GSD6uKIL5FuZVYk20emhkYg0mrseVqL//cmyZq0SjX1UpCTivHHTf7Omo/k4dqxPMz6oFxQ8H3K
	XP+8pAGuN85tHQBYMNqtd4gdI4a5h7GaLj7XchDekfhmi9YrT2jno5bcKc6tVPu1E9/D4C4nNm0
	fB7IdVBSQxpEiwHqbFdfgBOb7Hj8=
X-Received: by 2002:a05:600c:4e89:b0:4bf:47ed:6fc8 with SMTP id 5b1f17b1804b1-4bf47ed73dbmr75609165e9.0.1798812553384;
        Fri, 01 Jan 2027 06:09:13 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm692539475e9.10.2027.01.01.06.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:09:12 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	Dmitriy Geels <dmitriy.geels@gmail.com>
Subject: [PATCH v5 0/3] HID: logitech-hidpp: native K400 Plus touchpad support
Date: Fri,  1 Jan 2027 15:09:08 +0100
Message-ID: <20270101140911.72570-1-dmitriy.geels@gmail.com>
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

The K400 Plus can report two contacts independently through HID++
TouchpadRawXY. This series exposes them as a separate touchpad while
keeping the keyboard and physical buttons on the original input device.

Changes since v4:
- Split out two shared touchpad fixes for DPI rounding and failed MT
  slot lookups.
- Release contacts when the keyboard disconnects during a gesture.
- Ignore spurious K400 Plus contact samples while keeping empty frames
  to allow the final release.
- Rebase onto hid/for-next.

I tested the backport on a K400 Plus (WPID 0x404d) with a Unifying
receiver on Arch Linux 7.3.11. The touchpad reported two slots and
55 units/mm. Powering off with one or two fingers down released all
active contacts. Two-finger tracking resumed after reconnection.

The captures did not exercise the spurious flag or slot exhaustion.
Some pinch and rotation gestures were interrupted by unflagged empty
reports from the device. These are still treated as releases.

Dmitriy Geels (3):
  HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
  HID: logitech-hidpp: skip touch reports without an available MT slot
  HID: logitech-hidpp: add native touchpad support for K400 Plus

 drivers/hid/hid-logitech-hidpp.c | 240 +++++++++++++++++++++++--------
 1 file changed, 180 insertions(+), 60 deletions(-)


base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

