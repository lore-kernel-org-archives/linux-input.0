Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143765;
	b=k6/fREI+AFoZY0iW3iD+mcptsnLqDZJZmvJES1jQmaGZs6FGOFvMD87YV8gx6x5/7g2X
	 6hihsiVp+jrYBx3HfmdWStrWVNiuS1heDBH9ERyaecAQfSPyGuXk0+HXy755WbPLjNyc/
	 nOaZa/b6jYdGNZLxJrsKPDvsXRPMqD5cdOtBnfa8C/Bl6ZkvEwLvqOE469ezx0JJV5gLP
	 3u3stvmClrYChYIKR97xVHV43+Uw7w9+rjXQFahzc+FuIhYJ2dbn1iw7clzxemyP8xM4N
	 WX9GMwW4DQrkGxK7U5p+/C/s2rX/WlVbW2J/6tIGSbaGoO+hgOmAx9xhSMxHZLndorA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pKEFdpSmMH2BfX9dq+lTeuA2ECk6NXRDYvHXiIeMGMw=;
	b=WVbfDFmJNsPG6KEraQrOXWpB691GoUVLO+fVOPKq93Uw4zvkhea/t8RH1Dg+eOs6g4uG
	 glCc/AMbcEXCwBus07o9/BtXXgX9gfM8omPDMW7qo4Fz+V3NGCOHc/6kk1waFmRrUAF5D
	 Qt+0HRoyqYumPXbizdV8fSEi9Qh8liGPJqSSMpTJQidWT+UycrYTFjuC4zKFL8oKX0vuL
	 9vGzr1eYblzM/5rzcbQGLOmfPFvkAHOxuGXV6FPSKGfgr9RhUaB0xuzRSQbcUZ+e6Mymq
	 vVAo6d0QIVLnnO3VeMSi7AXyJhz2fdBq4O+AEeVXz3VaIFu0N2aJQ6wlEwAl0nXXrtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="SV/btBEy";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF25606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 16:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SV/btBEy
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33c10faf6easo1670991eec.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 08:49:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1796143764; x=1796748564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pKEFdpSmMH2BfX9dq+lTeuA2ECk6NXRDYvHXiIeMGMw=;
        b=SV/btBEym3yTUAMMcyxaedp2ogCB3onyU+lC6lVRGL+7tX5l6mHSLSGUrw2P02YRsT
         pG0d9QRvETqZc23zn9lsFQXEn9qqphld3FAVwjmsW5cs7ohxcP45KZxRWiZ7WcTFSI4y
         xMH3Dt4LaRfeWFQMWTnVbGfrk5LM/kCKwOTCB2STNl9WzvnzpZm31vVQB8nNkOBnQn4/
         S5dL20R7AiUf2PKeOb+cksKISKLTALNKLJNyz2DJx8SGqCvki5flpSXIlVNc53QxIoXo
         X4CWnpLURucSd3L0SdFBHeE4Iwea4MfBur4yHWp/THHujCmkssGA2NKQmt7qDp7NRurb
         IDPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143764; x=1796748564;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pKEFdpSmMH2BfX9dq+lTeuA2ECk6NXRDYvHXiIeMGMw=;
        b=Gu0WNeDB21rbMdYKJrmnOMBys6Wak1nF3Nk+unkB/TGBmolfhG+V3SZ+53SrQzaFr3
         JltZ01asqaClF543VvFomrFMi4MKi1a3vg+TW2h3hdkr5sqPaRSvWR5pTQVNbYxXRipL
         AdKPTCjgiqzvEmMz439xtRXkWVob2q17xbcrAJsZa4sVLJlufcj9YJMU2o17aEQ+XaFz
         vZ2gu2yHLsZVRsxFGr5GIWgRrzgL3ELLalE70t0kyV2iEKzx/MsLx/ZHv26BGx8rie+G
         DwlCjuhHNDZYs4L84V3aEaC94aCE9aayxTMMEaX8+LL367oPgfelwa7jVSNQgh4xdF1c
         cr4A==
X-Forwarded-Encrypted: i=1; AL+hErH7rfKLpOnJGUUBzqbgzCfmN+FJ2TSxWz6JukoBIdnw3y3JL8Tab4RxMmstNFDaZanSlhUJzopJdmbs+Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8+K+0JGBtdtZx7Qe9UxSpU5Bo6oboLup6MijhEatsvPmM7KAlh
	uYZKsiJiGhXgt1zDt/Bdb9vG+z7rfSnOu9FC02rO4lbdZmEaFScM68S22/06gH0kNuWQ3IZlChD
	YXIIsTwqPBg==
X-Gm-Gg: AZFdTZddqltfI/bqhKOKUcURQtsmzF1S3mXMehqfGCfXTw/YYdQxcbiR/nTDhjoXu/p
	IUmzxFvQPwI75XQU6x+6KbIXL2NGQgWDctjJX3rEhPaOBY9fmmnL2pf8jHgysXahPE3IaZMg5Jx
	D8c4+7fCYywr+xIf3xt6Y/mwGPJFOoKNKPWJgH2lUUPlhIzxUAg/Jp8NYEcvC/xe5xImJfrQ2S0
	y34kQk+ecE50gdFz4rbSONlBDkGz+agFlATTXfL0FbfhXnwvBjc/MeaGTPBPQBb14aCsKV2PDr9
	Mhjopyxg2fPYjpME1QKDfGM7lgWxfEZhOLnG5V0EgFeMO7I9Gc8QmDo3txxgaMaoyxwfnZxHCsS
	Lhf6vIU8zVflAVSyqmGYJACprnYdiw+X2pgGJ1NzCJpLx1+qT9uCXxhntnerIl6j8nMSgC8n6qN
	qIhXGeCaDGakEfBdV5ew8neNzPlwXr4yYTiDmo5BQIXKz7va4HFnaEI7m6Cn1YdB/BgurkBS1zM
	16PPoe3tFpQCtQZfOuwmx99T+X4+/651Vd5ew3OGTR8H/BUJrUG19xsmMbqGJqk1I0R9YFxtRQq
	BgNDUTNM6otlb0+na8d/lk5yioMWUaSWXtIZ7GFqi5i97rTnTy6j3r7RioWUH0CAs6a7mrgVRYU
	6mIG4+j54SxK04K04QKSXgdadHun7gbFbDcc4
