Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572542;
	b=JZsOrApv3uzLqqXvj6JjZ7vl71ZoJI7iDnqEqey0sJufftVHGADQC78SLQsVWMWj4H7i
	 0HWEZEbgvMSYPa9BV3JUQhtewLLZ2M2d10GHj5HSA/hO65yBhDDLmwWx3LVd5CN4BkFjp
	 hfDyMYSwQsQyiGt9w8jTes24kxTrZsY/0ozVBOvtI4J96L+DjqbsaIOMtB7kR2qdz8i/3
	 97KfD9bn1AhwJgsu2uUK4+5Q2oh8UhNqTEL0wfXXpciLGbWbOE767+BZqy5CCg75aoPHu
	 zWWuYFM929IkMxP+6WzuRjancPO030ziYGYaznMoLGU6tff7oG1JmulXEloo/pmcOLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572542;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Syr50fjfMks6++kyH/pDzkp19Ht7sPqd+h1EgHzaAJA=;
	b=ehI+bylWjdfzb3/lclwjnoT2/bRmcYR/WWMNWT037H0ulfyVaj8q3f9HOw4MZZMBDMV0
	 Fr8Qot6oBwMgs9O0dIEk7fxmiy2TEmJ7IXpGiy9QR0+9ibE45UUjKK8At/Lb742CiJ+f6
	 iTHVp/bxELijYL2SwHLpzVVwkBlDGJ3CLxeuiteeD5bdGxcmHFMeiq29O5cnt8c7XbCj3
	 8Tx42w+VA2ylP6YGJPpw6ml7gGqqPTCe7RkfsBK/XP9nyPSoqX1o6HofzD0bbsaFabnYx
	 cD937qbmT9VJH/QkJc6akzLNpuNWXoU9BWyPrPf4oB87vsVNflds4KdR7BH57CvZoqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iq1YedPl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2877606A31D;
	Fri, 18 Dec 2026 05:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iq1YedPl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB141F000D9;
	Fri, 18 Dec 2026 05:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572542;
	bh=Syr50fjfMks6++kyH/pDzkp19Ht7sPqd+h1EgHzaAJA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iq1YedPlGNycSfgUj38/o9OVqskPpf6IbtV1UXD3VVFROFhhxvXs59LtL4zft6SCL
	 RU0NR8nUipdY7wvrmhsQZ6FcAXMAeuv26PSAMwjDtvj6rD44x6ne5XlRutTiQorUsO
	 sX8Oi6ZmDDQ3TLEZEQnBEF9+/FwTgxdFiqHzI0K7ZjHG8PaTKxBrSAoy4yenirl3dA
	 1FUAynLJKRPQaAvppFwEy2btHm3jmypdr15/lrtD9x3q4J5mL+lza2EapWV/r9NZ0F
	 3oH8RW+9jRSdLtLN6hmd0+v3l27ZiqaKJbC6CHC0kg2TZsKS9msCh3ZAYQH+uPdxC7
	 8ZQVNhpN4cASA==
Message-ID: <sashiko-outbox-276777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/9] HID: hid-msi: Track queued RGB state with a
 dirty flag and sequence counter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218052854.3224704-4-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <cover.1797555152.git.derekjohn.clark@gmail.com>
 <20261218052854.3224704-4-derekjohn.clark@gmail.com>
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
Date: Fri, 18 Dec 2026 05:42:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: hid-msi: stale LED_UNREGISTERING disables
  claw_led_brightness_set()
--

commit 7620c8e93ac9affa38ed29be4b6675e83f24ad5d
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Track queued RGB state with a dirty flag and sequence counter

This commit adds a dirty flag and sequence counter to track pending RGB
state updates across concurrent writes, setup, and resume, and ignores
brightness callbacks while the LED class device is unregistering.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 50c33ae6fe2cc..e75e1e9330fdf 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1701,10 +1740,15 @@ static void claw_led_brightness_set(struct led_cl=
assdev *led_cdev,
>  	struct led_classdev_mc *led_mc =3D container_of(led_cdev, struct led_cl=
assdev_mc, led_cdev);
>  	struct claw_drvdata *drvdata =3D container_of(led_mc, struct claw_drvda=
ta, led_mc);
> =20
> +	if (led_cdev->flags & LED_UNREGISTERING)
> +		return;

[Severity: Medium]
Can a stale LED_UNREGISTERING flag permanently disable
claw_led_brightness_set() after an RGB registration retry?

In cfg_setup_fn(), if device_add_group() fails after
led_classdev_multicolor_register(), the rollback calls
led_classdev_multicolor_unregister() and leaves rgb_registered false.
led_classdev_unregister() sets LED_UNREGISTERING and never clears it.

When cfg_resume_fn() later retries registration on the same embedded
drvdata->led_mc, led_classdev_multicolor_register() does not clear
LED_UNREGISTERING either, so claw_led_brightness_set() silently drops
every subsequent brightness and multi_intensity update.

Clearing LED_UNREGISTERING from drvdata->led_mc.led_cdev.flags on
rollback or before re-registration would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797555152.gi=
t.derekjohn.clark@gmail.com?part=3D4
