Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959766;
	b=RGXEg18RTnyJM8smkFmvtxukmGFRgy7oVqASBODHDe8tSZGVQtuW596PbOJ3Bd4vVm1v
	 w8OXC13EwrLBa+I7NULEXJEWRtPUJvpyQtGF5aYdZc16RAwCOwNQN2fqeuukak8YqbElk
	 qRzz+AueuGsLBAXuDy8E20vrpNuFsKXJDxD0WubfK8DMT6h/bdKNSehS+RufK2zMFRjjy
	 7YRTiR8aMQ12Q5hUsYlP/dRzttKVK6NAvVO8gsXkDyrSOpHsuFQfnf8XgRIVgKFz82VKS
	 /e2qPGxA1JVlrx5wI6A60k7/4CX/FRuV3UYhz7InFw8t8bkSXGIqtjq9RTKnzXJ0d4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959766;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HUeIgt4yxccaiuWRFPTiBSeG04xSLlQZ6llS52qtS2U=;
	b=hp904737Wdum984wyg/uD9iiOnt2SDimfc0lZfmakNN5ECC8Eqe6+iDnE6o9cWToYhSH
	 12CiJ6lsKLcfdzD0wXNS2McSTI7gqi/dg5n/06n9P8uQuCG0f6bF/GTU5OC27JaVXiUy0
	 qCv5VaEPAR4U18+ilPPE2mw5A2A7ICowQD4Yqyyngo7z1PiYh1a7f3MC66L+r7fdjcHKO
	 0/vnIYrNWa4Jk7eKzvWc9rbG9ZH89DEdkc8xkkE8QFNaMym2ZszmZTOmmyU/RBbVRaTe3
	 glJmo+dCCdG8tHgtZXGP36FKv71OKxsYNGEBl3hVHtW0L/SwjFRBB62fIGAh3UKpZDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QDHWk/DY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F474606A335
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QDHWk/DY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B88631F0092B;
	Fri, 11 Dec 2026 03:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959765;
	bh=HUeIgt4yxccaiuWRFPTiBSeG04xSLlQZ6llS52qtS2U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QDHWk/DYR4L6QhGviPtMk3Y6Na23kk1hRS0bPXyxxg6qWeySTfn+pVNdxgV6WTzcT
	 4fC48NSxZ0qnEPRYhj/tSb347bnHg05t9+3O7EAqagepG0j4nkTy86+GgNizY+cwoL
	 ySQyQE0yJNpFebMbE/cIQWJTiUsef5tZ/s+g1lUXpEXTj4i7dEnkfYnYewDa1ulsVZ
	 Ax1cfDz4bG5hgTyuHmQTGlmetKJYsREHVg7MmMS7soGkLCSCkIIq2eiFYZ/OxByeUJ
	 5aXonK9JdAMl+9V8sCjgk0nu9uKJQM7J3dwgHIBb3dF27GGbQJqFZBpw59OWZkNYyG
	 ujMPBvkcJHgdQ==
Message-ID: <sashiko-outbox-262514@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 26/44] HID: pidff: Refactor set_effect_report
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-27-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-27-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:29:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: pidff: u8 truncation of max_effects in
  hid_pidff_init_with_quirks()
--

commit dabd2cde74383817bef80ccf9ddca763dc15f8d3
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

> HID: pidff: Refactor set_effect_report
>
> Use helpers to clean up the code.
> Use the same order of values as in ff api.
>
> There's no harm in setting repeat interval for trigger button
> if it was invalid. It's omission was purely vibes-based and only lead
> to mentally cluttering the code here.
>
> One of the biggest readability gains of the whole rework. It was
> starting to get very messy in here, especially the mental load of
> traversing all the pointers and arrays.
>
> Signed-off-by: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

[Severity: Medium]
Can assigning the effect count into u8 pidff->max_effects before clamping
truncate 256-effect descriptors to 0?

Earlier in this series, commit "HID: pidff: Keep track of device's max
effects" replaced the local int max_effects with u8 pidff->max_effects:

drivers/hid/usbhid/hid-pidff.c:hid_pidff_init_with_quirks() {
    ...
	pidff->max_effects =3D
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
	    1;

	pidff->max_effects =3D umin(pidff->max_effects, PID_EFFECTS_MAX);
    ...
}

For a HID PID device declaring an 8-bit 0..255 (or 1..256) logical range on
PID_EFFECT_BLOCK_INDEX, the result 256 wraps modulo 256 to 0 before umin()
runs, so input_ff_create() rejects it with -EINVAL and probe fails.

Ranges of 257..319 also wrap to 1..63 instead of clamping to
PID_EFFECTS_MAX (64), and logical_maximum =3D=3D S32_MAX overflows 32-bit
signed arithmetic before truncation.

Computing the range in a wider type and clamping to PID_EFFECTS_MAX before
assigning to pidff->max_effects avoids the truncation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D26
