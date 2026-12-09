Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842533;
	b=DCI848cZiNQKTnQFiwRtsJCrSwLHc6/GmXRpy4JMxR103ortXpioPERZEpxyJFxBJ9Mz
	 1eBysHhzyVl/eB+1Z48D0UJH9XV4uWxv6pPbZo45npd8jCJRWla5wQ0qYlkLR4RxUZFHp
	 N9BUQe6MBIe7kRakvwf+KYCYGxBCQtiDjL/LtfKMwty9J/XUNqwIZRBmyBq58YPorxDIV
	 PHcSuHFNSozGqU165BvE7N2gFOvSORgmnV9+zTYo3cmtm8IuwJ8EsBW1Jgd4kTsojoGML
	 AYLNDHgDLO6pk1w8Q9AbbAG2mEuHmMmCYXolXi3dfeMCZvd9t6qygLvk2lk4vHUo/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842533;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aw9fXWo60UGMhAUYUyNgmDHQHsZWxs5+By4PiDd5jcA=;
	b=XcSABT+kCVyyvJ5NM0cVm6Zv+QxLjjSGeN6eFjJVyYZIUch2QiOx2zKPT6VALrR5qxes
	 HGuVavsg6aHpDL/jLAXAds6NM5fHj/L3N6r1JjPHM1lLi4XrzaSZKVG95OcfDBf3h/I1A
	 /2ep7E7GdTOw4FGQf5T3zUQsnJIMS1B45MzAVqaMUhnYjf5uai7fAQtYz9BcRXsxPNVCu
	 q0iaBqg7C9AmwtbBF6yYIbJwH+g2w1DFfwQHUOwZlfuHO8E1wr5iA8lKP+AHYfDoItABB
	 cXZE3bt9wKDCkLHHtQr6oc09ujmJfb4xPeP1Ubog59mwvk878EVLCyIzc6w5/he60hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSYUSsLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C99606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSYUSsLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38DC1F00936;
	Wed,  9 Dec 2026 18:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842533;
	bh=aw9fXWo60UGMhAUYUyNgmDHQHsZWxs5+By4PiDd5jcA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bSYUSsLjxcSLsp55I2CGDMGsV0kpDgZu/M87vVuo9enWOL/VzUu6hh+THsw9RerCF
	 gbJDM7jCibGtntw54lov5G2ZUxhRvBUgifhRYL+eKxblsvhJw1yue2iB2Kbk5O6roc
	 uad9ZrvLkMGvFeFnxzdjJK1TU7DCkvMJJc00nZ767OA7Y8KSP+IGPQw9G4Pr+zYqmL
	 0hoIUFx3MdDTUSjo33u8+Ghs+g9v0aFHvoPZrpiiCOFrlqhv/iyX2tVYV9aJcN6Uro
	 Vmg1w4VDjiNumxs59uVGhCfAyPuWvWq8gixFowbJX+3i7ESrUwDDa7nFlbO2lxl79S
	 GmTnn/j8Molxw==
Message-ID: <sashiko-outbox-259396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] HID: hidraw: convert read to read_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Axboe" <axboe@kernel.dk>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209-nowait-hid-v2-2-6e2d6e83abfb@kernel.dk>
References: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
 <20261209-nowait-hid-v2-2-6e2d6e83abfb@kernel.dk>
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
Date: Wed, 09 Dec 2026 18:55:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: hidraw: hidraw_read() splits ITER_BVEC buffers at page
  boundaries
- [Medium] HID: hidraw: FMODE_NOWAIT breaks RWF_NOWAIT semantics on
  io_uring writes
- [Medium] HID: hidraw: zero-length reads discard queued reports and
  loop indefinitely
--

commit aabed8ef8f279baf49fcb188ef427451e00e6465
Author: Jens Axboe <axboe@kernel.dk>

HID: hidraw: convert read to read_iter

This commit converts hidraw's ->read handler to ->read_iter, adds
IOCB_NOWAIT support, and sets FMODE_NOWAIT on open while keeping
->write unchanged.

