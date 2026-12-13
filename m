Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197813;
	b=yn191iQUvFEX2wwKs9796W2I7BViyoIVUFMcWXr22TbLPmZ/OI/1JsgSKZUJ/tN63DWX
	 baFLpFc4VLFjrPSMSWuUx5I5/A5sON5SJnPkXSZh5cHqZoUgCpQZKaGIydQrFVwSpTep9
	 xEwHkUFM9w9C61sbctNE5zm16auraB6ictTkutvJwbyAj3sEr4Bp/VUiRT6xcgM8BM0NU
	 t4xTn2bjYA6u0SB2G5IfKaYA8A9/DLNOLWm7DudhUSjxFFyCxi/0tRscSof8V2kQlJF3V
	 dsiV5EpPZooQahoRhn4ilhXqVXBUp2PYc7myx2nE1BvFyy9eYO0BOEIAVqVzTE+AbYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fXtYRoksGHR8h4thE3lOoUS5ycGPWN94GP+Ivtvtb4A=;
	b=42IJrvfJinJadODaQlw5hpE3DIMUBdK4s1gAJoYvlr1b7vLfyzJ5uoyRpjvFBAHVYllN
	 dOt732qy9T+3jRSvedj8pRSM8/qYxeORcuf76hIneb0o+ABFsPuGDuUYVVxg50snWoGRM
	 5hL6JtRMdoh/uSNMAjLZANa0pVn/6R9nYD9omcOLWj0UWTI4w772mJKmgryJcxiRjFHqw
	 rXtr8WrvDxFJjhFF2ML/+eraDl2GGeZeqGuN9RBRwEuHdQ9pxQd+GFDf0nKaRDM6TiHo+
	 ZjQQjwlrNtd/uirKxDhHepm+wOn21dNE7AfayB6892NIVbiHQdzkhez4FjBSMqcxaZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czMALKlO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3E0606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:36:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czMALKlO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683221F00936;
	Sun, 13 Dec 2026 21:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197813;
	bh=fXtYRoksGHR8h4thE3lOoUS5ycGPWN94GP+Ivtvtb4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=czMALKlOgqimnPrHyCG9fQkwu8UZ2gT59UD6/tN48E/4pgolEZyeOBp5ni1UeAeFG
	 HXCJiv5bTqofjPXJjKsoiUEcJZ+wLQRucvV6V+tEniKxfCuEMULUGK/mkcytYy0viI
	 9bQkG5SC2/VBF4TRJTYdtofuJBqcANfFHztCJ+CGYULkPlsCh9y/CjkJA5vRVtAAKt
	 m5rWRh6nCdHZ3EpWzWpK90w8h+JPCCBuie2KdwDxyIsPkhgwC68TycaJl/rqAaen18
	 QqoX8mWG7sB0MReoIoSWKLzOpZ5AOlwzZ8r3yYqIJotUwFORmv0hSI9wqgkQ1nMK2x
	 Wsg1ceyTgbzOg==
Message-ID: <sashiko-outbox-267293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 03/20] HID: asus: move functions above
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-4-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-4-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:36:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: asus: code-move commit silently changes
  asus_kbd_get_report() return
--

commit 2f9f160c364a6dcf69174246b44cdb57c641e67e
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: move functions above

This commit moves asus_find_report(), asus_report_len(),
asus_kbd_set_report(), and asus_kbd_get_report() earlier in
drivers/hid/hid-asus.c to avoid forward declarations.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 3d425d619cb66..edbc0080b5195 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
> @@ -182,6 +182,124 @@ struct asus_drvdata {

[ ... ]

> +/**
> + * asus_kbd_get_report() - Read a report sized from the descriptor
> + * @hdev: HID device
> + * @report_id: report ID to read
> + * @buf: buffer to store the report in
> + * @buf_size: size of @buf
> + *
> + * The transfer is performed at the exact report size the device declares
> + * for @report_id. The device may answer with a short read, and only the
> + * bytes that fit in @buf are copied into it.
> + *
> + * Return: count of data transferred, negative if error.
> + */
> +static int asus_kbd_get_report(struct hid_device *hdev, u8 report_id,
> +			       u8 *buf, size_t buf_size)
> +{
> +	size_t hw_len =3D asus_report_len(hdev, report_id);
> +	int ret;
> +
> +	if (!hw_len)
> +		return -EINVAL;
> +
> +	u8 *dmabuf __free(kfree) =3D kzalloc(hw_len, GFP_KERNEL);
> +	if (!dmabuf)
> +		return -ENOMEM;
> +
> +	ret =3D hid_hw_raw_request(hdev, report_id, dmabuf, hw_len,
> +				 HID_FEATURE_REPORT, HID_REQ_GET_REPORT);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* The device may return less than requested (short read). */
> +	memcpy(buf, dmabuf, min(buf_size, hw_len));
> +
> +	return ret;
> +}

[Severity: Medium]
Was the return-value change in asus_kbd_get_report() intentional in this
code-move patch?

The commit message describes only moving static functions above their
callers, yet the moved copy changes asus_kbd_get_report() and its
kernel-doc from returning 0 on success to returning ret, the byte count
from hid_hw_raw_request().

Because asus_kbd_get_functions() returns that value directly, its success
return value also changes from 0 to a positive byte count.  When buf_size
is smaller than hw_len, asus_kbd_get_report() copies only buf_size bytes
into buf while returning the raw transfer count, which can exceed buf_size.

Keeping the original return 0 here and splitting the return-value change
into a separate commit would keep this move purely mechanical.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D3
