Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798519705;
	b=AZ3lFKp3Qr+4A2fTadnEovR+Lxp7owVhA6fjHcbTsw8v4gffmLAMpkEsqOKl1DSgwIgH
	 0+6dP8nYkwrdIdBaqloEQsz5Mnf29XOM8EhzcmYSjo6GcCHfWQPp4iXErjIYFLyaVPKFF
	 kOO5uRl+HwEecP9nSS+9j/vsMQqWmFshLwkFTyFaKrkGfNT/+ars33l0cjN8nxRrlwkSQ
	 GNVjMekiwZT2BUi/yDw49fFq900PWozTJ1ZQDL4nPy3OpZKGWHqrINFleOHuI6z9LF1SS
	 K6Q2PfJjEOSiDZnhvwsYbiH02BL0/0v+WRMiEJzR+FbrYZxkpx2utoJKYiqg/akqXmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gxiQzogAMaeOnJmmBDuc6URsBOFIuTKJ/uDplmlvWxI=;
	b=XRkSKBSKcztIZrruaVaoqymD9zJw42O2bC7MYT68bsZ0/IH/CffxJ1XCheLEH1aOM6G9
	 XD0Ft1eMinRe/omEsxPd1fjqISXJTU+1J77vdAglRh+bKCHwyCcngtejiJtvyr55Ksk2G
	 7+Whl0Yo+ehamFC00Hly2ix7ylbWGTpr0uhosLNOg8MpPZFKN/7/ovX87Q09bD4J2yEy6
	 PLpfwWeAxaE87x2jr1v9LIeDmm8W+aajQw24onjdsEY8cLHymP2xQvMbn4cVzeMD1r85z
	 vRjUOUbR69zfoZmfzObGa5uXgeQKnvQ3C8dQt5OdI80Ejzc/fCfJJD5yVpMuznNalFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozTOa9NL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E58DE606A335
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 04:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E58DE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozTOa9NL
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f29820c39fso1563360b3a.0
        for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 20:48:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798519703; cv=none;
        d=google.com; s=arc-20260327;
        b=m0EEpq9IASp49TVgwk76YTHMoOkSI5OdfIXEXJbU3eNFH2QiNcoNxzeLSDSnQMNnvK
         ostgxa/CB1Yf30q5szWzsERi6w3SLNNfnuWCjO4x0lu57Cyp3bWolS9ofCYx7ohBaoTR
         dyBikb5v4+Q86UIX0R6SlGiynQCKO6eMs5kyBkVcPXW41Z1nJUr77+TlMl0SG2L7lmjb
         L84BOkU0879bJU+IsYVV6Kl1JXT4oYYp/mVeWiml9i+X8WgP/YI+yLDKhrGJ4+EDkNLz
         fQc0WkqjWCHj6YTEMPX59hfIcpcURRK6O4foLWQ5Iw4f2rgG/hCJ4+IHIFJ1a2HfZy0r
         sBGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gxiQzogAMaeOnJmmBDuc6URsBOFIuTKJ/uDplmlvWxI=;
        fh=q8fV4TvgOjnE4XT/0Ra7Vq6ONgG526meihgj0IixXLY=;
        b=IWvhzDwPD3NTggR2beExopeawO33hRRFEZtzxEIv6vB3WVifzAM79s8w6H+B3vLdO7
         zNhhRQrUB+1WMTX1oOuAwGUNLjJT2XFeEOcFJdtJiMjNAsAJ0bapZVlnGeS2OA/WTA2z
         c+0zFhRiiwgb/+NwoBZZNQGHL00XGc9j5g6TEvF6dPt2HCGT8IWxlQHs3iXHfw9fth3N
         IoPzOy4wz9kr/m8vZvCkKNmgO/qoRDQQKjrfCQ2xCZTlNeQRMuylCNyODXS3FtxBIKsP
         IYxGCou8w7WXyl9yrZHf+mqfkY6Pld9zq/Ldm+/1mq3l+2HMRcOQg0gxdU/GgzlTqAe7
         qKVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519703; x=1799124503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gxiQzogAMaeOnJmmBDuc6URsBOFIuTKJ/uDplmlvWxI=;
        b=ozTOa9NLCVNBacLXkomTI8PvPll5WRi9ip7PSwKDOdHdjPZ0uaZZUoV6pa5aQYxcX3
         tHUUl/0j12+F6+w6/utmDSnP0mkWHne9ARoYp2rKDHhXyA34sU3KcEFre19nYqZqpJGF
         g14Y1wGbS3ksHX21ddCEoBY2tDdn4P9qDUGrVB5gmXujIbw2ltCNUcGUGDM77gIhpTtL
         AUpztPVyZAue2wBoQAIh9JFVknJqmvumEf3/zOWDVKFLQYqYYuy+p2xez19gWOk+js/4
         7TscBINpmowpnX/sFwDeDdqyPwXQSywowRgQZPhx5ee/bh/v5Rx58KkgOq9eCyi5uraK
         Rlqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519703; x=1799124503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxiQzogAMaeOnJmmBDuc6URsBOFIuTKJ/uDplmlvWxI=;
        b=Oay86qKeZ1+MuoiruRYtq3uAu02hKqZbu67L4lmIA0WTeuvHl45Lt+n88up3F6cDVj
         LOzy+O+0Ggb2sdqcCwTXw38vqY2WoYCtlGbE9d5m9aw8L8e/FbOYunepxuvlDv5VI/VW
         Ifa89b6Ar9tmxSpGRx8dQFflbE8yIBAelaWYlWElv5cwvLCfelH1ZkxuKdrF3ZEIVUkA
         R5rYX8O/QcUehRx2KwaqwpvPT0FzND8tsq7xJkjDw1BEr5fuZS/aYmbMCvx2lSzzaaxP
         FrIHmSnrO/NmOqMPCdqzJk03jgY86hwDcR8ciUdRWFT80RB62UiZU3neS3PTLouUevKA
         HbsQ==
