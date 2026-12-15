Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316530;
	b=q1rfR+DJehKvIgwIFOJj1ezQzq1YyzwoDi4puEZ2tyAHH7eMGwasce0LXg44O7c4skJu
	 7FMDYm1sglpo1Xkzkqj+nxjnO+o+2P/gC9S6b40cNlsdjHGVcIaHmXCl5XoupUySeMCKl
	 4CU46IZ+uRddV9/6YcxDPEebrFLF5856DMp/hpPmBnJRPW14li0LCY+c47tAWrphjTlqO
	 j4Oc5Uj4XeMzLP3oDn8lOvxJ5hERusJp1CkHvX7uwB25s/v7XvkxAEN/cNFM1AzlyH04M
	 VwD5WIeoWvxsVzRKqhKbHrgW9T29+xUZjixS/jSLZCp3TmYEqYsYDfLnD4+uT7tDNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MKTL+nY/ZYAW9nCVwPkWD1ehGjgA0NHPR7kHTntECWY=;
	b=URaLudyeTtqW1EpWRlca69AkAwTIiiWBJOl9/mzgce5cD8HnO89gYo+dzHYatm3aRsti
	 YPV5b1bwcJT8tqt0+qnImkLh9xGG5w/Mge2UCUaphrzcnLxQTKu3kJFBNrOWF6cv5OyeR
	 eik/PBiTv7G4MX98vBdejtWylIr7zsdgYXjLig6oXuTbswbeI1DnYXCrUHRdoIiuJeKCz
	 1Npoprw1kKcYUL/zgbNg8pxIEAiQ3Upl6wK2pjsWqx4xNp9aI7u0z3OgPZSejmST/IuOk
	 +TfIk1d7S5KsFeMyi33uUe31TdG2Fb4EiaKV9B7ElqZL+0aNIgQ+y8AkWM+duoM3CGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXj1J3ZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2ADB606A31D;
	Tue, 15 Dec 2026 06:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXj1J3ZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21C631F01564;
	Tue, 15 Dec 2026 06:35:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797316530;
	bh=MKTL+nY/ZYAW9nCVwPkWD1ehGjgA0NHPR7kHTntECWY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iXj1J3ZIh318pabmF0GxXL1FFBgrY0Ui7kT+TnHKviqyQB0ZN+pFa1Zg7HVBG7sXm
	 h3DATqBbFWD+UGJw6uQN6kG4R74eSJ42ZOcoEeIkao02C6FWAxxSREPzaguR6RUgXt
	 O7Zfld2RabFr3UvQ8RSn4mU9yHMCqqhgQYjXSCxk0F+gyOhNz4jwF6eK2SW+kkmyDj
	 r2IeB87DMKe8H+l6kXQ0K1MxQcn/73AFspRcWYiyoaz8DZFxiMRrUjS5jPrGO/JadU
	 4l3M1feLUnfCvnYpBL7vMinYl/GnSIZ4QRVFLtGVqXQGr5fvQu0g+pA7E2vv+bgdHe
	 JOQnPidHHf+Cw==
Message-ID: <sashiko-outbox-270062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] tty: turn the line discipline read op into a
 read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261214-nowait-tty-v3-2-cdb54db6d94f@kernel.dk>
References: <20261214-nowait-tty-v3-0-cdb54db6d94f@kernel.dk>
 <20261214-nowait-tty-v3-2-cdb54db6d94f@kernel.dk>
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
Date: Tue, 15 Dec 2026 06:35:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] tty: n_tty_read() can miss PTY packet-mode status wakeups
- [Medium] tty: n_tty_read() cycles termios_rwsem every 64 bytes on
  multi-chunk reads
--

commit 731888d0bbd770dfa53d9262f505645d04e9f9c8
Author: Jens Axboe <axboe@kernel.dk>

tty: turn the line discipline read op into a read_iter

This commit converts the tty_ldisc_ops read() callback to take a struct
iov_iter directly instead of a 64-byte kernel bounce buffer with a cookie
and offset, moving the bounce-buffer loop into n_tty_read().

> diff --git a/drivers/tty/n_tty.c b/drivers/tty/n_tty.c
> index 0279ad5f0db9a..e4b43a555fba5 100644
> --- a/drivers/tty/n_tty.c
> +++ b/drivers/tty/n_tty.c

