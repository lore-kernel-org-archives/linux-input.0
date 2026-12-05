Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451997;
	b=vWaX+esG2GZPYAh16Z2HD1gmegAB6JNSXbCcOrTgYTFIkCTKGudQO/gUbOrQsJ7injyD
	 xgkTuQI93phHq56ne423cebr5K+wOeDyGTFNY53ka11CYBdPIVBDrf2uBoHt4ycKZvEZg
	 Ltvwym/fqdiXjR/6xcW/7tIyu1eoIRmEc7y9cmHYUN5OmcYB5di5iBp+tTcv9cdVA3tcZ
	 COukDkQ7xhvESRxNjkPPyqMbBzMG0bRa5Afts11rQoWdad0YBUseRRYo6dI27KKF0pZb1
	 eqSMJcRHjCFAWghVIlQL/eOrwN1YMdtMubD+ZJhzTr2zeAOqGYyam1aZ7Ms5b9n6lUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0WWc6fNMvcZXNB7RPW6GV45oxmcValeKn+S2GIyWyVA=;
	b=RJRFyfGIvHMkAcynsE5P/jIONxtFhIOg3GbA0RtU5sSjwu3kvr3rYFyreobD9UWmfg/r
	 ube5widNGIupENfue5qK48d1/yvVGzZLElt88VF1JQmMLFg30w2z3n/TUqYcZxlcYY6Y4
	 8vkdTHz9bvyZwK08RTSVYbU4nPXuHgcy8e400aPCxgJJjrYvCwz7ixPexLExTwVmyxhlp
	 AQPl1vfCbtMa301lsPqEXqm4P7af1RORUm0LYzdUuzePTWiNJiJvdpzBGFrjkzbWaVAdj
	 IDHxHXM4vrTgKiL5jC7xU/EFnsDmFXH8RPjfYI59BUQ4XNvIewM8glh2uaAPmy+bmNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kqLvLsE7;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18110606A322
	for <linux-input@vger.kernel.org>; Sat,  5 Dec 2026 06:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18110606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kqLvLsE7
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1713db53aso1846535ad.1
        for <linux-input@vger.kernel.org>; Fri, 04 Dec 2026 22:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1796451996; x=1797056796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0WWc6fNMvcZXNB7RPW6GV45oxmcValeKn+S2GIyWyVA=;
        b=kqLvLsE7JvqDBgCAjxGXxVps8NngQ5JlXtZxP2FMADLXOAPqAEbZJU+KOQrscv7Ghv
         hNQ4FDCYYOMjJkWlWsrDUHX1L9Z08wZjz8fd+ropGiBdK4tttu7QN2V1tk1wPzHXcXUP
         2cnsiatROIPCZwd21RvVTxLiKUmYu91N/um4xTMkcxZ+oo49JyEt2bvosXFulBIkkriQ
         mm0usq6yzWqqao4XEVeWe80y0ouEFeTwwp+47NhqC9i7pORcKeRWR1xWoOtq6U5DhJHX
         CZ7ueozpCozGAJWoQRIFMTY2OCXXFr+5dvZWlMFh08R9galX9PgU5b3VxZPSK7h0AJi2
         Wfpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451996; x=1797056796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0WWc6fNMvcZXNB7RPW6GV45oxmcValeKn+S2GIyWyVA=;
        b=pnLNevcSEs5XHxojMfip4EMV2IEXkeIr3DPMEzEDeqS+RrqxgbLhc1C3GZJ1UwH2B8
         H4HyEloD7+OyplXqvLKrC70/Tnek1L37kDtnNS4ijVaNKEg5Udo3uw5ahlPf/5Jq6u8u
         YlLjubLES/1jzZxx1+R0ff9RnNRgUi3/qWMAwtlcMC0p3sKvPiDaKweNiy1RcZR7EDtT
         rRaYv2dMoTHc8Fqdz32iXFqUkt+IJ3uZTSC35SPp+W/JbR3HgcKzM9PbCpQzAkXmD7+u
         TrFjPUCFFr5zKYamTf4QdSkjbLUAuIPhV1fdoWAaMGlRqmdTx22kYkPcLTIWZkJXPV0l
         vMGA==
X-Gm-Message-State: AB4q+uH94HeLXD/BceGUUkXgLZiWHbIIHbig0YSkmO2ZKJJHtiRfkKwh
	xZ7XP5TFBupOpHUuT9fcaf8q0MN2kDJ9sXO2YsGIozjekJvs7x01a0v98HeNWCiRXwg=
X-Gm-Gg: AZFdTZerP7jrqcwL4PqtNvDcu97xckasxc/cc8QCFRk9YZ36dhpdQXw7eCrEFhB0xYG
	in404JpswUbYVKWUBTh9XC5az7kxEhMJexAkzcX6HbsxZOXSEz+MD536W0g7wlyy9rTw5k31eYJ
	GOCUR/4Gv70ndiH4RyhFOBpUVVR+oV8LwtjCgyYnPBY5Adjz/Wv0PgNBy2CLjII9FtRT7PqkNeq
	DCaz10h61qUPsPuH5e9K6e0H5otO8rWPvfhAb2IImwJ2WsD9hGAciVn+KoteY1DmnN2wmOvWlRh
	7Uj0rC9SK3oTXq+38PghmOMFh1QXPk0ktGyYdjhNcTgGFWrOl7a0zQ2/FzSUjgvEYsDvV8nIgrJ
	whkZm40TpgXxx9UCDNf2pOK6rBLkKTcBIC9bxe2TMH7En+G99hKIe1McH7V9TEzS40Wo/2m4iOu
	XSJfe9bhQ3ZXTHncVKJy/emcsdib4v74WPmfS3Gr9KYWJUz3yA+kJ2CkeuJ5hKO6HWJpiO7woP6
	jlAsroN3kzZMRKIHpAnSIX3HfVq427WABFOrUIsAdF9m/sBi8pzSP3ebGeed8yyiaMiwO5jthGl
	3V1DGYCYHT431MZFB8wyqqzcpgPv7hJDci+ZedbhnQBymIBWAZ1CA9TsqAX/z00MpWALJFP++UO
	8n2W9VHJvjJ4h4Kbz7mTx15NXOyJjG6EXtwpga0zkfcbqUC/ghJn5qo4YYkdZZdMpwJrcmAGgy0
	TVbKg4C+k10+cEGv44V47d/Wm3