> diff --git a/drivers/hid/hidraw.c b/drivers/hid/hidraw.c
> index 9129fabed1813..7af4ea8af1a3d 100644
> --- a/drivers/hid/hidraw.c
> +++ b/drivers/hid/hidraw.c

[ ... ]

> @@ -107,6 +112,35 @@ static ssize_t hidraw_read(struct file *file, char _=
_user *buffer, size_t count,
>  	return ret;
>  }
> =20
> +/*
> + * One report is returned per read(), and per segment for readv() as the=
 VFS
> + * calls ->read() once per segment. Do the same here.
> + */
> +static ssize_t hidraw_read(struct kiocb *iocb, struct iov_iter *to)
> +{
> +	ssize_t ret =3D 0;
> +
> +	do {
> +		size_t len =3D iov_iter_single_seg_count(to);
> +		struct iov_iter seg =3D *to;
> +		ssize_t nr;
> +
> +		iov_iter_truncate(&seg, len);
> +		nr =3D hidraw_read_report(iocb, &seg);

[Severity: High]
Can iov_iter_single_seg_count() split an ITER_BVEC read across physical
page boundaries and truncate the HID report?

io_import_fixed() represents a contiguous registered buffer for
IORING_OP_READ_FIXED as a multi-segment ITER_BVEC whenever it spans a
page or folio boundary, and iov_iter_single_seg_count() returns only the
first bio_vec slice.

hidraw_read_report() then copies that slice, frees the queued report,
and advances list->tail, discarding the remainder.  Because nr =3D=3D len,
the loop continues into the next page and places a second report into
the rest of the same buffer.

Before this patch, loop_rw_iter() passed the full contiguous fixed
buffer to ->read() in one call.  Restricting per-segment splitting to
iter_is_iovec() and iov_iter_is_kvec() would preserve readv() semantics
without breaking ITER_BVEC or ITER_FOLIOQ callers.

> +		if (nr < 0) {
> +			if (!ret)
> +				ret =3D nr;
> +			break;
> +		}
> +		ret +=3D nr;
> +		iov_iter_advance(to, nr);
> +		if (nr !=3D len)
> +			break;
> +	} while (iov_iter_count(to));

[Severity: Medium]
Can a zero-length read discard queued HID reports and loop until the
buffer is empty?

Because hidraw_read() uses a do-while loop and does not skip zero-length
segments, a zero-length io_uring read now reaches hidraw_read_report()
with count =3D=3D 0, whereas loop_rw_iter() previously returned 0
immediately.

With count =3D=3D 0, len and ret stay 0 while hidraw_read_report() frees
each queued report and advances list->tail.  The while (ret =3D=3D 0) loop
then drains every queued report and either returns -EAGAIN or blocks
indefinitely while discarding incoming reports.

[ ... ]

> @@ -319,6 +353,7 @@ static int hidraw_open(struct inode *inode, struct fi=
le *file)
>  	list_add_tail(&list->node, &hidraw_table[minor]->list);
>  	spin_unlock_irqrestore(&hidraw_table[minor]->list_lock, flags);
>  	file->private_data =3D list;
> +	file->f_mode |=3D FMODE_NOWAIT;

[Severity: Medium]
Does setting FMODE_NOWAIT unconditionally break RWF_NOWAIT write
semantics for io_uring?

io_write() -> io_rw_init_file() -> kiocb_set_rw_flags() accepts
RWF_NOWAIT based solely on FMODE_NOWAIT, without checking for
->write_iter.  When io_write() falls back to loop_rw_iter(),
non-O_NONBLOCK fds complete with -EAGAIN instead of -EOPNOTSUPP.

Because hidraw_poll() unconditionally reports EPOLLOUT | EPOLLWRNORM,
callers that poll and retry on -EAGAIN will livelock.  On O_NONBLOCK
fds, loop_rw_iter() skips the IOCB_NOWAIT check and calls blocking
hidraw_write() inline.

Only setting FMODE_NOWAIT when !(file->f_mode & FMODE_WRITE), as
fs/nfs/file.c does, would keep RWF_NOWAIT writes returning -EOPNOTSUPP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-nowait-hid=
-v2-0-6e2d6e83abfb@kernel.dk?part=3D2
