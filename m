Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357233;
	b=Bd6wPBBkO8OMtHCfIRzJKc0eFAgGcromdOrjv0bMUB3kVR7NdqDjdBBxxqT+nqVDHWKH
	 3ojWf5fXZK70Vhzq4zXuIeH7Iav7FOD5DkI1vXj4cdWxvvHmF81vYqMBaiI19dQBGLJJj
	 jtmc8K6UlTJLoWTyy90EoueLxEJ1uu0AfUAszN2vgEJqcfeafAUNTAM/kRlUXUlcw5nQF
	 p8hytlsgNxGl6VMrTt2Ae/d2bCSat/TTOPXbwwHAPgpK681rnKFCybEXu/RPqIIX0i1Qw
	 zfOhi7DeTZcb92Gi1ba+lIbVaY2FEVYoUTBK3egsEHTaEXlWPSUxjNJYkwHnNtU5HiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VNXpNsnMOV/TikwWCfBNKD2Riw1e8PfiQbf+ZEcJZ74=;
	b=2eZE3pTVZfEwOsetMlR5y6riVQub8rfvpkgFt3+fKGYqRrg57I4EWWbGpRD56NW2pqKX
	 fjDqO/PopX/8rACHYWYsSuCjnmts9bNIseBRBaCkrKXoLXlSoPbYE7pTOJ4AR6VJ0Glp9
	 3zKAgPz+WpUMzxYwexJwFXCwnBYUxsY+ykTrDZNqtFH8ZvzIyH0BvZsy8byW9zYPMkFA1
	 kVShjEeDN8Hh/QxhdFjGcczvQyS0wGcyC3AHPXMtt+W06YYh0O1roSa/1KhxyH5Ni3Oed
	 zF0xoN1quiiieVnt3K4ZAlReBh4h5s5RZRm0CBRWsnp/iWGSwrDyD6K9h6tox9iBJpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFkF15e1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E3C606A329
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 17:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFkF15e1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471AE1F01566;
	Tue, 15 Dec 2026 17:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357233;
	bh=VNXpNsnMOV/TikwWCfBNKD2Riw1e8PfiQbf+ZEcJZ74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFkF15e11bjljGvCJoJ+bFyM0UriRyqGoigYemP8r2UKq+gy2YFgckpwvV8MA7l9e
	 0joAixBf2oPVdhzYhuXijuzScFeKWjYHMoPrZbV47e3z/pYTo68DZo6ya7NbI3PdFj
	 vOwU3IJ0v36CxZ/GuSM9bu1rnheT8zeUKhW0FOhbt4X70TcUE6ZbXAYuzsTavrE3TT
	 6+d9G2e+uoQBE0KFl8YmOHzfWMvx918PI+CE92CAcAV8QY6j4hEytxQFQqKMaFeXLI
	 4BCXq/E8xqi9ikT+EtL/CoXGop1K8mIQtCe4Bppn3cm1zT1+jD3RWRSLZ0t8VPct4W
	 tdz55oxx8/SFQ==
Message-ID: <sashiko-outbox-271189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] HID: uhid: wake readers when devlock is dropped
 with events left
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215-nowait-hid-fixes-v2-1-254e5ef62388@kernel.dk>
References: <20261215-nowait-hid-fixes-v2-0-254e5ef62388@kernel.dk>
 <20261215-nowait-hid-fixes-v2-1-254e5ef62388@kernel.dk>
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
Date: Tue, 15 Dec 2026 17:53:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: uhid: missing paired barrier in uhid_read_event() before
  uhid_lock()
- [Medium] HID: uhid: unconditional wakeups in uhid_unlock() amplify
  lock contention
- [Low] HID: uhid: unmarked lockless read of uhid->tail in uhid_unlock()
--

commit a41955f31d4566668e447d5b5cc066410d43c4cb
Author: Jens Axboe <axboe@kernel.dk>

HID: uhid: wake readers when devlock is dropped with events left

This commit adds uhid_unlock() to wake uhid->waitq with EPOLLIN when
devlock is released with events remaining in outq, and converts the
unlock sites in uhid_read_event() and uhid_write_event() to use it.

> diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
> index 0fba94aa75a53..dca54fcb05aaa 100644
> --- a/drivers/hid/uhid.c
> +++ b/drivers/hid/uhid.c
> @@ -681,6 +681,21 @@ static int uhid_lock(struct uhid_device *uhid, struc=
t kiocb *iocb)
>  	return mutex_lock_interruptible(&uhid->devlock);
>  }
> =20
> +/*
> + * Wake readers that failed the trylock, poll can't see devlock. The
> + * smp_mb() in wq_has_sleeper() orders the unlock against the load of
> + * ->head, so an event a reader saw before it failed the trylock is seen
> + * here too.
> + */

[Severity: Medium]
Is there a paired barrier on the reader side in uhid_read_event() to
order the load of uhid->head before the failing mutex_trylock()?

In uhid_read_event(), checking uhid->head =3D=3D uhid->tail is followed by
uhid_lock() -> mutex_trylock(&uhid->devlock).  When devlock is held,
__mutex_trylock_common() only performs a relaxed
atomic_long_read(&lock->owner) and returns without a barrier.  Because
only a control dependency separates the two loads, a weakly ordered CPU
can speculatively load devlock->owner before uhid->head:

CPU0 (reader)             CPU1 (holder)             CPU2 (producer)
io_poll_check_events()
  ...
  uhid_read_event()
    [speculates owner=3D=3D1]
                          uhid_unlock()
                            mutex_unlock(&devlock)
                            smp_mb()
                            head =3D=3D tail (no wake)
                                                    uhid_queue()
                                                      head =3D newhead
                                                      wake_up(&waitq)
                                                        io_poll_wake()
    loads head !=3D tail
    mutex_trylock() fails <-- stale owner
  poll_refs cmpxchg -> 0  <-- stalls with event queued

On an io_uring multishot retry, io_poll_wake() increments poll_refs
without queueing task_work because CPU0 still holds a reference.  CPU0
then returns -EAGAIN and drops poll_refs to zero, leaving the new event
unread until another HID event arrives.

Adding a barrier (such as smp_mb()) between checking
uhid->head !=3D uhid->tail and calling uhid_lock() would pair with
wq_has_sleeper().

> +static void uhid_unlock(struct uhid_device *uhid)
> +{
> +	mutex_unlock(&uhid->devlock);
> +	if (wq_has_sleeper(&uhid->waitq) &&
> +	    READ_ONCE(uhid->head) !=3D uhid->tail)

[Severity: Low]
Is the plain load of uhid->tail here a data race?

Once mutex_unlock(&uhid->devlock) completes, another thread in
uhid_read_event() can acquire devlock and qlock and update uhid->tail
concurrently.  Similarly, uhid_queue() updates uhid->head with a plain
store under qlock while uhid_unlock() reads it locklessly with
READ_ONCE().

Reading uhid->tail with READ_ONCE() here and using WRITE_ONCE() when
updating uhid->tail and uhid->head avoids the data race.

> +		wake_up_interruptible_poll(&uhid->waitq,
> +					   EPOLLIN | EPOLLRDNORM);
> +}

[Severity: Medium]
Does waking uhid->waitq unconditionally on every unlock add lock
contention and spurious wakeups when no trylock failed?

Both epoll and io_uring multishot reads keep persistent entries on
uhid->waitq, so wq_has_sleeper() stays true.  Because uhid_per_segment()
calls uhid_read_event() and uhid_write_event() once per segment, draining
a burst of K queued events runs smp_mb() and wake_up_interruptible_poll()
K - 1 times, and every write while an event is pending does the same.

In ep_poll_callback(), each wakeup takes ep->lock, re-links an EPOLLET
watcher onto ep->rdllist while it is already draining, and wakes ep->wq,
causing spurious epoll_wait() wakeups and an extra empty poll pass.  For
io_uring multishot reads, io_poll_wake() takes waitq.lock and performs
redundant atomic increments on req->poll_refs.

Tracking whether an IOCB_NOWAIT mutex_trylock() actually failed in
uhid_lock() before waking in uhid_unlock() would avoid these barriers,
lock acquisitions, and spurious wakeups in the uncontended case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nowait-hid=
-fixes-v2-0-254e5ef62388@kernel.dk?part=3D1
