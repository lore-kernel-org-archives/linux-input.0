Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777512;
	b=GeVf5yw3EiJs1UVPrzRaR2yp2zZ8FoPvytJ1vlwmijDbQCnbBXmd0P1mhdvmO3sMsqWP
	 yT2nGOP4/h6cSC8YISB5Rn1BgiwXWtZGv4CqF5NAqqcuDO7dgTOXru1j8RSn/dRvieOxQ
	 SiaFSctgM3vzxS+SNeFenaf2ZKUXL6vofihbwOeDd+UlblDIQg5wrrxn25FSlUkAoiNQ7
	 3RC0fYG0AJHGHF0EHxC1kNxkdK5bvzotUjPS2I7l/BaJu1z8QBJyknxUJZtCXK+GML5P9
	 RuzAluGoP0b2XDvbBxG2CpL1Gy0OvcCBti4EG4+r9mwR+y1Y9RsbXaq00O+1XqSQIIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777512;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Pe0tewB5VhWWyo94FteTml5DNlWjo8eNrAZx5SwBlfY=;
	b=3oEFZ5omRqd6+15+NV+RqGfJFbXPvQ4voSxbIcFXu0msM8mjFsPpmF2v1oJ+eKnRJK0C
	 HilxhWuZZzMLsn+u3C7Gc8yRG89MP/1JXMj/vsV2Y8ihyc2hF5E/ACOrIql+sKROcPSfY
	 v80qUWC4B6a12wyenGbVMI16pb8mzCXYh18SR5MUoGeFzCOaVOKqlHQaGKDz3ZN+6AdM8
	 K6L7A6DVYEO85FSEvZzOhqpG9BSvo/DqNfL7CF+BH25+AlNINAj6D9y3XMOreaginIxb7
	 2HPxuAcikPYwCwd0Np4PPurr0AnH9xW6gxFfRP2FBRBUUsvwtdsRUSxpd2881/GxmBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8neGXAr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDAF7606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 00:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8neGXAr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386E41F0092B;
	Wed,  9 Dec 2026 00:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777512;
	bh=Pe0tewB5VhWWyo94FteTml5DNlWjo8eNrAZx5SwBlfY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z8neGXArKRIKidKQeqVzFcPuJvTicHPwPMDshopDzty4Dt4YkVduInBwjNgV8lxhI
	 q7m6ngV0lIJv9xhEmkXVXRvacYpTuyVl4kpcGgZiy5CVjv1Q65Nq+NVoHFkyrHlYcb
	 q6BATdXzot5JdsxEWTwFSbjkFLdIWQkZTn5riEXTP5We7fD0k5/HOczkqjkXDMcYQw
	 16qHBDix5cMgYzuZUXglm/y/W6k4dDc3WhesCcafMnyehrhfEhVAbwS2ZVfJF9imRP
	 d+qv1VILw9YIlgEHYMJTE05y9KF2F29pnOpihFQCQWUXqn81nYRLEXOu+RPBKvOB0O
	 pSFmAlwVMx8IQ==
Message-ID: <sashiko-outbox-257729@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: xpad - detect protocol for GameSir 3537:1004
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christos Komis" <ckkomis@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261209003950.23093-1-ckkomis@gmail.com>
References: <20261209003950.23093-1-ckkomis@gmail.com>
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
Date: Wed, 09 Dec 2026 00:51:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] input: xpad: unknown-pad module params now apply to
  0x3537:0x1004
- [Low] input: xpad: missing Fixes trailer for commit 854d2233de0a
--

commit 1aefc6614cb5bdb63167fe190b54c501bbb5643e
Author: Christos Komis <ckkomis@gmail.com>

> Input: xpad - detect protocol for GameSir 3537:1004
>
> The GameSir T4 Kaleid and the 2.4 GHz receiver of the GameSir G7 Pro
> (White Trimode edition) share the USB ID 3537:1004. The G7 Pro receiver
> exposes GIP interfaces (class 0xff, subclass 0x47, protocol 0xd0), but
> the table entry hard-codes XTYPE_XBOX360, so rumble does not work. The
> same controller works when connected by cable (3537:1003), which is not
> in the table and is detected as XTYPE_XBOXONE.
>
> Set the entry's type to XTYPE_UNKNOWN so that xpad_probe() picks the
> type from the interface descriptor.
>
> Tested on a G7 Pro White Trimode through its receiver (bcdDevice 1.47):
> rumble works with fftest and Steam. Not tested on a T4 Kaleid.
>
> Signed-off-by: Christos Komis <ckkomis@gmail.com>

[Severity: Low]
This fixes a misclassified table entry that breaks rumble on the GameSir
G7 Pro receiver.  Should this include:

  Fixes: 854d2233de0a ("Input: xpad - add GameSir T4 Kaleid Controller supp=
ort")

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 86f4e756a7fc4..2afa7001f8912 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c
> @@ -409,7 +409,7 @@ static const struct xpad_device {
>  	{ 0x3285, 0x0662, "Nacon Revolution5 Pro", 0, XTYPE_XBOX360 },
>  	{ 0x3285, 0x0663, "Nacon Evol-X", 0, XTYPE_XBOXONE },
>  	{ 0x3507, 0x000b, "ZENAIM LEVERLESS", 0, XTYPE_XBOX360 },
> -	{ 0x3537, 0x1004, "GameSir T4 Kaleid", 0, XTYPE_XBOX360 },
> +	{ 0x3537, 0x1004, "GameSir T4 Kaleid / G7 Pro", 0, XTYPE_UNKNOWN },

[Severity: Medium]
Does setting XTYPE_UNKNOWN on a named xpad_device[] entry cause
xpad_probe() to apply the unknown-pad module parameters to 0x3537:0x1004?

Until now, only the terminating fallback entry used XTYPE_UNKNOWN, so
xpad_probe() handles both protocol detection and the unknown-pad module
parameters under the same check:

drivers/input/joystick/xpad.c:xpad_probe() {
	...
	if (xpad->xtype =3D=3D XTYPE_UNKNOWN) {
		...
		if (dpad_to_buttons)
			xpad->mapping |=3D MAP_DPAD_TO_BUTTONS;
		if (triggers_to_buttons)
			xpad->mapping |=3D MAP_TRIGGERS_TO_BUTTONS;
		if (sticks_to_null)
			xpad->mapping |=3D MAP_STICKS_TO_NULL;
	}

When xpad is loaded with sticks_to_null, dpad_to_buttons, or
triggers_to_buttons, this regresses GameSir T4 Kaleid behavior and
disables analog sticks or remaps axes on 0x3537:0x1004 despite those
parameters being documented as applying only to unknown pads.

Gating the module-parameter checks on !xpad_device[i].idVendor would keep
protocol auto-detection working without treating known entries as unknown
pads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209003950.2309=
3-1-ckkomis@gmail.com?part=3D1
