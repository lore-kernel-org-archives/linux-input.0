Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842886;
	b=eyF/FNdfagDnVPu6qtzLuvU38wVzMRELyYuNdDcabxYOk8qv/FQAomcX3JusFdHgNCF5
	 Y36lbYTwTUvVHNsAZJnXs0iVfiy46OKwugT00lZ0BnxaPJ8OHCS5dy3OHg5wwnfuGslLp
	 oT9aD0P5az2k7KFMzM68EpEMyq7Jg0S/Gi8dGNg806FYYY0aXgD/PlIrGy9+/5EEeeQ6Y
	 LawCIi+C1jU8LsH6enmBnXn45wDWWyEhHc5qbyIBVatyCQ9IaUbeE931+3Of7XAeBq7u5
	 FeJPMQ5gx8y2Kv/rPbR12iw81Yn9ZERYeR2G+92uyBrFFmwkTTDa/XUDwHJaTayiOYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tKZtilwzP8wAK8b+9GhoDHh6ZmpZ1a4+HTWfkpu63Do=;
	b=wIvxQcs9kzYkZyxir4gqCCFW7G36N2rHsykhjyQhthAGpS8rR2wCnoJjeMJ1q1e+5VC4
	 nEej40RSNBeuUoixxm1/RLC+hRUlC8dBkAmPk2deKf+U/GfXUX+PKqvZ/RHHFm9l7uVlh
	 tLpuATDRYuzE5VFGHFE8fvFW6DVD4/WFK0VsOFk3CvONTQSzn/imQqEeZpeeHhbvR5mpF
	 ysKBgS/fdErLaejHyckmMpyV1TZjiKPdJszwWfh/5YnecGuyhgQbSNhAqZSrvNlhX2Axd
	 8hlViAPrp+gBBN1lMP+n+uhMweM26aT491NUm4Q0N1Ea9X2x/vu7mzTmYz+nKLJnfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSUInwGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BD3606A695
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 19:01:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSUInwGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0421F00936;
	Wed,  9 Dec 2026 19:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842886;
	bh=tKZtilwzP8wAK8b+9GhoDHh6ZmpZ1a4+HTWfkpu63Do=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PSUInwGnSvtd20yyymw7q/w6wMI2cgZmTQfF7wQitkEbrsG0wZU89fsbjFsdkBJKu
	 sTA7b+L+x4elqcUpzcWhKJ4a4HD6h6VgbcARF0ya0qpwfaCx/MopfodEXUiEsqnU5f
	 ONAG/623I24P+HlhD5PNNsK7Gz214ngoGuUSEQ0DoAzTCD3QOKmC2xrJvhkrxs3rGl
	 1VdMTybXtxlW6h7ERPmvJsu5+5yJ0Z1En4Y/KHxdmXdJJUsMsA7nK3SsYoPD6SMJfx
	 x5EgRRQWzNueCIO27X64GislRzl8W7mjZ6YjTu1wCYOQEsCkUqpPYxl7xpHW/TDcDy
	 G79p9k7v13YEw==
Message-ID: <sashiko-outbox-259415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] Input: evdev - convert read and write to iter
 based ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-nowait-input-v2-1-a255fbfe60e1@kernel.dk>
References: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
 <20261209-nowait-input-v2-1-a255fbfe60e1@kernel.dk>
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
Date: Wed, 09 Dec 2026 19:01:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] input: evdev iter helpers break 32-bit compat ABI in async
  io_uring
- [Medium] Input: evdev: evdev_read() returns -EAGAIN for zero-length
  IOCB_NOWAIT reads
--

commit c4b2f890ea1daeb6f0fb7ff445ba277c007a3d54
Author: Jens Axboe <axboe@kernel.dk>

Input: evdev - convert read and write to iter based ops

This commit adds input_event_from_iter() and input_event_to_iter(),
converts evdev from ->read/->write to ->read_iter/->write_iter with
IOCB_NOWAIT handling, and sets FMODE_NOWAIT on open.

> diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
> index 8bfaaa45e0b95..20bf3db030688 100644
> --- a/drivers/input/evdev.c
> +++ b/drivers/input/evdev.c

[ ... ]

> @@ -558,11 +566,14 @@ static int evdev_fetch_next_event(struct evdev_clie=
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
> +	bool nonblock =3D file->f_flags & O_NONBLOCK ||
> +			iocb->ki_flags & IOCB_NOWAIT;
> +	size_t count =3D iov_iter_count(to);
>  	struct input_event event;
>  	size_t read =3D 0;
>  	int error;
> @@ -574,8 +585,7 @@ static ssize_t evdev_read(struct file *file, char __u=
ser *buffer,
>  		if (!evdev->exist || client->revoked)
>  			return -ENODEV;
> =20
> -		if (client->packet_head =3D=3D client->tail &&
> -		    (file->f_flags & O_NONBLOCK))
> +		if (client->packet_head =3D=3D client->tail && nonblock)
>  			return -EAGAIN;
> =20
>  		/*

[Severity: Medium]
Can this return -EAGAIN for a zero-length IOCB_NOWAIT read on a blocking
evdev fd when no events are queued?

For a blocking fd, read with count =3D=3D 0 skips the O_NONBLOCK check and
exits at if (count =3D=3D 0) break to return 0 without waiting.  Combining
IOCB_NOWAIT into nonblock makes that early check return -EAGAIN instead.

Because FMODE_NOWAIT causes io_uring to try __io_read() with IOCB_NOWAIT,
an IORING_OP_READ of length 0 on an empty queue fails with -EAGAIN when
RWF_NOWAIT is set, or arms evdev_poll() and waits for an input event
before returning 0 when RWF_NOWAIT is clear.

Only O_NONBLOCK should return -EAGAIN before the count =3D=3D 0 check, while
IOCB_NOWAIT should return -EAGAIN only when evdev_read() would wait.

[ ... ]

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
> +		struct input_event_compat compat_event;

[ ... ]

> +int input_event_to_iter(struct iov_iter *to, const struct input_event *e=
vent)
> +{
> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {
> +		struct input_event_compat compat_event;

[Severity: High]
As reported by Dmitry Torokhov on v1 [1], can in_compat_syscall() select
the wrong event layout when io_uring runs evdev_read() or evdev_write()
asynchronously?

On architectures with CONFIG_COMPAT and !COMPAT_USE_64BIT_TIME (such as
x86_64 IA32), in_compat_syscall() checks TS_COMPAT, which is cleared in
arch_exit_to_user_mode_prepare() before returning to user mode.

When a 32-bit process submits IORING_OP_READ on a blocking evdev fd and
the inline IOCB_NOWAIT attempt returns -EAGAIN, io_uring arms evdev_poll()
and later retries via interrupt-exit task_work (io_poll_task_func() ->
io_read() -> evdev_read()) with TS_COMPAT cleared.

input_event_size() and input_event_to_iter() then treat the request as
native 64-bit, so a 16-byte compat buffer fails with -EINVAL while a
larger buffer silently receives 24-byte struct input_event records.  The
same mismatch corrupts events on async evdev_write() retries.

io_uring records compat state in IO_RING_F_COMPAT at io_uring_create(),
so preserving that compat flag across read_iter/write_iter would avoid
relying on in_compat_syscall().

[1] https://lore.kernel.org/r/489adbe40aec601c50072a927bb419d3@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-inp=
ut-v2-0-a255fbfe60e1@kernel.dk?part=3D1
