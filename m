Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797603805;
	b=tBjr2JnJXitleEvHNrmLgxakb86/IVcUpKTt6B/7qyHeW9qoLtxRwi6a5vTMOZW4MuoE
	 Ax9dba6/FGDCB6wl+sRJx+jTG90GzqGjFsSM1ZoykDD7DBc/7BdeMGaQzuYLWRsCFOCtv
	 WOuctVt1SIZN4KLhXGp7iAH1w+hWhy+VBuaoj1CUbdNz5es0HJAmJA4wX/AlxfgnD7OnZ
	 9TYFjBOvsc6Ubh0RR6uJPb4NUg4nO/Kcn1D+WOONuGWnUbqXfCPzW3LFFHiBhUWdLG01z
	 apZmwOBL5sh4fo/aQvZADi8RP/C2yXgQGVNiLGkSug0HlbDHX5kYWtL95dLCB3xmZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IzSpKs1x5wB8JV9FJcAqlWXRzV/Uee7T8LRnF5RfRS8=;
	b=UF3R1OD6m0j+D9X6sNyUmgNL9PJn7IoLTdDwfPC8hW8uNnUW1z9adNsLnKu4R+freApd
	 KxNa6RdwRHBbxo7AKcbOjBsjfmZ9fBg+kSCE1RfxRWljTW7902U8fCIStdlZZX2xg1bUu
	 t8k7B61xGqM4dUFilKX6MU0+ax1fA/t1imBWft2GPg+BBtvircn5G4hqB34yTCvGfknrO
	 r50p27m/BVNpRv0HGUopFtnbqyqFaQzUHPDI8fHahFefETIKkYyNOJ36EeRlEg4DOW+up
	 Sbag8bsOk6XP1oEleyTPF64h5h7+0PEpjBGAuB5ceG8w7lDpca7s1dKsmZGiMoGKvlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TN/qS3Sq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F1F606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TN/qS3Sq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E21D1F000DB;
	Fri, 18 Dec 2026 14:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797603805;
	bh=IzSpKs1x5wB8JV9FJcAqlWXRzV/Uee7T8LRnF5RfRS8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TN/qS3Squ4sq/9oYZLVRJiHmnrDIK9FjN3R95D1mfm/7m/Sp90m5hy1Pur0CQ6WAk
	 n/s0DpSXxfn8ZkF8t37r+SKV1B42r/BVyqdtz89yS3p8so0ZragVDPJXYPg1OUeOOn
	 rmnBxZ0AYZcxBUJ3pv2j2YKnGpbQvaPOYmDJjEDrirYA1+wUyfgDLSkUFcfG3JtQLj
	 Pbszqebo3q34fMcCaxqAgKGNS5jjlQjm6VNaQfZoA3sdeX/hE5PsKE7Lk+RMSwfaHQ
	 jgaSt6nqMclen12HrOoquuu44cp8IfMHdvnQFgc5G4XhdJ+HLU7IeM7m9QxuvaJnKX
	 pNmGgpDtVNjgg==
Message-ID: <sashiko-outbox-277905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 07/20] HID: asus: add joysticks inner and outer
 range configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-8-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-8-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:23:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: asus: ally_joystick_defaults() unconditionally programs
  10/90 on probe
- [Low] HID: asus: coarse cal_live gating exposes unsupported threshold
  sysfs files
--

commit a86064d9d0487c5522085c0e0e9e197aeabd2b32
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add joysticks inner and outer range configuration

This commit adds sysfs attributes under left_joystick_axis and
right_joystick_axis to configure joystick inner and outer thresholds on
ROG Ally devices, and restores those thresholds in hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 89de210481c2c..c4f197e610174 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static void ally_joystick_defaults(void)
> +{
> +	guard(mutex)(&ally_prefs.lock);
> +
> +	if (ally_prefs.initialized)
> +		return;
> +
> +	ally_prefs.left_deadzone =3D 10;
> +	ally_prefs.left_outer_threshold =3D 90;
> +	ally_prefs.right_deadzone =3D 10;
> +	ally_prefs.right_outer_threshold =3D 90;
> +}

[Severity: Low]
Should ally_joystick_defaults() use neutral 0 and 100 defaults instead of
10 and 90?

hid_asus_ally_init() unconditionally sends CMD_SET_JOYSTICK_DEADZONE with
these values on every probe and reset-resume whenever user_cal_support is
set, even if userspace never writes to the new sysfs attributes.

That silently clips 20% of the nominal joystick range and compounds with
deadzones applied by userspace stacks such as Steam Input or SDL.  This
change to default controller behavior is also not disclosed in the commit
message.

[ ... ]

> @@ -1391,7 +1630,32 @@ static int ally_prefs_setup(struct hid_device *hde=
v, struct ally_intf *intf)
>  		}
>  	}
> =20
> +	scoped_guard(mutex, &ally_prefs.lock)
> +		cal_live =3D ally_prefs.user_cal_support ||
> +			ally_prefs.anti_deadzone_support ||
> +			ally_prefs.resp_curve_support;
> +
> +	/* Skip the calibration groups when the capability is missing. */
> +	if (cal_live) {
> +		for (; cal_n < ARRAY_SIZE(ally_cal_attr_groups); cal_n++) {
> +			ret =3D sysfs_create_group(&hdev->dev.kobj,
> +						 ally_cal_attr_groups[cal_n]);

[Severity: Low]
Can this cal_live check expose unsupported joystick threshold attributes
when firmware reports anti_deadzone_support or resp_curve_support without
user_cal_support?

Neither ally_left_joystick_axis_group nor ally_right_joystick_axis_group
defines an .is_visible callback.  In that configuration, inner_threshold
and outer_threshold are created even though ally_cal_show() and
ally_cal_store() reject every access with -EOPNOTSUPP.

At the same time, inner_threshold_range and outer_threshold_range from
ALLY_CAL_FUNCS never check user_cal_support and still report valid bounds.
Gating them with .is_visible or splitting groups by capability would keep
unsupported threshold and range files hidden.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D7
