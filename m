Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682363;
	b=sqjF42AD65m+VrzQSXaeeI/cedplnLjuzkgwpeNi/ZHUGRrOmUFew5OxDLXjLZwQDDA9
	 V6dR6GPrFwtpja219slY2nSHk3NUzxhUn1I++2CH4dUPi4T4Gk+ZNRjoa+8n/kOboqQbF
	 dzFogM7FcT81SEraDFFUPo9lMrDip5F69gIxY1sjv9vend2s2KSY72GUkRodyyjxyEARs
	 TvBZ8ivm3no7B/NfKS4rKf0512LxMRquzbv5Lybg8vYpofeDvHV7GgWRZ3bNIN+B3w0U0
	 Hm2Venj8IYjQcb1wtT3b5vlDr3S1XO0s7VE+3imvXhWnoxeWCfkOxFMSb0EoqiCHH2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XAv47+wSvyuPpO9zRVYVXhSH+9mEwXM0De6eRPEU2mk=;
	b=be5udIR0fVKHFYipnPwajOm/lGE4OmuViaY7M0dJTWzRJ6m1qM9+71hwLR+Ex3uQbK83
	 VR0FkFe0Rr9ors2HP0/cNJMREE2enw/sP2eovAxwxOtix8wMDXBbTDOHW5heWMb4lLNb3
	 mwN5kxrXX3jVdomgBTWanyr8l367mRB+Tke5OxtqVCzNpRsU//YdOlSH1ARnhn85smidw
	 hOqL73MBxMvJKFm+CUbCofbYgG2HYn2DXl580NS5IFwU01y78btQr9gm7yMmCAx40XQ4D
	 0KDxRZLRKgAmO4XxCklvHAYeAgEpbfYb84D61/q6x7sGJ7VGad0K8BfAF3OBvPYDp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AF9imHtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17143606A686
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AF9imHtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4EEB1F0093B;
	Mon,  7 Dec 2026 22:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682362;
	bh=XAv47+wSvyuPpO9zRVYVXhSH+9mEwXM0De6eRPEU2mk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AF9imHtf+yGhAtyqPWP6twF1hDexCEobvrhfhu5y1Me5LXxqxTOekAIQiPgw6PF3i
	 GsVlSro3vOLEwzvOF7xeJQs1bTCl/5gJI0Ap0LGCIiw1mhC2mB46vhgaQn+2OFYhOY
	 Y4docc+XEXxyy+qsr0c5SRO6rndhxFeXMfXoWMjnTVGPHGZ8ULjTXZmVLsg2l8tnWk
	 dT1AqMO9YtQ2d6PfZAz/DJAMAG1rHxCqt2TZqB3XidWz3lh2QGvInGJX9CykK5OK9A
	 FnH7gh9ZBRwEAuVOD5dpPUoWTnn5RBpWXw3dvlhz3jLL6W6OzpFJ2sBA0+HIw4G6fQ
	 YIb3PAO2CVOBQ==
Message-ID: <sashiko-outbox-255286@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] HID: hidraw: convert read to read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207-nowait-hid-v1-2-78bec4a8b6c2@kernel.dk>
References: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
 <20261207-nowait-hid-v1-2-78bec4a8b6c2@kernel.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:26:02 +0000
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
- [Medium] HID: hidraw: FMODE_NOWAIT breaks RWF_NOWAIT semantics on
  io_uring writes
- [Medium] HID: hidraw: IOCB_NOWAIT checked after signal_pending() and
  add_wait_queue()
--

commit 5af9c84da48ae0653112fb4d997da6ee335b1981
Author: Jens Axboe <axboe@kernel.dk>

HID: hidraw: convert read to read_iter

This commit converts hidraw_read() to read_iter so it can honor
IOCB_NOWAIT and sets FMODE_NOWAIT on opened hidraw files, while keeping
writes on ->write.

> diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
> index 9129fabed1813..66f43ea154dc3 100644
> --- a/drivers/hid/hidraw.c
> +++ b/drivers/hid/hidraw.c

[ ... ]

> @@ -68,7 +71,8 @@ static ssize_t hidraw_read(struct file *file, char __us=
er *buffer, size_t count,
>  					ret =3D -EIO;
>  					break;
>  				}
> -				if (file->f_flags & O_NONBLOCK) {
> +				if (file->f_flags & O_NONBLOCK ||
> +				    iocb->ki_flags & IOCB_NOWAIT) {
>  					ret =3D -EAGAIN;
>  					break;
>  				}

[Severity: Medium]
Should IOCB_NOWAIT and O_NONBLOCK be checked before add_wait_queue() and
signal_pending(current) when list->head =3D=3D list->tail?

Because signal_pending(current) runs first, an empty IOCB_NOWAIT read with
any pending signal returns -ERESTARTSYS instead of -EAGAIN.  io_uring
converts that to -EINTR via io_fixup_restart_res(), failing IORING_OP_READ
instead of arming async poll and terminating IORING_OP_READ_MULTISHOT.

Checking IOCB_NOWAIT inside the waitqueue block also makes every empty
non-blocking read take list->hidraw->wait.lock twice with IRQs disabled,
contending with hidraw_report_event().  Handling !list->hidraw->exist and
O_NONBLOCK/IOCB_NOWAIT before add_wait_queue() avoids both issues.

[ ... ]

> @@ -319,6 +323,7 @@ static int hidraw_open(struct inode *inode, struct fi=
le *file)
>  	list_add_tail(&list->node, &hidraw_table[minor]->list);
>  	spin_unlock_irqrestore(&hidraw_table[minor]->list_lock, flags);
>  	file->private_data =3D list;
> +	file->f_mode |=3D FMODE_NOWAIT;
>  out_unlock:
>  	up_write(&minors_rwsem);
>  out:

[Severity: Medium]
Does setting FMODE_NOWAIT unconditionally break RWF_NOWAIT semantics for
io_uring writes while hidraw_ops still uses blocking ->write?

io_write() calls kiocb_set_rw_flags(), which only checks FMODE_NOWAIT and
does not check file->f_op->write_iter, so RWF_NOWAIT writes are now
accepted instead of returning -EOPNOTSUPP.

On non-O_NONBLOCK descriptors, loop_rw_iter() returns -EAGAIN and
io_write() completes the CQE with -EAGAIN; since hidraw_poll() always
reports EPOLLOUT, userspace that polls and retries livelocks.

On O_NONBLOCK descriptors, loop_rw_iter() calls hidraw_write() directly,
blocking synchronously on minors_rwsem and HID device I/O despite
RWF_NOWAIT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nowait-hid=
-v1-0-78bec4a8b6c2@kernel.dk?part=3D2
