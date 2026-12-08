Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691214;
	b=X+MN3swQdRhroJJ/h90YKoitPJm6Bjwo8S4U4FOB8IIk9iVSZsqULD5B6PQdlOkyhSxY
	 +v2suzgDHrOEdE4Q9KLrIvyhExRczNt/V9iJ9njyPyO7C4TyqdvTQ3MLh7tip1n9OwtLN
	 wi7q8/I+1wrJrE0+EfyxAb+fUX8XtUcqUVLCUGazrwR0OuoaHzoth5Pyd59M2TEqfhKWt
	 aHrW7jgU/DFuk81/17tG2MFJGuqWyXCQ6HXMmExCWpivp++fsbkZYLFdI8ET2esz/GEkH
	 C+hyjjtjU3ZeOK2h5KuSnO81KxgbsLGmBQugL53bWi6cjBrpy1kFkoNwSY2k9a6chiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691214;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=F6P0VpRTwo5oospJCvvb6vlgO/pR7VhAM4kOgNV0Wt0=;
	b=Sfy67eUt9FvVQwXObtzb7bUBkZNe+qafNGz0ghe9mYIyRuE+On0AcYwQ+bhZ4b10InBO
	 pXpzklpUK8nq+Qa8r8sGBZpI98+1K7BNOQYiXb7P56Sc7xTGIsDfN1PEZ+d0zqm1kIMJ/
	 SSSmOgS+pzX1D0Mxb4Ao0CyYD+SfVLWiW3yh/fOoZkfBRC2KLDm73I/lXXLDmApemvsKv
	 WcCz/pSpKYB+LHRP5tAnXx1emlTUtldu1y7J3vckwaahJim/QDsREvU9m1jdS+Zt62wVW
	 Am1V7sswfQKKGQBoIWcr0Y/o4TdE1Pw7TZhqAHW6bigMnhU8L+mhMn2YoRoNk9T3y8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYbzU1pO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72004606A31D;
	Tue,  8 Dec 2026 00:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYbzU1pO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DCB1F0092B;
	Tue,  8 Dec 2026 00:53:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796691214;
	bh=F6P0VpRTwo5oospJCvvb6vlgO/pR7VhAM4kOgNV0Wt0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LYbzU1pOkc3o/L4lTvwaAFyXPFakI/Rt4npOud+VttwmpH74mnZBNWGFguRvd6LL0
	 1NJdests5O3szgiKif96v5lxhcx4pK8fvXdpbLj1hpR97BtdjKqq5cKP9tpSrbzBTo
	 I50Jyk3lXLr4Kh97fjwew7UFjAEQMY5X2XrDH/XL1gyxQsjSbuKhAE59vA56uBe0Jv
	 u2kv3abuSDzT7DP6k08gNLbFz2s4igRcON4OJSMkioty3wmmGWms3E3MDoOGagJf7z
	 IuntfPgCFqR04KH6cQWzbhEEP9D9DxHeGXxNy1MkBj1bWJBRrtTKbRuHw8WJe/GA9n
	 3BThyTNbQpa4g==
Message-ID: <sashiko-outbox-255496@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/6] Input: aw86927 - handle the AW8693X play and
 boost register layout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, linux-input@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208003938.641444-6-xiaqinghuan@mail.ustc.edu.cn>
References: <20261208003938.641444-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261208003938.641444-6-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:53:33 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] Input: aw86927: missing Fixes trailer for commit df53055c540f
- [Low] Input: aw86927: commit message inaccurately describes per-model
  bits
- [Low] Input: aw86927: direct return in aw86927_stop() breaks input
  style
--

commit 7b7a70e747f2d319a0ea529576e01391612e223f
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

> Input: aw86927 - handle the AW8693X play and boost register layout
>
> AW86937 and AW86938 share the AW86927 register map with two differences
> that matter for playback:
>
>   - the boost mode in PLAYCFG1 is a two-bit field at bit 5 instead of
>     bit 7;
>   - stopping is a two-step sequence: select PLAY_MODE_STOP in PLAYCFG3
>     and then issue GO in PLAYCFG4, as the dedicated STOP bit does not
>     exist for these parts.  A standby timeout after that is a real
>     failure, so return it instead of forcing the state machine.
>
> AUTO_BST is at bit 4 of PLAYCFG3 on all three parts; on AW86937/AW86938
> bit 2 is BRK_BST_MD, which selects the brake-boost mode and has to stay
> clear during RAM playback.  VBATCTRL bit 6 keeps the same meaning as
> well: 0 selects the software tracked VBAT value, 1 the RAM/hardware
> compensation.  Program both bits per model instead of assuming the
> AW8693X layout differs.

[Severity: Low]
Is this last sentence accurate?  AW86927_VBATCTRL_REG in
aw86927_play_mode() is untouched by this patch, and
AW86927_PLAYCFG3_AUTO_BST_MASK is still programmed identically across all
models; only AW8693X_PLAYCFG3_BRK_BST_MD_MASK is gated on the model.

> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)

[Severity: Low]
This fixes AW86938 boost-mode selection, BRK_BST_MD clearing, and the
stop sequence that were broken when AW86938 support was added.  Should
this include:

  Fixes: df53055c540f ("Input: aw86927 - add support for Awinic AW86938")

> diff --git a/drivers/input/misc/aw86927.c b/drivers/input/misc/aw86927.c
> index 699c92a1ce8ce..bd5bd6313c1b8 100644
> --- a/drivers/input/misc/aw86927.c
> +++ b/drivers/input/misc/aw86927.c

[ ... ]

> @@ -312,23 +324,38 @@ static int aw86927_play_mode(struct aw86927_data *h=
aptics, u8 play_mode)
> =20
>  static int aw86927_stop(struct aw86927_data *haptics)
>  {
> +	bool aw8693x =3D haptics->model !=3D AW86927;
>  	int err;

[ ... ]

>  	err =3D aw86927_wait_enter_standby(haptics);
> -	if (err) {
> -		dev_err(haptics->dev, "Failed to enter standby, trying to force it\n");
> -		err =3D aw86927_play_mode(haptics, AW86927_STANDBY_MODE);
> -		if (err)
> -			return err;
> -	}
> +	if (!err)
> +		return 0;
> =20
> -	return 0;
> +	/*
> +	 * The AW8693x reliably reaches standby through the stop mode above, so=
 a
> +	 * timeout there is fatal; the AW86927 sometimes needs the nudge.
> +	 */
> +	if (aw8693x)
> +		return err;
> +
> +	dev_err(haptics->dev, "Failed to enter standby, trying to force it\n");
> +
> +	return aw86927_play_mode(haptics, AW86927_STANDBY_MODE);
>  }

[Severity: Low]
This isn't a bug, but input subsystem style prefers avoiding a direct
return of an error-returning helper in functions with multiple failure
points, keeping the expanded check (err =3D aw86927_play_mode(...);
if (err) return err;) followed by an explicit return 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208003938.6414=
44-1-xiaqinghuan@mail.ustc.edu.cn?part=3D5
