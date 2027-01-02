Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798871345;
	b=ogm41VWsAMOHdv8AbzT+gMXLMSADTPjJRNmu0eEkHHDEFxPw37bWIP0iVI3A1K1GXQox
	 5fktuya+z7Xy9c4ybHunB1z69pAjBIr0BLH6DSSKGWMlLYyC6UIVCLJft3bbfATqj3iFX
	 l7V2TLa44FU2/ItXqOIJYy0OTPlfAFUO8xb1UClhHKpM6mTVWEhdvethX9FAKLgOBiOHY
	 3G5qaN1AoEG5W1YswyZanOCW7GRroh5o80IZIioL2XvNQDEHvVgiUG4/bXQ8Ih1wlLrpe
	 VVTYRRRIKOCYH0/8cdmgoJ7WalcZW1IQgdsFjaxTgL1qhkGDhI4WWK7h+rsE70wW7jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798871345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DYBowhhCciePc7+XP7T4pdZpX/NAZ9w7oHra9NNRiUs=;
	b=YAO2xuCR0HU8Ix85JAjyo1rkEJzvTUSKKSRXoiY+ltCEFOoDywjN41qs0k1rmCnV1uk7
	 fhrcnFUAKFO4Ow65DV0clGastE3sbUTorA3vTzRBTebi1FyukzOvxkYMdNftIM9IrYZan
	 A0OpJLkOhA3/IV/zMi5Kec2GQ2lMi6enuH1+/r+N0RcPqmyFQo2sYcb0C7bVxaQYi1iec
	 c6OXHWKSvRqxjlv5ovl4Wkb7O82/g1tM91FvRVTcW54+SUipIgw2HORdOA7kkgrB79fi4
	 Duf2F5LDhhzs0ooEBRK7qLMIENTiuwQeYGWTTEQsttq22KWHKwNXgtw9TnjMi6+VQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IVZV8/6w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B6C606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 06:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVZV8/6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97B461F000C4;
	Sat,  2 Jan 2027 06:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871344;
	bh=DYBowhhCciePc7+XP7T4pdZpX/NAZ9w7oHra9NNRiUs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IVZV8/6wpxMiMyj6G9tKZvKFyxRBPJECk65NnYq1frFt2tX0Kr9rqWxzTaUUI9i88
	 FUQAzTWJgWMDedeLOYfWoQ+fyRBU1gbTtz2uBeWyeU1d57b7bVhUxjBDPMNUMKivsu
	 A4Wedt9CVyNBBclWffO0k92Ensbt9CnBaQusE3Uix10lsQ++mhfjGwiHbW0g7Hzarq
	 0ljvaKv+QvOQa84UcB/D/VWcBtAq5haW10ypDTcRTvY5ggIfun1r9lXASjBgixY7hs
	 d7x6zIsoWugtwnD47u6z9F5rTZ8fMgcmJb3oDiH+r9zZfk+Zq9WTlpCVqsjJN8wfxI
	 +9TEABT8leh8A==
Message-ID: <sashiko-outbox-295213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: iqs7222 - use __free(kfree) for temporary
 buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Morse" <still_@mailum.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270102-input-iqs7222-free-v1-1-ae71eaf973c2@mailum.com>
References: <20270102-input-iqs7222-free-v1-1-ae71eaf973c2@mailum.com>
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
Date: Sat, 02 Jan 2027 06:29:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] input: iqs7222: non-idiomatic __free(kfree) for val_buf in
  iqs7222_dev_init()
--

commit c0a6a54fb2bfd69f33e10a82b19b46f8027b5e98
Author: Joseph Morse <still_@mailum.com>

Input: iqs7222 - use __free(kfree) for temporary buffers

This commit converts msg_buf in iqs7222_write_burst() and val_buf in
iqs7222_dev_init() to use __free(kfree) instead of calling kfree()
manually.

> diff --git a/drivers/input/misc/iqs7222.c b/drivers/input/misc/iqs7222.c
> index 0671542ef8ded..277e59075769f 100644
> --- a/drivers/input/misc/iqs7222.c
> +++ b/drivers/input/misc/iqs7222.c
[ ... ]
> @@ -1877,7 +1874,7 @@ static int iqs7222_dev_init(struct iqs7222_private =
*iqs7222, int dir)
>  		int num_row =3D dev_desc->reg_grps[i].num_row;
>  		int num_col =3D dev_desc->reg_grps[i].num_col;
>  		u16 reg =3D dev_desc->reg_grps[i].base;
> -		__le16 *val_buf;
> +		__le16 *val_buf __free(kfree) =3D NULL;
>  		u16 val_len =3D dev_desc->reg_grps[i].val_len ? : num_col * sizeof(*va=
l_buf);
>  		u16 *val;
[ ... ]
> @@ -1919,8 +1916,6 @@ static int iqs7222_dev_init(struct iqs7222_private =
*iqs7222, int dir)
>  			val +=3D iqs7222_max_cols[i];
>  		}
> =20
> -		kfree(val_buf);
> -
>  		if (error)
>  			return error;
>  	}

[Severity: Low]
Can val_buf be defined and initialized at the kzalloc_objs() call instead
of initializing it to NULL at the top of the loop?

Per include/linux/cleanup.h, __free() variables should be defined at the
point of allocation rather than initialized to NULL and assigned later.
val_buf is allocated unconditionally in the same loop scope, and val_len
can move below it (or use sizeof(__le16)), matching msg_buf above.

With __free(kfree) handling val_buf, the inner loop can also return error
directly instead of breaking out to the trailing "if (error) return error;".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-input-iqs7=
222-free-v1-1-ae71eaf973c2@mailum.com?part=3D1
