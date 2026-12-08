Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796709810;
	b=tHEX5y1SLsvVP7zIVhjMhIXkFzTgKxgORCix22pPZJbnXfjKFgqu0sD+FzVJJFvQrW36
	 4ZW73ObsQfkuU63AEYW4fKY3NzH8f5fVid9w8i7HswiViPzTsZv2WjZDHJbZSkx9O9Ot6
	 +YBFCtkKBSezzGIzyInE67uq7LMpdsRCZ7NVOj4pk16b6C+h0QugZ7pVEMmBIwS6/8Na6
	 MY3pWE0zXLgljIKTJyRxCwbGRKBL8CM7fbZ3a487G0HNsSRaKGeeftR6d8aHb8vjeKpi2
	 AiXMIeRn8m946rBfXCqniNjg+54NgLrPBo35Py1aJ9O5dBPlfw5yTj8L6PnBZG58AGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796709810;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kI8TW5nHSGefA/+5BhRmil8pca7dA22V7Ve2sHinBGE=;
	b=jC7UmIOporu6mTtDL3MoxRQaXEVhTO2sXHSGWfYcr5VcZhaDoh0dByUJZl1K4wWFGNpl
	 Q5+2as1cR+ehKmYk+BjYdEDS5op1+NyKhIPVsAR/8DmVbbpl6HBekn6NVa4YHryx+SGiR
	 1ebKDMxS/yjdYq7WMa1GNKb5dkXNkv5BMXTrjnxCfYqrNCdxIpMd+nm6vQru+C+R1Yc3a
	 AvoBc1c+0qMjgHMkIWC1nE5jDFl5DTMPs488MMvMHzmqKH53/7tf+bZNH9rJIM0a/1EHJ
	 UgxHWMw02bMRvMAGnP3MDC9fg50/JJrJDDThy4LhJ55m4tAmsBnhYf1mkXzh+irOL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy0RGQhJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A43606A333;
	Tue,  8 Dec 2026 06:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oy0RGQhJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8731F00A04;
	Tue,  8 Dec 2026 06:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796709809;
	bh=kI8TW5nHSGefA/+5BhRmil8pca7dA22V7Ve2sHinBGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oy0RGQhJPdZs/7r8FqeVNkxCPqqptXKGO5f8gNgnXsexo2JLglX3qirxOI6+R2T2D
	 CVELv+1pwECxDAnZEKFUYDcfXhZXw4VQhp+MSwWWE+r08Y1n5+5OR6sZpXOhpcvaT/
	 qMomn5JxmZ/z9dvSSCkgcfR0vFy11Kd+bQEAoqEMpZkmvJDtMQpLuPKAC69zT00UoO
	 iwhyGNr/h32ZZov2pU/co/YIB8bhFpPkx5/0TaMv46yWefQfvDVx/ifM3Lh99/JAdR
	 Eu/eauRkLl4jzm9EJTg9qAiFSZ0L9XoqxFHhM2CZRzGEjCPUvGJEhPylS8qK5nK/G2
	 LM79g5JG2XtuQ==
Message-ID: <sashiko-outbox-255841@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] tty: honor IOCB_NOWAIT like O_NONBLOCK on read and
 write
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-nowait-tty-v1-3-ecbf614149f9@kernel.dk>
References: <20261207-nowait-tty-v1-0-ecbf614149f9@kernel.dk>
 <20261207-nowait-tty-v1-3-ecbf614149f9@kernel.dk>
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
Date: Tue, 08 Dec 2026 06:03:29 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] tty: n_tty: n_tty_read() skips n_tty_check_unthrottle() on full
  reads
- [Medium] tty: n_tty: TOCTOU on TTY_OTHER_CLOSED drops pty data on
  IOCB_NOWAIT
- [Medium] tty: n_tty: skip_flush breaks VMIN=3D0 VTIME=3D0 reads with
  IOCB_NOWAIT
- [Medium] tty: n_tty: n_tty_read() blocks after partial copy on
  concurrent flush
--

commit a65ffa3f07c5a80e2e479949cca0981edfbfcf47
Author: Jens Axboe <axboe@kernel.dk>

tty: honor IOCB_NOWAIT like O_NONBLOCK on read and write

This commit extends tty_io_nonblock() to cover IOCB_NOWAIT, updates tty
read/write ldisc reference acquisition and locking to honor it, skips
flushing the flip buffer work on IOCB_NOWAIT reads in n_tty unless the
pty peer has closed, and returns -EAGAIN for IOCB_NOWAIT in serport.

> diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
> index dadce16e16b53..9dcb95946d285 100644
> --- a/drivers/tty/n_tty.c
> +++ b/drivers/tty/n_tty.c

[ ... ]

