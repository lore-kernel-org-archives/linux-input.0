Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071901;
	b=CL4k6rLcA7QRAHYZyaawLCmMnX2X6SCtQ0AysdPZOBhvLQm/9HW+ffSUZGoORE7J4gr7
	 QR2HxkMMyitDU6aIacR8Dobo4u1QIUI8gzOe+O90zRlv7T2776QCDYEuN/nCjVS/lTZXP
	 3kz0JHKe1n5aJrekJ01rjzvd+NmvkDMgFA0Z/INGm05NN6L415UPxY6N05muR1vvA/I+/
	 PvhlmV8puVS6T6uNsJ22BciIxs8XGnbeNr9twQil6ZswxxhgOiV75nEo4F0dULlHgJ/R5
	 y3Dd/CBTqzK/Mu9OzhGfcFPw7VZWy8TDYiRktSn8ubQ4mN3V0GjyyDvnebdukFXwnKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071901;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=a8+OZiC6BuQ4UeFylz0ZSzUvx41G9vZlClje/3uPXDs=;
	b=aEDBWtGSyi82kGov7zaFlzCBp3ybpyKJUuTeibYs9kQ5xhmyKRkjae18O82zxzORpDpF
	 KUFox8Xsfq+fhPdo4RCN/nr9HC8pTSjd7Hcf8NxDfgKgCQ5tIjA0j3cEb04m1cGB2RCoN
	 fnFLRzGddeqgR1Im4GaKse+nFPYq+2oNz4G1wz6tJ9SpzFmO0hnQPe9xNAKDNZVUCETAm
	 KMJnwYQWUxknFGRbDEOevVLUqHatGDdWMWPEVyTnARKq1OCaZYUKpzjB0j7mkZILEG7c9
	 V7p7gn70bNMhBBwBYqpj3KWm4mz9BuK9TtEURr5Fcuv93FtWF28ZndyTdP726U/1tQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoQvAbRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F141C606A31A;
	Sat, 12 Dec 2026 10:38:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoQvAbRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719F61F00936;
	Sat, 12 Dec 2026 10:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071900;
	bh=a8+OZiC6BuQ4UeFylz0ZSzUvx41G9vZlClje/3uPXDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aoQvAbRnY+HE2kQ/zhyv+ebLZtGaJ9ItZ7pmWMg3H+E2bf/C8ljwmzxMxlSQrCb0n
	 yK7F0UxNlM8mS4P00lUoZx2R5a5S0Pdz1L1dRai8XN3VzPv1AnU2rFy3FUkPKPjFO1
	 4bjLE4H2b5xi0cUnrWuVjHt9webj9/2KdldCz44+SnsRMQE5EC7VJb3mRZI2xfHizJ
	 MoBfWfx7MBFjGkkoy+phH208RQ5CJbgk8RT4hng2kxLrzUy/WMa89Cl1fPCYYrI4Zn
	 Qt8GX0MFqKCpTTaKehZEhBgywBJmdBrHpCfHWsId5rGXut9cDRpAeaBr1bVAkSb1m+
	 qlkSjUeLS6y1Q==
Message-ID: <sashiko-outbox-265409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/30] ALSA: gus: remove gameport support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-input@vger.kernel.org, linux-sound@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261212100235.42454-18-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <20261212100235.42454-18-enelsonmoore@gmail.com>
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
Date: Sat, 12 Dec 2026 10:38:20 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: gus: unused dev parameter in snd_gusmax_init() and
  snd_interwave_init()
- [Low] ALSA: gus: unused sound/control.h include left in gus_main.c
--

commit 10a72d2fd85f83bb5c6cae27c081173b3fdee349
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

ALSA: gus: remove gameport support

This commit removes the joystick DAC control, module parameters, and
documentation for gameport support from the GUS sound drivers while
keeping the default register write during GF1 hardware start.

[ ... ]

> diff --git a/sound/isa/gus/gus_main.c b/sound/isa/gus/gus_main.c
> index 6adf8b698e2bc..b8b98f72c7bbb 100644
> --- a/sound/isa/gus/gus_main.c
> +++ b/sound/isa/gus/gus_main.c
> @@ -22,55 +22,6 @@ MODULE_LICENSE("GPL");
> =20
>  static int snd_gus_init_dma_irq(struct snd_gus_card * gus, int latches);
> =20
[ ... ]
> -static const struct snd_kcontrol_new snd_gus_joystick_control =3D {
> -	.iface =3D SNDRV_CTL_ELEM_IFACE_CARD,
> -	.name =3D "Joystick Speed",
> -	.info =3D snd_gus_joystick_info,
> -	.get =3D snd_gus_joystick_get,
> -	.put =3D snd_gus_joystick_put
> -};
> -
> -static void snd_gus_init_control(struct snd_gus_card *gus)
> -{
> -	if (!gus->ace_flag)
> -		snd_ctl_add(gus->card, snd_ctl_new1(&snd_gus_joystick_control, gus));
> -}

[Severity: Low]
Can #include <sound/control.h> also be removed from gus_main.c?  With the
Joystick Speed control removed, no kcontrol declarations from that header
are used in this file anymore.

[ ... ]

> diff --git a/sound/isa/gus/gusmax.c b/sound/isa/gus/gusmax.c
> index f1fd7ff2121de..c006a84cb4d2d 100644
> --- a/sound/isa/gus/gusmax.c
> +++ b/sound/isa/gus/gusmax.c
[ ... ]
> @@ -113,7 +109,6 @@ static void snd_gusmax_init(int dev, struct snd_card =
*card,
>  {
>  	gus->equal_irq =3D 1;
>  	gus->codec_flag =3D 1;
> -	gus->joystick_dac =3D joystick_dac[dev];
>  	/* init control register */
>  	gus->max_cntrl_val =3D (gus->gf1.port >> 4) & 0x0f;
>  	if (gus->gf1.dma1 > 3)
> diff --git a/sound/isa/gus/interwave.c b/sound/isa/gus/interwave.c
> index 115f900fa0638..69fb3b1208fce 100644
> --- a/sound/isa/gus/interwave.c
> +++ b/sound/isa/gus/interwave.c
[ ... ]
> @@ -491,7 +487,6 @@ static void snd_interwave_init(int dev, struct snd_gu=
s_card *gus)
>  	gus->codec_flag =3D 1;
>  	gus->interwave =3D 1;
>  	gus->max_flag =3D 1;
> -	gus->joystick_dac =3D joystick_dac[dev];
>  }

[Severity: Low]
Does removing the joystick_dac assignment leave the dev parameter unused in
both snd_gusmax_init() and snd_interwave_init()?  Under W=3D3 builds this
triggers -Wunused-parameter warnings, and each static helper has only a
single caller so dev (along with the already-unused card parameter in
snd_gusmax_init()) can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212100235.4245=
4-1-enelsonmoore@gmail.com?part=3D17
