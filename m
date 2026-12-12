Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069101;
	b=V67Z8U3WoJb08eultDBaCqRkMXLTz7KJUMI/z+XVtaK80I/2tIZGrFt+F4YnVWsxtH0C
	 BUkRkFOEDInzr58xIu2M4XGzgKlpBCO0qTORgylJV6lnJRvOv1YNGgzsoY9JAwbzcmDN/
	 jijgSO2LzBMb98IolihCBN4zdz7M19pEAu1yjlL+HH3RXWJY31lwNQ8Jv6i2YRf86paLq
	 0lvo6h8ef/F0HVZRYVIwgEgLoW6IzFjJF5YhAAdaG2dBnd+NnbM9hOficyWIS1QOyb/dd
	 2ty6dZITKFzkYLOJCnOwvcVIZB5IJ6iJ0AWh4Q+mRHRZE8zyJCjuMcs//1+bh5OTWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l1dZT8IrQmmUjaq1VsrD8D0JxAoX/r7r41L8x+kK4co=;
	b=J/kaxbLLfSoII+r68hz9r+GvuayZ4Rh8UaiHkmRFh8AoRb3tXR0sc+SrL2SbmM0m9gHN
	 32A21+Yvp/ccPnvv8eMYOkSqzPyOkgYMNqud1XR/jbVnbwsktlrpVT9Fghsr0HMLByuyt
	 /4CwPpE3w6jVsxJvg5fTT99HG+L+1HVmDqfGJRXrvmSoFlC6flaR83bqUlNBUmszG0ppt
	 1G3XK1mYjbArCqsSymvR/7ZAksHfAwC/MYtNDlllZQeGAz89QJVQ5IMQDNz8xslEXF7Gj
	 IjXZhDoP/secG7bIwKFchGOOIB4mYB/V/qdkzCJ+jzEyGEM0Tvk/0Py8Y/cBF4uKsrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9jL0aM9;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E57606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 09:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V9jL0aM9
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b8b7bc139fso626488a91.0
        for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 01:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069100; x=1797673900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1dZT8IrQmmUjaq1VsrD8D0JxAoX/r7r41L8x+kK4co=;
        b=V9jL0aM9P0yfXrsEgcrcgjvlKyfLUE0dJIihrd2LFtoYB9hJGI3s6veMlFT3+dcl1a
         kNEv75mO7BJ3Lc1REytfpcZKL7fvb9L7E7utzDDAI9Q6xZolGk7Rw3WdtfB5xVw/HHk+
         fx9kxVJosfkj+z9sT7Sh4fmq1EBJbWfpBJp+VSickbWAcEzVyQgajgXT6T5sYp/Tdv4r
         l6RUOhVL4K3LyTDi0F0LcYfDX86uHZ80nPNigYWrt/POLrn0pt4RmQRHOHRZXXKHBz5a
         uQGkR7TBsmkFAQfaRImo0LoYJUDMREcancvrEHswklRoWVxzFqR0L7cuiH+dauQWNIk+
         qjgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069100; x=1797673900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1dZT8IrQmmUjaq1VsrD8D0JxAoX/r7r41L8x+kK4co=;
        b=MrGitfcOPP0GJHPI8WsSPak/DeG8Emt6OGXIkKlT9XuQ8V2LmZoBn7Tl5G08oVPRkx
         dBDTBM2CtGO0p5OrnYxkMlXSwOSccGZCeQV7H+/UxphEh6EWHX7hUSD4buKvP/Kr7UiJ
         bzpCH+f3BuZm91G8ulF89vZV5HbQNns69kWYuWBx2h3CU6fyJry9g43sCd47JPVcfZys
         f5SF27yV+QcSpKeDhwbhCmrCGlszuLUh3RD/uBtuaNfsIiERWxQji0CJlDKnD+z1nsg9
         0UJYjw4HymGKFfp2mMStWv+bTMIhXtjIKT+Qtr1TKpwR1yIRA2KpZkRPUnvkDgBQfGQq
         MspA==
X-Forwarded-Encrypted: i=1; AL+hErEPUP7MU958xWpJ85UTAX2SwVHPQt5+3AyA9oJ7kgs+aMidnTiLz4gk1OTWBFAGvma3eJL7x9trqcYr0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYsH5Vcm7FIe9yQWxlYHpwzAp6dskoV7NEbOKtRFDKKvhY0pSk
	Vs1Q2B3wc6936iSn9rE2nREEqKI4fU3kIbiSwf8gTccUlElkyXhOpluN