> @@ -2238,12 +2238,29 @@ static ssize_t n_tty_read(struct tty_struct *tty,=
 struct kiocb *iocb,
>  		}
> =20
>  		if (!input_available_p(tty, 0)) {
> -			up_read(&tty->termios_rwsem);
> -			tty_buffer_flush_work(tty->port);
> -			down_read(&tty->termios_rwsem);
> +			/*
> +			 * Push any pending input through first. IOCB_NOWAIT
> +			 * skips that and relies on the wakeup once the input
> +			 * is there. Once the other end of a pty has closed
> +			 * the read fails with -EIO instead, flush then too.
> +			 */
> +			bool skip_flush =3D (iocb->ki_flags & IOCB_NOWAIT) &&
> +				!test_bit(TTY_OTHER_CLOSED, &tty->flags);

[Severity: Medium]
Can skipping the flip-buffer flush here cause spurious 0-byte reads on
non-canonical VMIN=3D0, VTIME=3D0 ttys?

When !ldata->icanon with MIN_CHAR(tty) =3D=3D 0 and TIME_CHAR(tty) =3D=3D 0,
n_tty_read() initializes timeout to 0.  If input is still queued in
tty->port->buf awaiting flush_to_ldisc, skip_flush skips
tty_buffer_flush_work(tty->port), and n_tty_wait_for_input() returns 0
when *timeout is 0 before checking tty_io_nonblock().

Because n_tty_read() returns 0 instead of -EAGAIN, callers never wait for
the wakeup.  For io_uring, which already sets IOCB_NOWAIT on O_NONBLOCK
ttys via REQ_F_SUPPORT_NOWAIT, __io_read() completes with 0 bytes and
io_read_mshot() terminates instead of arming poll.  Requiring timeout to
be non-zero in skip_flush avoids this.

> +
> +			if (!skip_flush) {
> +				up_read(&tty->termios_rwsem);
> +				tty_buffer_flush_work(tty->port);
> +				down_read(&tty->termios_rwsem);
> +			}
>  			if (!input_available_p(tty, 0)) {
> -				int ret =3D n_tty_wait_for_input(tty, iocb, &wait,
> -							       &timeout);
> +				int ret;
> +
> +				/* the other end closed after the check above */
> +				if (skip_flush &&
> +				    test_bit(TTY_OTHER_CLOSED, &tty->flags))
> +					continue;
> +				ret =3D n_tty_wait_for_input(tty, iocb, &wait,
> +							   &timeout);
>  				if (ret <=3D 0) {
>  					retval =3D ret;
>  					break;

[Severity: Medium]
Can a race on TTY_OTHER_CLOSED between this check and
n_tty_wait_for_input() still drop trailing pty output?

CPU0 (n_tty_read)                 CPU1 (pty_close)
skip_flush =3D true
test_bit(TTY_OTHER_CLOSED) =3D=3D 0
                                  pty_write() -> flip buffer
                                  set_bit(TTY_OTHER_CLOSED)
n_tty_wait_for_input()
  test_bit(TTY_OTHER_CLOSED) =3D=3D 1
  return -EIO  <-- exits without flushing flip buffer

pty_close() sets TTY_OTHER_CLOSED on tty->link->flags without holding
atomic_read_lock or termios_rwsem.  If the peer writes final bytes and
closes in that window, n_tty_wait_for_input() returns -EIO and
n_tty_read() breaks out without calling tty_buffer_flush_work(tty->port),
so a reader treating -EIO as peer close loses the queued output.

Checking for skip_flush && ret =3D=3D -EIO after n_tty_wait_for_input()
returns (since -EIO is only returned for TTY_OTHER_CLOSED) and continuing
the loop closes this window.

[Severity: Medium]
Can a blocking n_tty_read() of more than 64 bytes block indefinitely here
after already copying data to the caller?

CPU0 (n_tty_read)                 CPU1 (n_tty_flush_buffer)
kbuf fills (64 bytes)
up_read(&tty->termios_rwsem)
copy_to_iter(kbuf, n, to)
                                  down_write(&tty->termios_rwsem)
                                  reset_buffer_flags()
                                  up_write(&tty->termios_rwsem)
down_read(&tty->termios_rwsem)
!input_available_p(tty, 0)
n_tty_wait_for_input()  <-- blocks despite copied >=3D minimum

This regression was introduced in commit "tty: turn the line discipline
read op into a read_iter".  Because n_tty_flush_buffer() only takes
termios_rwsem and not atomic_read_lock, a concurrent TCIFLUSH can empty
read_buf while termios_rwsem is dropped around an intermediate
copy_to_iter().  On the next iteration, n_tty_wait_for_input() does not
check whether copied already satisfies minimum (or is non-zero in
canonical mode), so a blocking read waits for new input and, in canonical
mode, concatenates the next line onto the flushed line's prefix.

[Severity: High]
Does n_tty_read() skip n_tty_check_unthrottle(tty) when a read fills
count while data remains in read_buf?

drivers/tty/n_tty.c:n_tty_read() {
	...
		if (!nr) {
			size_t n =3D kb - kbuf, c;

			if (copied + n =3D=3D count)
				break;
	...
		if (ldata->icanon && !L_EXTPROC(tty)) {
			if (canon_copy_from_read_buf(tty, &kb, &nr)) {
				if (copied + (kb - kbuf) =3D=3D count)
					canon_skip_eof(ldata);
				continue;
			}
		} else {
			...
			if (copy_from_read_buf(tty, &kb, &nr) &&
			    copied + (kb - kbuf) >=3D minimum)
				continue;
		}

		n_tty_check_unthrottle(tty);
	...
	if (old_tail !=3D ldata->read_tail) {
		smp_mb();
		n_tty_kick_worker(tty);
	}
}

This regression was introduced in commit "tty: turn the line discipline
read op into a read_iter", which folded n_tty_continue_cookie() into
n_tty_read() and moved n_tty_kick_worker(tty) after the loop but left
n_tty_check_unthrottle(tty) inside it.  When either copy helper returns
non-zero after filling count (including a canonical line whose trailing
EOF is eaten by canon_skip_eof()), the continue jumps to the top of the
loop and breaks out at copied + n =3D=3D count without calling
n_tty_check_unthrottle(tty); an intermediate copy_to_iter() fault breaks
out the same way.

Without n_tty_check_unthrottle(tty), throttled serial ports stay
throttled and ptys miss tty_wakeup(tty->link), which can stall or
deadlock a peer pty writer blocked in n_tty_write() or poll(POLLOUT).
Calling n_tty_check_unthrottle(tty) after the loop alongside
n_tty_kick_worker(tty) fixes this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-tty=
-v1-0-ecbf614149f9@kernel.dk?part=3D3
