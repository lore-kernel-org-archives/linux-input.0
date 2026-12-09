Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842726;
	b=Em+8lCCPrnfvxcdeOaF3neiZh5wBOW+P9KhNKSuPDUhmQb03Q+7pusyiDrS0KLgZNYRe
	 OuvWFWDtYEB2q6s+u6iYqG7pVDJZ9/oexJeydvvC3SYDFkVCFN7qyEvVTUZv4D59M9Oah
	 atWSno6Lo7esB4v49hZy7mwHejlXmKnS91cUDTA7tF+VmU83KvQ7Z/mRtZOwpidB7kHtl
	 cuOvyc14Za9wMfdFv4ZgsokbRz9OIBA3RSR7SlO8FXpAnz3prx20QJP8hutOwDk9NZ41v
	 /nXBbctNqbQIT/wiEDIHo8ewXgolWGvp9FrcIF2CR9+7nH1jHQZoQtp6ygjo2O2p5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UYgcZBqU9kWrcwpGslaaLN+FeBuoMHy+mQlaHW1v9Qg=;
	b=l607QccC9/aOSRPaR+qgB4dQJ976nqUFPJTJi6lM/OXBt9zPgaFrZYm7h9pldfieugtj
	 /M6kdpZWiu57DIbkLKYdA9CnRQmljbONB5YLrbzUL7fj4kVPK0MsG1PO2qcqRQ3bWjAIx
	 cU3Nb0JwN8SoWoBruFCYFy+jxt4OvOdP3nD1EKm+UrKIC6EIjPW/L7q/QuEix6cK/eaHD
	 qOUCEStOsn/GWfR1lcsXjawmxrTk05E4B0qs0VeYf5XgKo6N3mn63Y6wAItV4QZ5yvd+R
	 Cd8K2MCAp9Etv9K4Qap4i17ukzvSz56tUo2vrPDTPlBth7os4Hwgb7maOXaU52uZS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CN+Lcrde;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94813606A31A
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CN+Lcrde
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12B521F0092B;
	Wed,  9 Dec 2026 18:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842726;
	bh=UYgcZBqU9kWrcwpGslaaLN+FeBuoMHy+mQlaHW1v9Qg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CN+LcrdeFCOK2pHknE6ISqDVL7/ts6jfE/hOjxpGqW/DLl75yox/c+7YqMBHDOGNq
	 57o3NGgO1KYBzW6L5go+2TQVAFAAzZZ4bu5FyJmerRgN4LuVSW9Xkuv2UCKUdaCTcu
	 16hJYTx71N6Bi/Cx+JQZU9F5OMthARJObMufJ4yNArfKZ/OcZbpvB/UzH3jQWrpNia
	 C0UmNL6obLmeel1S/Mpw7KbO5KKqzAfgZjRM2SU/ATmyMSnGPpXULqtzjVuH9iVwB7
	 QIsP1WyB0rP4SpoFIY4B467cAAKhMQjqBtfPHEti9dVkDcMHyxPbWWjb0IFOhGk0wC
	 238GlZWf8+16A==
Message-ID: <sashiko-outbox-259406@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] HID: uhid: convert read and write to iter based
 ops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-nowait-hid-v2-1-6e2d6e83abfb@kernel.dk>
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
 <20261209-nowait-hid-v2-1-6e2d6e83abfb@kernel.dk>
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
Date: Wed, 09 Dec 2026 18:58:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: uhid: uhid_per_segment() splits ITER_BVEC/ITER_FOLIOQ at
  page boundaries
- [High] HID: uhid: uhid_read_event() -EAGAIN on devlock stalls
  multishot/EPOLLET reads
- [High] HID: uhid: uhid_lock() trylock -EAGAIN loses multishot read
  wakeups
--

commit 1305c058339969f5f47923462aa64eb62b9dc2b9
Author: Jens Axboe <axboe@kernel.dk>

HID: uhid: convert read and write to iter based ops

This commit converts uhid's ->read and ->write file operations to ->read_it=
er
and ->write_iter, sets FMODE_NOWAIT on open, and handles IOCB_NOWAIT without
blocking on event waits, devlock, or UHID_DESTROY.

> diff --git a/drivers/hid/uhid.c b/drivers/hid/uhid.c
> index 37b60c3aaf66a..d5cb3e7bbb2cb 100644
> --- a/drivers/hid/uhid.c
> +++ b/drivers/hid/uhid.c

[ ... ]

> @@ -669,10 +672,51 @@ static int uhid_char_release(struct inode *inode, s=
truct file *file)
>  	return 0;
>  }
> =20
> -static ssize_t uhid_char_read(struct file *file, char __user *buffer,
> -				size_t count, loff_t *ppos)
> +/* Device creation and teardown hold devlock, don't wait for IOCB_NOWAIT=
 */
> +static int uhid_lock(struct uhid_device *uhid, struct kiocb *iocb)
>  {
> +	if (iocb->ki_flags & IOCB_NOWAIT)
> +		return mutex_trylock(&uhid->devlock) ? 0 : -EAGAIN;
> +
> +	return mutex_lock_interruptible(&uhid->devlock);
> +}

