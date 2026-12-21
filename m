Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835787;
	b=f6Y3G4cp9fX5UnhP0o8zqCgaRlTsijar31Fz0HuZrbiYSTnsYG4X/MATs70zFivrPyDB
	 zgfjF7YDt31DXYOiGSHpcofVPtSgLZPTvwopDIHWTSr0/M62hRINwt6ObVPoSV0bugGzf
	 oEKcIHT4MV/W/6Afel2xkQUgtUmwlnGJ3ubqXr0lkArMD0b7IU1SKYdbnvcrl015b0nm3
	 JVtn/2PKVq2CYqGJzouhwVelxyGwksWmUCM/Qm28dLX1nJGDKUJMHoVnafOEE6nEmwU2N
	 GStqQKrrFzJLGS6gpj7dbDoP/uznuD6hItOWv7IF5BW0rx0ftI0KUnWU7+fSOlFnblw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835787;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=51W7KgcjVucNzFG1bzRG/gD5VGgGAXg1etQctG6tbs4=;
	b=v0IHJ8tVDmwdRu/S8Psar4DDEamB18Vrv7xyP0SaSSLBz8Czfsx3BM+iC5Hu+N09dcDH
	 sMwTrVyYLG/NW8e6W4xhZE88FTsBvfx2cWwGNioxi4Tn99CbnfAY098+nmq9BSeS6UK+I
	 ibYYwFn/xZzcqUk5+DKRfgHKYMSSeWSSKpa9agqysJpOykVSlwsaeEu9G3OWMNfW20DC3
	 0I3C0lM28h0Q03MVkpFG6bIxl5QjxjfMIisp/sa8GOH+1WcZh2sXA//mX2maLInOiudX9
	 KXsQIxaJNnFAVBHh8ZyRqqqsPl0WvN0EmuPlXtqLBXUXOIiZPuh1vcCvy97nkQ1QbJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TL5X6wAl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74BA606A687
	for <linux-input@vger.kernel.org>; Mon, 21 Dec 2026 06:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TL5X6wAl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2831F000E4;
	Mon, 21 Dec 2026 06:49:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835786;
	bh=51W7KgcjVucNzFG1bzRG/gD5VGgGAXg1etQctG6tbs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TL5X6wAl9scxlHbyJPM2Giysi/7GQZ8MA/ZV/rpEp3rBWVPjqyO7+hhTog6sraBWL
	 Z7kYEax+LK0WMq8lzH9/Tz0FbvqV7H9t45Mrfi/4NLf4jgpqKkqdffW5wWOdguJhxs
	 AC+uZISJj4yjZ/Mp6LIEO0eCR7tnLvvC2YmCKGa2aCo+fWbV9TiauENsJQkWefwjM1
	 KXaAlyRyXV6F1bydEVCsOy0tlZ3jQIO5DN6YdwzFrK8z3ezRYGiN3lfQ17uGN/uk5o
	 E6ZVJwur/YHkLrzPkxzwjyjv4pB5Sj9Yi/MwC7PfuCv+ZspCWevodkbetoa8K1mBdt
	 5++UUCmANuApA==
Message-ID: <sashiko-outbox-281035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] HID: report key events from the Unicode usage
 page
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cryolitia PukNgae" <cryolitia.pukngae@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261221-input-v2-2-bf0391d6103d@linux.dev>
References: <20261221-input-v2-0-bf0391d6103d@linux.dev>
 <20261221-input-v2-2-bf0391d6103d@linux.dev>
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
Date: Mon, 21 Dec 2026 06:49:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hid: hid_check_keys_pressed() misses held MSC_UNICODE keys
--

commit 2de9230af09bec599f64ceb0a089956493e09247
Author: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

HID: report key events from the Unicode usage page

This commit adds support for mapping single-selector absolute input arrays
from the HID Unicode usage page in keyboard and keypad collections to
MSC_UNICODE events.

> diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> index a4d3536c7af29..12c0fe98283ca 100644
> --- a/drivers/hid/hid-input.c
> +++ b/drivers/hid/hid-input.c

[ ... ]

> @@ -1601,6 +1646,14 @@ void hidinput_hid_event(struct hid_device *hid, st=
ruct hid_field *field, struct
> =20
>  	input =3D field->hidinput->input;
> =20
> +	if (usage->type =3D=3D EV_MSC && usage->code =3D=3D MSC_UNICODE) {
> +		/* hid-core reports array selection changes as key events. */
> +		if (value =3D=3D 0 || value =3D=3D 1)
> +			input_event(input, EV_MSC, MSC_UNICODE,
> +				    ((usage->hid & HID_USAGE) << 1) | value);
> +		return;
> +	}

[Severity: Medium]
Does reporting Unicode keys via EV_MSC/MSC_UNICODE break
hid_check_keys_pressed() for USB autosuspend?

MSC_UNICODE does not set bits in input->key[], so hid_check_keys_pressed()
returns 0 while only a Unicode key is held.  hid_irq_in() in usbhid then
clears HID_KEYS_PRESSED, letting hid_suspend() autosuspend the keyboard
while the key is still down.

Because most keyboards do not wake up on key release, the release report can
be lost, leaving userspace with a stuck key and field->value[0] out of sync
with the device.  Should hid_check_keys_pressed() also check for active
MSC_UNICODE selectors?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-input-v2-0=
-bf0391d6103d@linux.dev?part=3D2
