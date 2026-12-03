Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302277;
	b=5UejQ50eLufdbeIx3Re0zItX8Dae/2bDnXs6XDsP9ogoTQDvhsR/t0pVesMUKcwAanrN
	 omIzIWaiyRuc/IP6TkEUUTcg8mQCd4UtHZoSDeP0WaL+MzN5Fe496L9yUp9qyGGLmD8Qc
	 5k7RNXMbEcfjghBmi/r+C2PUnoNZFxd+ZaXFxMur3EZ7VwNoahAWCpCpTp6MVsOBpJazy
	 VMZezbM5oWARr9l+hVbcQ4bz1V18yiJFAOjD5oP4h+gVacd6nrWnj5wa1QKJyTAR6YSfW
	 Zf1j4oAl2s7iJTcO0OsH9cT7eFz6P+yH5ux0vHMtMoOKxTFKgRKhj3zPNc0R8baTssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=q3T/SHuI0WvD+aZCFAIoh0QbbmOIuWtq4UuOiuxpEjE=;
	b=5U8NKnK7PPbsxccgQQNdDIzQekJ/6g6At1O+nEqWDn+0drkoJJZLrvV/S9BTybdkoZWQ
	 Ox8+kTVt80GNbmVlSLzTwP/LaWM7k3ku5mmsGBGiaX7x816R+rkx7Vz6H5RWaJnwGgdcr
	 c4BR7VvYtdT2qFUBuW4imI5apJfcwiYB93967n9fchmjnl/fgScLbZCh1AdykXUpg3Em3
	 v2cUB0QouxQ9otF1HGzCMQHB7a3G4cUHUMIFqhTaIYy0RvmIQn2GH00+zi+xQQQt2zfA9
	 FH2A8iTnSHiUNmgMf/aClMV1eiPmrOmi+BsKJrjq06Qt4CRHQgSYxyqE606/254KqTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMrJElo9;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BA9606A32D
	for <linux-input@vger.kernel.org>; Thu,  3 Dec 2026 12:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMrJElo9
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so97707345e9.2
        for <linux-input@vger.kernel.org>; Thu, 03 Dec 2026 04:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302276; x=1796907076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q3T/SHuI0WvD+aZCFAIoh0QbbmOIuWtq4UuOiuxpEjE=;
        b=PMrJElo9KtsP6EoIhkB+zAthlHzHT+cTqNNGI23BKlEvepodnvH/JHPzT+dJugVb6j
         Beq+CcMwA54kOvSoCzGwNHWh/VlepYsw5QG8ZdIEatGyGvvWVjPaWDOhgt8T1E95uLw4
         ehRnqcU0czlQd+KlILnyaoMxz5BUNX0AHedkv5Bl53IP7gX1KwtXLOoQGDTW2qWWc3EZ
         3nt4Vq9YaWwwtZfhlXfLgP8C3pJFFTHTWvaO6zE0LhZs6h9pBR+k0tXQPIA1GZBVaVzN
         MVQwV6FgD/J+D2YqFOCcYyIDMaPCXq39RRCX8DtnX3GkGPMFBqaekuySIVgqOqAMgg/6
         erwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302276; x=1796907076;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3T/SHuI0WvD+aZCFAIoh0QbbmOIuWtq4UuOiuxpEjE=;
        b=XwVeorMNwmpBH8mseYS2xM/FyOIHoQhMOCPAZ6ejDuXu5Vs6cfqNlFxskLqiF252w7
         S6Rsbe1UDsfHqJxRz+lRi1ztQDnPsEA0PJ4vEIsRgfKQ5QWm+Fw2YqD4zsiCVa/wGq/n
         BTZ344NXRi8do8aDVslRjZei9UtF8c7J2U809JQ/lgL7t7vhrOnG6/7VO8EFZ4fkrnPM
         kZqJCOZRj2668hVOmDMBoz2xedE6nT/qMKHI4l03zBaiqZTJeKBYExyISEDnJnWPRSci
         xtHFrZpHyYzjI191r9izuUh4GcA9w3SHzMTeFKkyR2lluGr6ku3YLS7DNozG6sSsIFqU
         zW+A==
