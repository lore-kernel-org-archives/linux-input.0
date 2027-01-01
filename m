Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822922;
	b=UZJ9MiRFQUMyJXjtSch1nJk35sVzN9f0+CwgyFOTw6hDinv9TXA6n9AcZ+e29GPrhs5z
	 bPuLViVl/LRPuonlafRPiYUkJpE0ZVOFWbpzw6IK7uMY1Av1OyHRSZ9XYkZHASo3cAc9d
	 UtLyaSQNGkswdWEsz8OBUreQTFXnk4ghvZFaOeMh2QSs8440zXIHRKDIcwQq5mcrWg5so
	 zLWXlz7BSq6P3Sw41+BXtRQE8eIs0hAd942S3BwRT1PUNfd4xeV+9iwT7jJMDu2sLrNzX
	 OtvDNUuUA1Jj68/dTDKD++nyTO2YGCh1pQCZQhB22QyBsAkXza5OZJr39irVIYnS0ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wG2lR5eYzKrGho9Squuey5QN5uor6gpxGtfzMXd+Cnc=;
	b=C01xFDq5dogG5YeK6C+Sk2P93+8Gez/qFLUwm66x7v8iGNY2ItHZQjIHMbDZBi+c3r15
	 rv8gSZSNrDcjihYwfWNJBpyXsSOLImXzncpSxcvKr3GVHV9czJlwPiea6cdSZQcTbqcFl
	 pH9cw7ErXSVsTUHdzaXeKN5YDhON9qFzf8p0QyvwlSGryE5slDiOyMYV1qysUtQdsGDdL
	 3c6b0bddh64B1nDzF0DeWhYEOD30G9oWc3owyuhBp9+yeysjMK/0VJbKB8Dr/kzZpim5R
	 siKA28W7pQ8m8Vp+p/yTIj+tbzgoeLG9vLS9eBKuPSr3oi7cykNfHn+UXfWJuALrkjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VO59vEc9;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EFF606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 17:02:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EFF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VO59vEc9
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so54975035e9.2
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 09:02:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822920; x=1799427720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wG2lR5eYzKrGho9Squuey5QN5uor6gpxGtfzMXd+Cnc=;
        b=VO59vEc9ABmEbds0PeYHWH8NcULjlCdvuROCGE6RdWJrUQyrjbwx5j2vHexXrQWDY1
         ggdQe5D1Aol7VkeVXBR4nEO18QMSjPsWRYi2fOWr/hG9DjZz82hQfJhN36LMusA760mM
         2c9vQ8/ia6PHNMcxQscWgh44qbMDtMfgVfcJmLbq59qrwcmpPJ8pFuosWu9BVSsSQ3P4
         54evTpLuc8CmqVIfo47JVE3Nv4YE57OojUUQVKq34aqJN5RyAako8J8uCEgQjhzKBC0J
         GlmxnpnmYpWXfTBoZo8vRDzOzOz6zkipgwNU/8dp4s1QPH73+UNUXhJ4eNcU4WKNo2Vx
         ti3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822920; x=1799427720;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG2lR5eYzKrGho9Squuey5QN5uor6gpxGtfzMXd+Cnc=;
        b=0zNhNKIVhzqMv6BY6j+SOTT/xa7pPhu3nemYM5lwbGNGChLhTPLaAN6WuZsLMe+6qJ
         f+5zUO7xgT34dDuZqJhlUMlSS98v3cSvuUtG7OANLSNUaCmT3TcXqnudQMlIx4UIyRgI
         dXEnzxanbwjBv6wd5cilYoIn/rMA1jpS3hdvCIt8FM82V1SLN4v4Fh5/11m8P7puVv7P
         uXFWAsIid2JN9ORrLwS/j0eHYrNiIsC3lUuEGRY7Dwgxs8ED76qFLyGLH+tn9502HnWi
         DzJfPoKvbTuSX2FQKZf1lN0CQv+ETb8eq7lTdZeg9WdK+/lxTosLVtAMmKFqMv934dRP
         9qYg==
X-Forwarded-Encrypted: i=1; AL+hErH+8q+hayflRJstK5bR8lm+LWJlIvNOZR87lOFDDhn0qOVTylE6gxWhdlWNlr3KvN3G5s1xDT3oV5Ibhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE77HLJ74lAWWR5oPeoqEQOvhMlTJ7M0lq89HLTzM2LfKjWys05
	GhY2lwLZrkrmzdPcc14blW/eMbTbPeuggyLXBt/TV9bCofIFGj5R40Om
