Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842674;
	b=VMTv9wlxNecZlNnTwnYFu3NGGSfap/iH1ISwhMG5X1a440U6E1q0zW6bcte6pyllFfbC
	 akduWG3AWH7pu0Ne57bOaeHhtx9gF4Pr6H7TclSMDKKn5s3yp8OsLVfgVXOIsVuN6RiIq
	 HOxwxuOdMrkE9DrlJPst/hFmvsZDnWBtEVwFyMWmLJJVpH1a72zZ4X3MChZxTjNhx9g5A
	 Cwza1fw/3cLnWBui1BwlNjXCvBBAHpwVuXlFeirBR9tYW2DSVad/JHfW4TLJ/EfYUTlvs
	 sS3UUTBtHVqyrQL8UYcf/WAblHi+33aJI2SqpNrLSj4idDWDt67J9Xbzp4EuY0f6exQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VywWJG7M14Y0ztpDF1HAM68HrkveYoN+FcNMkOC0TYk=;
	b=1+vw/zPfPfOkfnKQwG8gD/eNvHCtR19gJxL+WB9Feh5GtMr01LJwIHGx/9E9ngM/MAau
	 XcSK6/RH9bwqKROQM8R4PYnnvixGBhAeWyJ4X/R+WhZuDZjcDlfwYeO6rxECYzCiHs103
	 Ks0F/NlHanZMOXZ2Tn6XnK9ZpmqTPLAYrPMTUqlVTAZhNV9V6lYnC/Y3b5zPsY0Krz6rA
	 2qNB0qdvjCLcPb9NpUcDvKvxF8mkIwyjoD1bJ5WAnG+q65o9Gm9NT0uGS386SfQ24y2ui
	 sNw5k0R3ImH+lTdYPVZrHpjR4G/PztKUCsy4lfymGMtKC2yunCaLsEsmtrn/ylbY2cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7Q8pUVp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D76606A31A
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7Q8pUVp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A4C1F00936;
	Wed,  9 Dec 2026 18:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842673;
	bh=VywWJG7M14Y0ztpDF1HAM68HrkveYoN+FcNMkOC0TYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b7Q8pUVpx93yTw3lT+Lu/qnrTB+oSAjwcZ6W+QcmMdvk9bkREu9yA2mYoUZJueUqt
	 jjZMBNSF8gQXvXEvJcgUh1/DrA0t/GscEa+PzdHEMO4GyXK8yNY7ZHnpGeg3JCJPLi
	 RhdCujQe7Mz17Zb6wW3NnUJlApWeFeIlizcvu3BPAkxscuy4MYuKcqyA0BYpQauYmz
	 M/eOf0cfGDSmKu9IytuL+T/L7ZHM6GtxI4SnRlqPifcy6ubstrQ1bso2UyeivP3PLR
	 8ehOn6N4+RyepnLJOrR7QqW6euUJ1OZzjz44PVSt7spvKGCnuNMlm7N5EE639ATrpf
	 0kNQTwJZTkdSg==
Message-ID: <sashiko-outbox-259402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] Input: uinput - convert read and write to iter
 based ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-nowait-input-v2-2-a255fbfe60e1@kernel.dk>
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
 <20261209-nowait-input-v2-2-a255fbfe60e1@kernel.dk>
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
Date: Wed, 09 Dec 2026 18:57:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] input: uinput: uinput_lock() -EAGAIN causes lost io_uring
  multishot wakeups
- [Medium] input: uinput: in_compat_syscall() fails in async io_uring
  read/write
- [Medium] Input: uinput: uinput_lock() -EAGAIN triggers 128-retry
  io_uring poll spin
--

commit cc9f387d0b84cfeed48cbadcc0da75b2836c5a4e
Author: Jens Axboe <axboe@kernel.dk>

Input: uinput - convert read and write to iter based ops

This commit converts uinput's read and write paths to read_iter and
write_iter, sets FMODE_NOWAIT on open, uses mutex_trylock() on udev->mutex
for IOCB_NOWAIT, and removes the unused input_event_from_user() and
input_event_to_user() helpers.

> diff --git a/drivers/input/misc/uinput.c b/drivers/input/misc/uinput.c
> index d32fa4b508fc5..d1be3eed7e6cd 100644
> --- a/drivers/input/misc/uinput.c
> +++ b/drivers/input/misc/uinput.c

[ ... ]