X-Received: by 2002:a17:90b:3e8e:b0:3b3:ab75:c947 with SMTP id 98e67ed59e1d1-3b60e03670fmr3021321a91.1.1796451996334;
        Fri, 04 Dec 2026 22:26:36 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net (p1571063-ipxg05601hiraide.tochigi.ocn.ne.jp. [153.185.50.63])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm7598893a91.0.2026.12.04.22.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:26:35 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ana Veto <green.koala2979@fastmail.com>
Subject: Re: [PATCH v4] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Sat,  5 Dec 2026 15:26:31 +0900
Message-ID: <20261205062631.84063-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <CAFqHKTkPjKAQg6zbgD3zpFAnHc90r_F1KHFBcFnYiuPoX=VXbw@mail.gmail.com>
References: <20261201164931.12935-1-kenhou@kenhou.net> <CAFqHKTkPjKAQg6zbgD3zpFAnHc90r_F1KHFBcFnYiuPoX=VXbw@mail.gmail.com>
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

Hi Derek,

Thanks for the review and for sharing the firmware 3.13 numbers from the
Claw A8.

On the apply order: rebasing your series on top of v5 sounds like the
cleanest path to me as well, and if carrying v5 directly in your series
is easier for you and the maintainers so everything lands together,
please feel free to do that. I did a quick test-apply of your 8-patch
series on top of v5: patches 1-4 and 6-8 apply cleanly, and only
claw_suspend() in 5/8 needs a small context merge around
claw_clear_ack_windows() once claw_suspend() holds rom_mutex and
cfg_mutex directly.

v5 follows with all three points addressed:

1. claw_ack_window_remaining() now takes a single `now = jiffies`
   snapshot so the expiry check and remainder subtraction never observe
   two separate volatile loads.

2. Both the SYNC_TO_ROM commit window and the 35 ms quiet window now
   sleep on a shared waitqueue (`ack_waitq`) in claw_hw_output_report()
   before `cfg_mutex` is acquired, so uncontended profile writes no
   longer hold `cfg_mutex` across the quiet window or delay concurrent
   readers (and using a waitqueue avoids racing `reinit_completion()`
   against a pre-lock waiter when a concurrent SWITCH_MODE re-arms the
   quiet window). Each claw_wait_ack_window() call waits at most once
   for the remainder seen on entry, and `ack_quiet_until` is re-checked
   once after acquiring `cfg_mutex`: that closes the narrow race where
   SWITCH_MODE or RESET_DEVICE arms a fresh quiet window right before
   `cfg_mutex` is taken, without letting continuous mode switches starve
   WRITE_PROFILE_DATA outside the lock.

3. claw_clear_ack_windows() now takes only `cmd_lock` and wakes
   `ack_waitq`. claw_remove() calls it before removing the sysfs/LED
   attributes and before and after cancelling `rgb_queue` so draining
   stores and work never stall teardown. claw_suspend() cancels delayed
   work first (so an already-running `rgb_queue` finishes cleanly rather
   than firing mid-commit) and then clears windows both before and under
   `cfg_mutex`, which is also right where 5/8 acquires `rom_mutex` so an
   in-flight WRITE_PROFILE_DATA holding `rom_mutex` wakes immediately.

Good to see that the 100 ms threshold and 700 ms fallback cover firmware
3.13's single ~560-566 ms reply and coalesced SYNC_TO_ROM commits too.
Agreed on the post-100 ms stray-reply limitation: as noted in the commit
message, because every generic 0x06 packet is identical on the wire,
opening the 35 ms quiet window on a commit-window reply is a heuristic
covering the observed queued-ACK burst and cannot be made exact without
firmware support. One related detail showed up on 2.30 while
stress-testing rapid (~8 ms) SWITCH_MODE writes: much like
READ_GAMEPAD_MODE, back-to-back SWITCH_MODE commands also suppress the
intermediate second 0x06 ACKs until the final mode switch at the end of
the burst, which then emits its trailing second ACK ~16 ms later.

Tested v5 on my Claw 8 AI+ (0db0:1901, fw 2.30) with dyndbg tracing
across back-to-back profile writes, concurrent reads during active quiet
and flash-commit windows, SWITCH_MODE queued mid-commit (3-ACK ~16 ms
burst at ~560 ms), continuous ~8 ms SWITCH_MODE hammering alongside
profile writes and reads, signal interruption (-ERESTARTSYS), s2idle
suspend/resume, and unbind/rmmod during an active commit-window wait.
All writes settled cleanly with matching readbacks and no warnings or
hung tasks (under synthetic ~8 ms mode-switch hammering an occasional
read hits the existing 25 ms -EBUSY timeout when the saturated MCU
delays 0x05, while stray 0x06 ACKs are ignored as intended).

Regards,
Kenhou
