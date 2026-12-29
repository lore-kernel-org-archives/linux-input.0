Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529702;
	b=p0S2FTOUDI3YQZAIIR4npU7zJ0mEOI2UDwiQzA/z4U8ix7UeChw+57ZkwcPGGOjkdYvu
	 SFolF8GT3sdeXmNXC1YUrpZzKstNYYSlMlBOcj2UvBidpjlxvQzpGlCp/RnNksk3mLjXO
	 dnflcwqt+UJjZL0tJz2NdRWr15Kcz45yH8bypoEXwS1Vka877EPHD7Sis8t/Rg+K8lwav
	 uG4d5GAEYRreMGRGJ4yj3sglzt7bkMlZ9I3p3k3tPZBpsjsDFEKzYB7jehOmpmz2JLse4
	 lJ26QGCNTLBwIrt5nxF0Y028sz7F6fZMiwun/Wn0zWHlF+NxaQtc+gR4pgOSbdlvpww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529702;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QbA3k0IojjxuAcbeP79LkbXgFYw2ZQlU1D0Z6+D3l/4=;
	b=IRKRto3H/htSTabvCYoZ0naI8Bmfbt51sbxfERWwJhpf6uHmmv0QRef73lW+e6+GYDms
	 mGgH4YmnwMA1cU3f26J4cEixIxLVV3gafWaS9oHmYNCZv87ZiNTXzrUDDb4KbE6qT5heK
	 n/mZAE0yKvQ/+rSdZRZl4yE1p7NvMeL90hv8w/rZgNjJlJFPdQSzf57EMhsLscjPXkWiS
	 FnCK2rc5RlltbZWCredEoKVC97sMdUR5S+/Ss+hPLvKPOHRqf4fVhvJ9Rt7Un9e1quN6q
	 ZbtPctMjFz/Adk7pXIbBTyDA6JfYURqINz3aB+vFM/rWjQMDPa8ElukopUxZYs448dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3Cs8vN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A113C606A690
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 07:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3Cs8vN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250861F000DD;
	Tue, 29 Dec 2026 07:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529702;
	bh=QbA3k0IojjxuAcbeP79LkbXgFYw2ZQlU1D0Z6+D3l/4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I3Cs8vN8SoI3idWJ5eqvFWs6Y2CO+TTGoysTtu0GHzlDwfoapmPq2tn+atsIVvk4J
	 3K4ipIMQesN2MkGjfZpsTHRnf/Dcy9t/0eGGYNQiBReMWcKbdFaPYPRzneVpFxfp2H
	 Dp/MlH5/uusPnkNzLuB+OiQEg6XIj2ZtFmmr9fLVIJZEY6kzciFtDtEfLSjshwk4U3
	 d4H0j/kCU3PwcTwjdpYgonGj3WKjev7eMEBKR8j8Ssgka07EmQFmzsCVE8/D6uXp8H
	 IH30zx+ZllMVKQjahZbymrEKUr6ZEWAJ6dyDriyW5qchdMvVhmMBVAg5HEyLom9TCP
	 va5osJVA2DK4A==
Message-ID: <sashiko-outbox-291254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] Input: stmpe-keypad - ignore key data outside the
 keymap
Reply-To: sashiko-reviews@lists.linux.dev
To: "Maoyi Xie" <maoyixie.tju@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261229-stmpe-keypad-keymap-v1-1-7dc35b62b826@gmail.com>
References: <20261229-stmpe-keypad-keymap-v1-1-7dc35b62b826@gmail.com>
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
Date: Tue, 29 Dec 2026 07:35:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] input: stmpe_keypad_irq() drops valid STMPE24xx rows 8-11
- [Low] input: missing Fixes trailer for stmpe_keypad_irq() OOB fix
--

commit efeee605e07bc33db95b7aaa9a5eee05abda0d2e
Author: Maoyi Xie <maoyixie.tju@gmail.com>

> Input: stmpe-keypad - ignore key data outside the keymap
>
> If the keypad controller reports a key in row 8 or higher, the
> interrupt handler reads past the end of keypad->keymap[]. The value
> read there can show up as a key event that did not happen. A faulty
> chip or a corrupted bus read can give such a row.
>
> The handler skips only row 15 (no key). Rows 8 to 14 give scan codes
> 64 to 119, and the keymap has 64 entries.
>
> Skip key data whose scan code is outside the keymap.
>
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under AddressSanitizer. Not tested
> on hardware.
>
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

[Severity: Low]
This fixes an out-of-bounds read introduced when the driver was added.
Should this include:

  Fixes: 76f10845318b ("input: Add STMPE keypad driver")

> diff --git a/drivers/input/keyboard/stmpe-keypad.c b/drivers/input/keyboa=
rd/stmpe-keypad.c
> index c295caeecfe0b..353aed923a6d7 100644
> --- a/drivers/input/keyboard/stmpe-keypad.c
> +++ b/drivers/input/keyboard/stmpe-keypad.c
> @@ -184,6 +184,9 @@ static irqreturn_t stmpe_keypad_irq(int irq, void *de=
v)
>  			=3D=3D STMPE_KPC_DATA_NOKEY_MASK)
>  			continue;
> =20
> +		if (code >=3D STMPE_KEYPAD_KEYMAP_MAX_SIZE)
> +			continue;
> +
>  		input_event(input, EV_MSC, MSC_SCAN, code);
>  		input_report_key(input, keypad->keymap[code], !up);
>  		input_sync(input);

[Severity: Medium]
Doesn't this silently drop valid key events for rows 8 through 11 on
STMPE2401 and STMPE2403?

stmpe_keypad_variants[] declares max_rows =3D 12 for STMPE2401 and
STMPE2403, and stmpe_keypad_chip_init() programs STMPE_KPC_ROW_MSB for
rows above 8.  Rows 8 through 11 are valid hardware rows, not just the
result of a faulty chip or corrupted bus read as the commit message says.

Skipping code >=3D STMPE_KEYPAD_KEYMAP_MAX_SIZE (64) papers over the
mismatch between STMPE_KEYPAD_MAX_ROWS (8) and variant->max_rows (12),
dropping legitimate key presses on 9-to-12-row matrices.

Either size the keymap for 12 rows (or allocate it via
matrix_keypad_build_keymap() and check input->keycodemax), or enforce
the 8-row limit during probe and update the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-stmpe-keyp=
ad-keymap-v1-1-7dc35b62b826@gmail.com?part=3D1
