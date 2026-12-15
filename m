Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293983;
	b=y40V+0sBeY5Waf70HlGBVRN5CFsWkDX8rKVJV26DB4PXvAmZCXCSfCmhlR10TgwdMHUI
	 hfwCxzZqQ+FdLN1d0aaP1EqzARdgkIRQDpBDcP/q1bGdKZyQuhGF0PjSbqcwsZBq1NP8q
	 Yp8rznvSb3559A7J79S0ZUo6FKjWz06YTcHcv6gROATtou8Ublb90HnVSgQgskAUFb6Mi
	 ww/jGMQAGVxK58jnIvik4tJqhbAsy9Fs2knem5R8g5fLAvvTfFjs+0dCrtL0HXKs3zyIA
	 jvyn+yxH8w7esw20z5X56M5IeRpQqusNWPTCUcEyJ/x8Fx2rDkj9Qki0zK+IwAGSYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+3LnAQRTLb6cEaSlSAsT+6IKaDQseF+8hs58KfCCUpM=;
	b=NnRDcuyUqlrx7enOsKoJNuradNzx5ldV9uIUdck20L29Yty0bR4AI0566eA7ps7U+j9m
	 7Ke5JQvvJNr7qp852YLf6XDOTlILtZNwj3ZuZxafyxsJFXjO9P5e04PdVcvlDKAYWexmO
	 ml32IlC+u0sqz954x5I0pYIwFqCv7h8jV5LuCeNTN7fWjbpE1yIL9hPdolsoEcT0Q4RrE
	 9F02ivXMr8s1C/fRH1/JkiQvc0aEao4kUAn8PENwquysJqXSuySPlXIYsMOjgEdY4Qcjh
	 e6IfHRxPbl/MYekIOPvdSB8KMqeoNfvJoSf3TXLhbewc9XE+F6quIuIbbXZfZeCejVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8TKwpAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB283606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U8TKwpAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427191F01564;
	Tue, 15 Dec 2026 00:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293983;
	bh=+3LnAQRTLb6cEaSlSAsT+6IKaDQseF+8hs58KfCCUpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U8TKwpAqzHFZsPZug7k6NeW9t/JP7daGzXMGuMi7BcHSwcm2E3jACQkJOThmyCdkA
	 4Y6lmlEZvwEeW26DaJI65YMkoIEysk4MTMpNM5tZrND9AofrkDAtleBQ3kzWrSm+aA
	 cGxr5H0ou79ICBtdvJLnWNslX8AOu27PQvZasPyGwGLh/RSSWhvXHRCXhr+sReQAs9
	 6Xcty9HMxXXXRQQYaoXw1P5tp/2p1Z3kiR7axwZB8xK/D4xYcnWiqHx3OHyhL5ZW7T
	 WEoGiLNVsN1PCaZky27mKAG3ZStvSZWDswvv5e1NE943yZssQ0EYJkqbO+lnUMgdQc
	 7qwLXMhP1zhBA==
Message-ID: <sashiko-outbox-269690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] Input: evdev - convert read and write to iter
 based ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261214-nowait-input-v3-1-59d4ea364f22@kernel.dk>
References: <20261214-nowait-input-v3-0-59d4ea364f22@kernel.dk>
 <20261214-nowait-input-v3-1-59d4ea364f22@kernel.dk>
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
Date: Tue, 15 Dec 2026 00:19:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] input: evdev iter helpers rely on in_compat_syscall() in async
  io_uring
- [Medium] input: evdev: 0-byte io_uring read on O_NONBLOCK fd hangs in
  evdev_read()
- [Medium] input: evdev: io_uring write spins 127x on evdev->mutex
  contention
--

commit 626524e4d717115eaebfa7f72ad0842c745e7b66
Author: Jens Axboe <axboe@kernel.dk>

Input: evdev - convert read and write to iter based ops

This commit adds input_event_from_iter() and input_event_to_iter(), converts
evdev to read_iter and write_iter with IOCB_NOWAIT handling, and sets
FMODE_NOWAIT in evdev_open() so io_uring can issue evdev reads and writes
without falling back to io-wq.

> diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
> index 8bfaaa45e0b95..20fbdff9dbbef 100644
> --- a/drivers/input/evdev.c
> +++ b/drivers/input/evdev.c

[ ... ]

