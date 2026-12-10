Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893064;
	b=C9jDx4unp9qHDJ7fz/pYEfS+w1Zl7IbG4ESQnBhAf6pVFvs4W1AaFlrorzP91cSZ0gl9
	 dvVhZMfc3wdViz+oqGuDd81oUAsKm2h05pc+BvQNcsEZ5caJmHQDviaAUBHa4h9Zy4n6v
	 UvU5AKt0GJljXWytV97zGvpbeDxCiRUwisp8APVpAU6gAtIz18K/jmbZwUDkF6RiDD/CE
	 2+CT2jdH7cS/+l6dZ1tyHJnkkI803vXaQIRKk25FEv+SYUAIGzukopv8GT4fubYPfdIQN
	 INb4navCA7ASxwDRceySdrvL4H5DL/NCrMAy4afSoGwuQwf/Ddwbytc2j7erw04jdhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ePIpKbm7WQqm5LeiFaRjTQ/0+tzV9vthZTDA0Bq6DEU=;
	b=e+UWkneOuGz5jtzjvmZQ0CkeN0Q4rTBjd4UGAo8MG40e3vUjdyA2769KfXD89X+AZMIP
	 dtpXuYu02P+ZQI8vB821oFukmVjLrIuIUCqZA7g1itTE5tV5FUDYmPrRNw48m6kOAedAZ
	 V1s2kCON64teaCKZRGoj6U9WfbmdDv0tImx04ysBoSLF2JRLqChgcT3sDMPRabVfie0DY
	 z+8qE0jfqYYqdZodxW0+d0Bsl+Lt7shuhAiZe45hmdegS0QlBlL+u0HOcLUoOlURGLpYL
	 gPjvIm5Zw9dlf+5xo3BfreAUqX+HNIq176IMnGRp5Qn0Q1fo+9MZu3TOoE3MPONS9CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpqnjtSY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85DB606A31A;
	Thu, 10 Dec 2026 08:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UpqnjtSY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 624521F0092B;
	Thu, 10 Dec 2026 08:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893064;
	bh=ePIpKbm7WQqm5LeiFaRjTQ/0+tzV9vthZTDA0Bq6DEU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UpqnjtSY0YSpVK9HGedagbNOPrbFkk9+utwHA9+puVkQRmHixfR7XAKXAwlv18uP7
	 BQWe3A7aFGg005eJ6z9dM8RMn2Z7LZFYuaKjwqDN7jJ3D7DMbCepeGDaiIyvMMsY0J
	 AVPIflJYvR0Yg/uQbSX6GyEl3+6WOdq5V1D+z0dWPvbv25BhJ3OvspHUTFRkj0yhWI
	 zMOoAaRsalmClxXI7vUrBVDHXwbnitQW+MQNtsT6+9KJfVhjfuxIggjPyOnQcPc0qC
	 10ubJE5NCoPbmr6fN1xItcJQpSNupu4MAVbVo6PlYxJo851nU4JtBlDGakei3LCLeX
	 nY03ZSS/+12dQ==
Message-ID: <sashiko-outbox-260591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] tty: turn the line discipline read op into a
 read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-nowait-tty-v2-2-7a3d24c4a141@kernel.dk>
References: <20261209-nowait-tty-v2-0-7a3d24c4a141@kernel.dk>
 <20261209-nowait-tty-v2-2-7a3d24c4a141@kernel.dk>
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
Date: Thu, 10 Dec 2026 08:57:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] tty: stale old_tail in n_tty_read() can skip worker kick and
  unthrottle
- [Medium] tty: n_tty: duplicate n_tty_check_unthrottle() call in
  n_tty_read()
- [Medium] tty: n_tty_read() cycles termios_rwsem every 64 bytes on
  multi-chunk reads
- [Medium] tty: n_tty_read() stays on read_wait across intermediate
  copy_to_iter()
--

commit 412d64e113445badd80803fe09dd649424f6040c
Author: Jens Axboe <axboe@kernel.dk>

tty: turn the line discipline read op into a read_iter