X-Forwarded-Encrypted: i=1; AL+hErFMJ9EVCw2p15NXZjqKM6/q1tkZoCoAwVJ0iI/ieWulUcCUvdIS7+KZZxOP8peNkMrn1BcZD06OT2vppw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9UtL8o9dlChJlgAFXqn0Jgh6PjUGDkKuopK2Du7Q2q21nvjsz
	5Q2eug2APIDRwjQ3XgV80Lcwlrmvh3BHN4BV6kcB7UOvuieYa9AbVgibuK/dOZ36kmEzjb0N6Wx
	lmsYuDoYd3PxCxippUxDkdJw4G4WMKTA=
X-Gm-Gg: AZFdTZcE8VLoeorbhWWCnM64dSGjPR2IMTU4iYYxpjCBzs12bHTQ9RzxZpW/Ru+C8Rn
	XRwifavRlxnnMArEpvHVn2WE43fWnBWIj2ODnoQh+dVoiWdjDNNI6DpoL3AkxwY0M0ebk4oJD2O
	ETWrpa45ZOLXA6g1ouwmGdJZFMNdbJx+7+V4hJavLg2mXco16epGyWs/hc4Zjv7gneBfJMPnAxl
	vE0bDALSzwJOYVXfL6fofr2FM+l/q+VdWfTaR7R2VtNhlHr8xyKrUDcdof/1Ci5km7vlfWWCFGS
	aTWmLCw6kkDNlRD2v34foqMiiBJMjAbY0tasPslC+dPMJj7UDcDyzFV0ZR2BQUYqo5WTWCjSJzG
	hSSxC39qtZbXjOI6ofBokuNO6fjnjbsDwbYna+WTGMO9e40mMaige5Qxmc/c=
X-Received: by 2002:a17:90b:51:b0:3b3:ab75:c94f with SMTP id
 98e67ed59e1d1-3bbbb6b566dmr20158643a91.31.1798519702819; Mon, 28 Dec 2026
 20:48:22 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219155933.21417-1-kenhou@kenhou.net>
In-Reply-To: <20261219155933.21417-1-kenhou@kenhou.net>
From: Derek John Clark <derekjohn.clark@gmail.com>
Date: Mon, 28 Dec 2026 20:48:08 -0800
X-Gm-Features: Aa3M54o5N3XjEevcxm0FqblOko31zYdQiOCr9vUWHkoJHmGNGmkTkobcrZ1z5xk
Message-ID: <CAFqHKTmvfbbz_Jhv6+TV2=E3oRbsO+zs5kNzuxwOu4OxTCzkHg@mail.gmail.com>
Subject: Re: [PATCH v7] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
To: Kenhou Iijima <kenhou@kenhou.net>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Denis Benato <denis.benato@linux.dev>, Zhouwang Huang <honjow311@gmail.com>, 
	Ana Veto <green.koala2979@fastmail.com>, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:59=E2=80=AFAM Kenhou Iijima <kenhou@kenhou.net> w=
