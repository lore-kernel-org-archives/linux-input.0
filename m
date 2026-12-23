Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055274;
	b=MyGbeO7geOIKdIb8T9fbkU4dS1+Lpak1JQPf/m6ErKOZSAVF0byp4uGmXpo3yhqds/IN
	 JE7ysg02bmbVQhCZRa8bXsE9KLAJXhOLXxH2WWOdkkSWXV9JLbtM8cwckp5gxIXCO/w/i
	 J78G8cjnHNn7SMpOk0AlQKC5A5RDpjrW53bOtj1caplQV2gUeB8975FtxI+knbbwvvyx1
	 R/oeOmZrO8f3mffo+XPBwFi4TZ2zph6YdSYj7joaVPAaywf5gfD+J49KsLTfCPxxpIuks
	 zwvZ2mOMqjc98JUZecmcSTQLv3dZYM93O8zlyGgOtf7l5uJVS1wQCttX8ZLFmjuKd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WiKz9HRmU6lT/x/w2Sg/ziKSmPRpdAV3chmvAO1Wuec=;
	b=A5OhWbyN6kH33djLFvMeLmUOkMp3vvJTdLynfQYHy+CEc4yqRQ14RMIV6KSctlMUJS/0
	 G9j8F6qih/gnDddTOWOg7cVqrasC6+UGIQQMCscxqoid4746OsHSzVwPBluQ7XNji29tU
	 IdlXxaYSxtJZUFj+tG4bMqmLtZExgBNFEEIaXtPwIiqS50bBMsERNGej8K81mWg9MJCta
	 LHi280V6TPbx/EVqOIRHcw20S3eTyEGBKhtWF7ZoAYDq2CubUfi+Fqces3K7K0ho41Wcv
	 DfMPGoLT1NQr1Ff0+HQzgM2hnJJ/xFuwWERh0snqqwXLebo7z3nY+m/vhKe4YW6W4Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKiKnElK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72B3606A31A
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 19:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VKiKnElK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DF6E1F000D9;
	Wed, 23 Dec 2026 19:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055274;
	bh=WiKz9HRmU6lT/x/w2Sg/ziKSmPRpdAV3chmvAO1Wuec=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VKiKnElKtxtm330OCfx93qbAQxFoMnaZV8AwfKt+JjTK0tSy6T7QjETqez05ZPRXj
	 oMHCT6+N/iHiPbun0q51IOVjmWCTk/ZMgCsLDrc/uvRZp4uDVfxFBLkO74kg+lDNnH
	 fXgxHpfXk97NsVKPcnyFY6/Wqt/4KQ1sLiI381RshlaRBNWqCmYUdxJ7UChOqlPUIC
	 0Vw3f0jxHbQfBSrBv4O0A5ScKfrCEr3VA9OfW3wxxR3SrydS6gZMgP8LlAKqrntDV7
	 VViKIgxKap9F8jpoF+29KHzjzhDC4hLPtfcWDdUQBksdvcRpjHitG0Y0iVx/UMaFV/
	 WVIUHhbztYTXg==
Message-ID: <sashiko-outbox-286553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: logitech-headset: add the PRO X3 LIGHTSPEED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Neys" <michael@neys.be>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261223-pro-x3-v1-1-91a34d86822c@neys.be>
References: <20261223-pro-x3-v1-1-91a34d86822c@neys.be>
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
Date: Wed, 23 Dec 2026 19:47:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] hid: logitech-headset: unvalidated id->driver_data cast in
  logi_headset_probe()
- [Medium] hid: logitech-headset: missing 0x50 address check in
  logi_headset_raw_event()
- [Low] hid: logitech-headset: omit PRO X3 LIGHTSPEED from Kconfig
  supported devices
--

commit e2418ee8fb810e26d9f7d488adf13f2801d6abe8
Author: Michael Neys <michael@neys.be>

HID: logitech-headset: add the PRO X3 LIGHTSPEED

