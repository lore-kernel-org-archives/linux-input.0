Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109331;
	b=A7kTF6uC9nfNFhcf2MhWIHnpsIwQrzaZhrGWFNsFYcEqXOs4IK4g9Sz0H4lWpl7urjk/
	 4fFRFyTfr89peIaoo80UD0YIZHizxQTupmWNNaovW+L97jPwCogkrsiIWZhgRj+sfoFGL
	 p2pXQob+HxX3Q8Q+Gvx/e8PLt3HpZcwActOlNy/hVTaaASbJf2gP5aKbdJdA7THNhfbcu
	 GdBCim8uew4X9PaA1/4t8vw+V9VN6pcfsgo8GgNsFPDVog+H1j7PG4f6YB4o4Uz/QlNvy
	 02YuLn6BVMscPQrrH70qxusZLmBvdHZ2Z0+PA2lshy4qFAT/+wVpui6YA6PcS9k7GDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109331;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i+hm5J5bOJB31ZxFhg75KMl4YDTgVG1pMKBEuOA9frw=;
	b=4Gh6JwTpxu7xpTcep3R471DBmgCUqYbDUOEyBhm9LLotiwpWSS/YkubePFTR+n0RKKwr
	 NzT8KaWMRLg4QOmVZ1jioxsuFkVtwqoMAQKUStLdLyymhoBcjl/wNq4VbZrSThj3BNx9E
	 ze3KTFc9bkn0r89/xVr7S5SrzqBagTuyLXM8gK8GqobIrspCsaQJqnFN6y7SigpEtz4KN
	 FGks0ZwxAGWg0dLxUYLg303GY+gybyZknxOBRiBSOcblkMZcLxM6oyFgK4X44XHqg/vHp
	 P28d3tKUTalBYXXw+yTcjZkiondUJw6w4jPyQoKsBI/wbbL44AFivmdaZz76ZI3JrjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUQVmYZd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C796606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 21:02:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUQVmYZd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4F51F00936;
	Sat, 12 Dec 2026 21:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109331;
	bh=i+hm5J5bOJB31ZxFhg75KMl4YDTgVG1pMKBEuOA9frw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bUQVmYZdlo4rWNgDvjuJ4Vuzxeo/u+PphkNt1kIs96JFV6YI0Th2Uz7/8S1i+Mbv0
	 YoSlGk39G0C1OV9d5zvuj2IzjOwiBbaYCNx2811f6pJUKeOHDSajSQ0UdjMIGKeSl4
	 jBOBU89/Q0qeOfGI3eFtZQV3pnvXZL6Nbgyv0awIXzh56lTROqY/7z77Q7tjBPGNtk
	 P6UFHE+nlcdOHQ4ojcErmFmb9j+AgM8q4iqnXdzG9jEt6GkHO/13l020BzhbyiPPYv
	 OX4TgFvIhXhd3bE/n91TaEu0Pr2LsdcZXU47n86wcgdVWqYKsneE8Wny7RQbAwJHKu
	 b+Wk77Cn/T83w==
Message-ID: <sashiko-outbox-266015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: acer-ec: Add Acer Predator Atlas 8 EC driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Melikidze" <mezigore@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212205307.35307-1-mezigore@gmail.com>
References: <20261212205307.35307-1-mezigore@gmail.com>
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
Date: Sat, 12 Dec 2026 21:02:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: acer-ec: stale ec->profile not invalidated in
  acer_ec_profile_get()
--

commit c8d343b7abc37df339e41385a566a7fab47d4161
Author: David Melikidze <mezigore@gmail.com>

HID: acer-ec: Add Acer Predator Atlas 8 EC driver

This commit adds a HID driver for the Acer Predator Atlas 8 embedded
controller that exposes its firmware performance modes through the
platform_profile interface while keeping its generic input and hidraw
devices intact.

> diff --git a/drivers/hid/hid-acer-ec.c b/drivers/hid/hid-acer-ec.c
> new file mode 100644
> index 0000000000000..7707e31cba7a0
> --- /dev/null
> +++ b/drivers/hid/hid-acer-ec.c
> @@ -0,0 +1,278 @@

[ ... ]

> +static int acer_ec_profile_get(struct device *dev,
> +			       enum platform_profile_option *profile)
> +{
> +	struct acer_ec *ec =3D dev_get_drvdata(dev);
> +	u8 mode;
> +	int ret;
> +
> +	scoped_guard(mutex, &ec->lock) {
> +		ret =3D acer_ec_get_mode(ec, &mode);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	/* Report a hidden choice back as long as the EC is still in its mode */
> +	if (acer_ec_profile_to_mode(ec->profile) =3D=3D mode) {
> +		*profile =3D ec->profile;
> +		return 0;
> +	}
> +
> +	switch (mode) {
> +	case ACER_EC_MODE_TURBO:
> +		*profile =3D PLATFORM_PROFILE_PERFORMANCE;
> +		break;
> +	case ACER_EC_MODE_BALANCED:
> +		*profile =3D PLATFORM_PROFILE_BALANCED;
> +		break;
> +	case ACER_EC_MODE_QUIET:
> +		*profile =3D PLATFORM_PROFILE_QUIET;
> +		break;
> +	case ACER_EC_MODE_MANUAL:
> +		*profile =3D PLATFORM_PROFILE_CUSTOM;
> +		break;
> +	default:
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Should acer_ec_profile_get() invalidate ec->profile when the live EC mode
diverges from it?

If userspace selects low-power and the EC later changes mode externally
(for example via /dev/hidraw) and then returns to quiet mode, ec->profile
still holds the old low-power value.  acer_ec_profile_get() then matches
the stale cache and reports low-power instead of quiet.

Resetting ec->profile to PLATFORM_PROFILE_LAST under ec->lock when the
observed mode no longer matches would avoid resurrecting the stale hidden
choice.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212205307.3530=
7-1-mezigore@gmail.com?part=3D1
