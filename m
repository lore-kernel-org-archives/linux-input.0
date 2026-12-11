Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959605;
	b=oYNUPeh+y9UPYPeWatYpoMaqhsCEqsY2nnKDG7XO+W/911EGRqz+SIz46Sugeg0nVTGv
	 0LOvh8kSDcotTIEnQ4wnuY7F2nfQLPaXqu6yTZ0jUezXmwhHFBJryLOFkuEzTGBN/M2A0
	 x8H0Inu1QTgZgqB5KKZKfdL5faO0UYKod/rUWRLKI+aouHB/KWqPBoLKkV0RfWbInlatN
	 1nSjlH+3AKHYMUvSlZ217uYtc39ndHAIMw7ayc0vTf3PF8wzv0aEYpl2SL1R+X9C6AjiY
	 X9TOM/9HUwTm/EzTfb2AN4Iz6lVVF/rqV+knYcuBiqCjWmtCq6hMz+60UI+qpxFVgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959605;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TcAINdJrGO09AIvGDDVPmicUiUp0GkGUy6XlZL6GSL4=;
	b=mXcivcjIoaYpHGCu4NqdDpa4ax3NHkZfN0WSShLpYZLfAhwqiNhsdywnMg6B9Za+Tw4O
	 JBOcOlVz5a/j6rulB3N1YpcRVKTuv5xeU2WqJZgGpoyOLhHA896T8X9zWXCupp2HvBvDr
	 nsyRbvzHSCEJPqapmDJfCMoI9qOy5ueBJeMPA/Y2cG88oE+ecjyalzjY1qFT75h5HxD9n
	 8E8AhtM+k14eL4TSFGzzd6fEj3AqI9dNe92Fh48Ghe8oFcj0DdZOKb/bmz3wX0JwUFalP
	 g/FQ8fL4dtEkOZ8L0hk4WjxH5SpX1ROwdmZq0+EBnhLomSrRWQRm9KG0Jegan103jzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtciZSh7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B2C606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PtciZSh7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3465E1F0093B;
	Fri, 11 Dec 2026 03:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959605;
	bh=TcAINdJrGO09AIvGDDVPmicUiUp0GkGUy6XlZL6GSL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PtciZSh7O9RinPjwqN/f85h9TgaLdb1zAzEgUMYlWbl8WuSbAzXbAJcLqcMGHer86
	 RbdqE0Yf+cNyEcvXXCX8ZN/tIXBgmuf4jB9QKlmU1T7VjPxiH4vmetOGyLfhdDmk6x
	 MgJU81/7EYHznE10NETurTj46utqBrv/JNbgO2b6PqorzI5IIYSOt+mn2cPoTRamdg
	 BcHaamat75a1aRASw2eqMc9NNCY/0ktrYN7hnvTgLUT7jgfSQLtzuIPeCUU3JNrrBz
	 aKP1jiEaN8F/kiHWL2RwQgWv8OFNcSzVYHFXeLJU9HxaLBtVNZLAH6WvvR01UA3fCq
	 i0yU7lbTbqOeA==
Message-ID: <sashiko-outbox-262505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 35/44] HID: pidff: Support Effect Start Solo operation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-36-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-36-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:26:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: pidff: requiring Op Effect Start Solo breaks probe
  without 0x7a
- [Low] HID: pidff: unused solo parameter and dead code in
  pidff_playback_pid()
--

commit 497389c36bb01880bf00c96c648de231a691d49f
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Support Effect Start Solo operation

This commit adds the Op Effect Start Solo usage (0x7a) to
pidff_effect_operation_status and extends pidff_playback_pid() with a
solo parameter, passing false from all existing callers.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 608c0e770acd8..2a47001b9f59e 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -154,8 +154,9 @@ static const u8 pidff_effect_pid_to_ff[] =3D {
>  static const u8 pidff_block_load_status[] =3D { 0x8c, 0x8d, 0x8e };
> =20
>  #define PID_EFFECT_START	0
> -#define PID_EFFECT_STOP		1
> -static const u8 pidff_effect_operation_status[] =3D { 0x79, 0x7b };
> +#define PID_EFFECT_START_SOLO	1
> +#define PID_EFFECT_STOP		2
> +static const u8 pidff_effect_operation_status[] =3D { 0x79, 0x7a, 0x7b };

[Severity: Medium]
Can adding 0x7a to pidff_effect_operation_status regress existing PID
devices whose report descriptor omits Op Effect Start Solo?

pidff_find_special_fields() requires every entry in
pidff_effect_operation_status to be present:

drivers/hid/usbhid/hid-pidff.c:pidff_find_special_fields() {
    ...
	if (PIDFF_FIND_SPECIAL_KEYS(operation_id, effect_operation_status,
				    effect_operation_status) !=3D
	    ARRAY_SIZE(pidff_effect_operation_status)) {
		hid_err(pidff->hid, "effect operation identifiers not found\n");
		return -1;
	}
    ...
}

With ARRAY_SIZE(pidff_effect_operation_status) growing from 2 to 3, any
device that only exposes 0x79 and 0x7b fails pidff_find_special_fields()
and pidff_init_fields() with -ENODEV, breaking force-feedback setup and
failing probe completely in universal_pidff_probe().

Treating PID_EFFECT_START_SOLO as optional by only requiring
operation_id[PID_EFFECT_START] and operation_id[PID_EFFECT_STOP] to be
non-zero (and checking operation_id[PID_EFFECT_START_SOLO] before using
it in pidff_playback_pid()) would avoid breaking those devices.

[ ... ]

> @@ -1024,10 +1025,17 @@ static bool pidff_needs_playback(struct pidff_dev=
ice *pidff, int effect_id, int
> =20
>  /*
>   * Play the effect with @pid_id @n times
> + * TODO: support infinite value for loops
>   */
> -static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, i=
nt n)
> +static void pidff_playback_pid(struct pidff_device *pidff, int pid_id, i=
nt n,
> +			       bool solo)
>  {
> -	const u8 op =3D n ? PID_EFFECT_START : PID_EFFECT_STOP;
> +	u8 op =3D PID_EFFECT_STOP;
> +
> +	if (n && solo)
> +		op =3D PID_EFFECT_START_SOLO;
> +	else if (n)
> +		op =3D PID_EFFECT_START;

[Severity: Low]
Is the solo parameter in pidff_playback_pid() needed yet?

Every caller (pidff_playback(), pidff_erase_effect(), and
pidff_autocenter()) hardcodes solo to false, and no later patch in the
series passes true, leaving the PID_EFFECT_START_SOLO branch dead code.

It may be cleaner to defer this until the input FF API supports Effect
Start Solo.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D35
