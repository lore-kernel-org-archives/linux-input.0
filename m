Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977777;
	b=qrwYZTBvjfhxFRes7X4uqXiOp+uGzcSGuMBNgC//VoWCk3+4j7XL2UJn6bmkxumbfAgK
	 9V81SwXXq7exf7uIR4H489flNvKcWLEluuRyu6/eHRQ9w9Jzt2K35KS8ZK2sQH1HJ0Bps
	 KlsXAiXhZiPLnZYG/pZWpxbslk7aR9C2T5BBwjz/Q0ggEyhqEE1lj1jfEirIK9jBuQlv8
	 zQgbdZsmVjafA3k856X3iMwQBSq6YZpBa8zXam2SlGo0HwOWOEwiVJfRFBxEjJnk/LB1d
	 wfIWznN9kEBasFnBxace3O2lKCuSwwyWpzTy9/1ftPKIQx24yzNt4EiKAKolnGgqwQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HI+7ckMZIMA7MtvOef1pKyaXTGLeFVE7ot7ZYsdLxH4=;
	b=WiTLU3yHPhano8n3G8R5hfWPwfkbkwxeRvPSiBQkk4WM1mcnMiSya6xBul9mx5Q3Ao3c
	 3FQ5b8Q8NOvy4XOReIqDPAGcSqhSqymsRMZE2VKAwnkt3vsQDDUv+A4gtk5at7sJu7QH2
	 AjvvLef4zxiABEOxj0uyPrV3s1rMy0pXNssobEIW4uKpN/I/pLzDwy29Zv4DJCqW1a9sI
	 NeR1dhslacqSxfsnWrRq2KMrxgeK/HcojUvRwGd76CqxM9y5MBsMlkoFq614+4QJjI1xW
	 QEwQFMvklFIUMDoyz6E2AGb0xu+UgfCL/Nokq9VkAV3OKzJb9Jrr4uTI1vNa6SRlLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XhKtCJW7;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2259606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 08:29:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2259606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XhKtCJW7
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b265399b07so48503c88.0
        for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 00:29:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1796977776; x=1797582576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HI+7ckMZIMA7MtvOef1pKyaXTGLeFVE7ot7ZYsdLxH4=;
        b=XhKtCJW79plhcCPxMh44Z61oyHQgyUW5loZXsDporUZ+XIy75wGJEdqklOzK46rXwn
         qrKnlVJmpT9td4C+t0NLAhL3HscpEaiQE4zusSNfzX1PE0/XZY2LeUWjiw5GoXmrsWSk
         K7+oSciUbpdA4awc2SHmGQVymSXnqQGmG+h0It5C9GMtSx1tlAkkl/Jr3xnVj5duylwK
         bjk6d216Cg9S/PstoA4SJGgJEDDkMuWCItZvn+ku5Q549BiBkDoEDNpl/uL0DqKvoQEc
         3GPnV2aLEVn7ajVAJ71fVO8KaFoJbn7WXD4jtZC5IO/yFF/RT7zJKWxxG2KEheC8Zj/n
         CMbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977776; x=1797582576;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HI+7ckMZIMA7MtvOef1pKyaXTGLeFVE7ot7ZYsdLxH4=;
        b=K7OSsrxnlt7V4XJIIWpcj/yAfDYRa1xdTPCsx1NXbqHOT7zxM1xCVAta+ppMVT/S6f
         Oap6T744cjoNXMNtFC1wKgWWUiZdnmElIbM+oP8uBEKcfnc7yQyytyo0lxFeNURuu16w
         +VWw/Dl4eOIX96TcskdAR56SU6DzHPFP++32D338B7ODE8VbxEE7mWoD8k/+HqTYQDor
         kINYUFNseRDEvDMUnscEIkIZzM0XQrvYlk8WI32wS1AhYrL1+p6aKBSlhioH5bnvIEEq
         TPYXzhDRbAWzhs/dz7AweewRjO01LX/4gov1Ld+vZISFdOd36Z0IKlt90t3lILuUizep
         wJQg==
X-Forwarded-Encrypted: i=1; AL+hErGHJtvy/JTXkg/nJGJc18m+ayEzLgyFit/Cd2wrhRm8xSDEhHfK9RSFrfRpWh0Z79a/GCGESWjJmfMP0w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+2YtuJthw+Bkdp2DI7/GS8laVQnwybh5S5uSgs+EW33A0zrWAO
	0i/UO+2o6x/nK+ekir34rkHRiqvQQVPWxqDzw3VmkbV4B3J5e8uIt/J8qrJeg3eoNYg=