rote:
>
> On the MSI Claw handhelds (e.g. 0db0:1901, Claw 8 AI+ fw 2.30 and Claw
> A8 fw 3.13), some timeout-0 commands answer with generic 0x06 ACKs whose
> count and timing vary across commands and firmware versions:
> - SYNC_TO_ROM (0x22) emits an immediate ACK (~4 ms) plus a flash
>   commit ACK ~556-566 ms later on firmware 2.30, or only a single
>   commit ACK at the same offset (observed intermittently on 2.30 and
>   consistently on 3.13); back-to-back SYNC_TO_ROMs within a single
>   commit window can also coalesce into one reply.
> - SWITCH_MODE (0x24) can answer with a second ACK up to ~21.5 ms after
>   the command (~15-21 ms on firmware 2.30; 13.5 ms and 21.5 ms for the
>   two ACKs on 3.13), though a follow-up command such as
>   READ_GAMEPAD_MODE or another SWITCH_MODE immediately afterwards
>   suppresses that second ACK.
> - If a timeout-0 command such as SWITCH_MODE is issued while
>   SYNC_TO_ROM is committing to flash, the MCU queues its 0x06 ACKs
>   behind the flash commit and emits them in a ~16 ms burst right after
>   the commit ACK.
>
> Two bugs occur in CLAW_COMMAND_TYPE_ACK when these delayed 0x06 packets
> arrive after timeout-0 returns:
> 1. waiting_cmd only ignores 0x06 when it equals CLAW_COMMAND_TYPE_NONE.
>    If a delayed 0x06 arrives during a read command (e.g.
>    READ_GAMEPAD_MODE shortly after a commit or a mode switch), it
>    completes send_cmd_complete early without parsing the read reply,
>    returning stale cached data. Expected delayed ACKs also emit "Got
>    unexpected ACK from MCU" at dev_warn level.
> 2. If a subsequent WRITE_PROFILE_DATA (0x21) executes inside the delayed
>    ACK window of an earlier SYNC_TO_ROM, SWITCH_MODE, or post-commit
>    queued ACK burst, the leftover 0x06 matches waiting_cmd =3D=3D
>    WRITE_PROFILE_DATA and completes the new write prematurely.
>
> Counting ACKs cannot fix this, since the firmware does not send a fixed
> number of them. Track time windows instead:
> - Complete send_cmd_complete on a generic 0x06 only while waiting_cmd
>   is WRITE_PROFILE_DATA, and log any other 0x06 at dev_dbg level.
> - Once a timeout-0 command is out, open an ACK window for it: a quiet
>   window for SWITCH_MODE and RESET_DEVICE, or a 700 ms commit window
>   for SYNC_TO_ROM. The quiet window closes once no 0x06 has arrived for
>   35 ms, so it covers a burst of any length. The first 0x06 that lands
>   in the commit window from about 100 ms after the command on, outside
>   a quiet window, is taken as the commit ACK. It closes the commit
>   window and opens a quiet window for the ACKs queued behind the
>   commit. If no commit ACK arrives, the commit window expires.
> - Before sending WRITE_PROFILE_DATA, wait for both windows to close.
>   Before sending SYNC_TO_ROM, wait for the previous commit window, so
>   that an earlier commit's ACK cannot close the window of a later one.
>   Only these two commands wait, and both hold rom_mutex, so the commit
>   window cannot be re-armed during the wait. The waits run before
>   cfg_mutex is taken, with one exception: a profile write follows a
>   quiet window that a burst keeps open for up to 700 ms, then checks
>   it once more under cfg_mutex, since a mode switch can re-arm it
>   until then; there it allows up to one extra 35 ms quiet window so a
>   racing mode switch's own delayed 0x06 ACK can settle instead of
>   causing a spurious -EBUSY. A wait whose bound runs out with its
>   window still open fails with -EBUSY instead of sending into the
>   window.
> - Keep the deadlines in 64-bit jiffies. Windows are closed lazily, so a
>   32-bit deadline left pending for 2^31 jiffies would wrap and make an
>   old window look open again.
> - Make a command that is waiting on a window give up with -EBUSY from
>   the start of suspend until resume, and with -ENODEV once unbind has
>   started. Do not send a timeout-0 command at all once either has
>   started, so no window is armed for a command issued after that
>   point. Waking a waiter to send would put it inside the window it was
>   waiting out. Letting it sleep would stall suspend, which takes
>   rom_mutex, or unbind, which waits for sysfs stores to drain, for as
>   long as the window stays open. A command already past that check
>   when suspend starts still arms its window. Suspend and resume leave
>   an open window alone, so it simply runs out; if jiffies stop during
>   the sleep, what is left of it runs out after resume. The window
>   waits are interruptible: a signal ends one with -ERESTARTSYS, and a
>   profile write that finds a signal pending fails before it is sent,
>   rather than going out and then failing its reply wait. That includes
>   the freezer's signal at system suspend.
>
> Every 0x06 packet is identical on the wire, so a stray reply that lands
> after the 100 ms mark cannot be told apart from the commit ACK. If one
> arrives well before the real commit ACK, the commit window closes early,
> and the real ACK or the burst behind it can later complete a profile
> write. The same applies across two commits: a stray that closes the
> first commit's window early lets the second commit go out at once, and
> the first commit's real ACK can then land in the second window and
> close it. No such stray reply showed up in the firmware measurements
> this is based on (the hardware investigations for v5 of this
> patch), but this remains a heuristic without firmware support.
>
> Profile writes and commits now wait instead of risking an early
> completion, and a store whose write does not go through returns an
> error; the ABI file now lists the -EBUSY that an M-button or rumble
> write gets when its wait runs out. A profile write right after a
> commit waits for the commit ACK, typically ~560 ms, and then until the
> ACKs queued behind the commit have stopped for 35 ms; without a
> recognised commit ACK it waits out the full 700 ms window instead. A
> second commit waits for the first one's window, and a write queued
> behind the second commit then waits for that one too. Since
> commit_store() flushes the RGB work item and then takes rom_mutex, a
> commit can also wait behind a profile write that is itself waiting.
> Sysfs reads and mode switches wait only when a mode switch or reset
> races with a profile write, and then for at most two quiet windows.
> Windows count from when the command has gone out. All of these are
> nominal lengths: jiffies rounding and timer granularity can stretch a
> wait that runs out by a few ticks, and the 700 ms commit window by up
> to about an eighth.
>
> Fixes: a9517958e828 ("HID: hid-msi: Add MSI Claw configuration driver")
> Suggested-by: Derek J. Clark <derekjohn.clark@gmail.com>
> Reported-by: Derek J. Clark <derekjohn.clark@gmail.com>
> Link: https://lore.kernel.org/r/20261201012506.2313913-1-derekjohn.clark@=
gmail.com
> Signed-off-by: Kenhou Iijima <kenhou@kenhou.net>
> ---
> Changes in v7 (since v6):
> - Rebased onto Derek J. Clark's hid-msi v5 series

Hi Kenhou,

My v6 changed some lines in the docs changes. Can you do two things
for me in a v8:
 - Rebase onto my v6
 - Make the docs changes into a separate commit. My docs changes are
not Cc'd for stable, and your patch should be backported with my
series. If you keep it one commit it will be missing a patch it needs
to apply.

Thanks,
Derek

