Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798389650;
	b=19+QVuxqvLMLSK8cjXRfT1a3VwiDO3hoyESKU0HhXo+sWfp60mPwETkMd1eiZ4M3fybO
	 v7TTw6Km096ewkeQisBsQtDRV9/xPUgIbKCA4ipUVwvScn4tfoYDCII9uzuB6jwo/eyzF
	 9dMniw4l3jRHGUR0Mv8Hvgucmq614Fxv4tvtZeEL2dIFLTEIPn2yZ1o4AZC4hFxGgR4az
	 /dtnFoSzE47jjmdDJh2Rm1VDS+JXqHhSxFagHeOZRy2JwZjQQgNr1gJ8RXvF2TCQp2kCP
	 aK0ph/KqDIoEOmvXqFSRlOPWhdcf5uKfqQ4Qa7L0LbPziI7MoARMAXUAZgN/iM3qv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798389650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YoJXomJvPPcxM2xYxdhnPweUHMeTDl7IwPb9+4HcS+Q=;
	b=tcOQiU0YbcWG7iTfe9i6rh4tk3rrbigJ81SNJzo5mq20fBtJjZcbLVOvKeP84Ifx7QIe
	 IQeVF4I0FtCM/4YBuA92aQwIYniPeQVa+sPuuM/gv52yAw/jtV7HJqWt5hu6qa7flTme8
	 R6F9PZsr/U/9clu34Uma1X7YwrBlw/aq8UTlaEASB7svN5LrNJgZGmkb/yJj2uRXT3gUD
	 uL8MP3cJD6ABTi2DJEI6WrJP303nzlTDhwT53lCqGerlaSiKSV+0ezfCTFrpPpwPqCgEY
	 h663VlVwAcHkRuKOOo72gDdr7DYiVVx29A7S2frZzlBtc1oC8a2o48au/PEQFnzd9Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGGWKv3p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC8C606A31A
	for <linux-input@vger.kernel.org>; Sun, 27 Dec 2026 16:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGGWKv3p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849871F000DA;
	Sun, 27 Dec 2026 16:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798389649;
	bh=YoJXomJvPPcxM2xYxdhnPweUHMeTDl7IwPb9+4HcS+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TGGWKv3pGEUcKg0RGhxPm/mH+e1qwzVjxwgbI1XeeRJ6seerh3AbUIY58hPxnFDNb
	 GP1eQL9UVNUKUjvIljEuXymvzauK2fGTz8Q4729ixcjXQDC8akalTT3VdFYi9XFAFH
	 Wl+f4Tr7pc3T3ShcvIgYFUepwNTZ68nCUlBpm76fpU0FUO10aXtz2+oSxlH+xhJ+Xh
	 NIJ/y7ihHwMC8zgyEdsc9ifvGChUlCxLhHCDTeuZ4zkI2NAsokE+9gtrjmsNaVlXSq
	 deiakdm89fcRoMsnAySS8crXK00XajlYgP3Byht6mAlnOURNSf4JvnTFEA1gDwMFPa
	 l4wkfh8gZfKCA==
Message-ID: <sashiko-outbox-289672@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] HID: input: ignore D-pad usages in System Control
 collections
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?xLBsa2VjYW4gQm96ZG/En2Fu?= <ilkecan@protonmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261227-hid-system-control-dpad-v1-1-018ad89630cc@protonmail.com>
References: <20261227-hid-system-control-dpad-v1-0-018ad89630cc@protonmail.com>
 <20261227-hid-system-control-dpad-v1-1-018ad89630cc@protonmail.com>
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
Date: Sun, 27 Dec 2026 16:40:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hid: stale usage->hat_dir left in hidinput_configure_usage()
--

commit 7223d7bccf324a43365d313bf001146e7b05f954
Author: =C4=B0lkecan Bozdo=C4=9Fan <ilkecan@protonmail.com>

HID: input: ignore D-pad usages in System Control collections

This commit ignores Generic Desktop D-pad usages in hidinput_configure_usag=
e()
when they appear in a System Control application collection, preventing them
from being mapped to ABS_HAT0X.

Link: https://github.com/libsdl-org/SDL/issues/16372 [1]
Link: https://github.com/qmk/qmk_firmware/pull/26295 [2]

> diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> index a4d3536c7af29..27661307e622a 100644
> --- a/drivers/hid/hid-input.c
> +++ b/drivers/hid/hid-input.c
> @@ -880,6 +880,9 @@ static void hidinput_configure_usage(struct hid_input=
 *hidinput, struct hid_fiel
>  			}
> =20
>  			if (usage->hid <=3D HID_GD_LEFT) {
> +				/* Not a real D-pad, see "lazy vendors" below */
> +				if (field->application =3D=3D HID_GD_SYSTEM_CONTROL)
> +					goto ignore;

[Severity: Medium]
Does jumping to ignore here leave a stale non-zero usage->hat_dir?

The switch above sets usage->hat_dir for HID_GD_UP through HID_GD_LEFT, and
the ignore label only clears usage->type and usage->code.  With usage->type
set to 0, hidinput_find_key() allows remapping via EVIOCSKEYCODE, and
hidinput_setkeycode() sets EV_KEY without clearing usage->hat_dir.

When the device reports that usage, hidinput_hid_event() takes the hat-swit=
ch
path because usage->hat_dir is non-zero.  It ignores the report value and
emits constant -1/0/1 values to usage->code and usage->code + 1, breaking k=
ey
remapping and injecting stuck key presses onto the adjacent keycode.

Checking field->application =3D=3D HID_GD_SYSTEM_CONTROL before setting
usage->hat_dir, or clearing usage->hat_dir at the ignore label, would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-hid-system=
-control-dpad-v1-0-018ad89630cc@protonmail.com?part=3D1