X-Gm-Gg: AZFdTZd6xzOB4yn5l1FZAxHcZNXRXjrQsuSUd/dlnfJzz8Kac4vQezJKDJFJsPaTw3n
	s5CLXlbESTwUDSfv33Q0md/bWzvrQyO8zIxO6N/svQhUhbH5mIVwSTIurvooYeWJDK8rswdAYha
	MEHilpyM3nBhEl3oYTGfp8B0GfIwDLs/SndN8/fZnOQQZePk6d0gG4FqZUmzHSzhiQ+Htqwq8yD
	54YoG2OsayvcfVsvA7EhSgsMW8gGgpLqATJELjGIwFB8CfxGhtA8h2byPB+W7Sfsj1aKjwh0WMp
	wh7hfbP2PNDNIVubKhpE9oOlu2SBUuAhSe8NLjXhsqu5F1j+rzDTMVnKNMcP5cNPuHlm7/E35t5
	FyYB2F4Rk2UZj+VdCyRqUBJXs+h1pis3BAQ8O9UOT9m5i3Z6gLdsXsdtT5XL/fK5vImDNSE/XSg
	FtaDiydpRLi5zMlRCyqQHACRxjhPugzoZBAt0UgWCtqo4hyYseOKqn/ibgoHawnUFqwd1SM0c40
	jQLqoC9WlD8I0KWXyFsIZ1mPvw0gHIc84IY0iRiIDf4Yrx5AgbrKJ8rfbZXKjZP6k3CDnXIYXCa
	0QJ0/aKMd9Uv91XCPX6DhoI64rpcVLAVThgerJW9f2E44HyM865SjcCvWzlGXxZgirZObLcwLju
	YLJ0Ee/1GMmcL9ahgqnzCM0N+2lX8S74ANSike97+PyB0k17ogw==
X-Received: by 2002:a05:701a:ccc6:10b0:1b5:9c14:80ac with SMTP id a92af1059eb24-1b614d83777mr3062604c88.2.1796977775857;
        Fri, 11 Dec 2026 00:29:35 -0800 (PST)
Received: from z790m.tailf09bb7.ts.net ([2400:4051:e0c3:e700:1bbc:29cf:b948:2943])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef6fcsm3269577c88.5.2026.12.11.00.29.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:29:35 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J . Clark" <derekjohn.clark@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Denis Benato <denis.benato@linux.dev>,
	Zhouwang Huang <honjow311@gmail.com>,
	Ana Veto <green.koala2979@fastmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Fri, 11 Dec 2026 17:29:32 +0900
Message-ID: <20261211082932.97994-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAFqHKTmf4513MudLZH=MmMQzsvxrpH85X3Ndk2dNMkHa8aRVFA@mail.gmail.com>
References: <20261205062637.84074-1-kenhou@kenhou.net> <CAFqHKTmf4513MudLZH=MmMQzsvxrpH85X3Ndk2dNMkHa8aRVFA@mail.gmail.com>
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

Thanks a lot for rebasing it on top of your v2 series and for putting
together the sample diff. v6 is on the list now:

  https://lore.kernel.org/r/20261211082859.97967-1-kenhou@kenhou.net

I adopted your commit window bound and the msi_remove()/msi_suspend()
hook placement as suggested. For the remove and suspend handling inside
those hooks, I ended up taking a slightly different approach to close a
couple of races, so here is the reasoning:

On Wed, Dec 9, 2026 at 4:43 PM Derek John Clark <derekjohn.clark@gmail.com> wrote:
> Your clears in claw_remove() move to msi_remove(). claw_remove() cancels
> rgb_queue after its last clear. A sysfs store still draining at that
> point can arm a window again and then wait on it while the device goes
> away.
[...]
> A removing latch under cmd_lock stops commands once teardown starts. It
> sits at the top of __claw_hw_output_report(), just above the orphan ack
> check. Without it the mode switch in gamepad_mode_store() and
> mkeys_function_store() can still arm a window during unbind.

Agreed completely that this needs a latch rather than more clears, and
v6 sets it from msi_remove() as you suggested. In addition to checking
it in __claw_hw_output_report() for timeout-0 commands (which covers
direct callers like claw_switch_mode() as well as
claw_hw_output_report()), I also check it in claw_wait_ack_window().

A profile write waits for the windows in claw_hw_output_report() before
it reaches __claw_hw_output_report(). Without checking the latch inside
the wait itself, a store that got past the check just before
msi_remove() could still arm a window after the clear, and the next
write would then sleep on it for up to 700 ms while unbind waits for
that store to drain.

In v6, a write that sees an open window during teardown returns -ENODEV
instead, and msi_remove() wakes any write that is already asleep. A
timeout-0 command is not sent at all once unbind has started, so it
cannot arm a window during teardown either. Commands that wait for a
reply still go out, and none of them can hold up unbind for long: before
it is sent, a command waits at most 25 ms for the previous command's
orphan ACK, and a read or write gives up after its 25 ms timeout.

> Your clears in claw_suspend() move to msi_suspend(), one before the call
> and one after.