This commit parameterizes the Logitech headset driver per model via
driver_data and adds support for the PRO X3 LIGHTSPEED receiver using
report 0x50.

> diff --git a/drivers/hid/hid-logitech-headset.c b/drivers/hid/hid-logitec=
h-headset.c
> index 07261688ac31f..8092d5d87444c 100644
> --- a/drivers/hid/hid-logitech-headset.c
> +++ b/drivers/hid/hid-logitech-headset.c

[ ... ]

> @@ -176,17 +207,21 @@ static int logi_headset_raw_event(struct hid_device=
 *hdev,
>  				  struct hid_report *report, u8 *data, int size)
>  {
>  	struct logi_headset *headset =3D hid_get_drvdata(hdev);
> +	const struct logi_headset_model *model =3D headset->model;
>  	unsigned long flags;
>  	bool changed =3D false;
> =20
> -	if (size <=3D LOGI_HEADSET_BATTERY_STATE ||
> -	    data[0] !=3D LOGI_HEADSET_REPORT_ID)
> +	if (size <=3D LOGI_HEADSET_BATTERY_STATE + model->offset ||
> +	    data[0] !=3D model->request[0])
>  		return 0;
> =20
> +	/* From here on, the offsets are the same for every model. */
> +	data +=3D model->offset;

[Severity: Medium]
Should this also verify the headset address byte in report 0x50 before
advancing data by model->offset?

Only data[0] is compared against model->request[0], so any report 0x50
frame addressed to another device on the receiver (for example from
userspace hidraw traffic on the shared interface) will be parsed as a
headset frame.  That can spuriously mark the headset absent, schedule
wake polls, or overwrite the reported battery level and charging state.

Comparing the full 1 + model->offset prefix with memcmp(data,
model->request, 1 + model->offset) would cover both the report ID and
the 0x23 headset address.

[ ... ]

> @@ -238,6 +273,7 @@ static int logi_headset_probe(struct hid_device *hdev,
>  		return -ENOMEM;
> =20
>  	headset->hdev =3D hdev;
> +	headset->model =3D (const struct logi_headset_model *)id->driver_data;
>  	spin_lock_init(&headset->lock);
>  	INIT_DELAYED_WORK(&headset->poll, logi_headset_poll);
>  	hid_set_drvdata(hdev, headset);

[Severity: High]
Can id->driver_data be NULL or an arbitrary value when a device is bound
through the HID new_id sysfs interface?

new_id_store() in drivers/hid/hid-core.c parses "%x %x %x %lx" into a
dynamic hid_device_id with driver_data defaulting to 0.  A standard
3-argument write leaves headset->model NULL and triggers a NULL pointer
dereference in logi_headset_raw_event() or logi_headset_ask(), while a
4-argument write dereferences a user-supplied address and passes its
fields to memcpy() in logi_headset_ask().

Storing a model enum in driver_data and bounds-checking it against a
static model table in logi_headset_probe() would avoid both.

[ ... ]

> @@ -300,7 +336,11 @@ static void logi_headset_remove(struct hid_device *h=
dev)
> =20
>  static const struct hid_device_id logi_headset_devices[] =3D {
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
> -			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED) },
> +			 USB_DEVICE_ID_LOGITECH_PRO_X_2_LIGHTSPEED),
> +	  .driver_data =3D (kernel_ulong_t)&logi_headset_pro_x_2 },
> +	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH,
> +			 USB_DEVICE_ID_LOGITECH_PRO_X3_LIGHTSPEED),
> +	  .driver_data =3D (kernel_ulong_t)&logi_headset_pro_x3 },
>  	{ }
>  };

[Severity: Low]
Should drivers/hid/Kconfig also be updated to list the PRO X3 LIGHTSPEED
under HID_LOGITECH_HEADSET's "Supported devices:" help text?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-pro-x3-v1-=
1-91a34d86822c@neys.be?part=3D1
