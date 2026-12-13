Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150699;
	b=RbG8aZNXGw1etG/CKSOGn8KWi9yBSdjdi2Y/YndaqLgaJwIwJmGTfXW4vrj+Gn5/Tlti
	 ndleCqnUy/qBUC4AzSKkwEC3V+xA0POlY3i8xakebitDjtpQLOrC93SZp0FwHuVQ62xke
	 AclhrUjz7OXBzDPIWcu1dZ7tTbfVzEqTaDZGFjgwQU/+mxiLQJbvkfV1DZD/EXj5Ud6eA
	 /oovPEnaF8xmCmZKx6T/gybkkAf5GTHmUAgrC8OK4bjlQGCaZJjb+io0v+zUksXaR3QGg
	 ZjGaEdyejIT6JVvoSyMGEElATHJ5TYS4k5mtmvCjvpKBpO/3C+FFgYTAJoGMMZAa7eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:Date:Subject:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=kbg2l3U9jbi7YqgT6oXoMOTjMMVkU26ripcSWdr4l0E=;
	b=SHwr9LO8noAfRIUq8+vfygwVo8HBaHGoH8V8bcpUwsyFl1DRMQvO5f0F9Vy7ozWyPSfV
	 2cFLjohdBpdfqR2FeB2vle617lkN7rreHUWf8tSZTHTcO1xvWi6nYsMol3Y+vnOBzCMED
	 +lTrok+b5+joyN1jSlYx/5zRvhwrvXBsrdeid2ttiWRYt4ov4hpg0W0EamL3tusEv82IR
	 q7vxhuQGfF/5Q7moMcPQcG8N9Tu4AOT7jlU6yVZYL9xc7fd5AVsbbPDi0URxd3prh99kj
	 xhtHFzMuEqRd+DL1XWNb2GAcrHmdfSW5Go0XkuXg4/bCu1+gtaRAByiYQb4z7/Mrtig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9GtlhFn;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315A8606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 08:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9GtlhFn
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c51a145899so605167e87.1
        for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 00:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797150697; x=1797755497; darn=vger.kernel.org;
        h=cc:to:subject:date:from:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kbg2l3U9jbi7YqgT6oXoMOTjMMVkU26ripcSWdr4l0E=;
        b=N9GtlhFnzrZBfCMvLosOZ0w5asrZZfH5QpEKEJHLdbiR0TWGzecYhTIaBCKNtG1GhI
         EG04GdyMT5biGglUcsJvZyAC8BukTwnilkXjL5oFl9z2jUtzekqzS+4JZDgDivcddI29
         TCxr89o/sQjRi+ySSBdERojtxsElzOex8HHcrM2NDYTuOUydvyW/i6HcZCijKgxbSOuF
         SFgViiBDwFv2QPqmEKkWHWjwmftRtvTH12qbUckT1A/OOGewEKNUYfKWYZ2ftJBCyhRX
         I2ial2ndsLsWCqn0J+qov/0TD0ZKyP4+y0PBP1dv5ztCH8pudVNX8G3lPsX+0nTk6XWL
         WD3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797150697; x=1797755497;
        h=cc:to:subject:date:from:message-id:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kbg2l3U9jbi7YqgT6oXoMOTjMMVkU26ripcSWdr4l0E=;
        b=m1fmRka2BqksIgKvfq8KhdqOjEofVg3VV52m741Vp14/cz0bo4ATuOpO1CgzrnqwRn
         HLJbZgbKtlw4SJe7xY6uM3WgQYKVvOPi+6Ar+vXFeuTK6b9u7aysLN87/aBIOtRwmh8b
         /la6/Dc2ZqoOA2DX1bHWgSLwYedzg2jmOpJ6KhiIfIKRgc5BrNqKH29Di9LIjlmXnRiO
         1CIHWfY9ZUx++nACqwDixI0ETa9yC/0xSfhcuuzKyz1x7Low6jlZBt6YAyOfgTVp/3Ig
         vtllfee4MmmFJWBomJU5q5JJ+LLKUlntAW2YQmYkiYSzX+pcvDvNbLX2u/OO2yu+LIn6
         BMTQ==
X-Forwarded-Encrypted: i=1; AL+hErFNTcrpO4nYP6qvdkruGTp16eZ4i3PCaSCpebNSiDVbusxGP66CGwBd0VzE2Ib58UUzWSxDe2Np+KPNnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgl1iXMXwprNzRiFQYEmiPgQ2JArapxHK8qd2bmfJvDCUtYGMl
	ogqLJumAZl2pYOFux8/PCX9hsd4j+73+z71+ITuZUTX3H0VIu/nCqISrKlju9AWkJ9U=
