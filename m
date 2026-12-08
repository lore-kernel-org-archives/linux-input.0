Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709809;
	b=dIaMhBxsm/tup6fA1yxhuvlSFrZsOgVYmLZHeGUI5PMRI2m62PIiYzzkEJ7SQwNN/4BR
	 cFLCX7IDGoYLyDOz3BqLTOwgIhhdXWDHJpzPBdkmGDXe5zpB6c9DNmshvbH0dLL2aucL5
	 odPIpfe1nHU+7dBjhde+IHAEq5IjwT9l/LLHd0zc4YWh+wnzeXkWrMV7ol9e/JzZmtnto
	 azefNVRlTWex8wiJDWPhMhBfgvSXT+FIG8NOBIehdOtXRHrEgv403Zm2I4GcjXrL5Alxy
	 YreIw71xRbwt3G9s2roLfjwGBqQVZ248+Zs6yQJ7LXevDX6QEN17gr95Q6ElcyoSWTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709809;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iw+0RPp88vPG9YWpeWFgOCs1K4js9ftFZ9TBN17mpRo=;
	b=iBfATSZ7LjqXhGXmfvTiZRVtyZCyg8Pu6ee78bHuni8YaoDMT4BqlnRkDYVBU9UDafIX
	 MBAdn2FXgmrUTA69eQM4wpufxZ+BTj09rc58wb5gvRd3kRoWsuE5yoH2CGzjkvTizCvYv
	 xKXvrfVbBQjsxlhjWEQguFBk/vWLO92V2dEn3p1PHWcFdaSZCTTmPxasmH4T7h0SPNNJW
	 SYZyF89tCOz1xH4HbFGs0BEfV6DMpGxyWjKVpFFnzySIdJUkUQhRfY1g+QfB16fV57KSc
	 J1vN5biufOUrtBp6SsopZVylOT7msBHk3GJAmr1QI38BfAWuotWFm+MH4P9QEUQY80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG5JGfkb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9322A606A31D;
	Tue,  8 Dec 2026 06:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG5JGfkb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135CA1F0092B;
	Tue,  8 Dec 2026 06:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709809;
	bh=Iw+0RPp88vPG9YWpeWFgOCs1K4js9ftFZ9TBN17mpRo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NG5JGfkbNSXLBPEaYB6CU84CCt7vYsqf2pVDQj4qQYgexd7DM1RYKvitaYe0Fqx8/
	 TYFGA7AyomorWLQPPVyobKPM+MkT5hGoVTtpnXg6Y/ZevmX1gK9MPbLbVH77tSFbFY
	 MYx9MmajLHWz4bg+n4p5Sj+OMyB9XxloD6cuUsby6N1woqE1jiGsD5d0pfWdXShF6m
	 1LW61UnstRrPf1h5TKJc8rLDJALZmCt9lWXrK8GBNjXPeQs3uP4/bFYHArvpoahY1q
	 i538IeOhDytVxPaG2XTNM72C8fogZBDxH+DBbJTKN1W5wFTE2bXxDAAe1eVW2wc3GZ
	 qtn/ZKfeIB0UQ==
Message-ID: <sashiko-outbox-255840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] tty: turn the line discipline read op into a
 read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-nowait-tty-v1-2-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-2-ecbf614149f9@kernel.dk>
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
Date: Tue, 08 Dec 2026 06:03:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] tty: n_tty: n_tty_read() skips n_tty_check_unthrottle() on
  full/early exits
- [Medium] tty: n_tty: n_tty_read() can block after flush during
  unlocked copy_to_iter()
- [Medium] tty: per-64-byte termios_rwsem churn and read_wait queuing in
  n_tty_read()
--

commit 91151f1516b794a8d8790808a45e5b311f301176
Author: Jens Axboe <axboe@kernel.dk>

tty: turn the line discipline read op into a read_iter

