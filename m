Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941523;
	b=OF2thB9YRQ9+0hvM7tpDoXsHSve6vo2M6udT1i2k4iKv0D69vaJpc4+Coyl8E8sNyEiT
	 ojdC/IIY3wIdlG7GR9Xbhh2tB1ohgNGuYu6Bm8rjWhcddYTwyXeoqp9MdkioyFS3G5bC/
	 4pEA6Nkq6asmDDXZh+XtkeOsiqxpK5DfJjWYTLkzBgEyBIieFdj9Cs8CJvRKsKE8cHLhR
	 Dp/TjstqoT+TPvpHlfRtL2v1geJAWOqVKjbsGalGAFbRlJkkuoZCH/SkpUubvF5biY4At
	 BLhsH74rnmrWr9Ua1XHCrLrzfUjKpdynxfIQ+/m7HTvkMEK723R1iB8Yqv7rXQHmvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941523;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1NWfUzN3TseR3IhQIeHrCzOmAtFfU/KBjMiD3KVpE/c=;
	b=wRzhShxbWh9CVbxHvm+/xhXsHNwmrXcc+JUOu1dHhKoPOX1NO9NkSk2SwFK2YHOr2LuK
	 gGsos1qe+M52ZKWr27ibmkUULdEkD6WQON3a3vPnhp1UBnPCb49uUloJlFdImUdyd0KKk
	 YEWO5nq1DM6Ix7az1fRPOC3e/yJhJwHKfEaZlVzVy7JPbek+qrfYUtmwSBVHZHYrSFi8w
	 itmXGs+T5LZnB04dY3H+sjgGZDmFMxvZe+9Ikn+mxF/0ku/BlR7ucgDP8nFFLL8ueC81W
	 16WM7U68AH02en9l5cBBru6c5HLXh4kw6b5i9muIOIIXkjLWu4/5jfsO2ogOeOP6l0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPV3fwyZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8DB606A68B
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 12:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPV3fwyZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79A61F000DA;
	Tue, 22 Dec 2026 12:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797941522;
	bh=1NWfUzN3TseR3IhQIeHrCzOmAtFfU/KBjMiD3KVpE/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GPV3fwyZSH4kjpckqufriDJuaBt3Fcz6dNErWEZ3HxDIUEd4X6fzQz7vP9+UuIMXO
	 uEInjIQ1QAqslxntZl7nED4EmUb9MMnp5XrV/aLeIbdyNlYq7+huIz3VToQAmGL4Hz
	 qAc/krSSJ4W31fGtXDqxO5KegPni8AOTQjTQv595hHhyJbv/8NJCY3+WwSg1HNL4TI
	 1gLBtXn0nnZQ/8PauufG8HKZ9VcD08MrFeu3D6GBCMH5rGY7Dc4c3hs/em13Ap4gAq
	 PtO6DDMIv6ZOiCmCr9FvjHBeNxyyEflC8xRWvbDpD0dGCprVIY6d5KGdRCFB2g+4y3
	 4O5dVbQySKRDA==
Message-ID: <sashiko-outbox-284240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: atmel_mxt_ts - validate T37 debugfs matrix size
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Weibin" <liuwb@xiaopeng.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222120148.2874076-1-liuwb@xiaopeng.com>
References: <20261222120148.2874076-1-liuwb@xiaopeng.com>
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
Date: Tue, 22 Dec 2026 12:12:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] input: atmel_mxt_ts: missing MXT_FAMILY_1386 bound in
  mxt_debug_init()
- [Low] input: atmel_mxt_ts: commit subject mislabels V4L2 T37 interface
  as debugfs
--

commit cd247be5a870730b636b9ed1b7d9a5d7c7ce8434
Author: Liu Weibin <liuwb@xiaopeng.com>

Input: atmel_mxt_ts - validate T37 debugfs matrix size

This commit adds matrix geometry validation in mxt_debug_init() before
allocating the T37 diagnostic buffer.

> Input: atmel_mxt_ts - validate T37 debugfs matrix size

[Severity: Low]
This driver does not use debugfs; mxt_debug_init() registers a V4L2 touch
capture device.  Should the subject say T37 diagnostic or V4L2 instead of
debugfs?

> diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/tou=
chscreen/atmel_mxt_ts.c
> index 35b7eaf12ae8e..47b9c5c11f258 100644
> --- a/drivers/input/touchscreen/atmel_mxt_ts.c
> +++ b/drivers/input/touchscreen/atmel_mxt_ts.c
> @@ -2706,6 +2706,13 @@ static void mxt_debug_init(struct mxt_data *data)
> =20
>  	dbg->t37_address =3D object->start_address;
> =20
> +	if (!info->matrix_ysize || data->ysize > info->matrix_ysize ||
> +	    (info->family_id =3D=3D MXT_FAMILY_1386 &&
> +	     info->matrix_ysize % MXT1386_COLUMNS)) {
> +		dev_err(&data->client->dev, "Invalid matrix size\n");
> +		goto error;
> +	}
> +
>  	/* Calculate size of data and allocate buffer */
>  	dbg->t37_nodes =3D data->xsize * data->ysize;

[Severity: Medium]
Can mxt_get_debug_value() still read past dbg->t37_buf on MXT_FAMILY_1386
when data->xsize * (info->matrix_ysize / MXT1386_COLUMNS) exceeds 512?

For MXT_FAMILY_1386, mxt_debug_init() allocates a fixed 24-page buffer
(MXT1386_COLUMNS * MXT1386_PAGES_PER_COLUMN, 512 u16 nodes per column).
With xsize =3D 33 and matrix_ysize =3D ysize =3D 48, the new check passes, =
yet
mxt_get_debug_value() indexes page 24 out of bounds.

mxt_convert_debug_pages() then copies those out-of-bounds kernel slab reads
into the V4L2 capture buffer returned to userspace.  Checking that
data->xsize * (info->matrix_ysize / MXT1386_COLUMNS) * sizeof(u16) fits in
MXT1386_PAGES_PER_COLUMN * sizeof(dbg->t37_buf->data) would prevent this.

The commit message also states that the buffer is sized with data->xsize
and info->matrix_ysize, which is inaccurate for MXT_FAMILY_1386.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222120148.2874=
076-1-liuwb@xiaopeng.com?part=3D1
