Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072322;
	b=TiQP86fX8lWXQ0IncfZBnVIaJp79phUxLVfsJmEpt2zV00mN/Dk8eX0KSdpjNeoKbqU6
	 n4v2t/R/bpRxZjNpXeOhyzZR0y9K7kPdwt3PGfNbpcem8Y/nWzdCn6G7GCsdVVnDea8R5
	 f0+2Fx1QmVjs0CYi5Omu46rpCWaRStV5WyQZO86YfREFYBI9LRpPyO28qv/ruidfuiDnp
	 P2seawdp7bFuxiwtivGqVOvr/ttVQBNPefcrr8tQJfQX2KPpblm1floGbspz52wpBeG+j
	 m6MCdF40CYwRDh+MODO1ZAThG1ZAb8GRe+o+8I3qTqOZBjhDJxzC0KPSJBmII4mAcdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KPlSxss+goaZwQ0IER5IO5G01/7F6GJ+CoX0wPB0Sdo=;
	b=bHxr2ICZlUFdCiCLG2Z6Tb7pwGfbKWdTc8z1ghdYbYVT/pi5F0P0ZOCtZsqEYYDzDIdS
	 ZeO35z4yWQhscNRaKNNzRoXrQDNIIE9In9SdJNFdN+3/Q3WwOckQPn6BNWkLWpzeRw48y
	 ude4L2doO5DnIsHxcSFWcxD5EaPaSZ+xQbhoKF+zyb5UwHJCpp0Dp3OTrKQWMlQP8fU/V
	 z8+PCUW9Z6Qh6Sfkii9OE2vA9rBWs/3LlVLNKODiPnnRcTEL59l2q1Lwx6VobdNTUO6O9
	 M6kgUDCnFCD5NoQyxhb2GJzEij28KTq3FsIr8pYtQ1QWJiKpidCwmfyWPgdtKQnlUcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBMg7YIi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEE3606A31A;
	Sat, 12 Dec 2026 10:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBMg7YIi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E767D1F00936;
	Sat, 12 Dec 2026 10:45:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797072322;
	bh=KPlSxss+goaZwQ0IER5IO5G01/7F6GJ+CoX0wPB0Sdo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hBMg7YIigNiLE9ykrfDLxAwjvj9hdjzWfDpkyoGpvRoQbE/crMbuWwFNxdZEyRTjZ
	 wcr9A906ncof872rwxvLJD/c753+GDDhBgDj+9kb+Mfp02e10EyI2ZkFdOqcQC9NQw
	 22WQm4NHLnQEinFmYxeZwGNl/ZuaQVcaOl0aBbYls8WohVd5SFgsO9vlGbeGPccCLi
	 3pD7u8DPuUO0L/aLnF38+Z8+p3nVfomCZV1ma2wdGJPWB9o9XDFU1H2+1NhY56AyMg
	 uE4EQ5uHzdpSca+Q9IN/znFQyImbhUv2Z4pAaPVqgJ9PJDzQ46mzmjCxzZwpM5E7Kh
	 k1plqbiQ9QAJQ==
Message-ID: <sashiko-outbox-265427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 28/30] Input: remove all drivers for gameport joysticks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ethan Nelson-Moore" <enelsonmoore@gmail.com>, linux-input@vger.kernel.org, linux-sound@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261212100235.42454-29-enelsonmoore@gmail.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <20261212100235.42454-29-enelsonmoore@gmail.com>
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
Date: Sat, 12 Dec 2026 10:45:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] Input: stale removed CONFIG_JOYSTICK_* symbols left in
  ppc6xx_defconfig
--

commit f38f427519445004b3992afda5d8d01945e2a838
Author: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Input: remove all drivers for gameport joysticks

This commit removes all gameport joystick drivers along with their Kconfig
entries, Makefile rules, kernel parameters, and documentation as part of
dropping gameport support from the kernel.

> diff --git a/drivers/input/joystick/Kconfig b/drivers/input/joystick/Kcon=
fig
> index 7755e5b454d2c..e3cc72a30a52f 100644
> --- a/drivers/input/joystick/Kconfig
> +++ b/drivers/input/joystick/Kconfig
> @@ -16,33 +16,6 @@ menuconfig INPUT_JOYSTICK
> =20
>  if INPUT_JOYSTICK
> =20
> -config JOYSTICK_ANALOG
> -	tristate "Classic PC analog joysticks and gamepads"
> -	select GAMEPORT

[Severity: Low]
Should the twelve removed CONFIG_JOYSTICK_* options also be dropped from
arch/powerpc/configs/ppc6xx_defconfig?

CONFIG_JOYSTICK_ANALOG, CONFIG_JOYSTICK_A3D, CONFIG_JOYSTICK_ADI,
CONFIG_JOYSTICK_COBRA, CONFIG_JOYSTICK_GF2K, CONFIG_JOYSTICK_GRIP,
CONFIG_JOYSTICK_GRIP_MP, CONFIG_JOYSTICK_GUILLEMOT,
CONFIG_JOYSTICK_INTERACT, CONFIG_JOYSTICK_SIDEWINDER,
CONFIG_JOYSTICK_TMDC, and CONFIG_JOYSTICK_JOYDUMP all remain set to =3Dm in
ppc6xx_defconfig after their Kconfig definitions are deleted here, leaving
stale entries in that defconfig.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212100235.4245=
4-1-enelsonmoore@gmail.com?part=3D28
