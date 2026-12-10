Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893065;
	b=huIWLHB3r/i8CzfTyL9GGel0XDEnVJRZHXoKwNnJcAPGg94NHALTpttzxEh00j89kg/x
	 AkxOvcBgrsevNePz1TzKOsOXgTqY0J4W0k8ZF2xoNHQfgL4H3qobKd7Wro9YHMeExHP27
	 ns4osfyUR77OBcXOAlNw1chb15CKMXk6M1XvVXpNXYfeXaC3q368FknCYpC/BKCOYX9p1
	 S6WILTleu/JVvA9T4vPGEsFPGeTdBfcB4iZLiUapPujInymT0EqVFesttohtccOp+XGq/
	 NXshkWHdeVBK42DcuU2+ZuhcdTSCc9VkHQ4ig5lucPtfJ1JxcHF1SBKlzFRKhBo3vnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H6zyOosgKlTAOUPVHJotVJMKNksFifInWSjs6x38LlI=;
	b=uisb7q98ukvnzWzoyKzPTlkdhgrQD+SPOwa0dxBxO40X2e466RQL4reYPMaIiOqSzpzD
	 tVN5DQi+C6kA/DghLvvtnZtiLwfiGjy+AXXEvOfbSa7WfvLMPWAE9Dwr38S699V40GUiw
	 aEo2pUkpm6RCW+Ct9VbAhFd5TQcEAYu8Q3a0mF+Fu/BQUdeh6UZ87RUUEYwrUnuwJDdit
	 3QKuNudrDJdnL7Le30OMX6C51e6yDEYu/L/t9VH/dI8NVxZHfPu1XRHhlBTa27lTsD5Nc
	 yGoXMeutbfYdqiphvdgUz1n3G1FuzrVNGGCRbwjPRKqs53Nv7yVqqytHoQrFLZxWXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXtorI6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A070606A329;
	Thu, 10 Dec 2026 08:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BXtorI6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF971F0092B;
	Thu, 10 Dec 2026 08:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893065;
	bh=H6zyOosgKlTAOUPVHJotVJMKNksFifInWSjs6x38LlI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BXtorI6x4qavCPeAxHU8l5EL89l7P+8KDA4zuUXes1krAiNKHJJ7kFHAw8tsozc5t
	 nWl9mihuTAORmevnLG74Ef5RTBeOmLHL7pkVj6R9zbRa0Z6v7xW0ZeddjDyZ9cphkr
	 Ge7YbXovbj6jFSHnsHfDHtoDGWmLPWYTYY0yWt/gZNbEkh3hl94c1JBRF8iNrivDKr
	 Zg46HsChBuiz4Qb2l7Fo0DRdpdxvO+lwtKf0pG9mvWGgbkPx/K3KllkOcm6vl36OAu
	 piOUg/cMOwh3PAZQppfrKVQE9v7MmjJ2wO5DxxfAQdB7BfA1Z3Q1pT8C/LU8OcgUSA
	 2ynWZ/KEqf8Sw==
Message-ID: <sashiko-outbox-260592@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read
 and write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-nowait-tty-v2-3-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-3-7a3d24c4a141@kernel.dk>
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
Date: Thu, 10 Dec 2026 08:57:44 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] tty: n_tty_read() breaks VMIN > 1, VTIME > 0 reads under
  IOCB_NOWAIT
- [Medium] tty: n_tty_read() post-unlock wakeup misses pktstatus and
  hangup events
- [Medium] tty: unconditional read_wait wakeup in n_tty_read() causes
  wakeup storms
- [Medium] tty: n_tty_poll() ignores atomic_read_lock, spinning
  contended io_uring reads
- [Medium] tty: missing smp_mb() before waitqueue_active() in
  n_tty_read()
- [Medium] tty: missing read/write_wait wakeups in tty_ldisc_unlock()
  after -EAGAIN
--

commit 6c20e70c50d17596cadaf3796c20bfa76f652fb4
Author: Jens Axboe <axboe@kernel.dk>

tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write

This commit extends tty_io_nonblock() to cover IOCB_NOWAIT, makes
nonblocking reads and writes trylock ldisc_sem and atomic_read_lock,
holds back blocking IOCB_NOWAIT reads until VMIN bytes are ready, and
wakes read_wait when atomic_read_lock is released with input left.

> diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
> index 4cb73c587df25..5e9f2a8cf89d7 100644
> --- a/drivers/tty/n_tty.c
> +++ b/drivers/tty/n_tty.c

[ ... ]

