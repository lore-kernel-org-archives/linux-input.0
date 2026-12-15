Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303841;
	b=1lj7BudrCWkxP5HTUb0RoqiChSfHUacGWypij7wulccwo4Z8q9ku4kGgpSbbEAs7h7pX
	 I5Preq6PTOijNIbGySc+hCI7cpRZgLnMv3QegoKisxSBkXjxucLok2I9tz+lG2a+yBlMm
	 je3JPYZPu9G6Q+INdOUab+1+nQw1043F5JjPLOPc49sDe7b90KXNniXSRRafnI57GFNB6
	 i0dES2eF5RGJN0eAY5wufPMwhply3PTOq1VTRS4nEDZ8oI1PMchoyxjyqnUv+TMxa8W+H
	 8QW0pQtrAUOBiOTGkJzKA4ORxLoqpfV7V9tOqNGhdzmop64lavcmhGkj3DQXcs+q7eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303841;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XHQ/QVlMsGNCgDOAExxbPwoVK+BorXkUjSMpCjBT/4E=;
	b=J0mvIqi1HUVoduE0fFRHfNUm1dvBDskfhumYr2MHZ6jl9CgCJDo9GGXN1c5H3arZ8MQV
	 EZjsGZVG+9Y/cKnoVrO9xfRY5zz/P1PH4Gd3E9nXB7Aesb1gWZALpHh75PQYEhK9v9JgT
	 O/AU2v9Zdz6uOOb5ozlJS3vw0BG7iQ9qPKluAEu8jMbCkeDh86Lz/SMGw29+umK8dE2bL
	 EYy78XJgL1xvNasOy6fnAa3N324nuMJM0IKWxi4MvuycyATGdZeZ6gVEJghEhX/1YHzky
	 6mgfVdFYoQgo5siu/2IBdIUDVCPhXIMDklN5U3ZrPswTdL9yRl9s+k5StnbMBgaFbNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrbTPsZu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7184C606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrbTPsZu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0AD21F01564;
	Tue, 15 Dec 2026 03:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303841;
	bh=XHQ/QVlMsGNCgDOAExxbPwoVK+BorXkUjSMpCjBT/4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LrbTPsZu8ZrS6HTcXju4igPmibTGV3/wgVnl3y3zlDm/Jrq2Tr/WmCWBFLG+WYfZM
	 7QxQkefS4o3sSzeiMTqWv1SnUx961HMXcCuT/UJLt/d2klZ446CsFmc4r4nxwN7gEQ
	 PWkUOx52lDWOL2+ahT8TgkecNpVI+UrIXUQOL1EDRJbUThV0grh/sEapDWxMm2A23N
	 icp7VcW9DXCjasGxqBq+569ahd+/Yqr3aIGSesWVLCyIeLbX4sHla2MoUvev1E3qGI
	 6jwRr3XFf7o7VTks3PZJvUEPoDVSTTWbbun2VHGvRBzywXM4LNOx4fzru+nTvA5ESQ
	 I3cbx37431EBg==
Message-ID: <sashiko-outbox-269881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 10/20] HID: asus: add support for response curve
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-11-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-11-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:04:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: asus: ally_set_joystick_resp_curve() sends 0-based
  joystick selector
- [Low] HID: asus: enum ally_joystick_side duplicates enum ally_joystick
--

commit fa8ee4e234f8952e7e76f57e15d1f4c869e21a59
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for response curve

This patch adds sysfs attributes for configuring the left and right
joystick response curves on ROG Ally devices and restores the cached
curves on probe and resume.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 8d4403fbdb3ca..3069a4e1f5c63 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1709,6 +1725,248 @@ static struct device_attribute dev_attr_right_joy=
stick_anti_deadzone =3D
>  static struct device_attribute dev_attr_right_joystick_anti_deadzone_ran=
ge =3D
>  	__ATTR(anti_deadzone_range, 0444, right_joystick_anti_deadzone_range_sh=
ow, NULL);
> =20
> +enum ally_joystick_side {
> +	JOYSTICK_LEFT =3D 0,
> +	JOYSTICK_RIGHT,
> +};

[Severity: Low]
Can this reuse enum ally_joystick (ALLY_LEFT_JOYSTICK,
ALLY_RIGHT_JOYSTICK) already defined earlier in drivers/hid/hid-asus.c
to index ally_anti_deadzones[]?  enum ally_joystick_side duplicates that
two-element 0/1 enum for indexing ally_resp_curves[].

[ ... ]

> +static int ally_set_joystick_resp_curve(struct hid_device *hdev,
> +					enum ally_joystick_side side,
> +					struct ally_joystick_resp_curve *curve)
> +{
> +	const u8 payload[] =3D {
> +		side,
> +		curve->entry_1.move, curve->entry_1.resp,
> +		curve->entry_2.move, curve->entry_2.resp,
> +		curve->entry_3.move, curve->entry_3.resp,
> +		curve->entry_4.move, curve->entry_4.resp
> +	};

[Severity: Medium]
Should payload[0] in CMD_SET_RESP_CURVE use 1-based joystick selectors
(0x01 for left, 0x02 for right) instead of passing the 0-based
ally_joystick_side value directly?

JOYSTICK_LEFT is 0 and JOYSTICK_RIGHT is 1 so the enum can index
ally_resp_curves[], while other ROG Ally 0xD1 MCU selectors are 1-based.
If the MCU expects 0x01 and 0x02, JOYSTICK_LEFT sends an invalid
selector (0x00) and JOYSTICK_RIGHT (0x01) programs the left stick.

This affects both sysfs writes and restore in hid_asus_ally_init().
Mapping the side enum explicitly to the wire byte would decouple C array
indexing from the hardware protocol.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D10
