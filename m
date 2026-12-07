Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680738;
	b=EVhyE5UxQWn5hppB8vEQBhi3D5GwM/Jdb89KwCfnkFs8RIeQ3Ub2+EJ60+k0hXMnEl2P
	 VxR3D64Fj8P/KrC3AonybrTBJXCPvKN8OCgJwSH1k+BI/DCk82mQRHSPMRMbDtyrV2MIK
	 8bUQybjPuXadLZ+0RGOmE1RNB2/Jg5Cm9D+7JdxswneTPFzLR+jW8DcNtjOQYIrhfw0Lt
	 AEc7zvnLPjjcxgPMeabjErKg5PIqLKcCALkpyW7NtxJ86FZUF2Xj8kyitNwD4fZQSiI7R
	 Xj45XmoC/aL+HC/aV9VnpAX4z8orToUvn8X+Cl/0YaB3TrNJiIx8GDjNmXz8KH1xsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FQKNVPnMRPdINdGLWWO7s5//wpSziImr0AMoEHZmTeo=;
	b=dj3mvsF4J2eMv01ZiIC0nlbkXPc2mMVf/sW1lSu+qLVqtbqm3+wqkjk5vbIjDEt2v6+g
	 wj5g1Ai7T1Ue0Bn+6C+lU1J/0qhZUw7xfvrLX958mzIoj3QC5YlTO3Rg1+e+2IAPQEZYs
	 My0QYkXFJVK0taJP2RFiO8f4HazWQaoJi+N3smYOzdu4oUdyuaxfSFGmWfXy03M+iZMGe
	 tLUiuH74t6IDVrpNXw0fuQz5bzv1pbYf1m8UsUmZJA9av32Wp0SkD9gZqbv2BOOCurBwQ
	 QQhkdNgSztrK6JWJxbiNaU/0jR7ncvhtmk20tblYZ93OvR0fGXitJ3TYqeRbl9bUrlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kU7U+62K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A34A606A338
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kU7U+62K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3CE1F00A04;
	Mon,  7 Dec 2026 21:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680737;
	bh=FQKNVPnMRPdINdGLWWO7s5//wpSziImr0AMoEHZmTeo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kU7U+62Kliu/szvv4wBkGIe7hlK/V4VPfh+WZTGMdlpo4kJoVL1GRbKctbwT+4eDm
	 wzmIupYDkD+0xv010IBLs9m6R+8cvEAhKP3ZkzUXwrcM6pV2SVHjO2dmDaOCz6CE8s
	 1aShXUlWzV5jjTTl/UGAb/76oWbuATkxh5VUpSyVUV27lTSFSYPP6kriml5KOkFaDP
	 NLsxnHIc/PDU2Kk5lT1TehdeCsW0AabADhMXJmGNmT43AzMjxN10YRW8qsNSgpPtQO
	 ygijel9rqbcKVNs7nQ2dd6WKQUXFxi93IdygCaH2koKzxBG/u3GwC/X2BtC1zjbNIx
	 94L9lCvIanm5A==
Message-ID: <sashiko-outbox-255223@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] Input: evdev - convert read and write to iter based
 ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk>
References: <20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk>
 <20261207-nowait-input-v1-1-1d624ff07b04@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:58:57 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] input: input_event_{from,to}_iter() use in_compat_syscall() in
  async io_uring
- [Medium] input: evdev: evdev_write() blocks on evdev->mutex under
  IOCB_NOWAIT
--

commit e46f64960cefb67d4f0e7e19ea72a7e26d3c5023
Author: Jens Axboe <axboe@kernel.dk>

Input: evdev - convert read and write to iter based ops

This commit adds input_event_from_iter() and input_event_to_iter(), converts
evdev to read_iter and write_iter with IOCB_NOWAIT handling on read, and se=
ts
FMODE_NOWAIT in evdev_open().

> diff --git a/drivers/input/evdev.c b/drivers/input/evdev.c
> index 8bfaaa45e0b95..74a67f57b916f 100644
> --- a/drivers/input/evdev.c
> +++ b/drivers/input/evdev.c

[ ... ]

> @@ -486,6 +487,7 @@ static int evdev_open(struct inode *inode, struct fil=
e *file)
> =20
>  	file->private_data =3D client;
>  	stream_open(inode, file);
> +	file->f_mode |=3D FMODE_NOWAIT;
> =20
>  	return 0;
> =20
> @@ -495,11 +497,11 @@ static int evdev_open(struct inode *inode, struct f=
ile *file)
>  	return error;
>  }
> =20
> -static ssize_t evdev_write(struct file *file, const char __user *buffer,
> -			   size_t count, loff_t *ppos)
> +static ssize_t evdev_write(struct kiocb *iocb, struct iov_iter *from)
>  {
> -	struct evdev_client *client =3D file->private_data;
> +	struct evdev_client *client =3D iocb->ki_filp->private_data;
>  	struct evdev *evdev =3D client->evdev;
> +	size_t count =3D iov_iter_count(from);
>  	struct input_event event;
>  	int retval =3D 0;

[Severity: Medium]
Can evdev_write() block on evdev->mutex when called with IOCB_NOWAIT?

Setting FMODE_NOWAIT lets io_uring invoke evdev_write() inline with
IOCB_NOWAIT under ctx->uring_lock.  evdev_write() still calls
mutex_lock_interruptible(&evdev->mutex), which can stall submission when
evdev->mutex is held across synchronize_rcu() in evdev_ungrab() or ioctls.

When IOCB_NOWAIT is set, evdev_write() should use mutex_trylock() and return
-EAGAIN on contention.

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

[ ... ]

> +int input_event_to_iter(struct iov_iter *to, const struct input_event *e=
vent)
> +{
> +	if (in_compat_syscall() && !COMPAT_USE_64BIT_TIME) {

[Severity: High]
Will in_compat_syscall() select the wrong event layout when io_uring runs
evdev_read() or evdev_write() asynchronously?

On 64-bit kernels with !COMPAT_USE_64BIT_TIME (such as x86_64 IA32 emulatio=
n),
in_compat_syscall() checks the per-syscall TS_COMPAT flag, which is cleared
on return to userspace.  When a 32-bit task submits IORING_OP_READ and no
events are ready, the poll retry runs in task_work with TS_COMPAT cleared.

input_event_size() and input_event_to_iter() then use the 24-byte native
struct input_event instead of the 16-byte compat layout.  Valid 16-byte
buffers fail with -EINVAL, larger compat buffers silently receive 24-byte
records, and async evdev_write() misparses compat writes the same way.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-inp=
ut-v1-0-1d624ff07b04@kernel.dk?part=3D1
