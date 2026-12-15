Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316531;
	b=w9ub3tG4r22J0PdrfJ3Rcz2mwprqlQWU1EFFA5rw3pLIph2x+JLWAjZytKhi66GIsizb
	 9ulFXiCGiJTpOTq2Tbiv6E46f82KuC6/phXFOoZjmBZTAaCYAbkO8DMy+ybHfvw6HthWk
	 L6/sm5DjIOTpr6qEYyTIJyKrW4NkkC4JiDMt8swzFTeJ6zxMkwubGmbXfW7yplXgGrAF5
	 dWrCJ/ksX5RfgZObF2K5aXqw7n6uyCnIawSsMp0+VTseXbtRBUjP9/WW9D3dpW9yxxyku
	 3nDhqfGPGspK+4IQmkr2TI5p5e0sJReVPPNC75oLOKcUAlsxslKeK5zFLRHhW7vompw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y7XN+Pqrjn81JbPTDlI4WoiiZTiI2CE5jZXVNZifrrk=;
	b=5DHTzdcmT6JehFw+MrWAwEzGM1Y0MB09HGosjaHEkluzrQm/5kS33cfD9FVnMGElQRjM
	 6IZ0P8wTZYArSdaOABTurP/T08vNx8BhuztCJs/3rynOsS1KHGjxd+YrrzWWp8g9rRsEg
	 OGnzaWy6mDt+pea4rp0M7CmLpSBWGhBJ39ZQkq2ACW9+c6K8H4ZR2nIyNCmPm2ntt9VWN
	 U9r83AGXgjPuQ0NDfHL7K/E+Af7+LNB2iFAsrI6GqlZd7Q4iUr30Y5AZe/KiNdZjNLLEu
	 Aqbs8yzEvDuGr3s6bE7e8sEOZTdpbtuOWWthwa7Xjzv1PRx5AaoMU84Vhq97gbXWiGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8PGGEV7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66FC3606A326;
	Tue, 15 Dec 2026 06:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V8PGGEV7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57C11F00936;
	Tue, 15 Dec 2026 06:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316531;
	bh=y7XN+Pqrjn81JbPTDlI4WoiiZTiI2CE5jZXVNZifrrk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V8PGGEV7/KbMvXu4mFzVlrUbO3hgSp99/BNnTsgQiGGJZMmvkTkd1Wr7L69kWnkVe
	 HZ4xfbPnzMhPH34MoQaHr+6y+nA2Ru7JKbdJsfV0DvsAYtzENJW8hZUSbNGfQxSOvD
	 CHMPSOFtZP4YLsQH1Wdryr37EdeWL+iSeTdvFtY8hP3I1MgibEHwiqz2DZVmp8XYv4
	 zH8v3BkC711wYx+pquTMp9wi9m6JjJpKV3QfWL0VOmFUKNGl3dNey5Quf5xJVooS0h
	 5gugWHsZRx0ZAONdiHECmsRooN+3skLAyygagF9FWYtzjZ8R5APP0p8hTOooFBjolt
	 SrP3U/UYK0sxA==
Message-ID: <sashiko-outbox-270063@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read
 and write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261214-nowait-tty-v3-3-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <20261214-nowait-tty-v3-3-cdb54db6d94f@kernel.dk>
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
Date: Tue, 15 Dec 2026 06:35:30 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] tty: n_tty: off-by-one packet want threshold and count=3D=3D0
  underflow
- [Medium] tty: n_tty: VMIN>1, VTIME>0 IOCB_NOWAIT stalls multishot and
  spins single-shot
- [Medium] tty: n_tty: key=3DNULL wake_up_interruptible() starves
  EPOLLEXCLUSIVE readers
- [Medium] tty: tty_poll() still blocks in tty_ldisc_ref_wait() on ldisc
  changes
- [Medium] tty: wake_up_interruptible() in tty_ldisc_unlock() starves
  EPOLLEXCLUSIVE
- [Medium] tty: tty_ldisc_lock() timeout omits read_wait and write_wait
  wakeups
- [Medium] tty: unkeyed read_wait wakeup in n_tty_read() thrashes
  io_uring writes
--

commit 6ae6021ee41dcd87070bf9d4e6fb2dc2d42353a9
Author: Jens Axboe <axboe@kernel.dk>

tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write

This commit makes tty_io_nonblock() honor IOCB_NOWAIT, converts ldisc
acquisition and read/write locking to fail with -EAGAIN instead of waiting
for nonblocking I/O, and adjusts n_tty_read() and serport_ldisc_read() to
handle IOCB_NOWAIT accordingly.

> diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
> index e4b43a555fba5..9873b8402b3b6 100644
> --- a/drivers/tty/n_tty.c
> +++ b/drivers/tty/n_tty.c

[ ... ]

> @@ -2197,6 +2222,18 @@ static ssize_t n_tty_read(struct tty_struct *tty, =
struct kiocb *iocb,
>  	}
> =20
>  	packet =3D tty->ctrl.packet;
> +
> +	/*
> +	 * IOCB_NOWAIT on a blocking file is an attempt at a blocking read.
> +	 * Unlike O_NONBLOCK, it can't return less than VMIN, and it can't wait
> +	 * for the inter-byte timer either. Don't start on the input before
> +	 * all of it is there. Without a timer, that's when n_tty_poll()
> +	 * reports it too.
> +	 */
> +	if ((iocb->ki_flags & IOCB_NOWAIT) &&
> +	    !(iocb->ki_filp->f_flags & O_NONBLOCK) && minimum > 1)
> +		want =3D min_t(size_t, minimum, count - packet);

[Severity: Medium]
Should packet be subtracted from min_t(size_t, minimum, count) rather than
from count?

In packet mode, n_tty_read() prepends TIOCPKT_DATA to kbuf and counts it
toward the >=3D minimum check.  When count > minimum, computing count - pac=
ket
leaves want equal to minimum instead of minimum - 1, so n_tty_read_ready()
returns spurious -EAGAIN with minimum - 1 data bytes buffered even though a
blocking read would complete immediately.

When packet is true and count =3D=3D 0 (for example via a zero-length
IORING_OP_READ), count - packet also underflows size_t to SIZE_MAX.
Guarding with count > packet and using min_t(size_t, minimum, count) - pack=
et
fixes both cases.

[Severity: Medium]
Does setting want > 1 when TIME_CHAR(tty) > 0 mismatch n_tty_poll() and
stall or spin io_uring reads?

When VMIN > 1 and VTIME > 0, input_available_p(tty, 1) uses amt =3D 1, so
n_tty_poll() reports EPOLLIN as soon as a single byte is buffered.  With
1 to want - 1 bytes buffered, n_tty_read() returns -EAGAIN instead.

For IORING_OP_READ_MULTISHOT, io_read_mshot() maps -EAGAIN to IOU_RETRY
without falling back to io-wq or starting the VTIME timer, leaving the
multishot read stalled indefinitely.  Single-shot IORING_OP_READ instead
spins through all 128 APOLL_MAX_RETRY retries (flushing
tty_buffer_flush_work() each time) before falling back to io-wq, and
userspace poll() plus RWF_NOWAIT loops spin.

[ ... ]

