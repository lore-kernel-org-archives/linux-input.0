Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798458099;
	b=zJcXglk9ho55RXQOHoSNcOOJKyLbsWXu5IL0gdww/XzML2NPpSKlReWGCOQ4DBCGAVa8
	 y/1KN8F0HPNblvMpgVq0hMbpd84U6RQ58ESO8ZYH6y/2gKuBsrWlkSPoLZcNV8MN5DNlQ
	 DVO4akZick9UxO/NZkzeXRbtoZC85zl6zYHfXjdCW7IvorJ/sDxco2AG38M7X7PscZKu6
	 G276uPlRJwIYiRZHYX1n9zmn3R0EiGc+lCcIXG0v/YJCcgeYDCB+PR+oEXfRi81OW2RU6
	 OkOgXuhMu5hGU0POeg6XHtSt72ScGCmObppJwyk27GuOn4jPtPNffQdUufoAfxFN51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798458099;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9jqHx3PtpyfJCwBcIj5vCRF06JXsTTN45VA2sO12ZiQ=;
	b=sZYf2F/AJzw6qqo4U1NbvhYKuDSnpZHCGspcAlVn7hwV7Hp9po7ZxXti+fPdzl77t7t1
	 NQOXGcZ3zT/ttnoQiHfo+Ps5NfAil47XCTG1h6U6UfsndUOZeQqA3Z0YtZMMCDWGQ9sVh
	 PeJ42z4VRTtHYA9z0kdOHx8KAAVNeI9PlDZa3dEiN+P+IQeghEc/hYGhy5rcXZQWSaz3e
	 fg7PC8p6kApyUyES8R2KC8Z4/TFfAdJhcKfESKkaICWpTEaTDj1PeCtVx+6jxVO5Lh9pA
	 Ze53gMCa9GaUrbc447bwZs9UROXC/4Q7YqapNUI4GImJh+XBNMGvQsiac+bUfsHC/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHCLrQOY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362D1606A31F
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 11:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHCLrQOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADCE1F000D9;
	Mon, 28 Dec 2026 11:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798458099;
	bh=9jqHx3PtpyfJCwBcIj5vCRF06JXsTTN45VA2sO12ZiQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WHCLrQOYtmZ/r0OPz5V3QWbcc9durC0gqq8MiZWYsYavTgCRJADPv91bz37cRd7OW
	 0XQBdifsnQgmltmtBMQb4Qipk3QLxPhGzv/we2fFL8WsUhibCV2yigwMnh2a+lYNKv
	 N6SR2SNEyk55UXO220VbpYa4uqdmGt0dgJhE3EiSkh+3T7czGlmcGD2IfsGT/k2Zog
	 TM5dBqnngko12JosrpESYqUIdW461ZKODO+VFwQ0QCAR/4mdpTSUJBv0n0SOVyPFKc
	 xjeRsO3LKgGgvLsKEmKOvinZUojzfGkUez2WGUJLEA7Hn+NnSJhvcJvIaJnp0Qkmzv
	 Rc1YtOxFy2VJg==
Message-ID: <sashiko-outbox-290324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: i2c-hid: add ELAN2514 quirk and salvage misaligned
 input reports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nitya Naman" <me@ciderboi.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261228113017.14200-1-me@ciderboi.xyz>
References: <20261228113017.14200-1-me@ciderboi.xyz>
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
Date: Mon, 28 Dec 2026 11:41:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: i2c-hid: i2c_hid_get_input() salvage guard misses 1-byte
  0xff shifts
- [Medium] HID: i2c-hid: i2c_hid_get_input() salvage lacks HID report
  validation
- [Low] HID: i2c-hid: early returns in i2c_hid_get_input() break
  BOGUS_IRQ handling
- [Low] HID: i2c-hid: i2c_hid_get_input() drops misaligned 0x0000 reset
  ACKs
- [Low] HID: i2c-hid: redundant put_unaligned_le16() and dead off =3D=3D 0
  check
--

commit efcaf9254fc356208d265a4e20ba30e63e6e35ea
Author: Nitya Naman <me@ciderboi.xyz>

HID: i2c-hid: add ELAN2514 quirk and salvage misaligned input reports

This commit adds I2C_HID_QUIRK_SALVAGE_MISALIGNED for ELAN2514 devices
(04F3:4428 and 04F3:442A) and updates i2c_hid_get_input() to skip leading
0xff filler bytes when ret_size reads 0xffff, validate the length at the
new offset, and shift the report to the start of ihid->inbuf.

> diff --git a/drivers/hid/i2c-hid/i2c-hid-core.c b/drivers/hid/i2c-hid/i2c=
-hid-core.c
> index bf54c610281ff..5d15160760987 100644
> --- a/drivers/hid/i2c-hid/i2c-hid-core.c
> +++ b/drivers/hid/i2c-hid/i2c-hid-core.c

[ ... ]

