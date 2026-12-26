Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798305180;
	b=QAfvLWW3a1fVJwgXY1ZfG2cCAQYHk6s33lK3J8HtoxIqcJNJ0lGyDm+S6FroWIJanSu2
	 YIKjLYGjcYdQ23Hv61qym+DBMJvj6YTeYlusqsYNhSD7obQfeP7z1WK5b7foKuULkPupx
	 RojV8XW5UOCscaNq7gkvQKKINFELXzgONI2riok7eA881kFVwOdlyOaLEz5oJojJiAkld
	 m+nRCnk30y9rr5guXwpVGkJsOwh6s1gf9+TLEvewMUq7ixDCV1VexStsReMxVSY+DBoGo
	 //VRwwmmQX1VqXynEdgiaifoiGyMCpH6Ix90Vh5L8ajszl0yhPTXeJphi2m4oaozx4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798305180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xWwPnFPOggIzNyE7w/l+Wnlmmia+WfE2P61Iexc6lIk=;
	b=ohECCRiOA178x7bh7CzVV0k/LbABNcMYPOabjjLy1OD2kNWqomYhBRj7o44OdtCKghZO
	 hiP5DtIsNJMS1jXAozp+maGjKrlXN1NUuzKX4ix9lXEfKGjGVeWv7MXsjtSDQtj4/Z5jN
	 fX0NxB8OAJJi+49WXAdfrkRuFAC1e63LyL5KOYxRh2U5vjgsPQoCsFg183xvZdGbGl1rd
	 BsJ/aOt0PUpgdsS1n1CEGWjpineawsUD26OBvDr2UOL1ev0iiVJYF8a3TbQv2QrqRbhVk
	 hSMQQapLbGS2YaPnFUo2BrGy5Ig+X9EKkKLVeyL+JyUoedImE34UTKPOb7HGGKHh+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lg+lxUJf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C98F606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 17:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lg+lxUJf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BCAA1F000D9;
	Sat, 26 Dec 2026 17:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798305179;
	bh=xWwPnFPOggIzNyE7w/l+Wnlmmia+WfE2P61Iexc6lIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lg+lxUJf4bFz7lvLGM02WDHeGMiPwzMSMkfeUtGhce7DzgwsaGztL2/uQtgp/7LrO
	 CvbjUyo+9eWAU5lrmnWn1ngM6P8bGuLrP+YYaXQu9SBZ1Fq/ZKao5lr/vm/Hk/IEpi
	 Dm2fUlCE4WhvSTKjaleKard4XZHdvUiof9d7V94clqICMb1YmKZOXDexEr7FvZHy5h
	 1AIhDTdmkMcv6AO/99sZ4ByI+dXLEVF/7o5ffll2y3KIBdNWKGiSggkB8XGpR7Ba8j
	 VzJeFDinTPkhmLFZmIjOjPDYc6qjQT76eVYoB+k4Zg3p+VoI12rqUaUBu0iIL2fI0n
	 tGh6iekgtIviw==
Message-ID: <sashiko-outbox-289114@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: logitech-headset: add support for Logitech G325
 LIGHTSPEED
Reply-To: sashiko-reviews@lists.linux.dev
To: Nomophobia <contact@nomoworx.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226-logitech-g325-v1-1-8e16bf170248@nomoworx.com>
References: <20261226-logitech-g325-v1-1-8e16bf170248@nomoworx.com>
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
Date: Sat, 26 Dec 2026 17:12:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] HID: logitech-headset: unsafe id->driver_data cast in
  logi_headset_probe()
- [Low] HID: logitech-headset: logi_headset_map_status() alters PRO X 2
  0x03 status
- [Low] HID: logitech-headset: Kconfig omits G325 LIGHTSPEED in
  supported devices
--

commit dc83645d976617a3969697fcfc8ccb966ce095d0
Author: Nomophobia <contact@nomoworx.com>

HID: logitech-headset: add support for Logitech G325 LIGHTSPEED

This commit parameterizes the vendor battery protocol in
hid-logitech-headset via per-device descriptors and adds support for the
Logitech G325 LIGHTSPEED wireless headset receiver (046d:0b21).

> diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitec=
h-headset.c
> index 07261688ac31f..0ae036832c06f 100644
> --- a/drivers/hid/hid-logitech-headset.c
> +++ b/drivers/hid/hid-logitech-headset.c

[ ... ]

> @@ -172,31 +197,46 @@ static void logi_headset_poll(struct work_struct *w=
ork)
>  	queue_delayed_work(system_dfl_wq, &headset->poll, LOGI_HEADSET_POLL_INT=
ERVAL);
>  }
> =20
> +static int logi_headset_map_status(u8 state)
> +{
> +	switch (state) {
> +	case LOGI_HEADSET_STATE_CHARGING:
> +		return POWER_SUPPLY_STATUS_CHARGING;
> +	case LOGI_HEADSET_STATE_FULL:
> +		return POWER_SUPPLY_STATUS_FULL;
> +	default:
> +		return POWER_SUPPLY_STATUS_DISCHARGING;
> +	}
> +}

[Severity: Low]
Does logi_headset_map_status() change existing PRO X 2 LIGHTSPEED
behavior?

Previously, any battery state other than LOGI_HEADSET_STATE_CHARGING
(0x02) mapped to POWER_SUPPLY_STATUS_DISCHARGING.  Now state 0x03 maps to
POWER_SUPPLY_STATUS_FULL for both devices, which contradicts the commit
message's claim that existing PRO X 2 LIGHTSPEED handling remains
unchanged.  Either the commit message should note this change (if 0x03
also means full on PRO X 2), or full-state mapping should be gated by the
protocol descriptor.

[ ... ]

> @@ -238,6 +278,8 @@ static int logi_headset_probe(struct hid_device *hdev,
>  		return -ENOMEM;
> =20
>  	headset->hdev =3D hdev;
> +	headset->proto =3D (const struct logi_headset_protocol *)id->driver_dat=
a;
> +	headset->status =3D POWER_SUPPLY_STATUS_UNKNOWN;
>  	spin_lock_init(&headset->lock);

[Severity: High]
Can casting id->driver_data directly to a pointer dereference NULL or an
arbitrary kernel address when a device is bound via sysfs new_id?

new_id_store() in drivers/hid/hid-core.c accepts 3 or 4 hex values and
copies the fourth into dynid->id.driver_data, defaulting to 0 when
omitted.  A 3-argument write to /sys/bus/hid/drivers/logitech-headset/new_id
leaves headset->proto NULL and oopses in logi_headset_raw_event() or
logi_headset_ask(), while a 4-argument write dereferences an arbitrary
unsigned long and can also overflow the 64-byte frame buffer in
logi_headset_ask() via proto->request_len.

Storing an enum index in id->driver_data and validating it against a
protocol table in logi_headset_probe() (returning -EINVAL if out of range)
would avoid both issues while keeping new_id usable.

[ ... ]

> @@ -300,7 +342,11 @@ static void logi_headset_remove(struct hid_device *h=
dev)
> =20
>  static const struct hid_device_id logi_headset_devices[] =3D {
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
> -			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED) },
> +			 USB_DEVICE_ID_LOGITECH_G325_LIGHTSPEED),
> +	  .driver_data =3D (kernel_ulong_t)&logi_g325_protocol },

[Severity: Low]
Should G325 LIGHTSPEED also be added to the "Supported devices:" list in
the HID_LOGITECH_HEADSET help text in drivers/hid/Kconfig?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-logitech-g=
325-v1-1-8e16bf170248@nomoworx.com?part=3D1
