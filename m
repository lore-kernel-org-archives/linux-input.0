Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293067;
	b=inFHcOP6nk4gYvy8WRUhKHmve8FYggepugY71ybNernF0HCwyPKVOND5vI0naVc35t5d
	 3Ju4akdFhs36Bh5qSxRNSF1NYFkI28LRpAC5Ztj+WT2XaAEK8wf2orMhrilK+KbdajG+H
	 qK0i8nF25AFzP02ejDDZhPEauHyGAGXlrnRgluichPT5V8B2NEMevqGiylyqa2PAtY0RT
	 MINDUED7Q6z5LOO09jZL6KKOxm9YlTNCVZaKSolgU+hSA3JX61rcZe4IzjJqvyOU+2czR
	 ru45FdQ1rWcFbhOQdkbX4EglA9cOh5ewEbE5SwAXeO+ZeS72yA7+7yOzqHeX6PWDdrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yPtjItmmCk7IySy7MBx6Kkvt5eUJNljrSis6MWHMPoc=;
	b=svfPJAcogBuXqty8zTRVrEXZxYPRwFjkNU+1Hh9oZ97zUIcSL3LMv4XCv+3IUGDK9wo+
	 RrEYKEZRaps1pUp77q+t6wJWGyF0mDM27JTmsF5Js+j49b7SClqx8MKMFPXza2sey7He1
	 WjNC1jVxJYHed2f8QxJp/wqUPXeP7qAdHORxoV28p6XbCZQ3SeM9U70mgjLma0lxvtHmY
	 iqvxEvWJ7AwXYguAQpZyHLqv6X/DZaPkB/wU71A96Ik3Ge7QFINHfqNZguRK5Fg6L3nnA
	 unaN5emzjplofVmi8KcXLlyq/Tiw5AFFK76dDO9YgPYL+qF+Nhh3Svv8GGTdvodjNaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEOsAJGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2287E606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEOsAJGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31491F00936;
	Tue, 15 Dec 2026 00:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293067;
	bh=yPtjItmmCk7IySy7MBx6Kkvt5eUJNljrSis6MWHMPoc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TEOsAJGuy0hiyx8a0VlKSxryOMRjWDm2Bpg877uwLiTi6rB2JNx5l7utya1BsFNa7
	 KWC/N+cscVg28yk0ni/QCXgiDaTzbJ889/FbY/Mvq4rU5AtWfyNU0rDCwRZ47oQELE
	 Hvq4PEtMF7JRUuBJcDDTqIz6jA1pN5TCgcOEVwdrQm1FvV2y/llUTsX9002ksWI7Dn
	 7KZgkXkU6FW79vrTpCg9HoT5n8sg8kJeiNmDhxCqipmvdXt3fEcfMgGA3roqORf+Ny
	 l/rZy3XqBHUjCZP+zaIYY4WIZ77ZBI9oxvdz1LBYU2+pcCjJGr9UuTr17r4DB/CrVB
	 UpMmjNR4BI5UQ==
Message-ID: <sashiko-outbox-269668@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] HID: uhid: wake readers when devlock is dropped
 with events left
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261214-nowait-hid-fixes-v1-3-a27ed949ab58@kernel.dk>
References: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
 <20261214-nowait-hid-fixes-v1-3-a27ed949ab58@kernel.dk>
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
Date: Tue, 15 Dec 2026 00:04:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: uhid: missing smp_mb() and READ_ONCE() after unlock in
  uhid_unlock()
- [Medium] HID: uhid: unconditional wake_up in uhid_unlock() adds
  lock/wakeup overhead
- [Low] HID: uhid: unconverted mutex_unlock() on retry path in
  uhid_read_event()
- [Low] HID: uhid: untyped wakeup in uhid_unlock() can starve
  EPOLLEXCLUSIVE readers
--

commit 4b67d97abcb6b820b29b94130e9b0cb305fda99b
Author: Jens Axboe <axboe@kernel.dk>

HID: uhid: wake readers when devlock is dropped with events left

This commit adds a uhid_unlock() helper that wakes uhid->waitq when
releasing uhid->devlock with events remaining in the queue, and uses it in
uhid_read_event() and uhid_write_event().

> diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
> index 0fba94aa75a53..febff6b4ba465 100644
> --- a/drivers/hid/uhid.c
> +++ b/drivers/hid/uhid.c
> @@ -681,6 +681,14 @@ static int uhid_lock(struct uhid_device *uhid, struc=
t kiocb *iocb)
>  	return mutex_lock_interruptible(&uhid->devlock);
>  }
> =20
> +/* wake readers that failed the trylock, poll can't see devlock */
> +static void uhid_unlock(struct uhid_device *uhid)
> +{
> +	mutex_unlock(&uhid->devlock);
> +	if (uhid->head !=3D uhid->tail)
> +		wake_up_interruptible(&uhid->waitq);
> +}

[Severity: Medium]
Can Store-Load reordering after mutex_unlock(&uhid->devlock) cause
uhid_unlock() to observe a stale uhid->head =3D=3D uhid->tail and skip the
wakeup?

mutex_unlock() uses release-only semantics on the uncontended path, and a
failing mutex_trylock() in uhid_lock() only performs a relaxed read of
lock->owner.  On weakly ordered architectures, the plain load of uhid->head
in uhid_unlock() can be reordered before the release store clearing
devlock->owner becomes visible:

CPU0 (uhid_unlock)      CPU1 (uhid_queue)       CPU2 (IOCB_NOWAIT read)
load uhid->head =3D=3D 0
                        uhid->outq[0] =3D ev
                        uhid->head =3D 1
                        wake_up_interruptible()
                                                wakes, sees head !=3D tail
                                                mutex_trylock() -> -EAGAIN
                                                back to waiting on waitq
mutex_unlock(&devlock)
head =3D=3D 0, skips wake  <-- CPU2 stalls

Because uhid_queue() updates uhid->head without devlock, the plain unlocked
loads of uhid->head and uhid->tail are also a data race.  Adding an explicit
smp_mb() after mutex_unlock() with READ_ONCE() (paired with WRITE_ONCE() on
updates), or checking under uhid->qlock, would close this window.

[Severity: Low]
Can wake_up_interruptible(&uhid->waitq) starve an EPOLLEXCLUSIVE reader when
an EPOLLEXCLUSIVE EPOLLOUT-only waiter is queued ahead of it?

wake_up_interruptible() passes key =3D NULL with nr_exclusive =3D 1.  In
ep_poll_callback(), a NULL key bypasses event-mask filtering and sets
ewake =3D 1 for any EPOLLEXCLUSIVE entry, so __wake_up_common() stops after
waking an EPOLLOUT waiter and leaves an EPOLLEXCLUSIVE | EPOLLET | EPOLLIN
reader behind it stalled.  Using wake_up_interruptible_poll(&uhid->waitq,
EPOLLIN | EPOLLRDNORM) lets ep_poll_callback() and io_poll_wake() skip
non-matching waiters.

[Severity: Medium]
Will calling wake_up_interruptible(&uhid->waitq) unconditionally in
uhid_unlock() add spinlock and spurious wakeup overhead on uncontended reads
and writes?

Whenever uhid->head !=3D uhid->tail, every non-final event in a multi-event
read burst and every UHID_INPUT/UHID_INPUT2 write now enters
__wake_up_common_lock() and acquires uhid->waitq.lock with interrupts
disabled, even when no IOCB_NOWAIT mutex_trylock() ever failed.  When the fd
is registered in epoll, ep_poll_callback() also takes ep->lock and re-links
the entry onto ep->rdllist, causing unnecessary epoll_wait() wakeups after
the queue is drained.  Tracking whether a trylock actually failed and waking
only when contended would avoid penalizing the uncontended path.

[ ... ]

> @@ -761,7 +769,7 @@ static ssize_t uhid_read_event(struct kiocb *iocb, st=
ruct iov_iter *to)
>  		}
>  	}
> =20
> -	mutex_unlock(&uhid->devlock);
> +	uhid_unlock(uhid);
>  	return ret ? ret : len;
>  }

[Severity: Low]
Should the empty-queue retry path earlier in uhid_read_event() also call
uhid_unlock(uhid) instead of raw mutex_unlock(&uhid->devlock)?

drivers/hid/uhid.c:uhid_read_event() {
	...
	if (uhid->head =3D=3D uhid->tail) {
		mutex_unlock(&uhid->devlock);
		goto try_again;
	} else {
	...
}

If uhid_queue() enqueues an event after the uhid->head =3D=3D uhid->tail ch=
eck
while an IOCB_NOWAIT reader fails mutex_trylock() against this holder, the
raw unlock skips uhid_unlock().  On weakly ordered architectures, a
non-blocking caller jumping to try_again can also observe stale
uhid->head =3D=3D uhid->tail and return -EAGAIN, leaving the other reader
stalled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-hid=
-fixes-v1-0-a27ed949ab58@kernel.dk?part=3D3
