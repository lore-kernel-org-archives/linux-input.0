Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966281;
	b=U/ZWMb5jzLNLPEhlHzU2b8Q7YZkPA7F/4c2zedv/82agag9huOrBG9Y7BLIj6mn/ekxU
	 CBDtpdKKYCjLYyKqp7w5WKKZ+OfUpEeK4/GJIOauQ4BKCYN0F8xdXLMKpZYFsAv1jgR3b
	 j+icxYEsL33lJ5NtRg3KMO1sNlMYabXbt6x29AzaHWLAvFtfSXF1fMAJwQ5UWk3c54ucb
	 3Y1hA4vqw7gc1Br0yaS6+9bVMOoQTmbVdcetpvAP71VZ9g7UEdJE23VXuTyL7euUG2wS5
	 XXN14y6hMU+2w2/Un2DqHTVgms5z0sMlK4RiIXu3N2+WqmdTk5aAwT7uBbZ9N2COwgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966281;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y2avjHQyjCjGXUUxFGXn9IZeKk48Mwd553I7O4tuu1U=;
	b=2/6hRl0QCcMGzZZoRB5hER0Jt75vSsWlCzlJfg6yJxr8dMEzIwKdSJV5k+K2Xf/olyTS
	 w8aao9X48MQs2nyRrw3V4G4hG/tc/Rw6eUMzqOHmETQgLEEJ0piXpMzfOAxh1cVj8DYmo
	 S25KuudO1qNV44QeE6Om6bEkwBmtSNEfzr+r9k3xbpS5/bcRKzenm54WltQ15GRRJFMFO
	 tZtEPkjNUvgZsXCp6eAx5gtD+nwubVWivlrfvec9VoLYY0H8LG2nSfZjh1HmyuTQEBOBr
	 +yQmO6eMtjKwu1T26PlF5D7hqj+NALoIyx+Sm81pKXM0JHnVOOVuRB1d7WaNC0hdTAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFp2dSVj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535D6606A31D
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 05:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eFp2dSVj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67781F0093B;
	Fri, 11 Dec 2026 05:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796966280;
	bh=y2avjHQyjCjGXUUxFGXn9IZeKk48Mwd553I7O4tuu1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eFp2dSVjk4bywEj951rnpZygl0Z/XeqUVahFoL4/jrPaR1CYT6TWf/b6X+TrQecuE
	 4Oma+R3erTn7OAcQ986J838zXjODVg8dKQAbFfRd3bWZhAZ3C3nfNF4CTxJa+XrpE8
	 3DtVHSi3rMQO9MBmRdwW2GhCvm0cVyN+OKc/xrFrpvYplpe7+pDVlsPeSozX/40QfX
	 HFLvGvKemcoRTmbwa9Iq660Pj31PM/FO6OXs0RC+V4+bfUv+DEFS+fFfrQBH/4lKP3
	 zRBLqi0O/Ecx+utD+3qZ7KnDhy86qf2fqj+cUFxIyiLm7NyTTBOOQgrM+V22o/tkS3
	 D2n6P7iK3c9Nw==
Message-ID: <sashiko-outbox-262598@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 2/2] HID: report characters from the Unicode usage
 page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-input-v1-2-f241b15db982@linux.dev>
References: <20261211-input-v1-0-f241b15db982@linux.dev>
 <20261211-input-v1-2-f241b15db982@linux.dev>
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
Date: Fri, 11 Dec 2026 05:18:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: missing mandatory Signed-off-by trailer in commit message
- [Low] HID: hidinput_configure_usage() rejects single-usage Unicode
  arrays
- [Low] HID: hidinput_configure_usage() maps UTF-16 surrogates to
  MSC_UNICODE
--

commit d19e4b7a27a0b741a4fb6698ef70620ec3babfa6
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

> HID: report characters from the Unicode usage page
>
> The HID Unicode usage page maps usage IDs to UCS-2 values. Report
> these values as MSC_UNICODE instead of translating them to keycodes.
>
> Start with single-selector absolute input arrays in Keyboard or Keypad
> application collections. Interpret the report as a selector into the
> declared usage list, and report only new selections. Ignore reserved
> usage ID zero and releases, and require the logical range to fit the
> existing parsed usage table.
>
> This avoids changes to the HID parser or assumptions about how to
> interpret a stream of Unicode reports. Variable fields and larger
> arrays can be considered separately.

[Severity: High]
This commit is missing a Signed-off-by trailer.

[ ... ]

> diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> index a4d3536c7af29..237fe0813bd91 100644
> --- a/drivers/hid/hid-input.c
> +++ b/drivers/hid/hid-input.c
> @@ -781,6 +781,44 @@ static void hidinput_configure_usage(struct hid_inpu=
t *hidinput, struct hid_fiel
>  	case HID_UP_UNDEFINED:
>  		goto ignore;
> =20
> +	case HID_UP_UNICODE:

[ ... ]

> +		/*
> +		 * The logical range must fit the parsed usage table. In
> +		 * particular, do not map a range truncated by the parser.
> +		 */
> +		if (field->logical_minimum < 0 ||
> +		    field->logical_maximum <=3D field->logical_minimum ||
> +		    field->logical_maximum - field->logical_minimum >=3D
> +		    field->maxusage ||
> +		    usage_index > field->logical_maximum - field->logical_minimum)
> +			goto ignore;

[Severity: Low]
Does rejecting logical_maximum <=3D logical_minimum drop valid single-usage
Unicode arrays?

A descriptor with Logical Minimum 1, Logical Maximum 1, and 0 as the idle
value is accepted by hid_add_field() and hid_array_value_is_valid(), but
is silently ignored here so it produces no MSC_UNICODE events.  Using <
instead of <=3D would allow single-entry ranges.

> +
> +		/* Usage ID zero is reserved, not a character on this page. */
> +		if (!(usage->hid & HID_USAGE))
> +			goto ignore;
> +
> +		/*
> +		 * Selector zero may select a nonzero usage. Start with an
> +		 * invalid selector in this case so the first report is seen.
> +		 */
> +		if (!usage_index && !field->logical_minimum)
> +			field->value[0] =3D -1;
> +
> +		map_msc(MSC_UNICODE);

[Severity: Low]
Should this also ignore UTF-16 surrogate usage IDs (0xd800..0xdfff)?

input_get_disposition() discards MSC_UNICODE values in 0xd800..0xdfff, so
mapping them here sets MSC_UNICODE in input->mscbit for usages that can
never deliver events.  If a descriptor only declares surrogate usages,
hidinput_connect() still registers an input device advertising MSC_UNICODE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-input-v1-0=
-f241b15db982@linux.dev?part=3D2