> @@ -153,6 +154,22 @@ static const struct i2c_hid_quirks {
>  	{ USB_VENDOR_ID_ELAN, HID_ANY_ID,
>  		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
>  		 I2C_HID_QUIRK_BOGUS_IRQ },
> +	/*
> +	 * ELAN2514 touchscreen / MPP pen digitizer on HP OmniBook X Flip 14
> +	 * (04F3:4428) and sibling 04F3:442A: the device raises its level IRQ
> +	 * before report data is ready, so the read clocks out 0xff filler
> +	 * with the real report starting at a non-zero offset. Salvage those
> +	 * reports instead of dropping them. These must follow the generic
> +	 * ELAN entry above so the more specific entries take precedence.
> +	 */
> +	{ USB_VENDOR_ID_ELAN, 0x4428,
> +		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
> +		 I2C_HID_QUIRK_BOGUS_IRQ |
> +		 I2C_HID_QUIRK_SALVAGE_MISALIGNED },
> +	{ USB_VENDOR_ID_ELAN, 0x442A,
> +		 I2C_HID_QUIRK_NO_WAKEUP_AFTER_RESET |
> +		 I2C_HID_QUIRK_BOGUS_IRQ |
> +		 I2C_HID_QUIRK_SALVAGE_MISALIGNED },

[Severity: Low]
Can the I2C_HID_QUIRK_BOGUS_IRQ check in i2c_hid_get_input() still be reach=
ed
when I2C_HID_QUIRK_SALVAGE_MISALIGNED is also set?

When ret_size is 0xffff, the salvage block runs first and either returns ea=
rly
or overwrites ret_size with a value below 0xffff.  All-0xff bogus IRQs then
skip the dev_warn_once() message, and unsalvageable frames return silently
instead of hitting the incomplete report dev_err() path.

Validating into a local length variable and leaving ret_size unchanged on
failure would preserve both paths.

[ ... ]

> @@ -550,6 +567,33 @@ static void i2c_hid_get_input(struct i2c_hid *ihid)
> =20
>  	/* Receiving buffer is properly aligned */
>  	ret_size =3D le16_to_cpup((__le16 *)ihid->inbuf);
> +
> +	/*
> +	 * Some devices raise the interrupt before report data is ready.
> +	 * The bus read then clocks out 0xff filler bytes and the actual
> +	 * report can start at a non-zero offset within the same transfer.
> +	 * Skip the filler and re-validate the length field found there
> +	 * instead of discarding the whole transfer.
> +	 */
> +	if ((ihid->quirks & I2C_HID_QUIRK_SALVAGE_MISALIGNED) &&
> +	    ret_size =3D=3D 0xffff) {

[Severity: Medium]
Does gating on ret_size =3D=3D 0xffff miss reports shifted by a single lead=
ing
0xff byte?

A single filler byte before a 27-byte report ([0xff, 0x1b, 0x00, ...]) deco=
des
as 0x1bff (7167), matching the "incomplete report (67/7167)" failure record=
ed
for this ELAN2514 in commit ebe5e0101995 ("HID: i2c-hid-acpi: restore
touchscreen IRQ routing on HP OmniBook Flip laptops").

Because 0x1bff !=3D 0xffff, those frames still fall through to the incomple=
te
report error path and are dropped.  Checking (ret_size > size &&
ihid->inbuf[0] =3D=3D 0xff) instead would cover both single-byte and multi-=
byte
leading 0xff filler.

> +		u16 off =3D 0;
> +
> +		while (off < size && ihid->inbuf[off] =3D=3D 0xff)
> +			off++;
> +
> +		/* need at least the 2-byte length field */
> +		if (off =3D=3D 0 || off > size - sizeof(__le16))
> +			return;
> +
> +		ret_size =3D get_unaligned_le16(ihid->inbuf + off);
> +		if (ret_size < sizeof(__le16) || ret_size > size - off)
> +			return;

[Severity: Low]
Will this early return drop a misaligned 0x0000 reset completion sentinel?

If the controller prefixes its reset ACK with 0xff filler, ret_size =3D=3D 0
triggers the return here instead of reaching the if (!ret_size) check below.
I2C_HID_RESET_PENDING then stays set, causing i2c_hid_finish_hwreset() to
stall for 1000 ms and log a timeout warning.

Allowing ret_size =3D=3D 0 to skip memmove() and fall through to if (!ret_s=
ize)
would handle misaligned reset ACKs.

> +
> +		memmove(ihid->inbuf, ihid->inbuf + off, ret_size);

[Severity: Medium]
Can this salvage corrupt or partial transfers into spurious HID input event=
s?

Any offset whose two bytes decode to [2, size - off] is accepted without
validating the report ID or matching ret_size against
i2c_hid_get_report_length().  Because hid_report_raw_event() zero-pads short
reports rather than dropping them, partial data can inject bogus input even=
ts.

In addition, skipping every 0xff byte consumes the length low byte of any
shifted report whose length ends in 0xff (such as 255 when wMaxInputLength =
>=3D
255).  Shifted full-size reports (ret_size =3D=3D size) also always fail
ret_size > size - off and are dropped.

> +		put_unaligned_le16(ret_size, ihid->inbuf);

[Severity: Low]
Is put_unaligned_le16(ret_size, ihid->inbuf) redundant here?

memmove() already copied those exact two little-endian length bytes from
ihid->inbuf + off to ihid->inbuf.  Also, while entry is gated on
ret_size =3D=3D 0xffff, the off =3D=3D 0 check above is unreachable for any=
 transfer
with size >=3D sizeof(__le16).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228113017.1420=
0-1-me@ciderboi.xyz?part=3D1
