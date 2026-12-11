Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958930;
	b=f45JUi1m5QpiyJxWjahUmaZY4pqlnbed5BVrYUmLcDnD2PWFWl7cG3DS9iWrRt38pX6m
	 tTZL2pSmw6237Heo81H934h1cmZhlAx+xXiCm6BO706BDTSFyB2/hW18qyR+Fs1UOUmBO
	 pSEZXs79NLqJlqmbHAfXb9RUyNNhmnfCMTxP+c8VWdQLQjLGmihYyf7yxyfGXn+GYrwcS
	 wnR7mSFPueII2q51Oup9PXEzKowXecT/xqauCnY0TrVi7CgJULeY82+53+iKcqHLVrFVW
	 dc8UtgLiMdhHw0Cc0DHeMkNgfbRRIV4AyS5TLK9/ZG0iVti5wY6HDYJfr4+ShyO0mow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wfXfk44q/l0dllZfWxqQEpd4wyGNU0qZy5vvdVKlI78=;
	b=vO4MPuRqvWVWmI1ynCPUv7n8ElLqZYnIyRFlOoLJ2/rMsAbGeqwooYDlvJ23n2CHHEqj
	 qUOJ6x6TuWq4Ay7GRLj2q1uc4uCp/Gk5KtCwBMzNrrDg/zaavqhD4+qswhQQPaKvH+emS
	 QKSCG/0PfaGVjdDCMdhhI176JonF6i2LhtAETA4TwBZPNRGDg/93gwuEVoKz3eqVsTl3f
	 guYPes6xPSabX/kAPt/qzjqj2loStke3xyipDaFnmokBxw9/Qu6EOnjOw9ps1aZi7TxBi
	 qz63pK2MZ9UFp9E1d2ba6SXDolgmMOQcQTZlBmnl5dkMkjcEZU7+jK4oF7zPJlxbUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni+5MxKQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824AC606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ni+5MxKQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E260E1F0092B;
	Fri, 11 Dec 2026 03:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958930;
	bh=wfXfk44q/l0dllZfWxqQEpd4wyGNU0qZy5vvdVKlI78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ni+5MxKQRcr4isdZRdNyPRoCRk806NQ0ycRTjDyhGKDE6FfV+cFs69sXuzhmSE9ea
	 g49VCtFbmBQAlFzNQ3dwobVSyfw7LybRXyheMbHdriD9q9zrnqcjs8KZOzUiLotgUl
	 rYsOnZXTPfY+upaFICeHU1W4VWNY01vMRGFmUHVgV0ODAP3I9o4yNvlfzVDwTsj3rR
	 KFZdpEHBAiHzPpTKf9O9pUZvvoU9ajtRNO065D3xKhGA9aGUxucuLsw9w9FBVWnrBG
	 0ygWaZGlzT4vStKOIaffCWTfcf59LBoqSxm6b1CM/zpRroCdyiX6X+yXdJx3ee/bE9
	 JmyJA4b5vASow==
Message-ID: <sashiko-outbox-262450@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 18/44] HID: pidff: Keep track of device's max effects
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-19-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-19-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:15:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: pidff: u8 truncation of max_effects in
  hid_pidff_init_with_quirks()
--

commit e9de2f6f60c0433dba859ebdf30a23c5e80228f6
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Keep track of device's max effects

This commit adds a u8 max_effects field to struct pidff_device and replaces
the local int max_effects variable in hid_pidff_init_with_quirks() with it.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 74a8030278014..1e27ec0dae533 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -246,6 +246,7 @@ struct pidff_device {
> =20
>  	u32 quirks;
>  	u8 effect_count;
> +	u8 max_effects;
>  	u8 axis_count;
>  };

[ ... ]

> @@ -1748,14 +1748,12 @@ int hid_pidff_init_with_quirks(struct hid_device =
*hid, u32 initial_quirks)
>  	if (error)
>  		goto fail;
> =20
> -	max_effects =3D
> +	pidff->max_effects =3D
>  	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
>  	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
>  	    1;
> -	hid_dbg(hid, "max effects is %d\n", max_effects);
> =20
> -	if (max_effects > PID_EFFECTS_MAX)
> -		max_effects =3D PID_EFFECTS_MAX;
> +	pidff->max_effects =3D umin(pidff->max_effects, PID_EFFECTS_MAX);

[Severity: Medium]
Can assigning the logical range directly to u8 pidff->max_effects truncate
values >=3D 256 before umin() clamps them to PID_EFFECTS_MAX?

logical_minimum and logical_maximum in struct hid_field are 32-bit
integers.  For a device with a 0..255 range (256 effects), the result wraps
to 0 and input_ff_create() fails with -EINVAL, while a range like 0..256
wraps to 1 and under-allocates effect slots.

Clamping the expression to PID_EFFECTS_MAX before storing it into
pidff->max_effects would avoid the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D18