> @@ -650,7 +658,7 @@ static ssize_t uinput_inject_events(struct uinput_dev=
ice *udev,
>  		 * count to let userspace know that it got it's buffers
>  		 * all wrong.
>  		 */
> -		if (input_event_from_user(buffer + bytes, &ev))
> +		if (input_event_from_iter(from, &ev))
>  			return -EFAULT;
> =20
>  		timestamp =3D ktime_set(ev.input_event_sec, ev.input_event_usec * NSEC=
_PER_USEC);

[Severity: Medium]
Can input_event_from_iter(), input_event_to_iter(), and input_event_size()
use the wrong struct layout for 32-bit compat io_uring callers?

These helpers select between the 16-byte struct input_event_compat and the
24-byte struct input_event via in_compat_syscall() && !COMPAT_USE_64BIT_TIM=
E.
When uinput_lock() returns -EAGAIN on udev->mutex contention for a 32-bit
IORING_OP_WRITE, or when FMODE_NOWAIT runs IORING_OP_READ_MULTISHOT from
IRQ-exit task_work, the request executes in task_work or io-wq where
TS_COMPAT has been cleared by arch_exit_to_user_mode_prepare().

With in_compat_syscall() evaluating to false, input_event_size() returns 24
instead of 16, causing single-event 16-byte buffers to fail with -EINVAL and
larger buffers to be silently read or written with the 64-bit layout.

> @@ -665,22 +673,30 @@ static ssize_t uinput_inject_events(struct uinput_d=
evice *udev,
>  	return bytes;
>  }
> =20
> -static ssize_t uinput_write(struct file *file, const char __user *buffer,
> -			    size_t count, loff_t *ppos)
> +/* The mutex is held over device registration, don't wait for IOCB_NOWAI=
T */
> +static int uinput_lock(struct uinput_device *udev, struct kiocb *iocb)
>  {
> -	struct uinput_device *udev =3D file->private_data;
> +	if (iocb->ki_flags & IOCB_NOWAIT)
> +		return mutex_trylock(&udev->mutex) ? 0 : -EAGAIN;
> +
> +	return mutex_lock_interruptible(&udev->mutex);
> +}

[Severity: Medium]
Will returning -EAGAIN from uinput_lock() on mutex contention trigger a
128-retry poll spin in io_uring?

When an IORING_OP_WRITE (or a oneshot IORING_OP_READ with buffered events)
hits a contended udev->mutex, io_queue_async() calls io_arm_poll_handler()
because uinput implements .poll.  uinput_poll() always reports EPOLLOUT (and
EPOLLIN whenever udev->head !=3D udev->tail) without checking udev->mutex, =
so
__io_arm_poll_handler() immediately removes the waitqueue entry, returns
IO_APOLL_READY, and requeues task_work.

Each contended request therefore spins through 128 failed mutex_trylock()
attempts, 127 uinput_poll() calls, and 254 IRQ-disabling udev->waitq.lock
acquisitions while holding ctx->uring_lock before exhausting APOLL_MAX_RETRY
and punting to io-wq.  Those waitqueue lock cycles also contend directly wi=
th
uinput_dev_event() calling wake_up_interruptible(&udev->waitq) under
dev->event_lock.

[ ... ]

> @@ -723,34 +740,36 @@ static ssize_t uinput_read(struct kiocb *iocb, stru=
ct iov_iter *to)
>  	if (count !=3D 0 && count < input_event_size())
>  		return -EINVAL;
> =20
>  	do {
> -		retval =3D mutex_lock_interruptible(&udev->mutex);
> +		retval =3D uinput_lock(udev, iocb);
>  		if (retval)
>  			return retval;

[Severity: High]
Does returning -EAGAIN from uinput_read() on udev->mutex contention lose
wakeups for io_uring IORING_OP_READ_MULTISHOT?

CPU0 (writer / ioctl)          CPU1 (multishot read)
uinput_write()
  mutex_lock(&udev->mutex)
                               uinput_dev_event()
                                 queues event in udev->buff
                                 wake_up_interruptible(&udev->waitq)
                               io_poll_check_events() -> io_read_mshot()
                                 uinput_read() [IOCB_NOWAIT]
                                   uinput_lock() -> -EAGAIN
                                 io_read_mshot() -> IOU_RETRY
                                 returns IOU_POLL_NO_ACTION  <-- sleeps
  mutex_unlock(&udev->mutex)
  [no wakeup on udev->waitq]

io_read_mshot() assumes -EAGAIN means the buffer is empty and returns
IOU_RETRY without scheduling a retry, so io_poll_check_events() drops
poll_refs and puts the multishot read back to sleep on udev->waitq.  When
CPU0 unlocks udev->mutex, nothing wakes udev->waitq, stranding the queued
event until an unrelated future event arrives.

For force-feedback upload or erase requests, this causes
uinput_request_submit() to stall for 30 seconds in
wait_for_completion_timeout() and fail with -ETIMEDOUT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-inp=
ut-v2-0-a255fbfe60e1@kernel.dk?part=3D2