X-Gm-Gg: AZFdTZde7G4x7h60ScC9wxp1GUGPM6/VlJCknFD0uFbpeJ0jYkfGwon/69+gX9V8xyU
	0goa+brcfKusNR0wxVAVLLE9AeyJhhHBZ9J/GiwDsxT82PlvoHuqwBegueDlMuOrVqGOPhKTqPR
	aCvl/lXJEJT/0TX3JlkdF1S8kMWSldmusCiAX8YLARb5LIU71q1uxKPlzsJfKwT7O0RP7N117Zp
	33UREcriEyMC36KrOn+0NFjq9E5CCia71pd+ahVzdl64hKCgosSCtLYewQwf6c+PGsBiOTfiCzK
	V3gwoXKGiYnL2O3esumS8rI0vc64UCY4tQF20ypo6RssGVQ6NFdlIjOnfwQsX3YwOfFiwqvaVmg
	JduJC8QEyCThH/htshbJ4wuZSnPas5rbdZH1gJYltpju4VlHrzZoMwzgO3CrZq7hTEw+huEKxyJ
	UzE7pzvto+Cu2dViMlWa/+q6L6qhUIe9xSTAotRkMUeIcM4lC2qFu2z0f4vwtzadXbfCL5eO+u+
	s5zxuXPCtDuGKA6uJuys+HKskgoBTa+5mlGv9wE47p6+L1RmB153BHVWpmnrKjkHA0zmNVHEC1I
	ZGGVjBCGGWT1fOJ1oS4a4Q8Ngj2ZRrULsnI=
X-Received: by 2002:a17:90b:2245:b0:3b8:a6a8:e89a with SMTP id 98e67ed59e1d1-3b8e06bd60cmr992062a91.36.1797069100092;
        Sat, 12 Dec 2026 01:51:40 -0800 (PST)
Received: from home ([2001:4453:4d5:b100:f056:db0b:2daa:2ed5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm4630872a91.1.2026.12.12.01.51.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:51:39 -0800 (PST)
From: John Carlo Austria <johncarlo.b.austria@gmail.com>
To: Edward <1971701189a@gmail.com>
Cc: Christos Komis <ckkomis@gmail.com>,
	linux-input@vger.kernel.org,
	Jonathan Frederick <doublej472@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
Date: Sat, 12 Dec 2026 17:50:15 +0800
Message-ID: <20261212095059.29617-1-johncarlo.b.austria@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9dad6bc2-d520-449b-a5cd-9b80004146f2@gmail.com>
References: <20261209003950.23093-1-ckkomis@gmail.com> <9dad6bc2-d520-449b-a5cd-9b80004146f2@gmail.com>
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

Hi Edward and Christos,

Thanks for offering to test the T4 Kaleid, Edward. Could you confirm
the interface class, subclass and protocol in XInput mode and check
whether the D-pad, triggers and sticks behave as they do on stock xpad?

I hit this on a G7 Pro receiver (bcdDevice 1.53) after a cold boot
with the controller docked. On wake it stayed at 3537:1004 with
interface 0 advertising ff:47:d0. On CachyOS 7.3.8 EAC, xpad reported
a T4 Kaleid and I got no button presses. A separate ten-second usbmon
capture in that state counted 2,009 36-byte reports starting with 0x20.
Input worked twice with a local GIP fix on standard CachyOS 7.3.8.
I haven't run the December 9 patch on hardware.

I checked the mapping concern raised earlier in this thread. In a
userspace harness built with GCC and Clang, I compared the probe logic
before and after the December 9 change (xpad.c blob 2afa7001f8912).
For 3537:1004 with either ff:5d:01 or ff:47:d0 the decoder selection
looked right. With sticks_to_null=1, though, the patch also set
MAP_STICKS_TO_NULL on both devices. Stock xpad left the mapping at
zero. The other two unknown-pad mapping options also took effect.

Would it make sense to apply those options only when the lookup
reaches the end of the device table? I also tried a protocol-specific
entry before the existing T4 fallback locally. That kept the mapping
unchanged for all eight combinations of the three options.

I used Codex to help analyze the captures, write the local changes
and tests, and draft this reply.

Thanks,
John Carlo