This commit converts struct tty_ldisc_ops::read() to take a struct
iov_iter directly, removing the 64-byte bounce loop and cookie
continuation from tty_read() and moving the bounce buffer into
n_tty_read().

> diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
> index 0279ad5f0db9a..4cb73c587df25 100644
> --- a/drivers/tty/n_tty.c
> +++ b/drivers/tty/n_tty.c

[ ... ]

> @@ -2232,11 +2199,34 @@ static ssize_t n_tty_read(struct tty_struct *tty,=
 struct kiocb *iocb, u8 *kbuf,
>  	old_tail =3D ldata->read_tail;
> =20
>  	add_wait_queue(&tty->read_wait, &wait);
> -	while (nr) {
> +	for (;;) {
> +		if (!nr) {
> +			size_t n =3D kb - kbuf, c;
> +
> +			if (copied + n =3D=3D count)
> +				break;
> +
> +			/*
> +			 * The kernel buffer is full but the read isn't, hand
> +			 * it over first. atomic_read_lock stays held, so the
> +			 * read still returns contiguous data.
> +			 */
> +			up_read(&tty->termios_rwsem);
> +			c =3D copy_to_iter(kbuf, n, to);
> +			down_read(&tty->termios_rwsem);

[Severity: Medium]
Won't dropping and reacquiring tty->termios_rwsem every 64 bytes cause
significant lock churn on streaming reads?

Previously n_tty_continue_cookie() held termios_rwsem until the read
finished, doing one down_read()/up_read() pair per read.  With kbuf[64],
a 4KB read does 64 pairs (128 atomic RMWs), bouncing termios_rwsem
against concurrent n_tty_receive_buf_common() and n_tty_write() callers.

Using a larger bounce buffer (for example in struct n_tty_data, which is
already serialized here by ldata->atomic_read_lock) would keep
copy_to_iter() outside termios_rwsem without the per-64-byte churn.

[ ... ]

> @@ -2263,26 +2260,36 @@ static ssize_t n_tty_read(struct tty_struct *tty,=
 struct kiocb *iocb, u8 *kbuf,
>  		}
> =20
>  		if (ldata->icanon && !L_EXTPROC(tty)) {
> -			if (canon_copy_from_read_buf(tty, &kb, &nr))
> -				goto more_to_be_read;
> +			if (canon_copy_from_read_buf(tty, &kb, &nr)) {
> +				/*
> +				 * The read filled up mid-line. If the line
> +				 * was pushed with EOF, eat it here so the next
> +				 * read doesn't return 0.
> +				 */
> +				if (copied + (kb - kbuf) =3D=3D count)
> +					canon_skip_eof(ldata);
> +				continue;
> +			}
>  		} else {
>  			/* Deal with packet mode. */
> -			if (packet && kb =3D=3D kbuf) {
> +			if (packet && !copied && kb =3D=3D kbuf) {
>  				*kb++ =3D TIOCPKT_DATA;
>  				nr--;
>  			}
> =20
> -			if (copy_from_read_buf(tty, &kb, &nr) && kb - kbuf >=3D minimum)
> -				goto more_to_be_read;
> +			if (copy_from_read_buf(tty, &kb, &nr) &&
> +			    copied + (kb - kbuf) >=3D minimum)
> +				continue;
>  		}
> =20
>  		n_tty_check_unthrottle(tty);
> =20
> -		if (kb - kbuf >=3D minimum)
> +		if (copied + (kb - kbuf) >=3D minimum)
>  			break;
>  		if (time)
>  			timeout =3D time;
>  	}
> +
>  	if (old_tail !=3D ldata->read_tail) {
>  		/*
>  		 * Make sure no_room is not read in n_tty_kick_worker()
> @@ -2290,28 +2297,29 @@ static ssize_t n_tty_read(struct tty_struct *tty,=
 struct kiocb *iocb, u8 *kbuf,
>  		 */
>  		smp_mb();
>  		n_tty_kick_worker(tty);
> +		/* the loop is left without this if the read filled up */
> +		n_tty_check_unthrottle(tty);
>  	}

[Severity: Medium]
Does every normal read completion now call n_tty_check_unthrottle() twice
back-to-back?

When the loop exits via the minimum check, n_tty_check_unthrottle() has
just run and then runs again inside "if (old_tail !=3D ldata->read_tail)".
On PTYs this doubles wake_up_interruptible_poll() spinlock traffic, and
on serial TTYs it doubles tty->throttle_mutex lock/unlock cycles.

For non-canonical reads with VMIN > 64, it also runs on every 64-byte
chunk before minimum is reached.  Moving the in-loop
n_tty_check_unthrottle() below the minimum break avoids the duplicate
call on exit while still unthrottling before waiting for more data.

[Severity: High]
Can a concurrent input flush make old_tail =3D=3D ldata->read_tail and skip
n_tty_kick_worker() and n_tty_check_unthrottle()?

old_tail is snapshotted once before the loop, while termios_rwsem is now
dropped around intermediate copy_to_iter() calls (as well as while
waiting).  reset_buffer_flags() from TCIFLUSH, TCSETSF, or isig() resets
ldata->read_tail to 0 under exclusive termios_rwsem:

CPU0 (n_tty_read, count=3D4096)     CPU1 (flush + producer)
old_tail =3D ldata->read_tail (4033)
copies 64B, continue (no unthrottle)
up_read(&tty->termios_rwsem)
copy_to_iter()
                                  TCIFLUSH -> reset_buffer_flags()
                                    ldata->read_tail =3D 0
                                  producer refills read_buf (4095B)
                                    ldata->no_room =3D true
                                    n_tty_check_throttle(tty)
down_read(&tty->termios_rwsem)
copies 4032B + canon_skip_eof()
  ldata->read_tail =3D=3D 4033
copied + n =3D=3D count -> break
old_tail !=3D ldata->read_tail      <-- false (4033 =3D=3D 4033), skips kick
                                      and unthrottle

This leaves ldata->no_room set with unread bytes stranded in
tty->port->buf (blocking subsequent canonical reads) and leaves
TTY_THROTTLED set.  The same happens when old_tail =3D=3D 0 and a concurrent
TCSETSF or isig() resets read_tail to 0, leaving a PTY peer unwoken.

Tracking whether this read consumed data with a boolean instead of
comparing against old_tail avoids the stale snapshot.

>  	up_read(&tty->termios_rwsem);
> =20
>  	remove_wait_queue(&tty->read_wait, &wait);
>  	mutex_unlock(&ldata->atomic_read_lock);
> =20
> -	if (kb - kbuf)
> -		retval =3D kb - kbuf;
> +	if (kb !=3D kbuf) {
> +		size_t n =3D kb - kbuf, c;
> =20
> -	return retval;
> -more_to_be_read:
> -	/*
> -	 * There is more to be had and we have nothing more to wait for, so
> -	 * let's mark us for retries.
> -	 *
> -	 * NOTE! We return here with both the termios_sem and atomic_read_lock
> -	 * still held, the retries will release them when done.
> -	 */
> -	remove_wait_queue(&tty->read_wait, &wait);

[Severity: Medium]
Should wait stay queued on tty->read_wait across intermediate
copy_to_iter() calls?

Previously remove_wait_queue() ran before copy_to_iter() and before
continuation chunks in n_tty_continue_cookie().  Now wait stays queued
until the loop exits, so concurrent input in __receive_buf() calls
woken_wake_function() while copy_to_iter() is running.

If copy_to_iter() sleeps in an interruptible page fault (such as
handle_userfault() or a FUSE read), a TTY wakeup prematurely wakes the
task; handle_userfault() then returns VM_FAULT_RETRY and emits duplicate
UFFD_EVENT_PAGEFAULT events on every incoming batch.

Even without faults, every concurrent producer batch dirties wait.flags
and takes p->pi_lock in try_to_wake_up() across CPUs while the reader is
actively draining data.

Adding wait to tty->read_wait only when actually waiting in
n_tty_wait_for_input() would avoid both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-tty=
-v2-0-7a3d24c4a141@kernel.dk?part=3D2