> @@ -2313,6 +2359,13 @@ static ssize_t n_tty_read(struct tty_struct *tty, =
struct kiocb *iocb,
> =20
>  	mutex_unlock(&ldata->atomic_read_lock);
> =20
> +	/*
> +	 * A nonblocking reader that didn't get atomic_read_lock isn't told
> +	 * about what was already there. Let it know if something is left.
> +	 */
> +	if (wq_has_sleeper(&tty->read_wait) && n_tty_read_pending(tty))
> +		wake_up_interruptible(&tty->read_wait);

[Severity: Medium]
Can passing key=3DNULL via wake_up_interruptible() starve EPOLLEXCLUSIVE
readers?

n_tty_poll() adds every watcher to both tty->read_wait and tty->write_wait
regardless of the requested events.  Because wake_up_interruptible() passes
nr_exclusive=3D1 and key=3DNULL (pollflags=3D0), ep_poll_callback() and
io_poll_wake() bypass event filtering and return 1 for an
EPOLLEXCLUSIVE | EPOLLOUT watcher ahead of an EPOLLEXCLUSIVE | EPOLLIN
reader.

In __wake_up_common(), that sets poll_woken and skips all remaining
EPOLLEXCLUSIVE entries on tty->read_wait.  Returning the pending __poll_t
mask from n_tty_read_pending() and calling wake_up_interruptible_poll(),
matching tty_write_unlock(), lets EPOLLOUT-only watchers return 0.

[Severity: Medium]
Will this unkeyed wakeup on every partial read thrash blocked io_uring
writes on the same tty?

Because n_tty_poll() queues EPOLLOUT waiters onto tty->read_wait as well,
key=3DNULL bypasses the mask filter in io_poll_wake().  Every partial read
while input remains buffered wakes any blocked IORING_OP_WRITE, causing
io_poll_check_events() to return IOU_POLL_REISSUE, retry file_tty_write()
with -EAGAIN, and kfree()/kmalloc() apoll->double_poll.

After 127 partial reads, APOLL_MAX_RETRY is exhausted and io_queue_async()
permanently demotes the blocked write to an io-wq worker thread.  The same
unkeyed wakeup also spuriously wakes EPOLLOUT-only epoll watchers on every
partial read.  Passing the specific pending __poll_t mask via
wake_up_interruptible_poll() (or waking only on atomic_read_lock contention)
avoids this.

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
Does tty_poll() still block uninterruptibly in tty_ldisc_ref_wait() right
after tty_ldisc_ref_io() returns -EAGAIN?

When io_uring gets -EAGAIN from tty_ldisc_ref_io(), io_queue_async() calls
io_arm_poll_handler() -> vfs_poll() -> tty_poll() while holding
req->ctx->uring_lock.  Because tty_poll() unconditionally calls
tty_ldisc_ref_wait(), io_uring_enter() sleeps in TASK_UNINTERRUPTIBLE until
the ldisc change finishes (up to 5 * HZ in tty_set_ldisc()), stalling all
submissions and completions on the ring.

O_NONBLOCK callers that fall back to poll() or select() after -EAGAIN hit
the same uninterruptible wait.

[ ... ]

> diff --git a/drivers/tty/tty_ldisc.c b/drivers/tty/tty_ldisc.c
> index 27fe8236f6623..a2fd1afc91c72 100644
> --- a/drivers/tty/tty_ldisc.c
> +++ b/drivers/tty/tty_ldisc.c
> @@ -323,6 +323,9 @@ void tty_ldisc_unlock(struct tty_struct *tty)
>  	/* Can be cleared here - ldisc_unlock will wake up writers firstly */
>  	clear_bit(TTY_LDISC_CHANGING, &tty->flags);
>  	__tty_ldisc_unlock(tty);
> +	/* nonblocking I/O gets -EAGAIN while this is held, have it retry */
> +	wake_up_interruptible(&tty->read_wait);
> +	wake_up_interruptible(&tty->write_wait);
>  }

[Severity: Medium]
Should tty_ldisc_unlock() use wake_up_interruptible_all() instead of
wake_up_interruptible()?

wake_up_interruptible() passes nr_exclusive=3D1 and key=3DNULL.  Because
n_tty_poll() registers every poller on both read_wait and write_wait, a
single EPOLLEXCLUSIVE waiter (even one watching the opposite I/O direction)
consumes poll_woken in __wake_up_common() and prevents any subsequent
EPOLLEXCLUSIVE waiter that received -EAGAIN from being woken.

Using wake_up_interruptible_all(), as tty_ldisc_lock() does, passes
nr_exclusive=3D0 and wakes all waiting pollers.

[Severity: Medium]
What wakes nonblocking callers that got -EAGAIN if tty_ldisc_lock() times
out?

While tty_ldisc_lock() waits in ldsem_down_write(), tty->ldisc_sem.count is
negative, so concurrent O_NONBLOCK and IOCB_NOWAIT calls to
tty_ldisc_ref_io() fail with -EAGAIN.  If __tty_ldisc_lock() times out and
returns -EBUSY, down_write_failed() only wakes tasks blocked inside ldsem,
and callers exit without calling tty_ldisc_unlock().

Any edge-triggered epoll waiter that received -EAGAIN during the timed-out
lock attempt is left stranded without a retry wakeup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-tty=
-v3-0-cdb54db6d94f@kernel.dk?part=3D3
