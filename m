Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478077;
	b=YMZuw4Lrs1w+GaQ0LxM3RHmouU+XfKsH0GEd31AXvhz2MwO1Ndc2UhgOeYoiUyA9RmPG
	 WX9OvY2Zdc7LALcvoOmEv4DwedPWtM2GJ/Okhdu0jbVIlYSFrrz0NDadtcDyTpRPsH2fm
	 Oge7O/PVvTVAfZH8L6kDenev6MTmPEd/xGKeHb2OYM88moR8IBolWIpvST7ndivZUeHUY
	 cA7T7r5ibu3ZLNKOjCgQOXQGRtmIwOoGd5t+wYvudW1v9VEu9mqAxP0J69YlllNXuJoOp
	 O5ZsP9i0Os6iMPLQuZ/QAsfp84vVrAtFoj5B+mT/sl53r9FYAeiyKrWV+oo03GstyNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jmTZO/PU+vbrHZH4CAWUHCbLC4mh4KEr3VX58Fehrjo=;
	b=XYbQEfgcf56BOlNGpUv3odl3wihqENow3Et2mjPBccBzRB8YvgBIIcD2lsdM48Ge89Ba
	 pVPgUt4PKaX8PP60yzZvjLCtwXkFqmJttpsJUFKGQZq6hB7/ltQzSoQplM65FgasYrbuv
	 XgjQI+Ill+xVoD1eqOb4P8RM2pJ6NKXmqmNZ8xKTNo3SRBWctMOWyGW91Fg6MqPuS5xp+
	 jpGEpiRWQDhP4CeflpKZsLdzhJoFxYb+av5O0c7YLqt7Iy/QSB9+nf+SgeoNvvHXDKwVM
	 yQdLfhHnDCEMcYPqYVvFP1978wYb8vLzCzQ0h1XuNKmoG0X54Py0byEMTD30MNS7itg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYZomOat;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB553606A335
	for <linux-input@vger.kernel.org>; Mon, 28 Dec 2026 17:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cYZomOat
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BDF01F000DA;
	Mon, 28 Dec 2026 17:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478077;
	bh=jmTZO/PU+vbrHZH4CAWUHCbLC4mh4KEr3VX58Fehrjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cYZomOatsNzvzJnoaI8oFv6hi2Becsj6MPaBZiEOGj1mJwwjj5jNczbLSvLSTS40w
	 d2PaBIjTeMzLlCHBelKo98KOa6U2yLMoMUhVUTRR2p+1iUrTklAJQpZdrY+3eYhl3a
	 s+Lr534YVZon+jdysAeotSQDgvLSxvW5UQcG3ptkDGD8t+R5B9En9+oVvzdsGDL39t
	 Dn0Z50g5v2KSl5cegYU1bOkCaIp2awFKkl1DV7d88RS8MWrSFQOlkW5ZXe8nUoko6O
	 uajuZyPvQBa7+NRONaonYMlWC0e0x8Pwhc8OEze5osO6v9rJ8BnTekANluCDFU6hLk
	 Mn1/DdqzPPQpw==
Message-ID: <sashiko-outbox-290652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: bpf: fix input mapping for Freaks and Geeks A11
Reply-To: sashiko-reviews@lists.linux.dev
To: Owen <the.coding.email@proton.me>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261228165945.27353-1-the.coding.email@proton.me>
References: <20261228165945.27353-1-the.coding.email@proton.me>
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
Date: Mon, 28 Dec 2026 17:14:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: bpf: Zeroplus fixup swaps BTN_WEST and BTN_NORTH vs
  gamepad.rst
- [Low] HID: bpf: signed-unsigned comparison of hctx->size in
  zeroplus_fix_rdesc()
--

commit d2d887ea44b9a8b9b064fc6f9a2ed513a27487e6
Author: Owen <the.coding.email@proton.me>

HID: bpf: fix input mapping for Freaks and Geeks A11

This patch adds a HID-BPF report descriptor fixup for the Freaks and Geeks
A11 gamepad (0c12:0e16) to relabel its right-stick and trigger axes and
assign explicit button usages.

> diff --git a/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c=
 b/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c
> new file mode 100644
> index 0000000000000..ddaeb87887be2
> --- /dev/null
> +++ b/drivers/hid/bpf/progs/Zeroplus__PC-PS3-Android-Gamepad.bpf.c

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
Should Slot 0 and Slot 3 swap usages 0x05 (BTN_WEST) and 0x04 (BTN_NORTH)
to match Documentation/input/gamepad.rst?

In hidinput_configure_usage(), Button Page usage 0x04 maps to BTN_NORTH
(0x133, BTN_X) and 0x05 maps to BTN_WEST (0x134, BTN_Y).  Mapping physical
West (Slot 0) to 0x04 and physical North (Slot 3) to 0x05 follows legacy
xpad rather than the physical-position rule in gamepad.rst.

Userspace following the Linux Gamepad Specification will see BTN_WEST and
BTN_NORTH swapped, and once distributed via udev-hid-bpf this becomes
user-visible ABI.  Compliant in-tree fixups such as hid-bigbenff.c map
Slot 0 to 0x05 and Slot 3 to 0x04 instead.

[ ... ]

> +SEC(HID_BPF_RDESC_FIXUP)
> +int BPF_PROG(zeroplus_fix_rdesc, struct hid_bpf_ctx *hctx)
> +{
> +	const size_t new_button_usage_end =3D BUTTON_USAGE_OFFSET + sizeof(butt=
on_usages);
> +	const size_t added_bytes =3D new_button_usage_end - BUTTON_USAGE_END;
> +	const size_t new_size =3D sizeof(original_rdesc) + added_bytes;
> +	__u8 *data =3D hid_bpf_get_data(hctx, 0, new_size);
> +
> +	if (!data || hctx->size !=3D sizeof(original_rdesc) || !matches_origina=
l_descriptor(data))
> +		return 0;

[Severity: Low]
Will hctx->size !=3D sizeof(original_rdesc) trigger a -Wsign-compare warning
when built in udev-hid-bpf?

hctx->size is signed __s32 while sizeof() returns size_t.  Downstream
udev-hid-bpf builds files from drivers/hid/bpf/progs/ with -Wsign-compare
and -Werror, as noted in commit e43d74d66b5e ("HID: bpf: fix some signed
vs unsigned compiler warnings").

Casting sizeof(original_rdesc) to (__s32) or checking hctx->size < 0 first
avoids the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228165945.2735=
3-1-the.coding.email@proton.me?part=3D1