> @@ -513,9 +515,15 @@ static ssize_t evdev_write(struct file *file, const =
char __user *buffer,
>  	if (count !=3D 0 && count < input_event_size())
>  		return -EINVAL;
> =20
> -	retval =3D mutex_lock_interruptible(&evdev->mutex);
> -	if (retval)
> -		return retval;
> +	/* grab and ungrab hold the mutex over a grace period */
> +	if (iocb->ki_flags & IOCB_NOWAIT) {
> +		if (!mutex_trylock(&evdev->mutex))
> +			return -EAGAIN;
> +	} else {
> +		retval =3D mutex_lock_interruptible(&evdev->mutex);
> +		if (retval)
> +			return retval;
> +	}

[Severity: Medium]
Can returning -EAGAIN here cause io_uring writes to spin through 127 poll
retries when evdev->mutex is contended?

When evdev_ungrab() holds evdev->mutex across synchronize_rcu(), io_write()
gets -EAGAIN under IOCB_NOWAIT and io_queue_async() arms EPOLLOUT via
evdev_poll().  Because evdev_poll() unconditionally reports
EPOLLOUT | EPOLLWRNORM independent of evdev->mutex, io_arm_poll_handler()
returns IO_APOLL_READY and immediately re-queues another nonblocking retry
in task_work.

This repeats 127 times until APOLL_MAX_RETRY trips and falls back to io-wq,
burning CPU and contending on client->wait.lock and ctx->uring_lock.

[ ... ]

> @@ -558,11 +566,15 @@ static int evdev_fetch_next_event(struct evdev_clie=
nt *client,
>  	return have_event;
>  }
> =20
> -static ssize_t evdev_read(struct file *file, char __user *buffer,
> -			  size_t count, loff_t *ppos)
> +static ssize_t evdev_read(struct kiocb *iocb, struct iov_iter *to)
>  {
> +	struct file *file =3D iocb->ki_filp;
>  	struct evdev_client *client =3D file->private_data;
>  	struct evdev *evdev =3D client->evdev;
> +	size_t count =3D iov_iter_count(to);
> +	/* an empty read never waits, IOCB_NOWAIT doesn't change that one */
> +	bool nonblock =3D file->f_flags & O_NONBLOCK ||
> +			(iocb->ki_flags & IOCB_NOWAIT && count);
>  	struct input_event event;
>  	size_t read =3D 0;
>  	int error;
> @@ -574,8 +586,7 @@ static ssize_t evdev_read(struct file *file, char __u=
ser *buffer,
>  		if (!evdev->exist || client->revoked)
>  			return -ENODEV;
> =20
> -		if (client->packet_head =3D=3D client->tail &&
> -		    (file->f_flags & O_NONBLOCK))
> +		if (client->packet_head =3D=3D client->tail && nonblock)
>  			return -EAGAIN;

[Severity: Medium]
Does this regress 0-byte io_uring reads on O_NONBLOCK descriptors into
hanging indefinitely?

Because count only guards IOCB_NOWAIT and not O_NONBLOCK, a 0-byte
IORING_OP_READ on an O_NONBLOCK fd with an empty queue returns -EAGAIN
before reaching the count =3D=3D 0 check.  With REQ_F_SUPPORT_NOWAIT set,
io_rw_init_file() leaves REQ_F_NOWAIT clear, so io_uring arms EPOLLIN poll
on -EAGAIN and parks the 0-byte read until an event arrives.

Before this patch, io_uring went through loop_rw_iter(), which returned 0
immediately for count =3D=3D 0 on O_NONBLOCK descriptors.

> diff --git a/drivers/input/input-compat.c b/drivers/input/input-compat.c
> index 8860a07302942..2aefa47d5e935 100644
> --- a/drivers/input/input-compat.c
> +++ b/drivers/input/input-compat.c

[ ... ]

> @@ -60,6 +61,56 @@ int input_event_to_user(char __user *buffer,
>  	return 0;
>  }
> =20
> +int input_event_from_iter(struct iov_iter *from, struct input_event *eve=
nt)
> +{
> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {

[ ... ]

> +int input_event_to_iter(struct iov_iter *to, const struct input_event *e=
vent)
> +{
> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {

[Severity: High]
As reported by Dmitry Torokhov on v1 [1], will in_compat_syscall() select
the wrong struct input_event layout when io_uring executes evdev_read() or
evdev_write() asynchronously?

When a 32-bit compat process on a 64-bit kernel (with !COMPAT_USE_64BIT_TIM=
E)
submits IORING_OP_READ or IORING_OP_READ_MULTISHOT on a blocking evdev fd,
the initial inline attempt runs with TS_COMPAT set, but after returning
-EAGAIN and returning to userspace TS_COMPAT is cleared.  The later
poll-driven task_work retry (as well as SQPOLL or io-wq execution) runs with
in_compat_syscall() returning false, so input_event_size() returns 24
instead of 16.

As a result, valid 16-byte compat buffers fail with -EINVAL while larger
buffers silently receive 24-byte native events on read or misparse 16-byte
compat events on write.  Exporting input_event_from_iter() and
input_event_to_iter() without a kiocb or compat flag bakes this limitation
into the new API, and setting FMODE_NOWAIT newly enables mixed inline/async
framing and IORING_OP_READ_MULTISHOT on blocking descriptors.

[1] https://lore.kernel.org/r/489adbe40aec601c50072a927bb419d3@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-inp=
ut-v3-0-59d4ea364f22@kernel.dk?part=3D1
