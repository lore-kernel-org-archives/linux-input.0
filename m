Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681084;
	b=NtnL5a8MzTrjb21EanwdEQxGI0loAiQB3OjGs3XjrbOZNxmEqkTrHwfRFSts0GlrxqwU
	 BoD1fQQjeY0DSpxfB5OBSbW1MR5Ni2bYu1eWi5n+K/NaqU8lRoqX4kTKQ0tHKyPNYAaX5
	 tVRGGvfdm9T9TdDvZhZ1RzVWXx+nabqs3+zhzppJW4rSOG0YhN6QKvZziD3gSlZStfGN7
	 O7983cTfNeMQ/mo8dC0dLfvXSghnTNOcI55q6671m2vPk52ZrWVmRJhcbf4iTKTxzoY7M
	 qC59moRNAdR4ywJsojqkkDuwq+hH6a9T0I80QcpvfP83sDEkNIj6ILYpXzwXI5Bjr4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aAdaiucpjqQ4JA8Wsy5NkGEgtOB3oT2wogyj8r3lhHI=;
	b=qWd1RPNsZzADbnsFuLmhFkefUTJxgPxvfGZESkSdyMSFbQBDFn3MdzkiqABsvC0W81xS
	 WU4rZ+hVY+d9xvrhFb1QMpr7Fqc5I+kf0XscVM2rIS4vMlFbR4KOC3aJcETom08VTcLLV
	 9ajle8LgBBEh/025QjqJMtLHeMziq+qE0wqsemzp4oYVyvlSccgEGjrcDAkKV0/kj69k7
	 S7zzqCOwYvnahexqVtqT00UrEyRy6lvtW0WVZtxnjVZ5HtIrlgFw0E4h8aS7FvCtT64Hu
	 m1nEJPzTg0/ZpPZ2ZxY94XDB4uLF3jhXAnFfAbJIOrBDXIYYKKC5XlW/06atv4grU4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhYRGymR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7562A606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 22:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhYRGymR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040731F00936;
	Mon,  7 Dec 2026 22:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681084;
	bh=aAdaiucpjqQ4JA8Wsy5NkGEgtOB3oT2wogyj8r3lhHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HhYRGymRYaUllBYS1FvLAeZnJIziN07zPB90gi/h9lbW+9LC6sWd/YFLbnGQdC9y8
	 WsvIbjLHQhjPXgERAWP3CIwz03HigqIuEJ/ppycKNsTVdYYfivvI0r351rU65rR/he
	 NLGqvFO31BomBDHw2O/Mpz6Y+5S41GOgxsDgXCC8lK8uEQgDRW4yLVF6Ei1aAQI31G
	 Sy9u2z3LgmVdeZpP9V6sd3HWEZ0SZwt7WxfOrQ9c7OXH0fu3n599LEyDxWtAqDKt+X
	 uXcWr9nnK6KSLeZar50Q5g4y+lcYzKGJhfYt3GmIEn/C9BUjSmQ1VKKpXXVKL+ESd9
	 9ah77VjqV5L0g==
Message-ID: <sashiko-outbox-255234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] HID: uhid: convert read and write to iter based ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-nowait-hid-v1-1-78bec4a8b6c2@kernel.dk>
References: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
 <20261207-nowait-hid-v1-1-78bec4a8b6c2@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:04:41 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] HID: uhid: iter ops break documented multi-event
  readv()/writev() UAPI
- [Medium] HID: uhid: uhid_char_read()/write() block on devlock under
  IOCB_NOWAIT
- [Medium] HID: uhid: UHID_DESTROY -EAGAIN loops 128 times in io_uring
  due to EPOLLOUT
--

commit 3bfc2d4e43e5babccb3b600552eb2aa43c64ef85
Author: Jens Axboe <axboe@kernel.dk>

HID: uhid: convert read and write to iter based ops

This commit converts uhid's read and write file operations to iter-based
read_iter and write_iter callbacks, sets FMODE_NOWAIT on open, handles
IOCB_NOWAIT when waiting for events, and fails UHID_DESTROY with -EAGAIN
under IOCB_NOWAIT.

> diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
> index 37b60c3aaf66a..f152a2ec8ffa1 100644
> --- a/drivers/hid/uhid.c
> +++ b/drivers/hid/uhid.c

[ ... ]

> @@ -650,6 +652,7 @@ static int uhid_char_open(struct inode *inode, struct=
 file *file)
> =20
>  	file->private_data =3D uhid;
>  	stream_open(inode, file);
> +	file->f_mode |=3D FMODE_NOWAIT;
> =20
>  	return 0;
>  }

[Severity: Medium]
Can uhid_char_read() and uhid_char_write() still block on uhid->devlock
when IOCB_NOWAIT is set?

Both call mutex_lock_interruptible(&uhid->devlock) unconditionally.  While
uhid_dev_destroy() holds that lock across cancel_work_sync() and
hid_destroy_device(), uhid_hid_stop() queues UHID_STOP and wakes
uhid->waitq, sending a woken io_uring reader into the contended mutex.

Concurrent IOCB_NOWAIT writes also block on uhid->devlock before checking
the event type, stalling the caller's io_uring submission, task_work, or
SQPOLL thread for the duration of teardown.  Using mutex_trylock() and
returning -EAGAIN under IOCB_NOWAIT would avoid blocking.

[ ... ]

> @@ -758,7 +763,11 @@ static ssize_t uhid_char_write(struct file *file, co=
nst char __user *buffer,
>  		ret =3D uhid_dev_create2(uhid, &uhid->input_buf);
>  		break;
>  	case UHID_DESTROY:
> -		ret =3D uhid_dev_destroy(uhid);
> +		/* waits for the device to be torn down */
> +		if (iocb->ki_flags & IOCB_NOWAIT)
> +			ret =3D -EAGAIN;
> +		else
> +			ret =3D uhid_dev_destroy(uhid);
>  		break;
>  	case UHID_INPUT:
>  		ret =3D uhid_dev_input(uhid, &uhid->input_buf);

[Severity: Medium]
Will returning -EAGAIN here make io_uring spin 128 times before falling
back to io-wq?

When io_write() gets -EAGAIN, io_queue_async() arms poll via
io_arm_poll_handler().  uhid_char_poll() unconditionally reports EPOLLOUT
| EPOLLWRNORM, so polling immediately returns IO_APOLL_READY and requeues
the write with IOCB_NOWAIT still set.

This repeats the lock, memset(), userspace copy, and poll cycle
APOLL_MAX_RETRY (128) times until io_req_alloc_apoll() exhausts retries
and aborts to io-wq.  Unsupported event types hit the same loop because
io_write() converts -EOPNOTSUPP to -EAGAIN when IOCB_NOWAIT is set.

[ ... ]

> @@ -800,8 +809,8 @@ static const struct file_operations uhid_fops =3D {
>  	.owner		=3D THIS_MODULE,
>  	.open		=3D uhid_char_open,
>  	.release	=3D uhid_char_release,
> -	.read		=3D uhid_char_read,
> -	.write		=3D uhid_char_write,
> +	.read_iter	=3D uhid_char_read,
> +	.write_iter	=3D uhid_char_write,
>  	.poll		=3D uhid_char_poll,
>  };

[Severity: Critical]
Does switching uhid_fops to read_iter and write_iter break the documented
multi-event readv()/writev() UAPI?

Documentation/hid/uhid.rst specifies that readv()/writev() handle multiple
events in a single syscall, one per iovec.  Previously, vfs_readv() and
vfs_writev() used do_loop_readv_writev() to invoke uhid_char_read() or
uhid_char_write() once per iovec.

With read_iter and write_iter set, they use do_iter_readv_writev() and
pass the combined iov_iter in a single call.  uhid_char_write() then
processes at most one event (merging shorter iovecs or silently dropping
later ones) while returning the full combined count as if all succeeded.

Likewise, uhid_char_read() dequeues at most one event across the whole
vector and spills its bytes into later iovecs if the first is smaller than
sizeof(**uhid->outq).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-hid=
-v1-0-78bec4a8b6c2@kernel.dk?part=3D1
