Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866181;
	b=U2TKmKnL80J0cSupCYIWXlY7tqmIVNjuazoaxhQvUKpmIn+Six6fP5rN5S3fgpc/zQpm
	 ytP1sOsrl9ChnwQHIsIs5xRVVAmOO+q6y4yRPUqKcjQTAvoNqevtiDubUAT7rJBaIiv8o
	 Ow9zAmw1w0RHIZBy3Loq/CaAiVKkCzMLJL0FyYQRBS30v9LGbeDwoXu8eW3vDgTa9Xi/Z
	 tGFLZUj0ZtzTxgB7p8ajtKvU77fpIrs3K0ibJdTxi9FL5Ew3GgiHoaIv96E3kPedcU8/T
	 n78anaVJQFMWQGn1MC3j4vjAqtr/e4Ue7TYglpIZB53ySpo5oEVHSieJ39AjQ/AqFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866181;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ty3Uf9u8VZdTiBXBzVdfuqgqr3D+GegGo5jsAdOhTP8=;
	b=3eyWMG6p68OwOybg/9UBRIkprrIH9IRcyBNsYpjYPXF1FJbwuKOegdZ/66MlJm2d5cN7
	 VbCBJheeuwG9Hq+9SRSsKJ2vRwL+yfYtjI4Sb76Z7md/trNmxuVcSaWOP8QOIeew5AcZQ
	 CdsP/tp3y5kYaRvRLziNUAzEDgKWgrkwwZe4jSLJpfs3H4QHPJtnAllCvSlG4Plr9ncYZ
	 /Wok6iqjm8jM6QqieivHPoQJYbJLCdYUBuc0KC9at0+aRTmken+IhSo4adGcvtQc4JKQL
	 FhvNnutDwkEEHqMCMg77Si7CrLGbPn8BR62dstAcK9OzP8J3dCzkyQG8pfC617T67KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfcnPLKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75BA606A31A
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 15:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfcnPLKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674BA1F000DA;
	Mon, 21 Dec 2026 15:16:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866181;
	bh=ty3Uf9u8VZdTiBXBzVdfuqgqr3D+GegGo5jsAdOhTP8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NfcnPLKO6ZkpAhJ2NEfyr361jk0L0aTSac18iMldwHbFnYC3ZOCV7x4tS8Nmg9DFb
	 5+9GRUAhPEuGjtGEYh3q5vOuWzGAp7Y97E2KWChx6zFC7c/+vXpugZ0piWpdyOOrfq
	 gW0z9wpBEyCAz7EqFE11Zn6AUpWx5z2ZnZC2JGzfJwMNrnaoN0l0M525FgNeGTZvXp
	 4v5U4LzOCk1RXBBU64LQQXFSXDhjkdDrj1Ajk6bUw5I0+n7Pq53Rvvm4NLqvICB/Gh
	 FGAGSL7wtXkwKuS9VibksVyXDeMEV/OKySfLtfuWLK8UndprV0MNapuhwMFcnj96su
	 7ZR7u7dcj8vmA==
Message-ID: <sashiko-outbox-281874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] HID: haptic: fix switching back to autonomous
 mode on effect erase
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U2VhbiBPJ0JyaWVu?= <seobrien@chromium.org>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261221150404.2791769-2-seobrien@google.com>
References: <20261221150404.2791769-1-seobrien@google.com>
 <20261221150404.2791769-2-seobrien@google.com>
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
Date: Mon, 21 Dec 2026 15:16:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: haptic: release_ordinal becomes unused write-only dead
  field
--

commit c7d5769e024f5220abc3cf1e434ba6921b40ebe9
Author: Sean O'Brien <seobrien@chromium.org>

HID: haptic: fix switching back to autonomous mode on effect erase

This commit rewrites hid_haptic_erase() to reset the erased effect buffer
and switch back to autonomous mode when no press or release effects remain.
It also handles in-place updates in hid_haptic_upload_effect() and waits
for the set-report request under auto_trigger_mutex in switch_mode().

> diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> index 9e50276c2dc56..9497ecc8361af 100644
> --- a/drivers/hid/hid-haptic.c
> +++ b/drivers/hid/hid-haptic.c

[ ... ]

> @@ -342,37 +367,18 @@ static void effect_set_default(struct ff_effect *ef=
fect)
> =20
>  static int hid_haptic_erase(struct input_dev *dev, int effect_id)
>  {
> -	struct hid_haptic_device *haptic =3D dev->ff->private;
> +	struct ff_device *ff =3D dev->ff;
> +	struct hid_haptic_device *haptic =3D ff->private;
>  	struct hid_device *hdev =3D input_get_drvdata(dev);
>  	struct ff_effect effect;
> -	int ordinal;
> =20
>  	effect_set_default(&effect);
> +	fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
> +			HID_HAPTIC_ORDINAL_WAVEFORMNONE);
> =20
> -	if (effect.u.haptic.hid_usage =3D=3D (HID_HP_WAVEFORMRELEASE & HID_USAG=
E)) {
> -		ordinal =3D haptic->release_ordinal;
> -		if (!ordinal) {
> -			ordinal =3D HID_HAPTIC_ORDINAL_WAVEFORMNONE;
> -			if (haptic->mode =3D=3D HID_HAPTIC_MODE_HOST)
> -				switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
> -		} else
> -			effect.u.haptic.hid_usage =3D HID_HP_WAVEFORMRELEASE & HID_USAGE;
> -
> -		fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
> -				ordinal);
> -	} else if (effect.u.haptic.hid_usage =3D=3D (HID_HP_WAVEFORMPRESS & HID=
_USAGE)) {
> -		ordinal =3D haptic->press_ordinal;
> -		if (!ordinal) {
> -			ordinal =3D HID_HAPTIC_ORDINAL_WAVEFORMNONE;
> -			if (haptic->mode =3D=3D HID_HAPTIC_MODE_HOST)
> -				switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
> -		}
> -		else
> -			effect.u.haptic.hid_usage =3D HID_HP_WAVEFORMPRESS & HID_USAGE;
> -
> -		fill_effect_buf(haptic, &effect.u.haptic, &haptic->effect[effect_id],
> -				ordinal);
> -	}
> +	if (haptic->mode =3D=3D HID_HAPTIC_MODE_HOST &&
> +	    !has_host_mode_effect(ff, effect_id))
> +		switch_mode(hdev, haptic, HID_HAPTIC_MODE_DEVICE);
> =20
>  	return 0;
>  }

[Severity: Low]
Does this leave haptic->release_ordinal unused?

hid_haptic_erase() was its only reader, leaving release_ordinal in struct
hid_haptic_device and its assignment in parse_auto_trigger_field()
write-only; press_ordinal is still used by commit "HID: haptic: restore
autonomous mode on init".  Both the field and assignment can be removed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221150404.2791=
769-1-seobrien@google.com?part=3D1