X-Received: by 2002:a05:7300:16a3:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-3856ef457b6mr53207968eec.2.1796143764003;
        Tue, 01 Dec 2026 08:49:24 -0800 (PST)
Received: from kenhou-claw.tailf09bb7.ts.net ([2400:4051:e0c3:e700:b2d2:93a3:a450:45ae])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e99fdsm127420047eec.5.2026.12.01.08.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:49:23 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Kenhou Iijima <kenhou@kenhou.net>,
	linux-input@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Ana Veto <green.koala2979@fastmail.com>
Subject: Re: [PATCH v3] HID: hid-msi: Ignore unexpected 0x06 ACKs outside WRITE_PROFILE_DATA
Date: Wed,  2 Dec 2026 01:49:21 +0900
Message-ID: <20261201164921.12907-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201012506.2313913-1-derekjohn.clark@gmail.com>
References: <20261114101045.21986-1-kenhou@kenhou.net> <20261114125059.17772-1-kenhou@kenhou.net> <20261116134633.5498-1-kenhou@kenhou.net> <20261201012506.2313913-1-derekjohn.clark@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Derek,

Thanks for spotting the WRITE_PROFILE_DATA window race — that scenario is real
on firmware 2.30, and testing it on my Claw 8 AI+ (fw 2.30, with all userspace
daemons stopped) also showed why modeling it with a `late_acks` packet counter
breaks on this MCU.

The core issue is that the hazard is time-bounded rather than a fixed packet
debt. Testing `late_acks` on hardware hit -EBUSY for two distinct reasons:

1. Normal back-to-back writes get their own immediate 0x06 eaten:
   With `rumble_intensity_left` followed 10 ms later by
   `rumble_intensity_right`:

     left store:   0x21 -> 0x06 (3 ms) -> SYNC_TO_ROM (0x22), late_acks = 1
                   0x06 (3 ms, consumed by orphan_ack_pending)
     +10 ms right: 0x21 sent (waiting_cmd = 0x21)
     +3 ms later:  0x06 arrives (the new write's own ACK, well before +560 ms)
                   -> "Dropped a counted MCU ACK" (late_acks -> 0)
                   -> "Remaining timeout: 0" (-EBUSY)

   The same -EBUSY reproduces on `gamepad_mode` -> immediate write (47.97 ms,
   -EBUSY) and `SYNC_TO_ROM` + 560 ms -> write (34.79 ms, -EBUSY).

2. The MCU emits a variable number of 0x06 ACKs (1 or 2), stranding `late_acks`:
   - Issuing READ_GAMEPAD_MODE (0x26) right after SWITCH_MODE (0x24) suppresses
     SWITCH_MODE's second 0x06 ACK. `late_acks` stays 1 and breaks the next
     WRITE_PROFILE_DATA even 1.0 s later (-EBUSY).
   - SYNC_TO_ROM (0x22) also frequently emits only the single ~515-565 ms
     commit 0x06 with no immediate +4 ms ACK; once the 25 ms orphan wait
     expires (or orphan_ack_pending eats that single commit ACK), `late_acks`
     again drifts out of sync. Conversely, zeroing `late_acks` on `err:` drops
     pending state on an unrelated failure or signal interruption, re-opening
     the premature-completion race.

Separately, testing concurrent commands revealed another MCU behavior that also
calls for a time/completion window rather than a counter: while SYNC_TO_ROM is
committing to flash, the MCU answers reads immediately (~4-9 ms) but queues
SWITCH_MODE (0x24) behind the commit and emits a ~16 ms 3-packet 0x06 burst
(+0/+8/+16 ms) right when the flash commit completes.

For v4, I switched to tracking time/completion windows instead of counting ACKs:
- Keep the waiting_cmd == WRITE_PROFILE_DATA guard and dev_dbg downgrade for
  leftover 0x06 packets.
- Track a unified 35 ms 0x06 quiet window (`ack_quiet_until`, inside cfg_mutex)
  for non-SYNC_TO_ROM timeout-0 commands and track the SYNC_TO_ROM commit
  window (700 ms fallback / 100 ms min threshold, outside cfg_mutex via
  rom_sync_complete), clearing both on remove and suspend.
- Wait on active windows only before WRITE_PROFILE_DATA so reads and
  SWITCH_MODE stay unblocked. When a commit-window 0x06 arrives outside an
  active TX quiet window, complete rom_sync_complete early and open a 35 ms
  quiet window to absorb any queued post-commit 0x06 burst.

With v4 on the same daemon-free suite (including readback verification,
concurrent reads + SWITCH_MODE during SYNC_TO_ROM, and SIGALRM interruption),
every case passes with zero timeouts or lost commits.

I'll send v4 shortly with Reported-by/Closes crediting your report.

Regards,
Kenhou