X-Gm-Message-State: APuU4Z8N+S+53Ig47I6zP9LKsx78Gpt+3tN3WiZGLg6LcR0+SSs7E5vd
	jc55WSz3uODJF0DMd3k6aHGbnj0IabceZYr2vKnxUHkLPYeqAk37BtsBNiY2JuyI2FXfvvL7
X-Gm-Gg: AZFdTZfQHClzPB+g7BZ6xTd14d79iiBTQ8BYIhXuSewTbGE0/fPu0/KWvnhJpvSd4PX
	ZFXJ4LvXml7G5BoMjSRlDs0zxI2FhgHPkzjea+qM61F60a/fytFNzmZdU6f/MZc4flUDgFCculn
	v4abJt6D7XxuVidfk+qTlgBNrA5ZQu4auVX7+QKBfT/+FZefqAkBKM/8oWhngRkfbmUAV4wl9YM
	cw+l/asydihUPLPD+X/o9rYx46yD4XRQg/3eh39uFmY4ElCjABEi0a4Ul5rVZV2Rdg0nH0gtDS+
	L/arIcve567p4y2kUehFFf2XOzfdBeGjqQPEOyDhczyC0HxrKsPCmyiLoVh2n2x3vigLr7sqnOV
	4FGCNvuhQKfOOjiAM40gfAZusBXE38VkELkGPR6p8SvqLRL/WohoahTUo6P5/xXnTjBr65zULaB
	TzZ/z8BleUeLeBIZi5dw+2nG/fWTBnTuJMPANgDvdiYpKIOA08Cx27lBMddxfOln4ziXpv7U04B
	hb5wYLlcFbfUEWSfRWAzrB1oQGZ2Tf7nfg41UaU36fcIelUGFo9qEmDwGPczRUed2HBEBn0oFng
	Qjz9aLgzp7fKAWH79/Rq7tp5rVokOtlHSgUSXyZCKYwW52GWXIVVbLYBLnHvf442bfdGsgD+33O
	4wy3j4BSFO6uovoQLaw==
X-Received: by 2002:a05:600c:4684:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bbe5d90e18mr20797735e9.21.1796302275502;
        Thu, 03 Dec 2026 04:51:15 -0800 (PST)
Received: from ahmad-HP-ZBook-17-G3 ([185.224.3.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm76430275e9.3.2026.12.03.04.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:51:14 -0800 (PST)
From: ahmad baghereslami <ahmad.b1995@gmail.com>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ahmad baghereslami <ahmad.b1995@gmail.com>
Subject: [PATCH 0/2] Input: drive the HP ZBook 17 G3 touchpad LED through RMI4
Date: Thu,  3 Dec 2026 16:20:43 +0330
Message-ID: <cover.1796302238.git.ahmad.b1995@gmail.com>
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

Dmitry suggested [1] moving the HP ZBook 17 G3 touchpad to SMBus and
driving its LED from rmi_f30 instead of the RMI register backdoor over
PS/2 in "Input: synaptics - support the touchpad LED on RMI function
$30" (v3 [2]). This series does that and replaces that patch.

Patch 1 adds LED class support to rmi_f30: an LED device for each pin
that control 0 selects as an LED, using the on bits in control 4 and the
brightness bytes in control 6. It works for any RMI4 transport.

Patch 2 adds SYN3040 to smbus_pnp_ids.

As discussed, over SMBus touching the touchpad no longer wakes the
keyboard backlight, which the EC did on PS/2 input; that belongs in
hp-wmi and is not part of this series.

rmi_f30 uses IS_REACHABLE(CONFIG_LEDS_CLASS) so that F30 keeps working
when RMI4_CORE is built in and LEDS_CLASS is a module; I can turn that
into a Kconfig dependency instead if you prefer.

[1] https://lore.kernel.org/all/84b917b9feb4a934e67d0e8f25707cc1@gmail.com/
[2] https://lore.kernel.org/all/20261114090808.2572722-1-ahmad.b1995@gmail.com/

ahmad baghereslami (2):
  Input: synaptics-rmi4 - support the LEDs of function $30
  Input: synaptics - enable SMBus for HP ZBook 17 G3

 drivers/input/mouse/synaptics.c |   1 +
 drivers/input/rmi4/rmi_f30.c    | 113 +++++++++++++++++++++++++++++++-
 2 files changed, 111 insertions(+), 3 deletions(-)

-- 
2.53.0

