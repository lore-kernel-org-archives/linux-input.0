Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295379;
	b=TmHnLMdNrOvsYxKQgAkGZU7s/YvpS0pdRHN0UuktNHS93GFyKbhNz2RlkI31hVt5zQST
	 /Bn6exEfT0nmjZwr/gO8aJqDg2aL7rRpaSG3uKcWnJ3yLoGv05pu2+0cBZZulj4U+9uW4
	 OJD9dxHkXBUbzJevDWgvOA59Xfu8FiXi2xdiwsNedgcGXo8l8BdS8NlvNCxduURhJz5jh
	 /igDet/R3Dt3Na8qUxRj7EAuNMMrK5wx0dsE2qlupaBchM59OweejOM3zrWXwLNhjZRJC
	 dxkA6V1VYcZcr+jAPK84nYQ0OETdpRNiu/PuzGDyCY41GuCRNzdFtPOFDyrUwFdgA5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295379;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bEBScSL5I2e42QS19rIR1EGWLSkcqcUUM60g+ZTIbqM=;
	b=oimChLj7zZ6zgpg493kEg6640LHTadeM59qzK1SJ3N1MpQO7zANlZwPf9rITULmGhNpB
	 HkharwjMjEsmi2DJ5awDzxEtHHjAQ+TGQt3f1Iiy2eMJ8E6475BTEHsc8O28TTEecvKGe
	 85DAb7spwkxmaecqGdYeScgyGhASphVSjDkLf5OJkbNwH19pTXbbFZKwlt8I0HIKFSio/
	 CZRV76BaJAVwI7Qg9YhM1NhZbhrS3x7YSfD8HtNw9wBm1gljzpPi5toTML6CVRZSnJuVx
	 La9aG+xRjP1RgJZebFtIpRSl7JJudqxW7b5E/p/F9Iitcoc61NvkA5WEbGuH66atlbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KToITYZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7555606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:42:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KToITYZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ED3E1F00936;
	Tue, 15 Dec 2026 00:42:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295378;
	bh=bEBScSL5I2e42QS19rIR1EGWLSkcqcUUM60g+ZTIbqM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KToITYZ/I/p07Hxc5GjP92/3pjOW/8bR76E89F1juxcf6j+YcYgNirerPc5Qjrgbh
	 pMBbVEgGelVJZT+sqyhIdeLueT17UPz29b4ziUingtDWU5orz1lmVaqc+L0LeczOIb
	 R8iv+ShmV610CzhzDWD5PcLE1XXyH9M1vYIAVRURzTv4Xj2u+dZ/+bLoc7Ar+Vxy1X
	 H3PgE7mIvwrk1QmxABNAaa/WS4MaElFp1R1ynj2+SNEWfbIVigap/8Q0hxrX7crXNJ
	 Sk2RHAIx+LvUqzApmk+n9bDfHhfaugyaP0CMY7PFBmDw3wTRh7lNxfdhLJERvZHnc6
	 7IkfIunWZ4RGg==
Message-ID: <sashiko-outbox-269719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] Input: uinput - convert read and write to iter
 based ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261214-nowait-input-v3-2-59d4ea364f22@kernel.dk>
References: <20261214-nowait-input-v3-0-59d4ea364f22@kernel.dk>
 <20261214-nowait-input-v3-2-59d4ea364f22@kernel.dk>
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
Date: Tue, 15 Dec 2026 00:42:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] input: uinput: io_uring read hangs on mutex contention with
  empty buffer
- [Medium] input: uinput: missing smp_mb() in uinput_unlock() can lose
  io_uring wakeups
- [Medium] input: uinput: uinput_unlock() causes hot-path waitq lock and
  wakeup storms
--

commit a743afa0f0c0127175719e5e8490c1741c74a579
Author: Jens Axboe <axboe@kernel.dk>

Input: uinput - convert read and write to iter based ops

This commit converts uinput read and write operations to read_iter and
write_iter with FMODE_NOWAIT support, avoids blocking on udev->mutex for
IOCB_NOWAIT, and removes the unused input_event_from_user() and
input_event_to_user() helpers.

> diff --git a/drivers/input/misc/uinput.c b/drivers/input/misc/uinput.c
> index d32fa4b508fc5..91db0e61bf146 100644
> --- a/drivers/input/misc/uinput.c
> +++ b/drivers/input/misc/uinput.c

[ ... ]

> @@ -665,24 +673,46 @@ static ssize_t uinput_inject_events(struct uinput_d=
evice *udev,
>  	return bytes;
>  }
> =20
> -static ssize_t uinput_write(struct file *file, const char __user *buffer,
> -			    size_t count, loff_t *ppos)
> +/*
> + * The mutex is held over copies to and from userspace, which can fault,=
 and
> + * over registering the device. Don't wait for it for IOCB_NOWAIT.
> + */
> +static int uinput_lock(struct uinput_device *udev, struct kiocb *iocb)
>  {
> -	struct uinput_device *udev =3D file->private_data;
> +	if (iocb->ki_flags & IOCB_NOWAIT)
> +		return mutex_trylock(&udev->mutex) ? 0 : -EAGAIN;
> +
> +	return mutex_lock_interruptible(&udev->mutex);
> +}
> +
> +/*
> + * poll doesn't know about the mutex, a read that failed with -EAGAIN be=
cause
> + * of it needs a wakeup if there are events left.
> + */
> +static void uinput_unlock(struct uinput_device *udev)
> +{
> +	mutex_unlock(&udev->mutex);
> +	if (udev->head !=3D udev->tail)
> +		wake_up_interruptible(&udev->waitq);
> +}

[Severity: Medium]
Can uinput_unlock() lose an io_uring wakeup on weakly-ordered architectures?