[ ... ]

> @@ -2229,14 +2197,34 @@ static ssize_t n_tty_read(struct tty_struct *tty,=
 struct kiocb *iocb, u8 *kbuf,
>  	}
> =20
>  	packet =3D tty->ctrl.packet;
> -	old_tail =3D ldata->read_tail;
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
Does cycling tty->termios_rwsem on every 64-byte kbuf chunk regress
streaming read performance?

Previously n_tty_read() held termios_rwsem across all continuation chunks,
taking one down_read()/up_read() pair per read.  With the 64-byte stack
buffer, a 4096-byte read now executes 64 down_read()/up_read() pairs.

During streaming pty/tty reads, flush_to_ldisc() ->
n_tty_receive_buf_common() on another CPU also acquires termios_rwsem for
read (and TIOCINQ in n_tty_ioctl() takes it for write), so mutating the
rwsem every 64 bytes bounces its cacheline across CPUs.  Using a larger
bounce buffer for multi-chunk reads would keep copy_to_iter() outside
termios_rwsem while amortizing the lock churn.

> =20
>  		/* First test for status change. */
>  		if (packet && tty->link->ctrl.pktstatus) {
>  			u8 cs;
> -			if (kb !=3D kbuf)
> +			if (copied || kb !=3D kbuf)
>  				break;
>  			scoped_guard(spinlock_irq, &tty->link->ctrl.lock) {
>  				cs =3D tty->link->ctrl.pktstatus;
> @@ -2248,70 +2236,98 @@ static ssize_t n_tty_read(struct tty_struct *tty,=
 struct kiocb *iocb, u8 *kbuf,
>  		}
> =20
>  		if (!input_available_p(tty, 0)) {
> +			/*
> +			 * The input was flushed while termios_rwsem was
> +			 * dropped for the copy above. Don't wait for more if
> +			 * what was handed over already satisfies the read.
> +			 */
> +			if (copied && copied >=3D minimum)
> +				break;
>  			up_read(&tty->termios_rwsem);
>  			tty_buffer_flush_work(tty->port);
>  			down_read(&tty->termios_rwsem);
> +			/*
> +			 * Only be on the wait queue for the wait, and not
> +			 * while copying to userspace.
> +			 */
> +			add_wait_queue(&tty->read_wait, &wait);
>  			if (!input_available_p(tty, 0)) {
>  				int ret =3D n_tty_wait_for_input(tty, iocb, &wait,
>  							       &timeout);
> +				remove_wait_queue(&tty->read_wait, &wait);
>  				if (ret <=3D 0) {
>  					retval =3D ret;
>  					break;
>  				}
>  				continue;
>  			}
> +			remove_wait_queue(&tty->read_wait, &wait);
>  		}

[Severity: High]
Can n_tty_read() miss a pty packet-mode status wakeup now that
add_wait_queue() happens after the pktstatus check?

Previously the reader was added to tty->read_wait before entering the
loop.  Now pktstatus is checked while not on read_wait, and the reader
drops termios_rwsem and calls tty_buffer_flush_work() before queuing
wait:

CPU0 (pty master)                 CPU1 (pty slave)
n_tty_read()
  if (packet && ...->pktstatus)
  if (!input_available_p(tty, 0))
    up_read(&tty->termios_rwsem)
    tty_buffer_flush_work(...)
                                  pty_flush_buffer()
                                    tty->ctrl.pktstatus |=3D TIOCPKT_FLUSHW=
RITE
                                    wake_up_interruptible(&to->read_wait)
    down_read(&tty->termios_rwsem)
    add_wait_queue(&tty->read_wait, &wait)
    if (!input_available_p(tty, 0))
      n_tty_wait_for_input(...)
        wait_woken(...)  <-- sleeps forever

Slave-side packet status updates (such as pty_flush_buffer() or
n_tty_packet_mode_flush()) only set pktstatus and wake master->read_wait
without adding data to read_buf.  Because only input_available_p() is
rechecked after add_wait_queue(), a blocking master reader can hang
indefinitely with a status byte pending, or a non-blocking reader can
return -EAGAIN.

Rechecking packet && tty->link->ctrl.pktstatus after add_wait_queue() and
continuing the loop if set closes this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-tty=
-v3-0-cdb54db6d94f@kernel.dk?part=3D2