X-Gm-Gg: AZFdTZdmgVUpDP/sIa39+xq+COK1o5gIpy3zviV3FynC778KuxDvdy3UUdOLTEBY2Ss
	F5Avm0VybeMgWG7Op0KRwcq7QzMYDdBjSWkcZc+yqgGbrQu98U0twqZ4MsxDS6a51V8UM9XEhoJ
	jf/P9YJah1vbHgdnXs4UqWoE5uQpvmYZGM7o+/Ky7S9/lRh/CHNALJPPWkPaRaP2ggpRyH3Xe+L
	27YB+WDwjWt/ipKQWTWfC0Ezr6jPiq1l6PJICFEHPdnIfGG6/NV/ntxZWcqDEKR19tJSBKsx0IT
	KWX29w2dms5/QK1eSyRIpNHJEnGunvU/WbDMxN5jjhpNnx0E9dsXVV+l6mmS2u18pc35kghsCQk
	BM7uANW//iMiHMAOEuOuRTIz81MVHzmKErWReK3AZ1zpxSYkr9W+ZVevazauH8/2B71u+Ef3smA
	9PePkqG6ECGpgWIsmxeRywdy/hFdmASM2Sp5sebenmkzRTAZHoCWjwrmQXoWHXn9DBoQcqXtnPH
	dK+PU18ryJCzIIj6lifuIVv7DZYQ5GBJrqcorZQ7JvKHH/5+UkBXjUNTPBfsvIyN4UCNQxFEYxm
	TeFYOiNSwAUcA8zHuYxn2N9hXj4hbTsphc1dUDWsTiuHH0TLQqC5bXU=
X-Received: by 2002:a05:6512:3f06:b0:5c3:6228:46a0 with SMTP id 2adb3069b0e04-5c5122e8b1bmr846100e87.1.1797150697050;
        Sun, 13 Dec 2026 00:31:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afefe18sm519721e87.64.2026.12.13.00.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:31:36 -0800 (PST)
Message-ID: <cover.1797149811.git.filipp.dunsky@gmail.com>
From: Fil Dunsky <filipp.dunsky@gmail.com>
Date: Sun, 13 Dec 2026 11:16:51 +0300
Subject: [PATCH 0/2] Input: sx8654 - fix capability checks and pen state across close
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: =?utf-8?q?S=C3=A9bastien_Szymanski?= <sebastien.szymanski@armadeus.com>,
    linux-input@vger.kernel.org
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150638; l=1558;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=tpmn8FySIIbRFwwPVbE7B3UqVhcME4DnesTceU2+8YE=;
 b=HatCBUJDmzkht+NI0+ONFxZBaVjyeXHPeTh5sG4djwL5/MFQTL7iV8mtfP3EVYdT18vPK636i
 epQ1MFPP5ftAOixMTuPTJYYAW9y6f/1vlIRhig4r43FKrhTZ2vrLbQc
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

The first patch checks the transfers used by the driver. The second
clears a pending BTN_TOUCH on the last close so the input core can
report the next press after reopen.

I tested the driver in a Linux 7.3.8 guest with a simulated I2C
adapter and interrupts. With two evdev clients, I closed one during
a press, verified that the other still saw the key down, and closed
the last client before releasing the pen. In a separate test, a
second press at the same coordinates produced only a release before
the fix. With the fix I received the press and the release, even when
the manual mode command failed on close.

The tests covered all four device IDs and seven adapter capability
masks. I also compiled the driver for ARM. On the Almond+ I checked
normal input with the local kernel. The last-close test was confined
to the guest.

Both patches apply to input/for-linus. Patch 2 touches the same close
path as my pending SX8650 shutdown patch [1]. If you take these fixes
first, I can rebase the shutdown patch on top. I tested the combined
close path in the guest as well.

The SX8650 startup timing issue is separate.

[1] https://lore.kernel.org/linux-input/20261207-sx8650-quiesce-v2-1-cf14bdf64b3b@gmail.com/

Thanks,
Fil

Fil Dunsky (2):
  Input: sx8654 - check the I2C operations used by the touchscreen
  Input: sx8654 - release a pending touch on close

 drivers/input/touchscreen/sx8654.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)


base-commit: 8d10f234c04e86a30d75ce3d965a6c339cb88dd4