> @@ -2173,7 +2188,7 @@ static ssize_t n_tty_read(struct tty_struct *tty, s=
truct kiocb *iocb,
>  	/*
>  	 *	Internal serialization of reads.
>  	 */
> -	if (iocb->ki_filp->f_flags & O_NONBLOCK) {
> +	if (tty_io_nonblock(tty, iocb)) {
>  		if (!mutex_trylock(&ldata->atomic_read_lock))
>  			return -EAGAIN;
>  	} else {

[Severity: Medium]
Does returning -EAGAIN here cause contended io_uring reads to spin when
n_tty_poll() does not check atomic_read_lock?

When a reader sleeps while holding ldata->atomic_read_lock (for example on a
page fault in copy_to_iter()) with unread data still buffered, a concurrent
io_uring IORING_OP_READ gets -EAGAIN and arms poll.  Unlike the write side,
which checks !tty_is_writelocked(tty) before setting EPOLLOUT, n_tty_poll()
still reports EPOLLIN | EPOLLRDNORM while atomic_read_lock is held.

__io_arm_poll_handler() then sees immediate readiness, removes the wait ent=
ry
instead of sleeping on tty->read_wait, and retries via task_work until
APOLL_MAX_RETRY (128) is exhausted and the request falls back to io-wq.
Should n_tty_poll() gate EPOLLIN on !mutex_is_locked(&ldata->atomic_read_lo=
ck)?

> @@ -2196,6 +2211,17 @@ static ssize_t n_tty_read(struct tty_struct *tty, =
struct kiocb *iocb,
>  	}
> =20
>  	packet =3D tty->ctrl.packet;
> +
> +	/*
> +	 * IOCB_NOWAIT on a blocking file is an attempt at a blocking read.
> +	 * Unlike O_NONBLOCK, it can't return less than VMIN when there's no
> +	 * timer. Don't start on the input before all of it is there, which is
> +	 * when n_tty_poll() reports it too.
> +	 */
> +	if ((iocb->ki_flags & IOCB_NOWAIT) &&
> +	    !(iocb->ki_filp->f_flags & O_NONBLOCK) && minimum > 1 && !time)
> +		want =3D min_t(size_t, minimum, count - packet);
> +
>  	old_tail =3D ldata->read_tail;

[Severity: Medium]
Does gating want on !time break blocking non-canonical reads with VMIN > 1
and VTIME > 0 under IOCB_NOWAIT?

When VMIN > 1 and VTIME > 0, want stays 1 and input_available_p(tty, 1)
reports EPOLLIN as soon as a single byte is buffered.  An io_uring
IORING_OP_READ on a blocking tty enters n_tty_read() with IOCB_NOWAIT, copi=
es
the 1..VMIN-1 available bytes into kbuf, sets timeout =3D time, and loops. =
 On
the next iteration, n_tty_wait_for_input() sees tty_io_nonblock(tty, iocb) =
is
true and returns -EAGAIN immediately instead of waiting for VTIME.

Because copied is non-zero, n_tty_read() returns that partial count and
io_uring completes the blocking read immediately with fewer than VMIN bytes
and no VTIME expiry.

[ ... ]

> @@ -2305,6 +2340,14 @@ static ssize_t n_tty_read(struct tty_struct *tty, =
struct kiocb *iocb,
>  	remove_wait_queue(&tty->read_wait, &wait);
>  	mutex_unlock(&ldata->atomic_read_lock);
> =20
> +	/*
> +	 * A nonblocking reader that didn't get atomic_read_lock isn't told
> +	 * about input that was already there. Let it know if some is left.
> +	 */
> +	if (waitqueue_active(&tty->read_wait) && input_available_p(tty, 1))
> +		wake_up_interruptible_poll(&tty->read_wait,
> +					   EPOLLIN | EPOLLRDNORM);
> +
>  	if (kb !=3D kbuf) {
>  		size_t n =3D kb - kbuf, c;

[Severity: Medium]
Is a memory barrier missing between mutex_unlock(&ldata->atomic_read_lock)
and waitqueue_active(&tty->read_wait)?

On the uncontended fast path, mutex_unlock() uses
atomic_long_try_cmpxchg_release(), which only provides release ordering.  On
weakly ordered architectures like arm64, the plain load in waitqueue_active=
()
can be reordered ahead of clearing atomic_read_lock.owner:

CPU0                              CPU1
n_tty_read()
  remove_wait_queue(&read_wait)
  waitqueue_active(&read_wait)
    (reordered before unlock,
     sees empty list)
                                  n_tty_poll()
                                    poll_wait(..., &read_wait)
                                  n_tty_read()
                                    mutex_trylock(&atomic_read_lock)
                                      -> -EAGAIN
  mutex_unlock(&atomic_read_lock)
                                  sleeps on read_wait <-- lost wakeup

A concurrent EPOLLET or io_uring multishot reader can miss the wakeup and
hang indefinitely with unread data still buffered.  Using
wq_has_sleeper(&tty->read_wait) would provide the needed smp_mb().

[Severity: Medium]
Does this post-unlock wakeup miss pending packet-mode status changes and
hangup events?

In packet mode, n_tty_read() breaks out without consuming
tty->link->ctrl.pktstatus once normal data has been copied.  If another
EPOLLET reader woke on that pktstatus change or on TTY_OTHER_CLOSED, failed
mutex_trylock(&ldata->atomic_read_lock) with -EAGAIN, and went back to
epoll_wait(), checking only input_available_p(tty, 1) skips the wakeup when
the read buffer is empty.

Even when regular data remains, waking only EPOLLIN | EPOLLRDNORM omits
EPOLLPRI and EPOLLHUP, so a contended waiter monitoring packet status or
hangup can stall indefinitely.

[Severity: Medium]
Can this unconditional wake_up_interruptible_poll() cause spurious wakeups =
on
every partial read even without lock contention?

Any epoll or io_uring multishot poll watcher keeps an entry linked on
tty->read_wait, so waitqueue_active(&tty->read_wait) is always true.  On ea=
ch
partial read while data remains, ep_poll_callback() re-links an EPOLLET item
onto ep->rdllist and wakes ep->wq, and io_poll_wake() queues task_work.

Once userspace drains the buffer to -EAGAIN, the next epoll_wait() runs a
spurious n_tty_poll() that synchronously calls tty_buffer_flush_work(), and
io_uring multishot poll produces duplicate EPOLLIN CQEs on every partial re=
ad.

> diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
> index 68786aad537e7..76ecc1a441770 100644
> --- a/drivers/tty/tty_io.c
> +++ b/drivers/tty/tty_io.c
> @@ -823,6 +823,33 @@ static void tty_update_time(struct tty_struct *tty, =
bool mtime)
>  	}
>  }
> =20
> +/*
> + * Get the ldisc for a read or write. Waits for an ldisc change to finis=
h,
> + * unless the I/O is O_NONBLOCK or IOCB_NOWAIT, then it fails with -EAGA=
IN.
> + * Returns NULL with @ret untouched if the tty is hung up.
> + *
> + * Not tty_io_nonblock(), a pending ldisc change is no reason to fail bl=
ocking
> + * I/O that doesn't hold the ldisc yet, and so isn't holding up the chan=
ge.
> + */
> +static struct tty_ldisc *tty_ldisc_ref_io(struct tty_struct *tty,
> +					  struct kiocb *iocb, ssize_t *ret)
> +{
> +	struct tty_ldisc *ld;
> +
> +	if (!(iocb->ki_filp->f_flags & O_NONBLOCK) &&
> +	    !(iocb->ki_flags & IOCB_NOWAIT))
> +		return tty_ldisc_ref_wait(tty);
> +
> +	if (!ldsem_down_read_trylock(&tty->ldisc_sem)) {
> +		*ret =3D -EAGAIN;
> +		return NULL;
> +	}
> +	ld =3D tty->ldisc;
> +	if (!ld)
> +		ldsem_up_read(&tty->ldisc_sem);
> +	return ld;
> +}

[Severity: Medium]
Does returning -EAGAIN on ldisc_sem contention need matching read_wait and
write_wait wakeups in tty_ldisc_unlock()?

tty_ldisc_lock() wakes tty->read_wait and tty->write_wait before calling
__tty_ldisc_lock(), while tty_ldisc_unlock() releases tty->ldisc_sem without
waking either waitqueue:

CPU0 (EPOLLET reader)             CPU1 (TIOCSETD)
                                  tty_ldisc_lock()
                                    set_bit(TTY_LDISC_CHANGING)
                                    wake_up_interruptible_all(&read_wait)
epoll_wait() -> tty_poll()
  tty_ldisc_ref_wait() succeeds
  n_tty_poll() -> EPOLLIN
(EPOLLET unlinks from rdllist)
                                    __tty_ldisc_lock()
read(O_NONBLOCK)
  tty_ldisc_ref_io() -> -EAGAIN
epoll_wait() sleeps
                                  tty_set_ldisc() (no-op)
                                  tty_ldisc_unlock()
                                    __tty_ldisc_unlock() <-- no wakeup

When data is already buffered in n_tty (or write room is available),
tty_buffer_restart_work() sees an empty flip buffer and exits without a
wakeup, leaving an EPOLLET reader/writer or io_uring multishot read stalled
indefinitely.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-tty=
-v2-0-7a3d24c4a141@kernel.dk?part=3D3
