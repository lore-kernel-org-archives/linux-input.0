Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391091;
	b=tqd7rLDs+2qnMhYEveniY3eSc1GWn0nLSZ0OZaegCK+5BpP2HjznKWMM2gUTIhJnX9fY
	 xi9j3skjNrm1egkB7jMmkX+CUKNuh5xIkBc+6WzOtJk4qAi6245U0YoEjWmXsYLHr9EcG
	 kAO2KGiL0LBK3jLNT33fm3Q/vqIlIC/1WK1URgEv0E7osgr+z48OX7HRTQKrxHK8c2ycS
	 DgKhYFPsAMXNlQobxieumQYgRX7SG8UfEz9kmsaGQ/EwVftySu40uj+cHCy/CFkGLt3Kt
	 v+6mSJE7m1OA66KJaTXCThTmBlKPtXo5CLb4Mj4Zwp7jAi8b9sxDAnD447PlvN9OFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/hnqqpdk6217FRwgWKdTk2IiE+m5utSGKcrSAgn51TI=;
	b=eixVORCof3om5DYdYXhNs+ODtV20vdrsfg+MaUCl2sNFiedkexe8uQNlygBFsZqbQymZ
	 KCCflmZBSmHu5MQfLcBj0jgLhJTGUYxELMJ3m206vqF7d/0vQx95MAbAOkT7WVzVoE+dD
	 BdztvGSy7KQ5AFNLRU7GOrP2UfOgR0eAdPiUEimoKe1qhZqAw598of4VOqITZ1aVvb3RY
	 2d8C6HjHeSyUIc6X5xlwklhdqmio8gUhBrybiQM0EZIs5FsQ8SlAvUIvzUeh+PMtiR9FM
	 XoMYJaqcRa435kcKAWXc9qDPmzOxhRLU6XY/O/hOc+P5SufgJTWZOsZ94zsJ6Y+ZcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0luguNT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C685E606A31D
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 03:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0luguNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E1921F00936;
	Wed, 16 Dec 2026 03:18:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391091;
	bh=/hnqqpdk6217FRwgWKdTk2IiE+m5utSGKcrSAgn51TI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a0luguNTdVZn5UGqRKaeeFeeUfFy2HZ66YBYWhCMYoweQFxjii3G/FIsuKO2Chpyr
	 MCfA5fqrWchR4+uPyw8gdOdJbEqatzZYbj8RRSvCZLkIHi3jgMchVdX4s8zVG2+N+X
	 Jj0O4jV+2ZPGsRNAA5oCye9unUmts/wPv+nLd+pUixCi6itPfIOujTXq4xmEalNyyv
	 oOIv5A4nEHGot3PMYIaT0y2r+Bqs6XUUP+V4aVUiDZd9sxeTzSVO22O1OJC2YZSxwI
	 2PYSsQnxHmy9dmvvOdBEl4AZ/RO9QBG2WOaicTKGG5ckGxb+7ONAtbyW/gqKS86oTS
	 hTPqjzWRB8ALA==
Message-ID: <sashiko-outbox-271942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: uinput - serialize FF request lookup and
 completion with requests_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216031045.497-1-luob87709@gmail.com>
References: <20261216031045.497-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:18:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] input: inaccurate Fixes trailer citing ff462551235d in uinput
--

commit 96c0be579291f1dedf52d6c990edef3c81e2381b
Author: Bin Luo <luob87709@gmail.com>

> Input: uinput - serialize FF request lookup and completion with requests_=
lock
>
> uinput_dev_upload_effect() and uinput_dev_erase_effect() allocate
> struct uinput_request on the kernel stack and publish a pointer to it in
> udev->requests[id] via uinput_request_reserve_slot().  When the request
> completes (or times out or fails to send), uinput_request_submit() calls
> uinput_request_release_slot() under udev->requests_lock and returns,
> destroying the stack frame of struct uinput_request.
>
> However, uinput_ioctl_handler() handles UI_BEGIN_FF_UPLOAD,
> UI_END_FF_UPLOAD, UI_BEGIN_FF_ERASE, and UI_END_FF_ERASE under
> udev->mutex without holding udev->requests_lock, calling
> uinput_request_find() locklessly and dereferencing req (including
> calling complete(&req->done) and copying *req->u.upload.effect/old to
> userspace) without preventing uinput_request_submit() from releasing the
> slot and unwinding its stack frame.
>
> If userspace invokes UI_BEGIN_FF_UPLOAD/ERASE or a second
> UI_END_FF_UPLOAD/ERASE on the same request_id concurrently with
> uinput_request_submit() waking up and returning (or timing out),
> uinput_ioctl_handler() reads and writes the already-unwound stack frame
> of the submitting thread.  On v7.4-rc4 with KASAN and DEBUG_SPINLOCK,
> this immediately triggers a stack use-after-free write and RCU stall:
>
>   BUG: spinlock bad magic on CPU#0, uinput_ff_selft/90
>    lock: 0xffff88800cedfc40, .magic: ffff8880
>    do_raw_spin_lock+0x1f4/0x270
>    complete+0x1b/0x1b0
>    uinput_ioctl_handler.isra.0+0x452/0x1740
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   BUG: KASAN: out-of-bounds in do_raw_spin_lock+0x229/0x270
>   Write of size 4 at addr ffff88800cedfc48 by task uinput_ff_selft/90
>
> Hold udev->requests_lock around uinput_request_find() and all accesses
> to req in UI_BEGIN_FF_UPLOAD, UI_BEGIN_FF_ERASE, UI_END_FF_UPLOAD, and
> UI_END_FF_ERASE (copying effect data into the local struct before
> unlocking and calling copy_to_user()), assert requests_lock in
> uinput_request_find(), and track a completed flag on struct
> uinput_request under requests_lock so a request cannot be completed
> twice or accessed after completion.  Because uinput_request_submit()
> cannot return until uinput_request_release_slot() acquires
> udev->requests_lock, req is guaranteed to remain valid throughout the
> critical section.
>
> Fixes: ff462551235d ("Input: uinput - switch to the new FF interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit ff462551235d ("Input:
uinput - switch to the new FF interface") only switched uinput to
input_ff_create() and updated the upload fields without touching
uinput_request_find(), requests_lock, or request completion.

Commit 6b4877c7bdc6 ("Input: uinput - avoid crash when sending FF request
to device going away") moved slot release into uinput_request_submit()
while completing requests locklessly in the ioctl handler, introducing the
deferred-release and double-completion race fixed here.

The original lockless uinput_request_find() itself dates back to
1da177e4c3f4 ("Linux-2.6.12-rc2").  Should this use:

  Fixes: 6b4877c7bdc6 ("Input: uinput - avoid crash when sending FF request=
 to device going away")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031045.497-=
1-luob87709@gmail.com?part=3D1