>   (https://lore.kernel.org/linux-input/cover.1797555152.git.derekjohn.cla=
rk@gmail.com/).
> - claw_rgb_queue_fn(): that series now re-arms the worker on -EBUSY and
>   retries other errors from a bounded budget. The -ENODEV check for an
>   unbind in progress now runs right after claw_apply_rgb_state(), ahead
>   of both, so the worker stops without re-arming, logging an error or
>   spending a retry. No other change to the guard code.
> - With that series, an RGB write whose window wait runs out with -EBUSY
>   takes the worker's -EBUSY path: it is retried every 500 ms without
>   spending the retry budget, until the window closes, rather than giving
>   up and leaving the MCU state behind sysfs during a sustained 0x06
>   stream.
> - Document in that series' ABI file the -EBUSY that button_m1/m2 and
>   rumble_intensity_* writes get when the wait runs out.
> - Commit message: a timeout-0 command already past the abort check when
>   suspend starts still arms its window, which suspend and resume leave
>   to run out; say so instead of claiming it cannot happen. Name v5 of
>   this patch, not the v5 series, as the source of the stray-reply
>   observation.
> - Tested on MSI Claw 8 AI+ A2VM (0db0:1901, fw 2.30) on top of Derek's
>   v5 series: verified commit-ACK latency (559.6-563.4 ms) and profile
>   write hold-off, concurrent reads and post-commit SWITCH_MODE bursts
>   (~16.0 ms), immediate -ENODEV abort on unbind, s2idle suspend/resume
>   with deferred RGB replay, and -EBUSY deferral/recovery under a
>   sustained SWITCH_MODE stream.
> - Link to v6: https://lore.kernel.org/r/20261211082859.97967-1-kenhou@ken=
hou.net
>
> Changes in v6 (since v5):
> - Rebased on top of Derek J. Clark's hid-msi v2 series
>   (https://lore.kernel.org/linux-input/cover.1796595081.git.derekjohn.cla=
rk@gmail.com/).
> - Replace window clearing in claw_remove()/claw_suspend() with
>   removing/suspending abort flags set from msi_remove()/msi_suspend()
>   and checked both in claw_wait_ack_window() and in
>   __claw_hw_output_report() for timeout-0 commands, so suspend/unbind
>   cannot stall on a window wait or wake a waiter into an open window.
> - Store window deadlines in 64-bit jiffies (u64) to avoid 32-bit wrap.
> - Add upper bound to the commit-ACK check in claw_raw_event() (Derek),
>   serialize SYNC_TO_ROM against a prior commit window, arm windows only
>   after a successful send, and use a sliding 35 ms quiet window (with
>   up to one extra 35 ms extension under cfg_mutex so a racing
>   SWITCH_MODE's own delayed 0x06 ACK does not trigger a spurious
>   -EBUSY).
> - Fail with -ERESTARTSYS before sending WRITE_PROFILE_DATA if a signal
>   is already pending, and fail with -EBUSY if a window wait bound
>   expires while the window is still open.
> - Update fw 2.30 commit-ACK timing to ~556-566 ms based on N=3D35
>   hardware measurements on MSI Claw 8 AI+ (558.57-563.89 ms).
> - Link to v5: https://lore.kernel.org/r/20261205062637.84074-1-kenhou@ken=
hou.net
>
>  .../ABI/testing/sysfs-driver-hid-msi          |  13 +-
>  drivers/hid/hid-msi.c                         | 330 +++++++++++++++++-
>  2 files changed, 329 insertions(+), 14 deletions(-)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-hid-msi b/Documentati=
on/ABI/testing/sysfs-driver-hid-msi
> index b045699..213e309 100644
> --- a/Documentation/ABI/testing/sysfs-driver-hid-msi
> +++ b/Documentation/ABI/testing/sysfs-driver-hid-msi
> @@ -89,7 +89,10 @@ Description: This controls the keys and events sent wh=
en the M1
>
>                 This attribute is only present on firmware that supports =
M button
>                 mapping. Returns -ENODEV while the gamepad interface is n=
ot
> -               registered and -EBUSY while the device is suspended.
> +               registered and -EBUSY while the device is suspended. Writ=
es
> +               can also return -EBUSY when the MCU keeps acknowledging a=
n
> +               earlier command for longer than the driver waits for it t=
o
> +               finish.
>
>                 Applies to MSI Claw line of handheld devices.
>
> @@ -119,7 +122,9 @@ Description:        This controls setting the intensi=
ty of the left rumble motor.
>                 Reads query the MCU. This attribute is only present on fi=
rmware
>                 that supports rumble. Returns -ENODEV while the gamepad
>                 interface is not registered and -EBUSY while the device i=
s
> -               suspended.
> +               suspended. Writes can also return -EBUSY when the MCU kee=
ps
> +               acknowledging an earlier command for longer than the driv=
er
> +               waits for it to finish.
>
>                 Applies to MSI Claw line of handheld devices.
>
> @@ -134,7 +139,9 @@ Description:        This controls setting the intensi=
ty of the right rumble motor.
>                 Reads query the MCU. This attribute is only present on fi=
rmware
>                 that supports rumble. Returns -ENODEV while the gamepad
>                 interface is not registered and -EBUSY while the device i=
s
> -               suspended.
> +               suspended. Writes can also return -EBUSY when the MCU kee=
ps
> +               acknowledging an earlier command for longer than the driv=
er
> +               waits for it to finish.
>
>                 Applies to MSI Claw line of handheld devices.
>
> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index d0911c4..13c9afa 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c
> @@ -21,17 +21,22 @@
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/hid.h>
> +#include <linux/jiffies.h>
>  #include <linux/kobject.h>
>  #include <linux/led-class-multicolor.h>
>  #include <linux/leds.h>
> +#include <linux/lockdep.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/pm.h>
> +#include <linux/sched/signal.h>
>  #include <linux/spinlock.h>
>  #include <linux/sysfs.h>
>  #include <linux/types.h>
>  #include <linux/unaligned.h>
>  #include <linux/usb.h>
> +#include <linux/wait.h>
>  #include <linux/workqueue.h>
>
>  #include "hid-ids.h"
> @@ -43,6 +48,16 @@
>
>  #define CLAW_PACKET_SIZE       64
>
> +/*
> + * Generic 0x06 ACK windows, see claw_hw_output_report(). A timeout-0
> + * command can still be answered after it returns: SWITCH_MODE up to
> + * ~21.5 ms later, SYNC_TO_ROM with a flash commit ACK ~556-566 ms later=
.
> + * The quiet window closes once no 0x06 has arrived for CLAW_ACK_QUIET_M=
S.
> + */
> +#define CLAW_ACK_QUIET_MS              35
> +#define CLAW_ROM_SYNC_MIN_ACK_MS       100
> +#define CLAW_ROM_SYNC_MAX_MS           700
> +
>  #define CLAW_DINPUT_CFG_INTF_IN        0x82
>  #define CLAW_XINPUT_CFG_INTF_IN        0x83
>
> @@ -334,6 +349,14 @@ struct claw_drvdata {
>         enum claw_profile_ack_pending profile_pending;
>         struct completion orphan_ack_complete;
>         struct completion send_cmd_complete;
> +       wait_queue_head_t ack_waitq; /* Woken when an ACK window wait can=
 end */
> +       u64 rom_sync_min_ack; /* jiffies_64 before which no 0x06 is the c=
ommit ACK */
> +       u64 rom_sync_until; /* jiffies_64 deadline of the SYNC_TO_ROM win=
dow */
> +       u64 ack_quiet_until; /* jiffies_64 deadline of the 0x06 quiet win=
dow */
> +       bool rom_sync_pending; /* guarded by cmd_lock */
> +       bool ack_quiet_pending; /* guarded by cmd_lock */
> +       bool suspending; /* guarded by cmd_lock, set from msi_suspend() t=
o resume */
> +       bool removing; /* guarded by cmd_lock, set once msi_remove() star=
ts */
>         struct delayed_work cfg_resume;
>         struct delayed_work cfg_setup;
>         spinlock_t registration_lock; /* Lock for registration read/write=
 */
> @@ -501,10 +524,47 @@ static int claw_profile_event(struct claw_drvdata *=
drvdata, struct claw_command_
>         return 0;
>  }
>
> +/*
> + * Return the jiffies left in an ACK window, or 0 if it is not open. A w=
indow
> + * found expired is closed here, so windows never need a timer. Deadline=
s are
> + * 64-bit and a window is never longer than CLAW_ROM_SYNC_MAX_MS, so a w=
indow
> + * left pending for any length of time cannot look open again.
> + */
> +static unsigned long claw_ack_window_remaining(struct claw_drvdata *drvd=
ata,
> +                                              bool *pending, u64 until, =
u64 now)
> +{
> +       lockdep_assert_held(&drvdata->cmd_lock);
> +
> +       if (!*pending)
> +               return 0;
> +
> +       if (time_before64(now, until))
> +               return min_t(u64, until - now,
> +                            msecs_to_jiffies(CLAW_ROM_SYNC_MAX_MS) + 1);
> +
> +       *pending =3D false;
> +       return 0;
> +}
> +
> +/* Open or extend, never shorten, the 0x06 quiet window. */
> +static void claw_arm_ack_quiet(struct claw_drvdata *drvdata, u64 from)
> +{
> +       /* +1 so the window cannot close before CLAW_ACK_QUIET_MS has pas=
sed */
> +       u64 until =3D from + msecs_to_jiffies(CLAW_ACK_QUIET_MS) + 1;
> +
> +       lockdep_assert_held(&drvdata->cmd_lock);
> +
> +       if (!drvdata->ack_quiet_pending ||
> +           time_after64(until, drvdata->ack_quiet_until))
> +               drvdata->ack_quiet_until =3D until;
> +       drvdata->ack_quiet_pending =3D true;
> +}
> +
>  static int claw_raw_event(struct claw_drvdata *drvdata, struct hid_repor=
t *report,
>                           u8 *data, int size)
>  {
>         struct claw_command_report *cmd_rep;
> +       u64 now;
>         int ret =3D 0;
>
>         if (size !=3D CLAW_PACKET_SIZE)
> @@ -540,14 +600,44 @@ static int claw_raw_event(struct claw_drvdata *drvd=
ata, struct hid_report *repor
>
>                 break;
>         case CLAW_COMMAND_TYPE_ACK:
> +               /*
> +                * Every 0x06 looks the same. One that lands in an open q=
uiet
> +                * window is part of a burst, so keep the window open unt=
il
> +                * the burst is over. Otherwise take one that lands insid=
e an
> +                * open SYNC_TO_ROM window, from CLAW_ROM_SYNC_MIN_ACK_MS=
 after
> +                * the command on, as the flash commit ACK: close the com=
mit
> +                * window and open a quiet window for the ACKs the MCU qu=
eued
> +                * behind the commit. A commit ACK that never arrives let=
s the
> +                * window expire instead.
> +                */
> +               now =3D get_jiffies_64();
> +               if (claw_ack_window_remaining(drvdata, &drvdata->ack_quie=
t_pending,
> +                                             drvdata->ack_quiet_until, n=
ow)) {
> +                       claw_arm_ack_quiet(drvdata, now);
> +               } else if (claw_ack_window_remaining(drvdata, &drvdata->r=
om_sync_pending,
> +                                                    drvdata->rom_sync_un=
til, now) &&
> +                          time_after_eq64(now, drvdata->rom_sync_min_ack=
)) {
> +                       drvdata->rom_sync_pending =3D false;
> +                       claw_arm_ack_quiet(drvdata, now);
> +                       wake_up_all(&drvdata->ack_waitq);
> +               }
> +
>                 if (drvdata->orphan_ack_pending) {
>                         drvdata->orphan_ack_pending =3D false;
>                         complete(&drvdata->orphan_ack_complete);
>                         break;
>                 }
>
> -               if (drvdata->waiting_cmd =3D=3D CLAW_COMMAND_TYPE_NONE) {
> -                       dev_warn(&drvdata->hdev->dev, "Got unexpected ACK=
 from MCU, ignoring\n");
> +               /*
> +                * Reads complete on their own reply type, so only
> +                * WRITE_PROFILE_DATA waits for a generic 0x06. Anything =
else
> +                * is a late ACK to an earlier timeout-0 command and must=
 not
> +                * complete a read early.
> +                */
> +               if (drvdata->waiting_cmd !=3D CLAW_COMMAND_TYPE_WRITE_PRO=
FILE_DATA) {
> +                       dev_dbg(&drvdata->hdev->dev,
> +                               "Got unexpected ACK from MCU, ignoring (w=
aiting CMD: %x)\n",
> +                               drvdata->waiting_cmd);
>                         break;
>                 }
>
> @@ -577,6 +667,115 @@ static int msi_raw_event(struct hid_device *hdev, s=
truct hid_report *report,
>         return claw_raw_event(drvdata, report, data, size);
>  }
>
> +/*
> + * Open the window for the 0x06 ACKs a timeout-0 command may still send
> + * after it returns. Arm only once the command is out, so a failed send
> + * leaves no window behind, and count from then, so a send that was slow
> + * to go out does not shorten the window. cfg_mutex is held from the sen=
d
> + * to here, so no WRITE_PROFILE_DATA can go out in between.
> + */
> +static void claw_arm_ack_window(struct claw_drvdata *drvdata, u8 index)
> +{
> +       u64 now =3D get_jiffies_64();
> +
> +       lockdep_assert_held(&drvdata->cmd_lock);
> +
> +       if (index !=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
> +               claw_arm_ack_quiet(drvdata, now);
> +               return;
> +       }
> +
> +       /* +1 so no 0x06 can match before CLAW_ROM_SYNC_MIN_ACK_MS has pa=
ssed */
> +       drvdata->rom_sync_min_ack =3D now +
> +               msecs_to_jiffies(CLAW_ROM_SYNC_MIN_ACK_MS) + 1;
> +       /* +1 so the window cannot close before CLAW_ROM_SYNC_MAX_MS has =
passed */
> +       drvdata->rom_sync_until =3D now + msecs_to_jiffies(CLAW_ROM_SYNC_=
MAX_MS) + 1;
> +       drvdata->rom_sync_pending =3D true;
> +}
> +
> +/*
> + * Window waits hold rom_mutex, and from a sysfs store they keep the sto=
re
> + * from returning. Suspend needs rom_mutex and unbind waits for stores t=
o
> + * drain, so once either has started a wait gives up instead.
> + */
> +static int claw_ack_wait_aborted(struct claw_drvdata *drvdata)
> +{
> +       lockdep_assert_held(&drvdata->cmd_lock);
> +
> +       if (drvdata->removing)
> +               return -ENODEV;
> +       if (drvdata->suspending)
> +               return -EBUSY;
> +       return 0;
> +}
> +
> +static void claw_abort_ack_waits(struct claw_drvdata *drvdata, bool *rea=
son)
> +{
> +       guard(spinlock_irqsave)(&drvdata->cmd_lock);
> +       *reason =3D true;
> +       wake_up_all(&drvdata->ack_waitq);
> +}
> +
> +static bool claw_removing(struct claw_drvdata *drvdata)
> +{
> +       guard(spinlock_irqsave)(&drvdata->cmd_lock);
> +       return drvdata->removing;
> +}
> +
> +static bool claw_ack_wait_done(struct claw_drvdata *drvdata, bool *pendi=
ng,
> +                              const u64 *until)
> +{
> +       guard(spinlock_irqsave)(&drvdata->cmd_lock);
> +
> +       return claw_ack_wait_aborted(drvdata) ||
> +              !claw_ack_window_remaining(drvdata, pending, *until,
> +                                         get_jiffies_64());
> +}
> +
> +/*
> + * Sleep until an open ACK window closes, following a window that moves =
out
> + * meanwhile for at most @extend_ms past the deadline seen on entry. A w=
ait
> + * that runs out with the window still open fails with -EBUSY, so a call=
er
> + * never sends into the window it was waiting out; see
> + * claw_hw_output_report() for why each caller's bound is enough.
> + */
> +static int claw_wait_ack_window(struct claw_drvdata *drvdata, bool *pend=
ing,
> +                               const u64 *until, unsigned int extend_ms)
> +{
> +       bool have_give_up =3D false;
> +       unsigned long timeout;
> +       u64 give_up =3D 0, now;
> +       long ret;
> +
> +       for (;;) {
> +               scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
> +                       now =3D get_jiffies_64();
> +                       timeout =3D claw_ack_window_remaining(drvdata, pe=
nding,
> +                                                           *until, now);
> +                       if (!timeout)
> +                               return 0;
> +
> +                       ret =3D claw_ack_wait_aborted(drvdata);
> +                       if (ret)
> +                               return ret;
> +
> +                       if (!have_give_up) {
> +                               give_up =3D *until + msecs_to_jiffies(ext=
end_ms);
> +                               have_give_up =3D true;
> +                       }
> +                       if (!time_before64(now, give_up))
> +                               return -EBUSY;
> +               }
> +
> +               timeout =3D min_t(u64, timeout, give_up - now);
> +               ret =3D wait_event_interruptible_timeout(drvdata->ack_wai=
tq,
> +                                                      claw_ack_wait_done=
(drvdata, pending, until),
> +                                                      timeout);
> +               if (ret < 0)
> +                       return ret;
> +       }
> +}
> +
>  /* Caller must hold drvdata->cfg_mutex. */
>  static int __claw_hw_output_report(struct hid_device *hdev, u8 index, u8=
 *data,
>                                    size_t len, unsigned int timeout)
> @@ -593,10 +792,19 @@ static int __claw_hw_output_report(struct hid_devic=
e *hdev, u8 index, u8 *data,
>         if (READ_ONCE(drvdata->suspended))
>                 return -EBUSY;
>
> -       /* If expecting an orphan ack, hold next event until MCU has time=
 to clear it */
> -       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
> +       /*
> +        * A timeout-0 command would arm an ACK window; refuse it once
> +        * suspend or unbind has started (covers direct callers like
> +        * claw_switch_mode() as well as claw_hw_output_report()).
> +        */
> +       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
> +               if (!timeout) {
> +                       ret =3D claw_ack_wait_aborted(drvdata);
> +                       if (ret)
> +                               return ret;
> +               }
>                 orphaned =3D drvdata->orphan_ack_pending;
> -
> +       }
>         if (orphaned) {
>                 wait_for_completion_timeout(&drvdata->orphan_ack_complete=
, msecs_to_jiffies(25));
>                 scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
> @@ -622,6 +830,9 @@ static int __claw_hw_output_report(struct hid_device =
*hdev, u8 index, u8 *data,
>                         drvdata->waiting_cmd =3D index;
>                         drvdata->cmd_status =3D -ETIMEDOUT;
>                 } else {
> +                       ret =3D claw_ack_wait_aborted(drvdata);
> +                       if (ret)
> +                               return ret;
>                         reinit_completion(&drvdata->orphan_ack_complete);
>                         drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
>                         drvdata->orphan_ack_pending =3D true;
> @@ -649,8 +860,11 @@ static int __claw_hw_output_report(struct hid_device=
 *hdev, u8 index, u8 *data,
>                         goto err;
>         }
>
> -       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock)
> +       scoped_guard(spinlock_irqsave, &drvdata->cmd_lock) {
>                 drvdata->waiting_cmd =3D CLAW_COMMAND_TYPE_NONE;
> +               if (!timeout)
> +                       claw_arm_ack_window(drvdata, index);
> +       }
>
>         return ret;
>
> @@ -666,8 +880,64 @@ static int claw_hw_output_report(struct hid_device *=
hdev, u8 index, u8 *data,
>                                  size_t len, unsigned int timeout)
>  {
>         struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +       int ret;
> +
> +       /*
> +        * Waits run before taking cfg_mutex so reads do not queue behind
> +        * them. Every WRITE_PROFILE_DATA and SYNC_TO_ROM caller holds
> +        * rom_mutex, so the commit window cannot be re-armed during the =
wait.
> +        *
> +        * A SYNC_TO_ROM waits for the previous commit window too. Otherw=
ise
> +        * the earlier commit's ACK could land in the new window and clos=
e it
> +        * while the MCU still owes an ACK for the new commit.
> +        */
> +       if (index =3D=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA ||
> +           index =3D=3D CLAW_COMMAND_TYPE_SYNC_TO_ROM) {
> +               lockdep_assert_held(&drvdata->rom_mutex);
> +
> +               ret =3D claw_wait_ack_window(drvdata, &drvdata->rom_sync_=
pending,
> +                                          &drvdata->rom_sync_until, 0);
> +               if (ret)
> +                       return ret;
> +       }
> +
> +       if (index !=3D CLAW_COMMAND_TYPE_WRITE_PROFILE_DATA) {
> +               guard(mutex)(&drvdata->cfg_mutex);
> +               return __claw_hw_output_report(hdev, index, data, len, ti=
meout);
> +       }
> +
> +       /*
> +        * A 0x06 still owed by an earlier timeout-0 command would comple=
te
> +        * this write before the MCU has taken it, so the quiet window mu=
st be
> +        * closed too. Follow it while a burst keeps it open, up to
> +        * CLAW_ROM_SYNC_MAX_MS past where it stood. A mode switch or res=
et can
> +        * re-arm it before cfg_mutex is taken, so check it once more und=
er
> +        * cfg_mutex, where no new command can. Allow up to one extra
> +        * CLAW_ACK_QUIET_MS extension there so a racing SWITCH_MODE's ow=
n
> +        * delayed 0x06 ACK (~13.5-21.5 ms) can settle instead of causing=
 a
> +        * spurious -EBUSY, while still bounding reader contention and fa=
iling
> +        * with -EBUSY if an external stream keeps the window open past t=
hat.
> +        */
> +       ret =3D claw_wait_ack_window(drvdata, &drvdata->ack_quiet_pending=
,
> +                                  &drvdata->ack_quiet_until, CLAW_ROM_SY=
NC_MAX_MS);
> +       if (ret)
> +               return ret;
>
>         guard(mutex)(&drvdata->cfg_mutex);
> +       ret =3D claw_wait_ack_window(drvdata, &drvdata->ack_quiet_pending=
,
> +                                  &drvdata->ack_quiet_until, CLAW_ACK_QU=
IET_MS);
> +       if (ret)
> +               return ret;
> +
> +       /*
> +        * A signal that is already pending, such as the freezer's at sys=
tem
> +        * suspend, would fail the wait for the reply right after the wri=
te
> +        * went out. Fail before the write goes out instead, rather than =
report
> +        * a failure for a write the MCU has taken.
> +        */
> +       if (signal_pending(current))
> +               return -ERESTARTSYS;
> +
>         return __claw_hw_output_report(hdev, index, data, len, timeout);
>  }
>
> @@ -1599,6 +1869,10 @@ static void claw_rgb_queue_fn(struct work_struct *=
work)
>                 return;
>
>         ret =3D claw_apply_rgb_state(drvdata);
> +       /* An ACK window wait gives up with -ENODEV once unbind has start=
ed */
> +       if (ret =3D=3D -ENODEV && claw_removing(drvdata))
> +               return;
> +
>         if (ret =3D=3D -EBUSY) {
>                 if (!READ_ONCE(drvdata->suspended))
>                         queue_delayed_work(system_dfl_wq, &drvdata->rgb_q=
ueue,
> @@ -2187,6 +2461,7 @@ static int claw_probe(struct hid_device *hdev, u8 e=
p)
>         spin_lock_init(&drvdata->rumble_lock);
>         init_completion(&drvdata->orphan_ack_complete);
>         init_completion(&drvdata->send_cmd_complete);
> +       init_waitqueue_head(&drvdata->ack_waitq);
>         INIT_DELAYED_WORK(&drvdata->cfg_resume, &cfg_resume_fn);
>         INIT_DELAYED_WORK(&drvdata->cfg_setup, &cfg_setup_fn);
>         INIT_DELAYED_WORK(&drvdata->rgb_queue, &claw_rgb_queue_fn);
> @@ -2289,6 +2564,7 @@ static void claw_remove(struct hid_device *hdev)
>
>  static void msi_remove(struct hid_device *hdev)
>  {
> +       struct claw_drvdata *drvdata;
>         int ret;
>         u8 ep;
>
> @@ -2298,8 +2574,14 @@ static void msi_remove(struct hid_device *hdev)
>                 goto hw_stop;
>
>         ep =3D ret;
> -       if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CF=
G_INTF_IN)
> +       if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CF=
G_INTF_IN) {
> +               /* Before claw_remove() waits for the sysfs stores to dra=
in */
> +               drvdata =3D hid_get_drvdata(hdev);
> +               if (drvdata)
> +                       claw_abort_ack_waits(drvdata, &drvdata->removing)=
;
> +
>                 claw_remove(hdev);
> +       }
>
>  hw_stop:
>         hid_hw_stop(hdev);
> @@ -2333,6 +2615,7 @@ static int claw_resume(struct hid_device *hdev, boo=
l resync)
>
>  static int msi_resume_common(struct hid_device *hdev, bool resync)
>  {
> +       struct claw_drvdata *drvdata;
>         int ret;
>         u8 ep;
>
> @@ -2342,8 +2625,15 @@ static int msi_resume_common(struct hid_device *hd=
ev, bool resync)
>                 return 0;
>
>         ep =3D ret;
> -       if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CF=
G_INTF_IN)
> +       if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CF=
G_INTF_IN) {
> +               drvdata =3D hid_get_drvdata(hdev);
> +               if (drvdata) {
> +                       guard(spinlock_irqsave)(&drvdata->cmd_lock);
> +                       drvdata->suspending =3D false;
> +               }
> +
>                 return claw_resume(hdev, resync);
> +       }
>
>         return 0;
>  }
> @@ -2397,6 +2687,7 @@ static int claw_suspend(struct hid_device *hdev)
>
>  static int msi_suspend(struct hid_device *hdev, pm_message_t msg)
>  {
> +       struct claw_drvdata *drvdata;
>         int ret;
>         u8 ep;
>
> @@ -2406,10 +2697,27 @@ static int msi_suspend(struct hid_device *hdev, p=
m_message_t msg)
>                 return 0;
>
>         ep =3D ret;
> -       if (ep =3D=3D CLAW_XINPUT_CFG_INTF_IN || ep =3D=3D CLAW_DINPUT_CF=
G_INTF_IN)
> -               return claw_suspend(hdev);
> +       if (ep !=3D CLAW_XINPUT_CFG_INTF_IN && ep !=3D CLAW_DINPUT_CFG_IN=
TF_IN)
> +               return 0;
>
> -       return 0;
> +       drvdata =3D hid_get_drvdata(hdev);
> +       if (!drvdata)
> +               return -ENODEV;
> +
> +       /*
> +        * Before claw_suspend() takes rom_mutex. Cleared again on resume=
; a
> +        * window still open then simply runs out.
> +        */
> +       claw_abort_ack_waits(drvdata, &drvdata->suspending);
> +
> +       ret =3D claw_suspend(hdev);
> +       if (ret) {
> +               /* A failed suspend is not resumed, so do not stay latche=
d */
> +               guard(spinlock_irqsave)(&drvdata->cmd_lock);
> +               drvdata->suspending =3D false;
> +       }
> +
> +       return ret;
>  }
>
>  static const struct hid_device_id msi_devices[] =3D {
>
> base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
> prerequisite-patch-id: bae50e633748888fca9c5aedcb777de0b274a944
> prerequisite-patch-id: 8888edd7499f0d6413a5e5f51cf203b715029385
> prerequisite-patch-id: 7908fb16942f1fa6caf01fe98f577039704a6b50
> prerequisite-patch-id: 194da220e32ae1b91e0c0cdf5ab6d66257f4652d
> prerequisite-patch-id: 9ed572e9c61d64714554218f9e41b8a539d0b863
> prerequisite-patch-id: 1c9ae613174c374ed15648f67145db5c2c057788
> prerequisite-patch-id: 2b071037a86a2301855e60c235328619710db8f3
> prerequisite-patch-id: bf1bedeb1dbecb7083a42de5530727636abb4e1c
> prerequisite-patch-id: 6378ddb3a60f8dd9936d22217577ea4719c50df4
> --
> 2.56.1
>
