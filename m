Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620196;
	b=4ten1DaeAnqcWmDhSFkbn/zE6IwK7LTrBkU0TVerMYh+MyJEoC0oVz1rGDpT0bOlXdpT
	 bQaUTtQbRNaX47S+iYcyIoejbaj/FTfgk6dorM5bMX9UdvAOFYNWg980XKTj0hGL2ZvDw
	 DDOH5DVkuMItAHSqay6MYqfrKfSmiOagSMM5OTszDj5cb1o6e55aAVVsZiG2tWtiROyAN
	 8PcsGXbrfOv+TdvC0ztPWvjtyZzdahJG1+qjNtOTuf5Ow+7O2bj4gtdLwT98aXy9TYx92
	 FWD6YS1Fx558ApJmBPf0OdapQUIZw7I4cKkrMrj/KxB1mYrNx3Q/dWE3X4xTiHnNPoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620196;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aB+uZ+wlq/xkabdjJD98XH8tSXUEpiymq7ttfZgEO+I=;
	b=VNwEnVECQkp/x7XJv7edUyALRYJkWEAWhDoX1SIzTWf6R1zXfu/czstMLdNu+LFA587+
	 ZTiK3bzEviG3waOlo3d/CWqidJapWUQinTEQZiZP0bZdvcFTJwwkKrJuaAUa++rLl0Qt5
	 x331APJ+WeZdk7zAH9FuwNBeddnTdipJePDFWsA/PEzvTLY93M2hIDVf9UaZTOyaB9mB6
	 YQl6n/7je0GOxEapji0PQXRDiZdsPFKBRC9UcaqvvlSe285c8IttPhQpiLJK7wsILRnX3
	 Ezoz6x1ntkla0gaFIRgjNnzCcWCBCTiM/LRVdUk4T+skU2OlhDeFBj2HcEKEflN6dtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLyMFnL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C658606A31F
	for <linux-input@vger.kernel.org>; Wed, 30 Dec 2026 08:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eLyMFnL2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B611F000D9;
	Wed, 30 Dec 2026 08:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620195;
	bh=aB+uZ+wlq/xkabdjJD98XH8tSXUEpiymq7ttfZgEO+I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eLyMFnL2g7mUYw2pCBsyyv8m1DjEq2EapemrxA8AmoSiezmeKB7rNKBDFLitHQPXa
	 82fQreV4q4exNwcwFlgd4X1HKmIJB/HIsuSfcVHn/Igz+SPWGSCcFxY7waRiM9I4Wp
	 FYrTdaVoP9neh3q96K0Gt+MlgQSdRjNDqUx0puXUnF/6PriRHBvF6sNHPHdKxAYYG+
	 vDjw/gBYp3LSSwbiJRpU7Tv2iZj+NUrZb5RKp2RRMhv2gaUDG2Ajzw4UinvDIdg0TE
	 lvbCTX0GDINFY+2uKb85+IFY8+nf4A4QAIfieJJHLDk5ZNgIEBTED1ICJQz+ywXVU8
	 GcjEEGbbi97+Q==
Message-ID: <sashiko-outbox-292508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] Input: stmpe-keypad - size the keymap for 12
 rows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maoyi Xie" <maoyixie.tju@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261230-stmpe-keypad-keymap-v2-1-6ffdc4d740d6@gmail.com>
References: <20261230-stmpe-keypad-keymap-v2-0-6ffdc4d740d6@gmail.com>
 <20261230-stmpe-keypad-keymap-v2-1-6ffdc4d740d6@gmail.com>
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
Date: Wed, 30 Dec 2026 08:43:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] input: stmpe-keypad: check variant limits in
  stmpe_keypad_probe()
--

commit cb66e1d6bd9fa4a3e634f4a0cda737d1c7b2f28c
Author: Maoyi Xie <maoyixie.tju@gmail.com>

Input: stmpe-keypad - size the keymap for 12 rows

This commit increases STMPE_KEYPAD_MAX_ROWS from 8 to 12 to size
keypad->keymap[] for STMPE2401/STMPE2403 and adds a bounds check on the
matrix dimensions in stmpe_keypad_probe().

> diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboa=
rd/stmpe-keypad.c
> index c295caeecfe0b..70ef4a5813a2d 100644
> --- a/drivers/input/keyboard/stmpe-keypad.c
> +++ b/drivers/input/keyboard/stmpe-keypad.c

[ ... ]

> @@ -365,6 +365,11 @@ static int stmpe_keypad_probe(struct platform_device=
 *pdev)
>  	if (error)
>  		return error;
> =20
> +	if (rows > STMPE_KEYPAD_MAX_ROWS || cols > STMPE_KEYPAD_MAX_COLS) {
> +		dev_err(&pdev->dev, "invalid matrix size %ux%u\n", rows, cols);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Should this check against keypad->variant->max_rows and
keypad->variant->max_cols instead of the global 12x8 limits?

STMPE1601 only supports 8 rows, so a device tree specifying 9 to 12 rows
passes this check, registers keycodes for rows 8 through 11, and then
silently drops those rows in stmpe_keypad_altfunc_init() and
stmpe_keypad_chip_init().

Checking the variant limits would also reject STMPE1801 with -EINVAL
(whose stmpe_keypad_variants[] entry is zero-initialized) instead of
probing with no pins configured and writing incompatible registers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-stmpe-keyp=
ad-keymap-v2-0-6ffdc4d740d6@gmail.com?part=3D1