X-Gm-Gg: AZFdTZcE/amWTs7L8cJh0FQp05aIAxbSRYvfeJfwBKKjuzgqpaJWo2Gx46C1hGgkAl+
	x3u2qC/Cfn69ZJ/oM1f8XVCtZAMOL/I5AGM09p1XQ2BrV0/WgraDak5l0OST+nnmYZZEX0N74Yk
	ZaJzx2ZJdVj+wUy5qfQE1TaVJqYu1IS5gi1ksnums0WpnV1eRfZNJdVZuQb57veBzpXix0iklyR
	j0YZYMTsYxfNU84uC64xEpIu5DOMTtu1pcADRje7r/bIwNB2J4aKL/dUIds/xqxOWL7f/il53w6
	83xBwklAOZrofV7VzQmnaGSIhp9DC+CV23f0CeaCjrx+If0PtLNVvXt9AaLymzsQv+IWeqwEkNv
	nEJ6vqSW4G1yUTWJKKxjqNiuUBFb2x43d91Q+d1RG4x1sPF20qlJMO42IfZTk/RmGhYKdXsh25Q
	/ww+cmuiKgSJkLa5uXPfTT5dW9/MZPW36eOkS3bQV1P/glMKu55nUWs6ZrIX8oqKrSFerWKZbro
	2ewLBqQS+JLG+r1PfM3oJtBqSCqxQZAQuR2k/xY5e2grLxZIVKlU1SxLJGBS5uPBrJtNquCVBEw
	/BZm7SnVItKUpzNXycQPm7vvlLq3fDEx1XdH6k7cPTlE4tuDit5qwxKRh9aEe7jRA5wse+bDN/e
	7D9W/UfxooqW5ZqmIMhx1YHVCizY=
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr520222685e9.32.1798822920146;
        Fri, 01 Jan 2027 09:02:00 -0800 (PST)
Received: from dmig-l13.lan ([2a02:2455:ffd8:3900::c9b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcec99e9asm701586285e9.10.2027.01.01.09.01.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:01:59 -0800 (PST)
From: Dmitriy Geels <dmitriy.geels@gmail.com>
To: jikos@kernel.org
Cc: bentiss@kernel.org,
	hadess@hadess.net,
	lains@riseup.net,
	rydberg@bitmath.org,
	linux-input@vger.kernel.org,
	dmitriy.geels@gmail.com
Subject: [PATCH v7 0/5] HID: logitech-hidpp: native K400 Plus touchpad support
Date: Fri,  1 Jan 2027 18:01:53 +0100
Message-ID: <20270101170158.143198-1-dmitriy.geels@gmail.com>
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

Changes since v6:
- Patch 3 publishes delayed input devices only after registration.
  Sashiko identified a race between raw reports and error cleanup.
- Patch 4 propagates MT slot initialization failures so the driver
  can retry setup on the next connection.
- Patch 5 isolates K400 Plus touchpad setup so failure does not skip
  keyboard and battery initialization. Preserve pressure reporting
  on standalone touchpads.

I tested the v6 backport on a K400 Plus (WPID 0x404d) with a Unifying
receiver on Arch Linux 7.3.11. Powering off with one or two fingers
on the pad released all active slots. Tracking resumed after each
reconnect. With one finger held across a power cycle, the device
briefly reported two contacts. The evdev data matched the raw reports.

I also tested the v7 backport on the same hardware and kernel. The
keyboard and touchpad registered separately, native gestures worked
and the keyboard battery reported online. Stub tests exercised
initialization failures, retries and pressure selection.
The revisions used Codex for implementation, review and test harnesses.

v6: https://lore.kernel.org/linux-input/20270101161956.110928-1-dmitriy.geels@gmail.com/

Dmitriy Geels (5):
  HID: logitech-hidpp: round touchpad resolution to the nearest unit/mm
  HID: logitech-hidpp: skip touch reports without an available MT slot
  HID: logitech-hidpp: publish delayed input after registration
  HID: logitech-hidpp: propagate touchpad slot initialization errors
  HID: logitech-hidpp: add native touchpad support for K400 Plus

 drivers/hid/hid-logitech-hidpp.c | 254 +++++++++++++++++++++++--------
 1 file changed, 190 insertions(+), 64 deletions(-)


base-commit: 2bab49aaaa1c97aa7bb5a8ba8cbf80d2019981f1
-- 
2.98.0

