Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328892;
	b=RMD6OMdtDZUn06fHbz8PJxNj5+9wTdPRBUZvsOr+pA0hwPr+SqGO6EeaRbPThbpPRSNk
	 FbP3A502vhQE5Vhh6wFYugrM4smEz1ZhICmMN9ZC/kslbxM+9zjeGxEaNxglFf+JkGGts
	 /gvm9kvxMbGs90t+34NUXq3mHiuUNhGHsoLkbhVH1MBq57a1mw3YHDy8MODvGAQc9oXEU
	 kweq4ztIw6gU275YEWO9j9oSz6F2n4PQBZMGyisVeXAFiyNYMUuoZr3XnOS92EkpFhNtP
	 n1YazZn+ShUcjXWhYd0zqEoiQfEurAnkMSPb5jCqFHksvyCHXrPW2zN2lxTwiSg2W0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328892;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uQGxdq1Mm+EONsFIpDEpvDNHLatyPNgXupJd2/wG57A=;
	b=Y7drx80+OpTs9cFU4CjbPVdX7H9aaJkCpnampnCU4/dgfhGa4+5+d8ndB3/nzLLLAJSJ
	 QehAaPydT2bsreh8LqKNNl6ZNWxK0qTEXFgiBCfG7G1Hhgjbc7l4hL1U38VA3hIRKM6X8
	 BiMSyLwBxCs0wkU/i3K+E3cbT1l6xOAHNBv+eoumuRHdNL+bBqr74ydiWXuglHdp/szlR
	 rtEcljTYgbBlKQLeLgPEhuKTuTFB3PQI/kFouCJMIgi+u6u1L1UjzSjYfSv0NjiW8Oiem
	 GfUxGnkGtflZLOR68AZn5J4E7mhfGwmFq5VuyOD5cPf1wvAfx0jzxlqATCpDHl/WfVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2LfmnUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA5C606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 23:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J2LfmnUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D19E1F000D9;
	Sat, 26 Dec 2026 23:48:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328892;
	bh=uQGxdq1Mm+EONsFIpDEpvDNHLatyPNgXupJd2/wG57A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J2LfmnUE7/8IDjTLulbjiUwugx0ULJyza6NEmKP1BTPov2Vw+ZcH8o5JBaBpkUXFg
	 cu5+5hW333VDH4sCXk2BQ6d6Xxls5osqG1dysJRNIaTV8vnclnlyr9cXdbDbUcwjbK
	 HQoqQN2FlltYJ8xuvL+SQVl4M3Y5QRXNMfQmJ23DudWutDD+u7ncGjKCHAmUoAyyf2
	 zgXcc+yyec84JjP6EeF0M+2dJ6I6kNKTM6sRiZ1XFaunB0BzJo5oZtQvFLUdADPr4U
	 FNTpn5YCpZkKZbPYn1BEEFigUNHr0LsKPyoMUVQYYMdh+kul02Dg+btrca4ii4t2BQ
	 5lNKm/qvvhBcw==
Message-ID: <sashiko-outbox-289298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] Input: xpad - detect protocol for GameSir 3537:1004
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christos Komis" <ckkomis@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226234013.11002-1-ckkomis@gmail.com>
References: <20261226234013.11002-1-ckkomis@gmail.com>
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
Date: Sat, 26 Dec 2026 23:48:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] input: xpad: missing MAP_SHARE_BUTTON in xpad_probe() GameSir G7
  Pro override
--

commit 5c9189c58f7b33388a42a22109b35e7e7d9aa367
Author: Christos Komis <ckkomis@gmail.com>

Input: xpad - detect protocol for GameSir 3537:1004

This commit checks the interface protocol in xpad_probe() for USB ID
3537:1004 and switches the GameSir G7 Pro 2.4 GHz receiver from
XTYPE_XBOX360 to XTYPE_XBOXONE while keeping the GameSir T4 Kaleid on its
table entry.

> diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
> index 86f4e756a7fc4..db11dd5d6ef55 100644
> --- a/drivers/input/joystick/xpad.c
> +++ b/drivers/input/joystick/xpad.c
> @@ -2106,6 +2106,17 @@ static int xpad_probe(struct usb_interface *intf, =
const struct usb_device_id *id
>  	xpad->packet_type =3D PKT_XB;
>  	INIT_WORK(&xpad->work, xpad_presence_work);
> =20
> +	/*
> +	 * The GameSir G7 Pro receiver shares its USB ID with the T4 Kaleid,
> +	 * an Xbox 360 type pad, but uses the Xbox One protocol.
> +	 */
> +	if (le16_to_cpu(udev->descriptor.idVendor) =3D=3D 0x3537 &&
> +	    le16_to_cpu(udev->descriptor.idProduct) =3D=3D 0x1004 &&
> +	    intf->cur_altsetting->desc.bInterfaceProtocol =3D=3D 208) {
> +		xpad->xtype =3D XTYPE_XBOXONE;
> +		xpad->name =3D "GameSir G7 Pro";
> +	}

[Severity: Low]
Should this override also set xpad->mapping =3D MAP_SHARE_BUTTON?

xpad_probe() initializes xpad->mapping to 0 from the GameSir T4 Kaleid
entry in xpad_device[].  The sibling GameSir G7 Pro 2.4G dongle entry
(0x3537:0x109c) added in d1eb0afa9140 ("Input: xpad - add GameSir G7 Pro
support") sets MAP_SHARE_BUTTON.

Without MAP_SHARE_BUTTON, xpad_init_input() does not register KEY_RECORD
and xpadone_process_packet() will not report the Share button on this
receiver variant if it uses the same GIP report layout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226234013.1100=
2-1-ckkomis@gmail.com?part=3D1