[Severity: High]
Can returning -EAGAIN from uhid_lock() lose wakeups for
IORING_OP_READ_MULTISHOT?

uhid_char_poll() reports EPOLLIN whenever uhid->head !=3D uhid->tail, and
uhid_queue() is the only place that wakes uhid->waitq.  During UHID_DESTROY,
uhid_dev_destroy() holds uhid->devlock while uhid_hid_stop() queues UHID_ST=
OP
and wakes uhid->waitq:

CPU0 (UHID_DESTROY)               CPU1 (IORING_OP_READ_MULTISHOT)
uhid_write_event()
  uhid_lock()  /* takes devlock */
  uhid_dev_destroy()
    ... -> uhid_hid_stop()
      uhid_queue(UHID_STOP)
        wake_up_interruptible(&waitq)
                                  io_poll_check_events()
                                    io_read_mshot()
                                      uhid_read_event()
                                        uhid_lock() -> -EAGAIN
                                    return IOU_POLL_NO_ACTION  <-- parked
  mutex_unlock(&uhid->devlock)    /* waitq not woken; UHID_STOP stranded */

Because io_read_mshot() treats -EAGAIN as an empty queue and releasing
uhid->devlock never wakes uhid->waitq, the multishot reader sleeps
indefinitely with UHID_STOP stranded in uhid->outq.  For single-shot
IORING_OP_READ and concurrent IORING_OP_WRITE under devlock contention,
returning -EAGAIN while uhid_char_poll() still reports EPOLLIN/EPOLLOUT also
spins through up to APOLL_MAX_RETRY (128) task_work poll retries.

> +
> +/*
> + * One event is handled per read() or write(), and readv() and writev() =
are
> + * documented to handle one event per segment. That's what the VFS does =
for
> + * ->read() and ->write(), do the same here.
> + */
> +static ssize_t uhid_per_segment(struct kiocb *iocb, struct iov_iter *ite=
r,
> +				ssize_t (*fn)(struct kiocb *, struct iov_iter *))
> +{
> +	ssize_t ret =3D 0;
> +
> +	do {
> +		size_t len =3D iov_iter_single_seg_count(iter);
> +		struct iov_iter seg =3D *iter;
> +		ssize_t nr;
> +
> +		iov_iter_truncate(&seg, len);
> +		nr =3D fn(iocb, &seg);
> +		if (nr < 0) {
> +			if (!ret)
> +				ret =3D nr;
> +			break;
> +		}
> +		ret +=3D nr;
> +		iov_iter_advance(iter, nr);
> +		if (nr !=3D len)
> +			break;
> +	} while (iov_iter_count(iter));
> +
> +	return ret;
> +}

[Severity: High]
Does uhid_per_segment() split ITER_BVEC and ITER_FOLIOQ buffers at physical
page or folio boundaries?

iov_iter_single_seg_count() returns a single bio_vec or folio length for
ITER_BVEC and ITER_FOLIOQ rather than a userspace iovec boundary.  On 4 KB
page systems, a 4376-byte struct uhid_event passed via IORING_OP_READ_FIXED
or IORING_OP_WRITE_FIXED spans at least two bio_vec segments built by
io_import_fixed().

On IORING_OP_WRITE_FIXED, the first iteration truncates and zero-pads the
event at the page boundary, and the second iteration feeds the remaining
payload bytes into uhid_write_event() as a new uhid_event with arbitrary
payload bytes interpreted as uhid_event.type.  On IORING_OP_READ_FIXED, the
first iteration copies only the first page before freeing
uhid->outq[uhid->tail], losing the rest of the event, and the second
iteration reads the next event into the tail of the same buffer.

Should uhid_per_segment() only split iter_is_iovec(iter) ||
iov_iter_is_kvec(iter) and pass page-backed iterators whole?

[ ... ]

> @@ -692,7 +736,7 @@ static ssize_t uhid_char_read(struct file *file, char=
 __user *buffer,
>  			return ret;
>  	}
> =20
> -	ret =3D mutex_lock_interruptible(&uhid->devlock);
> +	ret =3D uhid_lock(uhid, iocb);
>  	if (ret)
>  		return ret;

[Severity: High]
Can propagating -EAGAIN from uhid_lock() here stall EPOLLET and multishot
readers while events are already queued?

When uhid->head !=3D uhid->tail and a concurrent write (such as UHID_INPUT2=
 or
UHID_CREATE2) holds uhid->devlock, an EPOLLET reader draining with
preadv2(..., RWF_NOWAIT) or an IORING_OP_READ_MULTISHOT reader receives
-EAGAIN and stops draining.  Because mutex_unlock(&uhid->devlock) does not
wake uhid->waitq, a queued UHID_GET_REPORT or UHID_SET_REPORT event remains
unread until __uhid_report_queue_and_wait() hits its 5-second timeout and
fails with -EIO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-hid=
-v2-0-6e2d6e83abfb@kernel.dk?part=3D1
