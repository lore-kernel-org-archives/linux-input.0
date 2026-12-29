Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565500;
	b=u86p06zRd4QZPG2jq6dhROj5KrkAG5Lrcmp+yBQcv7JFpziYVflviKDd7wVKXdQGktjr
	 RWgXsoUGE7IFv/mCyEcvIrQTruEkFUFtRMEwrSrAW509KirtZahCsRGCprGHm1WH9nu2x
	 ol2yykfDi9ee+7uBTZdoT7mb6xkVHNoZDHzuAddy2O82HMmaQLXnCpdwzZQ8KY0hRUP6Z
	 ICxJAY29IbEfc0LTmzfKf4VdIFT3xUlgrdi0kBq1TbClAQ29nZ77igkouzT6Hx0y7bzB1
	 +mmcCVu8pWoY2isR3jMh5XM8IUAQQfg/1JVmbQ/BwElFatOG8U/CMwSt+TiCkMEttZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ONDwn1RY/nzBSXQJX4WvARmo8bFxQv2+TE4EF5kJZQA=;
	b=tqtNlhp932x0FHEwHhREcKd8nrQD3SvyQh/s3usZ/NUXsTS8xCyZXnde2D1YrSNxbMui
	 4paVUmuPBN6wcIxUlVmbKelHETxKh5Uc58Fqitw/eo06vNP9ZZz1DbAEwqoV5I+HorJyg
	 qx/gpbeNaMGBCf759xrFJ4RflON/w+jNmgTF/QsDC2rzGtFnENQFzn//DCwm3xzZP5EFT
	 utQrxR1rLw+9bFPsQGcWpAZRly0qdnZ3iO7o/u4NZ0D+pvLmpyjZqA42bjY9F+oZyzdR8
	 V0uc8P64/K/yYlXbp8/FifI/Ze08but1ycJWupcFafyHqc9y3BZWVrJj5exZVCTYZsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzQwziKo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 866F2606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 17:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzQwziKo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75681F000D9;
	Tue, 29 Dec 2026 17:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798565500;
	bh=ONDwn1RY/nzBSXQJX4WvARmo8bFxQv2+TE4EF5kJZQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fzQwziKorRPgsR5glV5LhaL2hsATjkataoFgM2miOYZM1Llfj7vXoUZQay1CqU9Tg
	 aGOcr1xovxc/fvCG4rkgiYk0uk3PYgvAvSXunTyxcxXN+DlOhcrQxxETZrqJMedJOC
	 E3fjCZEUYMaVhOhFUwCmMdSItgZuqM+PMVtPg8z5HbxGjvOeSuSfa1VbdfkRM2DOn5
	 Cw0LbyLWKp+NAIUjZaGz44PHBUZ9aTrBR52PvfUwzA5JpcCAj70U1+n39dDxKlpKRC
	 GD5ojk/cPD0VAzzYjOkvdju8WS8eDOLfinwcPwDvKJYqOp9lki18hYKAriKeX/IfyG
	 3fwnkCH3+0GXA==
Message-ID: <sashiko-outbox-291912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: bpf: fix input mapping for Freaks and Geeks A11
Reply-To: sashiko-reviews@lists.linux.dev
To: Owen <the.coding.email@proton.me>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261229171622.122758-1-the.coding.email@proton.me>
References: <20261228165945.27353-1-the.coding.email@proton.me>
 <20261229171622.122758-1-the.coding.email@proton.me>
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
Date: Tue, 29 Dec 2026 17:31:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: bpf: Zeroplus fixup swaps BTN_WEST and BTN_NORTH vs
  gamepad.rst
--

commit 4428ed502c0401ec60314d2f6c38d976d95df74e
Author: Owen <the.coding.email@proton.me>

HID: bpf: fix input mapping for Freaks and Geeks A11

This commit adds a HID-BPF report descriptor fixup for the Freaks and Geeks
A11 gamepad (0c12:0e16) to relabel its right-stick and trigger axes and
assign explicit Button Page usages to its 14 buttons.

> diff --git a/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c=
 b/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c
> new file mode 100644
> index 0000000000000..3e416341a053a
> --- /dev/null
> +++ b/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c
> @@ -0,0 +1,192 @@

[ ... ]

> +/*
> + * Replace the consecutive Button Page range with one usage per report b=
it.
> + * The slot numbers are zero-based and refer to the unpatched descriptor.
> + * Use the face-button codes reported by xpad for Xbox-style controllers.
> + * Map the Home button to Guide. Expose the separate pad click as an
> + * additional gamepad button using Button Page usage 17.
> + */
> +static const __u8 button_usages[] =3D {
> +	0x09, 0x04,		/* Slot  0: X           -> BTN_X */
> +	0x09, 0x01,		/* Slot  1: A           -> BTN_SOUTH */
> +	0x09, 0x02,		/* Slot  2: B           -> BTN_EAST */
> +	0x09, 0x05,		/* Slot  3: Y           -> BTN_Y */

[Severity: Medium]
Should button_usages[] map Slot 0 (physical West) to usage 0x05 (BTN_WEST)
and Slot 3 (physical North) to usage 0x04 (BTN_NORTH) instead?

In drivers/hid/hid-input.c, hidinput_configure_usage() maps Button Page
usage 0x04 to BTN_NORTH (aliased as BTN_X, 0x133) and usage 0x05 to
BTN_WEST (aliased as BTN_Y, 0x134).  With the current table, physical West
reports BTN_NORTH and physical North reports BTN_WEST.

Documentation/input/gamepad.rst requires all new gamepads to report diamond
action buttons by physical position rather than matching legacy drivers
like xpad, which keep their swapped layout only for backwards compatibility
(compare pid0902_rdesc_fixed in drivers/hid/hid-bigbenff.c).

Userspace consumers following gamepad.rst will see the West and North face
buttons swapped, and changing the mapping later becomes a user-visible ABI
break once this fixup is distributed through udev-hid-bpf.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229171622.1227=
58-1-the.coding.email@proton.me?part=3D1
