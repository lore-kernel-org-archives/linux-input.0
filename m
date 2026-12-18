Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604260;
	b=147KSDlIFE9xRo8fKeQfYD/xn/gFk2l36iJgZJOX1l6nyBjgAvqFMp+bNUfZ6m5cj2DF
	 F3eYpRgcG0JtsIHIabkw6eQDbPT8/UZHv5QV1wufkemT6D7TVPOOf6NboXQbq19y7EIGU
	 j34H7dONyRms65mTdPUb3Y0iKVNe1EkILHi5RiTQeoZpnypOhjjFMnzkHoGLmi0caK5Zy
	 8OXmwRkIwtd5RhVWssRKi+0xWpaPtUgCWmIeY5WXHYeXhiZbSQ2QKaZdIAwvrsdbvn1CF
	 M8KLiT0wvX0oem/zInuFN2bvvQlqO4JkYV/NhJBbN5oWeVVGUJYbOsTCQibeycxYsHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604260;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ze6MMcG1yBJMmBxZ5mkNgiYr1HikYqBk09BRzfyQ3sM=;
	b=maiqJboV8UxYLrucp9mUsH24/uTGnp8fJ/g4VnbBkXH4+I++EZCdWXlPbicFzRCXspg3
	 NleHfRQxByGdGFLtVR1EdV6XGOpSOSAwspg80l/Wn1z3P2fIiLgmp9Sd6gAIvneIreilf
	 8INo6yk2t6U/851wEtAB/SFiY3WqrLfyWcrABu0FGosJ61J5pHM3E9YBZCIrspXhsITO3
	 nkzI4tfS1BiobzIfsPreZjmObSMBv1EHyjN7V7MlVCdcd2kHjU5OQ4AT0HDzD3HrKata0
	 vGCNS2SlAacZycHocMKY6vMnhao5bMmvAgi5wXsNtczH/W7EUgEinqWhp0hvgjfTN7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOsBKJw+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30AC606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOsBKJw+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63CC41F000DB;
	Fri, 18 Dec 2026 14:31:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604260;
	bh=Ze6MMcG1yBJMmBxZ5mkNgiYr1HikYqBk09BRzfyQ3sM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lOsBKJw+MyI2vHyDsJ9oqpiVl+N6BjJZR2R0uMvMOByzd5QYCGqGN2+mXwwR5EWU7
	 coqlGxtxL+9lDfUt+Ge/u91z9KKqAFMxOXDwcx24pnfIOlXS17ZyPxQLzh6EtfI79t
	 PQVIKCYh3PGd6QryNCND1i7xSniGVszhfdNbn4ZtpyUOOEOp9/Dc8R04KuZVCPr+Ef
	 AS5O2lNkd6XNtvbu6COEWE7Ix50EE57JcEGd7hSozgSORnn3nOOtLD6efOaPEVNxFF
	 Ssox4n/n/hDi/Kip0IxJ2MhkR+l5linLfk7WmMZBib/FZ0CoKmjyeU9l1jg38WNXvA
	 jhIl0XsTEhfQw==
Message-ID: <sashiko-outbox-277936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 10/20] HID: asus: add support for response curve
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-11-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-11-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:31:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: asus: ally_set_joystick_resp_curve() sends 0-based
  joystick side byte
--

commit 46d9e09d5b9237bd39c6dfa5bc9be209550add75
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for response curve

This commit adds sysfs attributes to configure the left and right joystick
response curves on ROG Ally devices and restores them in
hid_asus_ally_init().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index d695b3a87299d..f85badd0be53d 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1697,6 +1713,248 @@ static struct device_attribute dev_attr_right_joy=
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
> +
> +/**
> + * ally_set_joystick_resp_curve() - Set a joystick response curve
> + * @hdev: HID device the command packet is sent on
> + * @side: joystick to program, %JOYSTICK_LEFT or %JOYSTICK_RIGHT
> + * @curve: response curve to apply
> + *
> + * Context: Caller holds ally_prefs.lock.
> + * Return: 0 on success, negative errno on failure.
> + */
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
> +	size_t buf_len;
> +	int ret;
> +
> +	u8 *buf __free(kfree) =3D ally_alloc_cmd(hdev, CMD_SET_RESP_CURVE, payl=
oad,
> +						sizeof(payload), &buf_len);

[Severity: Medium]
Does CMD_SET_RESP_CURVE expect 1-based joystick selectors (0x01 for left,
0x02 for right) instead of the 0-based enum ally_joystick_side values?

Putting side directly into payload[0] sends 0x00 for left and 0x01 for
right.  If the MCU uses 1-based selectors like the other 0xD1 commands in
this driver, left curve writes are ignored and right curve writes (and
hid_asus_ally_init() restores) overwrite the left stick instead.

Separating the wire selector byte from the 0-based ally_resp_curves[]
index would also allow reusing the existing enum ally_joystick instead of
introducing a second 0-based joystick enum.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D10