This commit replaces the tty_ldisc_ops read() kernel-buffer and cookie
continuation interface with an iov_iter-based read op, moving the 64-byte
bounce loop into n_tty_read() and letting n_hdlc_tty_read() copy frames
directly into the iterator.

> diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
> index 0279ad5f0db9a..dadce16e16b53 100644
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
> +			copied +=3D c;
> +			kb =3D kbuf;
> +			if (c !=3D n) {
> +				retval =3D -EFAULT;
> +				break;
> +			}
> +			nr =3D min(count - copied, sizeof(kbuf));
> +		}

[Severity: Medium]
Can a concurrent buffer flush during this unlocked copy_to_iter() cause
n_tty_read() to block indefinitely after already copying data to userspace?

Once 64 bytes have been copied to kbuf and handed off to copy_to_iter()
with tty->termios_rwsem dropped, n_tty_flush_buffer() or isig() (which only
take exclusive termios_rwsem, not atomic_read_lock) can clear
ldata->read_buf:

CPU0                                CPU1
n_tty_read()
  down_read(&tty->termios_rwsem)
  copy_from_read_buf() /* 64B */
  up_read(&tty->termios_rwsem)
  copy_to_iter(kbuf, 64, to)
                                    n_tty_flush_buffer()
                                      down_write(&tty->termios_rwsem)
                                      reset_buffer_flags(ldata)
                                      up_write(&tty->termios_rwsem)
  down_read(&tty->termios_rwsem)
  copied +=3D 64
  !input_available_p(tty, 0)
  n_tty_wait_for_input()            <-- blocks despite copied >=3D minimum

Because the !input_available_p() path does not check whether copied already
satisfies minimum (or copied > 0 in canonical mode), the reader sleeps in
n_tty_wait_for_input() while holding atomic_read_lock and ldisc_sem instead
of returning the bytes already copied.

In canonical mode, if another line arrives later, it is silently
concatenated onto the prefix of the flushed line.

[Severity: Medium]
Does this loop introduce a performance regression on streaming reads larger
than 64 bytes by churning tty->termios_rwsem every 64 bytes and keeping
wait queued on tty->read_wait?

Previously, n_tty_continue_cookie() drained all remaining chunks under a
single termios_rwsem acquisition after removing wait from tty->read_wait.
Now a 4KB read performs 64 down_read()/up_read() pairs on termios_rwsem,
bouncing its cacheline against concurrent n_tty_receive_buf_common() and
n_tty_write() readers.

Keeping wait on tty->read_wait across the entire copy loop also causes
concurrent producer wakeups in n_tty_receive_buf_common() to invoke
woken_wake_function() and try_to_wake_up() while the consumer is actively
draining buffered data.

Using a larger copy chunk or a copy_to_iter_nofault() fast path, and
deferring add_wait_queue() until actually waiting, would avoid both
regressions.

[ ... ]

> @@ -2263,26 +2253,36 @@ static ssize_t n_tty_read(struct tty_struct *tty,=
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

[Severity: High]
Will these continue paths bypass n_tty_check_unthrottle(tty) when the read
finishes on the next iteration?

When canon_copy_from_read_buf() returns true (including after
canon_skip_eof() consumes a trailing EOF) or copy_from_read_buf() returns
true with copied + (kb - kbuf) >=3D minimum, continue skips
n_tty_check_unthrottle(tty).

If the next iteration then breaks out because copied + n =3D=3D count,
copy_to_iter() faults, or a PTY packet status change arrives, the post-loop
cleanup only calls n_tty_kick_worker(tty) and never calls
n_tty_check_unthrottle(tty), unlike the removed n_tty_continue_cookie().

As a result, a read that fills its buffer while draining
chars_in_buffer(tty) to TTY_THRESHOLD_UNTHROTTLE or below can leave a
serial TTY permanently throttled or a blocked PTY writer never woken via
tty_wakeup(tty->link).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-tty=
-v1-0-ecbf614149f9@kernel.dk?part=3D2
