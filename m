Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703539;
	b=YVUtk8lcgxzbqj3cmWTMYeZEg2xPJ1ILvrJ2ocClj8o83KmXktWF4Fje04TTSclZ3sdV
	 2Gw6gnTjZCaC+u7cShlsmgOMp34pqTq3wWaTGlvouNMhlHFG49qswjPk66legj6GCgjgZ
	 Hp8LVL6HIPSmeWj3h6AGd4HPBc5i295SPOkypfO9ADka3fyIJIHED1MUTW6Vvpym0vfo3
	 PpcMvV7O9raC2/CKCGqjZiSjsDkvaZrDXQwjldfysm5XRSSb4F0xg9nXuGFtLDNk1KwY/
	 J0ht3YLW3dz0dcuUebqJP4pj6V1ltEl9SwVjTyc0kBeESTisiw4VpbBwECfaTWYBrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kJykexixxJF35sRKokYLhtSc2EKD2o8xIn9RpfOQYm4=;
	b=JXl/L7MBd8FRiL3w1Vm64K9KAnT2o1xr1OfG0zoAsyNVa0kFQkgb6FZfkMbjbxti88uA
	 1G/10nFjoxd1hXpD7k/u9kn/p4LzCe8t7iqldwr92zhlVqeRX2hOqm9ktxF+7mgkxSnSD
	 QAcTP8B7NakY2btMJ5vusbIB8nQZ8A9UmlaiW72oZv7u7EDGcre0lPVfSMg5Fn6ViVzai
	 CaiB0HW+MDU5cLzw4fFE/CQMFCe5MOanOmk6L8eZ7yL+F9UNohNsOcjl+uLvaekIzh3oh
	 +CFNeinML6Yd1VOzB9FsPWjTHVHE4f9UBoJQdHNpZPLlgCkJZuTW2UVYn4VL4ibobRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FVBA+8/0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5002A606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 18:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVBA+8/0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C30DD1F000DA;
	Sat, 19 Dec 2026 18:05:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703538;
	bh=kJykexixxJF35sRKokYLhtSc2EKD2o8xIn9RpfOQYm4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FVBA+8/0RFKYpOpvcnU2gN8dz21JEoXXQcGHv0j7xxMm9uEsZ0LGx2oPKWWj9XVmQ
	 J5dG743rv+RUh48EPeXjN7ZxiuHCaglTiODxvsBnrj1bPxv1cekop3mjAP6A8rjH9m
	 zF4lvz9O/tmUFKs4VIXFDWtyZ2vAZdffhFCYBhTHxPs3fhwaSO0iMR2oGFFkMKlGL8
	 tmRZy6kSTWX43rpIAVURlKCtrkqqrojLob1iMLKo3ID5qvzoZkZJyTUwHXdwt9mBlC
	 e+3lasXshmNFPebmCvskRzswG0Fr2lBR9uKa/3wWg3Hcp2FSMrfnom5wDY+O28kRzt
	 ytQAs9yfJtuOg==
Message-ID: <sashiko-outbox-279743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: asus: check HID_CLAIMED_INPUT in asus_raw_event()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kaixuan Li" <kaixuanli0131@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <179770272814.4150581.6504016845978002323@gmail.com>
References: <179770272814.4150581.6504016845978002323@gmail.com>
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
Date: Sat, 19 Dec 2026 18:05:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: asus: missing drvdata->input NULL check in
  asus_raw_event()
--

commit bc5ce8215fca68d4e28581d84a8b2b7a8f484b2a
Author: Kaixuan Li <kaixuanli0131@gmail.com>

HID: asus: check HID_CLAIMED_INPUT in asus_raw_event()

This commit guards the asus_report_input() and asus_e1239t_event() calls in
asus_raw_event() with a HID_CLAIMED_INPUT check so they are skipped when no
input device was claimed.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e41874df54003..87e145b33a824 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
> @@ -554,10 +554,13 @@ static int asus_raw_event(struct hid_device *hdev,
>  	if (drvdata->battery && data[0] =3D=3D BATTERY_REPORT_ID)
>  		return asus_report_battery(drvdata, data, size);
> =20
> -	if (drvdata->tp && data[0] =3D=3D INPUT_REPORT_ID)
> +	/* Without a claimed input, drvdata->input is NULL or freed */
> +	if (drvdata->tp && data[0] =3D=3D INPUT_REPORT_ID &&
> +	    (hdev->claimed & HID_CLAIMED_INPUT))
>  		return asus_report_input(drvdata, data, size);

[Severity: Medium]
Can drvdata->input still be NULL here even when HID_CLAIMED_INPUT is set?

Under HID_QUIRK_MULTI_INPUT, asus_input_configured() on QUIRK_T100CHI skips
setting drvdata->input for reports other than T100CHI_MOUSE_REPORT_ID.  A
descriptor with another input report and INPUT_REPORT_ID leaves
drvdata->input NULL while HID_CLAIMED_INPUT is set and asus_probe() succeed=
s.

An incoming INPUT_REPORT_ID report then passes this check and causes a NULL
pointer dereference in asus_report_input() -> input_mt_slot().  Checking
drvdata->input alongside HID_CLAIMED_INPUT, as asus_probe() does, avoids
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179770272814.415058=
1.6504016845978002323@gmail.com?part=3D1
