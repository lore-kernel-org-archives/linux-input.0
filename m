Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431847;
	b=qLTU05i1AXPHtRb9KCjyuxk36QEOOf6rxLGeeED2+8bR1yxudN4CZvb7xpjL0etg12eL
	 JNxSq9Q1kGM9kQS2okPi16/auQO2TZO2PbB2buoFYpSEjro6poMY1GDEGNARBadBYBpDj
	 9vZLpXbM/H3s93q5i/aBTzRAsUPNJ/Bpaz6J7HtY+WJ+tmCxpuGAt8H2n4J9Q1xqsf8am
	 2scJ7G6jpm/0yrfSwROutfEpHlcCRW2H42eMHzd15tzguq1bZiT+5rJ+RirWvfd/kULGH
	 yzLNH5mS7DePFfHI3G/7uTZFQraHfGuJOm29C25xEN5xUZZaLyQi9W42RDbfUU/KRmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431847;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+uVM+J8eYECTmCy3L5q1b38DW4hlXrpy2GatcRDKOIw=;
	b=4EO62Dp5HQ8xakMlVXVSqlySSnl7AR8nQA6SGeDbovG1wpCobV0MvSOHT7jlIoLvuweE
	 Y805un0AXm5wxk4Ic6oGuDB7eLzB52TM5w87ldQdAILOj5ZcO9GPTb6INtbfHiuPMEfio
	 NRmKxx0CuKumTC+Sead1JPnYMD/qS6J8+nEM1IvYmnae/H4RxH50zoxtm2ASIvXyS5gte
	 9XhCE6DFqv+wZa9cfzbB3l8M8BE96dCjIunnz1hivJJsMpEepSoBeHQVH2s5knieFF5LS
	 iX8+9TvJHKR5wEgU7EzJm/qX3B9rIs/GnV4fIUOM+Viy2m9f8yuAvGtiUxiwUfYQr4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2QRsCyX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EE3606A31D;
	Wed, 16 Dec 2026 14:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2QRsCyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F2C1F00936;
	Wed, 16 Dec 2026 14:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431847;
	bh=+uVM+J8eYECTmCy3L5q1b38DW4hlXrpy2GatcRDKOIw=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=J2QRsCyXffQA5qJoCHBd4cDGRh60FgtRHMDISNjgBqL+zpBP8SVWM1CE/adeCoWD8
	 v0abtv0rQ23J64YtlB0mn8bmy6kQLqwQxbstBRtcsdQeQjGAitQL7SmIqg/TGYitiE
	 B58Jos5BFj09dlAS7bsJI3XhuiS/HhqjU+fLDVReGArvPT/0ONq1LPo0KT5zhOeEbR
	 OBcJa3s5XgIQHFXEZwpM2WWUHOTOPrNhIKBSzxdkbNqyxYeCfp07wbkbKYa+zjPNXv
	 jZDxqsJX1NKoHbsFjQsu9r6Wc6zIH3TjpS0JzWRg/OhEYCmSeMJNwUz+nSPFWLv2OQ
	 h42+VCWFkDSmw==
Date: Wed, 16 Dec 2026 15:37:24 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: =?ISO-8859-15?Q?Ignacio_Gallegos_S=E1nchez?= <igallaecus@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, 
    =?ISO-8859-15?Q?Jose_Villase=F1or_Montfort?= <pepemontfort@gmail.com>, 
    Alec Hall <signshop.alec@gmail.com>, 
    =?ISO-8859-15?Q?Jos=E9_Exp=F3sito?= <jose.exposito89@gmail.com>, 
    linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] HID: magicmouse: avoid NULL deref in raw_event without
 an input device
In-Reply-To: <20261216120211.549467-1-igallaecus@gmail.com>
Message-ID: <qn26qsn8-282p-n1s9-8761-506p2p603q20@xreary.bet>
References: <20261216120211.549467-1-igallaecus@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Wed, 16 Dec 2026, Ignacio Gallegos S=C3=A1nchez wrote:

> From: Jose Villase=C3=B1or Montfort <pepemontfort@gmail.com>
>=20
> __magicmouse_raw_event() dereferences msc->input (input->id.product, and
> through magicmouse_emit_touch() and magicmouse_emit_buttons()) without
> checking it for NULL. msc->input is only set by ->input_mapping when
> hid-input creates an input device, and magicmouse_probe() clears it
> again when the HID core did not claim one.
>=20
> magicmouse_probe() has an "input not registered" check that fails the
> probe when msc->input is NULL, but the USB Magic Mouse 2 / Magic
> Trackpad 2 path returns 0 before reaching it. Real hardware ends up in
> that state: a USB Magic Trackpad 2 exposes four HID interfaces and only
> the first two register an input, and a USB-C Magic Trackpad (05ac:0324)
> exposes three with the same split. The remaining interfaces are
> vendor-defined, are claimed as hiddev/hidraw only, and stay bound to
> this driver with msc->input =3D=3D NULL.
>=20
> ->raw_event is called for every incoming report whose report ID is
> declared in the descriptor, before hid_report_raw_event() and regardless
> of HID_CLAIMED_INPUT. A report in that state with one of the IDs the
> driver parses (0x02, 0x12, 0x28, 0x29, 0x31, or a 0xf7 double report
> wrapping them) that passes the size checks dereferences a NULL pointer.
> A device that binds this driver by presenting an Apple USB VID/PID, with
> a report descriptor that does not produce an input device, reaches it
> with a single report. Emulated with uhid (BUS_USB, 05ac:0265, one
> vendor-defined collection declaring report 0x02, then a 12-byte report
> 0x02):
>=20
>   KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
>   RIP: 0010:__magicmouse_raw_event.isra.0+0x1f1/0xf20
>   Call Trace:
>    __hid_input_report.constprop.0
>    uhid_char_write
>    vfs_write
>    ksys_write
>    do_syscall_64
>=20
> The ->event half of the same problem was fixed by commit 5b66b65cfd6f
> ("HID: magicmouse: fix null pointer dereference in magicmouse_event()").
>=20
> Bail out of ->raw_event when msc->input is NULL and leave the report to
> the generic HID paths, which is what those interfaces get today.
> Rejecting the bind in magicmouse_probe() instead would unbind interfaces
> that a healthy device legitimately exposes and drop their hidraw nodes.
>=20
> Fixes: 0b91b4e4dae6 ("HID: magicmouse: Report battery level over USB")
> Suggested-by: Alec Hall <signshop.alec@gmail.com>
> Link: https://lore.kernel.org/linux-input/20260714102540.3EB2E1F000E9@smt=
p.kernel.org/
> Link: https://lore.kernel.org/linux-input/20260728072554.47069-1-signshop=
=2Ealec@gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose Villase=C3=B1or Montfort <pepemontfort@gmail.com>
> Reviewed-by: Alec Hall <signshop.alec@gmail.com>
> Tested-by: Alec Hall <signshop.alec@gmail.com>
> [ignacio: rebased onto __magicmouse_raw_event(), dropped the ->event
>  hunk already fixed by 5b66b65cfd6f, reworded the changelog accordingly]
> Signed-off-by: Ignacio Gallegos S=C3=A1nchez <igallaecus@gmail.com>

Applied, thanks.

--=20
Jiri Kosina
SUSE Labs

