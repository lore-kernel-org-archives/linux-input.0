Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409364;
	b=APy+wTe6QGnHeixn532j0jaobPUKFv8PqdSi0CtS7eM3tcrEQaVip92bcAk/ba2hgjGE
	 jE9ergLRSCH2AgEJa80rdkKcFuwMSC9/E793USHCAVr+OWSUwcRw8Mq8zt8KVaUJvnH1u
	 CDPcxHE+OKQnCIE0fx+0GhWYeD2b6E/OwLzl319RuPZQ00w7tG7NkSpwRvs8S3m9CoXWn
	 8EHGu0Cs8j6mJrdRgDJE1HVWu7Jh1dGehqRVHgOTClrg7VXFMTvO4lZ5NRl3mrAKJi4NT
	 DiKCYNnuZKG+edGRyFxaRmfSgycuu/C6caT7SWWkmLP2juERzryyZmns4iEBzhxPZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qBhIDpH7uVMQYG9/4ho9rNb01f9DP9Iv81E2NyTAsTA=;
	b=UmEhhggAZDZUTUeP6oqzH7UDtiIAVzeLGlQYS5WZvnRr+PIHAM88yjRB4hw5cLS7Xr+C
	 BIsSRNDWobOnliUlapBIMtP7l9DwMrrLpD5aaV8GkGtuWFPTOFiDoMSTmZFfMNdBHAjYC
	 UCcStfc744afRhCY6tY1NFHIiInpAK1iJmhc2SPQ4blj/ZIS9i2Wb/4i4P6hW4000BB+m
	 JQ59BSaTGfq6IhrKj7B5+vxZBxCqrdvtVcMnpghV8MDpBohmwLhBd6rNy31bFknSqk1UL
	 7fEfi2g7x9AgUSmNiy41YyybSPFVlECOlFSM/yUoa2fDi7l7mIV3YRGm9jEn75Gte3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADhk7Vic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B663606A31F;
	Wed, 16 Dec 2026 08:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADhk7Vic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017D51F00936;
	Wed, 16 Dec 2026 08:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409363;
	bh=qBhIDpH7uVMQYG9/4ho9rNb01f9DP9Iv81E2NyTAsTA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ADhk7Vic4yRqxlz5F/8SlXJaPYXK2AskdHMm7KeTFVrvcqSPdG8+NYfTb2cgLS0Ze
	 ltZTCHKrzaSQ4Hv9RNwl5J/LRrF0P44A4LwJwGjafG+K4sr4xNprBzSTe8NO2woQ9o
	 Kyk4w+P81oehnByMeXyWkjd35Cy7y1PFWWTMN+NFCApkSYk5/EkcRgxNCZ40AkG8I3
	 PuFweohjt9ep6q1+eZOoe5uiPCxa6vxRz1ulmhRgtcosnO6c0tVtGO2s1ABrjSZBT/
	 rRjlLd5MzYVEo0DUoIZxK4Sg9gVSqcsYmJJwqHHZrE+qJC0QOy6vWRv3wI5tXtWuUy
	 VHT53T73FdIWg==
Message-ID: <sashiko-outbox-272485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C
 backlight
Reply-To: sashiko-reviews@lists.linux.dev
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, linux-input@vger.kernel.org, linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org
In-Reply-To: <tencent_8E2CC2AF27DF5F1AD4EB719B0F6CABE4EF07@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_8E2CC2AF27DF5F1AD4EB719B0F6CABE4EF07@qq.com>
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
Date: Wed, 16 Dec 2026 08:22:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MAINTAINERS: VIEWE I2C BACKLIGHT DRIVER entry out of
  alphabetical order
--

commit eab7d7696145ec7718fbb60fcc80a2635965fa4f
Author: Hefei <3066883572@qq.com>

dt-bindings: backlight: add VIEWE 7KF82 I2C backlight

This commit adds the Device Tree binding schema for the VIEWE 7KF82 I2C
panel backlight and adds a MAINTAINERS entry for it.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 335f80bd4d2b2..56135e174eaf7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29587,6 +29587,12 @@ W:	https://linuxtv.org
>  T:	git git://linuxtv.org/media.git
>  F:	drivers/media/test-drivers/vimc/*
> =20
> +VIEWE I2C BACKLIGHT DRIVER
> +M:	Hefei <3066883572@qq.com>
> +L:	dri-devel@lists.freedesktop.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backligh=
t.yaml

[Severity: Low]
Should this entry be placed between "VIDTV VIRTUAL DIGITAL TV DRIVER" and
"VIMC VIRTUAL MEDIA CONTROLLER DRIVER" to keep MAINTAINERS in alphabetical
order?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D3
