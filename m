Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071754;
	b=NpeTsyXnfJlV+Vs4kpRmsOwvDba4Q/2Xe4DOuaywnBTAVXjPrkQQ1uWTEkvET0Aty/5a
	 u4O9PWwik/EGUZ8AvQCePWRPKsMfisFx1ftSxYBpfJaVYsV/gEsbw7IJs3f2kWRw8yKh/
	 ATChOvdDaqeknd76tCqIwYiazCzgbQEn1WLxhpStLC18DPdxEk51HLdMwS4UCSZb6b98P
	 5vKTd+qzw2RWoNhafDASm+Y88QZqQmdcbuyEM9xclaHdtaHxQOms7wCtTrZrKSVTih8t/
	 FffyPOq7mZhE6AF4z3LYzi/t7nGCJkj0TpH47Ras10Omfj4coZc0MIJnFDhl7G3ijEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XgBXhfwMDw3BGn2ARFO2Zv8PwPVX3bxJvPmPRWzuDqA=;
	b=lQW9d9xRA0I5HwS+TvcM4D4r3UiMt7ZXbaZxfVh+03dLy5gvjZP+UkA049miSV+S2I5w
	 KiETGyT1qIcLBJPa3rLWpoXTZjb5/r4AB4q/jkLgtnHs6l6vxSTeY5gYihigF7M0kMu8v
	 v1FXsa3KBaayuZIOoAYX+xcAH60XueVNsr7u1up+WYWT+2xPQgWtBTVdlQlaIGRHEt/SK
	 lwHm298bIbllIQd8BvW8XzdXGHwMC940yeCY17v4y1Z4GaiShnHpxBv4HbyZHRieM9vMZ
	 Lf32IUhd2E/h3tTKgYz7IPFVrFNP9RUb3lBcNW/lNLjF6bXQhz0FV5IPgxVQ6bvcOPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/FhFdad";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9B66606A31A;
	Sat, 12 Dec 2026 10:35:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/FhFdad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AA8B1F00936;
	Sat, 12 Dec 2026 10:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797071753;
	bh=XgBXhfwMDw3BGn2ARFO2Zv8PwPVX3bxJvPmPRWzuDqA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b/FhFdad5zKUbCGaJty04cFzU1+URDPSEqhH/1cViJybFf3aQfNRzD1ukanjUsd4z
	 YwfZmds8/70zUnHXHYDl28ZycMnN60uYMFqiy3oAS1dWMJyDVlDWzxGlDIBMmG8L8P
	 QjnNULdFQf7YvpgmlrfJ40kidqmENh0lOJ0nwrKPLzNkkH1BpPxoTGLJbk6cILQhp+
	 bWO4PmVK9ygf7uh7Cl/yJHjaktMcviWTmixyJou/sgg7gmuoK2hGuhkOuxC6j3rW0/
	 Y4Zn4PNcjAlC+WNXncWuSC50OW4D8dQP20Oc3F/6b54YMDlyF+zTdwT6x5FVcbt/BQ
	 rgCUzbx9vtMXw==
Message-ID: <sashiko-outbox-265396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/30] ALSA: als4000: remove gameport support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-input@vger.kernel.org, linux-sound@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261212100235.42454-4-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <20261212100235.42454-4-enelsonmoore@gmail.com>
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
Date: Sat, 12 Dec 2026 10:35:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ALSA: als4000: unused write-only pci field in struct
  snd_card_als4000
- [Low] ALSA: als4000: dead always-zero parameters in
  snd_als4000_set_addr()
--

commit 62ef913abcbc374b84049adc7eefa97b99f7ce96
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

ALSA: als4000: remove gameport support

This commit removes legacy gameport/joystick support, the joystick_port
module parameter, and its documentation from the als4000 sound driver.

> diff --git a/sound/pci/als4000.c b/sound/pci/als4000.c
> index 12bb868fb9ce6..6d3c5d75fe706 100644
> --- a/sound/pci/als4000.c
> +++ b/sound/pci/als4000.c

[ ... ]

> @@ -86,19 +77,12 @@ module_param_array(id, charp, NULL, 0444);
>  MODULE_PARM_DESC(id, "ID string for ALS4000 soundcard.");
>  module_param_array(enable, bool, NULL, 0444);
>  MODULE_PARM_DESC(enable, "Enable ALS4000 soundcard.");
> -#ifdef SUPPORT_JOYSTICK
> -module_param_hw_array(joystick_port, int, ioport, NULL, 0444);
> -MODULE_PARM_DESC(joystick_port, "Joystick port address for ALS4000 sound=
card. (0 =3D disabled)");
> -#endif
> =20
>  struct snd_card_als4000 {
>  	/* most frequent access first */
>  	unsigned long iobase;
>  	struct pci_dev *pci;
>  	struct snd_sb *chip;
> -#ifdef SUPPORT_JOYSTICK
> -	struct gameport *gameport;
> -#endif
>  };

[Severity: Low]
Can the pci field in struct snd_card_als4000 be removed as well?  With
snd_als4000_create_gameport() gone, snd_card_als4000_probe() still stores
acard->pci =3D pci, but nothing in sound/pci/als4000.c reads it anymore.

[ ... ]

> @@ -678,8 +662,7 @@ static int snd_als4000_pcm(struct snd_sb *chip, int d=
evice)
>  static void snd_als4000_set_addr(unsigned long iobase,
>  					unsigned int sb_io,
>  					unsigned int mpu_io,
> -					unsigned int opl_io,
> -					unsigned int game_io)
> +					unsigned int opl_io)
>  {
>  	u32 cfg1 =3D 0;
>  	u32 cfg2 =3D 0;
> @@ -688,8 +671,6 @@ static void snd_als4000_set_addr(unsigned long iobase,
>  		cfg2 |=3D (mpu_io | 1) << 16;
>  	if (sb_io > 0)
>  		cfg2 |=3D (sb_io | 1);
> -	if (game_io > 0)
> -		cfg1 |=3D (game_io | 1) << 16;
>  	if (opl_io > 0)
>  		cfg1 |=3D (opl_io | 1);
>  	snd_als4k_gcr_write_addr(iobase, ALS4K_GCRA8_LEGACY_CFG1, cfg1);

[Severity: Low]
Can snd_als4000_set_addr() be simplified now that its only remaining caller
in snd_card_als4000_probe() passes 0 for sb_io, mpu_io, and opl_io?  All
three parameters and their conditional branches are now dead code, and the
helper only writes 0 to ALS4K_GCRA8_LEGACY_CFG1 and ALS4K_GCRA9_LEGACY_CFG2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212100235.4245=
4-1-enelsonmoore@gmail.com?part=3D3