v6 hooks msi_suspend() in the same spot, but aborts waiting writes
instead of clearing the windows. Clearing before claw_suspend() would
wake a write that holds rom_mutex while it waits out a commit window,
and that write would then go on to send WRITE_PROFILE_DATA inside the
window it was waiting for, since claw_suspend() is still blocked on
rom_mutex and the suspend gate isn't closed yet. That is the Medium
Sashiko raised on v5.

In v6, msi_suspend() makes the waiting write give up with -EBUSY, which
is what the gate would return a moment later anyway, so suspend doesn't
wait behind it and nothing goes out inside a window. In practice that
write is the RGB work item: a sysfs store waiting on a window has
already been interrupted by the freezer by then, like any other
interruptible wait in the driver. The flag stays set for the whole
suspend, so it doesn't depend on the gate staying closed in between.

Nothing clears the windows after claw_suspend() either. Once the gate is
closed, nothing can wait on them, and a window that is still open runs
out on its own after resume. The deadlines are 64-bit jiffies now, which
was Sashiko's other Medium on v5, so an old window can no longer wrap
around and look open again on a 32-bit kernel.

> The commit window test in claw_raw_event() also gains an upper bound.

Adopted as is -- thanks for catching that.

> One thing to expect once both sets are in. commit_store() flushes the RGB
> work item and then takes rom_mutex. A commit already waiting for its
> flash window holds rom_mutex for up to 700 ms, so a second commit can
> block for that long.

Yes, and v6 makes that explicit: a SYNC_TO_ROM now waits for the
previous commit window before it goes out. Otherwise, with two commits a
few hundred ms apart, the first commit's ACK could land in the second
one's window and close it, and if the firmware then sends a separate ACK
for the second commit, it could complete the next profile write early.
Your 3.13 measurements were really helpful here; since they cover 250 ms
apart (one reply) and 560 ms apart (three) but not the gap in between,
I'd rather play it safe and serialize them. A second commit can also
wait behind a profile write that is waiting out the first commit, in
flush_delayed_work() or on rom_mutex. The commit message lists these
latencies.

A few smaller changes since v5:

- A window is now armed only after its command has gone out, so a failed
  send leaves nothing behind, and the restore logic v5 had on that path
  is gone.
- The quiet window now stays open until no 0x06 has arrived for 35 ms,
  instead of closing 35 ms after it opened. That covers a longer burst
  behind a commit, e.g. when several mode switches were queued during
  it, without guessing its length.
- Windows now count from when the command has gone out rather than from
  just before the send, so a send that is slow to complete can't shorten
  them.
- A profile write that finds a signal already pending now fails with
  -ERESTARTSYS before it is sent. The reply wait would fail it right
  after the send anyway; this just keeps the MCU from getting a write
  the caller is told failed. The case that matters is the freezer's
  signal hitting a store that was queued on rom_mutex.
- A window wait whose bound runs out with the window still open now
  fails the write with -EBUSY, instead of sending it into the window it
  was waiting out. Under cfg_mutex, the re-check allows up to one extra
  35 ms quiet window so a racing SWITCH_MODE's own delayed 0x06 ACK can
  settle cleanly instead of returning a spurious -EBUSY.

Tested on an MSI Claw 8 AI+ (0db0:1901, firmware 2.30) with an
out-of-tree build of drivers/hid/hid-msi.c (your v2 + this v6) on Linux
7.3.7 (note: usbcore's USB_QUIRK_RESET_RESUME patch was not part of this
out-of-tree module test):
- SYNC_TO_ROM commit-ACK distribution (N=35: 25 standalone/rumble +
  10 RGB commits): immediate ACK at 2.30-5.98 ms (35/35), flash commit
  ACK at 558.57-563.89 ms (p50 562.67 ms standalone, 559.33 ms RGB),
  confirming ~556-566 ms on fw 2.30.
- WRITE_PROFILE_DATA immediately after commit (5x), concurrent hidraw
  READ_GAMEPAD_MODE + SWITCH_MODE + sysfs reads during commit (3x),
  SWITCH_MODE mid-commit at +100/250/400 ms and 3x SWITCH_MODE burst,
  and back-to-back commits: all passed with exact readback and 0
  unexpected warnings.
- Concurrent SWITCH_MODE racing with WRITE_PROFILE_DATA (25x) and with
  RGB updates followed by commit (5x): 25/25 writes and 5/5 commits
  passed with 0 spurious -EBUSY / -EAGAIN.
- SIGINT during rom_sync wait, rmmod while a write waits on rom_sync
  (waiter aborted with -ENODEV, clean reload), and 2x s2idle suspend/
  resume (idle and mid-commit): all passed with 0 kernel warnings.

Thanks again for all the work on the v2 series and for helping align
this patch with it. Happy to rebase again once your v3 is ready.

Regards,
Kenhou