Because uinput_lock() uses mutex_trylock() without queuing a waiter,
mutex_unlock() takes the release-only fastpath.  The loads of udev->head
and udev->tail can therefore be reordered before the unlock store becomes
visible:

CPU0                    CPU1                      CPU2
uinput_unlock()
  loads head=3D0, tail=3D0
                                                  uinput_dev_event()
                                                    head =3D 1
                                                    wake_up(&waitq)
                        io_poll_check_events()
                          vfs_poll() -> EPOLLIN
                          uinput_read()
                            mutex_trylock() -> -EAGAIN
                          sleeps on waitq
  mutex_unlock() visible
  skips wake_up()  <-- lost wakeup

Queued events then stay stranded until an unrelated event arrives, which
stalls force-feedback uinput_request_submit() callers for 30 seconds until
they time out with -ETIMEDOUT.  Reading udev->head and udev->tail locklessly
without READ_ONCE() is also a data race with uinput_dev_event().

Adding smp_mb() after mutex_unlock() and using READ_ONCE()/WRITE_ONCE() on
udev->head and udev->tail would close both issues.

> +
> +static ssize_t uinput_write(struct kiocb *iocb, struct iov_iter *from)
> +{
> +	struct uinput_device *udev =3D iocb->ki_filp->private_data;
>  	int retval;
> =20
> -	if (count =3D=3D 0)
> +	if (iov_iter_count(from) =3D=3D 0)
>  		return 0;
> =20
> -	retval =3D mutex_lock_interruptible(&udev->mutex);
> +	retval =3D uinput_lock(udev, iocb);
>  	if (retval)
>  		return retval;
> =20
>  	retval =3D udev->state =3D=3D UIST_CREATED ?
> -			uinput_inject_events(udev, buffer, count) :
> -			uinput_setup_device_legacy(udev, buffer, count);
> +			uinput_inject_events(udev, from) :
> +			uinput_setup_device_legacy(udev, from);
> =20
> -	mutex_unlock(&udev->mutex);
> +	uinput_unlock(udev);
> =20
>  	return retval;
>  }

[Severity: Medium]
Won't calling uinput_unlock() on every write and ioctl cause waitq lock
contention and spurious wakeups when unread feedback events are buffered?

When a consumer opens a virtual device with EV_LED, EV_SND, or EV_REP,
input_dev_toggle() queues events via uinput_dev_event(), leaving
udev->head !=3D udev->tail for write-only producers.  Every uinput_write()
then takes udev->waitq.lock with IRQs disabled even when nobody is waiting.

Because wake_up_interruptible() passes a NULL key, ep_poll_callback() and
io_poll_wake() cannot filter by event mask, waking EPOLLET, EPOLLOUT-only,
and multishot IORING_OP_POLL_ADD watchers on every write or ioctl.

Tracking whether an IOCB_NOWAIT trylock contended, checking
wq_has_sleeper(&udev->waitq), and using wake_up_interruptible_poll() with
EPOLLIN | EPOLLRDNORM would avoid both.

[ ... ]

> @@ -723,34 +754,37 @@ static ssize_t uinput_events_to_user(struct uinput_=
device *udev,
>  	return read;
>  }
> =20
> -static ssize_t uinput_read(struct file *file, char __user *buffer,
> -			   size_t count, loff_t *ppos)
> +static ssize_t uinput_read(struct kiocb *iocb, struct iov_iter *to)
>  {
> +	struct file *file =3D iocb->ki_filp;
>  	struct uinput_device *udev =3D file->private_data;
> +	size_t count =3D iov_iter_count(to);
> +	/* an empty read never waits, IOCB_NOWAIT doesn't change that one */
> +	bool nonblock =3D file->f_flags & O_NONBLOCK ||
> +			(iocb->ki_flags & IOCB_NOWAIT && count);
>  	ssize_t retval;
> =20
>  	if (count !=3D 0 && count < input_event_size())
>  		return -EINVAL;
> =20
>  	do {
> -		retval =3D mutex_lock_interruptible(&udev->mutex);
> +		retval =3D uinput_lock(udev, iocb);
>  		if (retval)
>  			return retval;
> =20
>  		if (udev->state !=3D UIST_CREATED)
>  			retval =3D -ENODEV;
> -		else if (udev->head =3D=3D udev->tail &&
> -			 (file->f_flags & O_NONBLOCK))
> +		else if (udev->head =3D=3D udev->tail && nonblock)
>  			retval =3D -EAGAIN;
>  		else
> -			retval =3D uinput_events_to_user(udev, buffer, count);
> +			retval =3D uinput_events_to_user(udev, to);
> =20
> -		mutex_unlock(&udev->mutex);
> +		uinput_unlock(udev);

[Severity: High]
Can an io_uring read hang forever on udev->waitq when uinput_lock() contends
with an empty ring buffer?

If an IORING_OP_READ runs while UI_DEV_DESTROY holds udev->mutex,
uinput_lock() returns -EAGAIN before udev->state !=3D UIST_CREATED or
count =3D=3D 0 is checked.  Because uinput provides .poll, io_uring arms
uinput_poll() instead of retrying in io-wq.

uinput_poll() only sets EPOLLIN when udev->head !=3D udev->tail and never s=
ets
EPOLLHUP or EPOLLERR when udev->state !=3D UIST_CREATED, so the request par=
ks
on udev->waitq.  uinput_unlock() then skips the wakeup on an empty buffer,
leaving the read hung instead of returning -ENODEV (or 0 for count =3D=3D 0=
).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-nowait-inp=
ut-v3-0-59d4ea364f22@kernel.dk?part=3D2
