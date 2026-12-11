Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022127;
	b=0vqYxSx5+7wY+aGp6YOI9/6CqwauqFV64JAbPuxPUe9ZSGj1bbMGaiSA3BzkCqfn+/Xm
	 DlY1JDHTkbxN62ZwMoTZ+7DQ/a5t103FHHViIt3PT0NJQZaT899vBARVx+cqht5JD26T3
	 U9NNY7WtMbSG7mJVj8xceBVV2IFfRspq9cbK37nCfjl3sGOl+YVfB6aDJb7t4BMcdTXVj
	 BRNmLudHAEzaupmzvWUB4Wdvq7b5QvmItWOqtbx4unSASLiTimRKuUQsXZlvy8qh02z0i
	 Pw0+ukU3GQ+escX1uOQ2qm0WbWo67A36+39XbzbZZPwbn4MawLRtECUYTZE2sVhG/lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zuVodgIrdsFbRMQKjyeSQHvrZFykrKh/tIh1F2eSerA=;
	b=b1vcnPU6JIq6bXUcUnvl2H4BrSBQ8tf5q88g+/IYwYANQXdmQ+CQ/XEM82fjHzJS0odR
	 T2VSm3igQQIDJVD7OenWG94CUtp4Kf1rMqYfEQZMk9wq+dVo3HIJk+Z6gPbDT+cg1z3ym
	 d2SaJ4I3r6ynyf5ZDC6OY7FSFKnyURbHxizRZhwV4EXmjUIt6KMod0Ok++D8tsl74QjlG
	 VHpE83B6por9YeMTtfnsI+/HpeDEgUElLVGtktdwfh1rOOdqIVgVmnLckwXCfjIvIiSWX
	 axpfVTi0cWqGbvRj0drfzlibHYjQzX8vMskdHL19DFBA4iRjBPDQLW5uzDouIgXeOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVOzDIAd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D1D606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 20:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVOzDIAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 634921F01563;
	Fri, 11 Dec 2026 20:48:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022127;
	bh=zuVodgIrdsFbRMQKjyeSQHvrZFykrKh/tIh1F2eSerA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NVOzDIAdi8SkrhxUqmIJphxAtH58xEHUXFDcTpmgJsVplSLOUsYWEESLJrhECU09i
	 H0Y7+4Cbcn8+8hsrqQAinFghNF2dqQ8Bes9xb5PsFQE1YfYa0+yBd+rxN5pAEvE4Ug
	 V4g1gD2AX7wrfbQ4JvB4c3f4NiDOjKHpT7qNvdK3koDmSZj4fKRDXmNNl8oh2yV/NX
	 RsqUs8WcxI0VJVe9B/M6yM091X/upOkFSLiJvYu01sQCxMZpfnbbVGSEVBxoqhfktW
	 Iv/XeyuDXRXNO7k2LeVgd6Q12GREBHjXalRpozIqJNTSWueydQfZRZuxjH5YXJXDDN
	 RoClahGORMlWQ==
Message-ID: <sashiko-outbox-264577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: universal-pidff: Add PXN VD10 Direct Drive
 wheelbase
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alessandro Turnaturi" <alessandroturnaturi@libero.it>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211203802.814012-1-alessandroturnaturi@libero.it>
References: <20261211203802.814012-1-alessandroturnaturi@libero.it>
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
Date: Fri, 11 Dec 2026 20:48:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: universal-pidff: undisclosed conditional direction quirk
  for PXN VD10
--

commit df1f9d4a29ebc7e7236e91ab5080bc886bb12ada
Author: Alessandro Turnaturi <alessandroturnaturi@libero.it>

HID: universal-pidff: Add PXN VD10 Direct Drive wheelbase

This commit adds the USB vendor and product IDs for the PXN VD10 Direct
Drive wheelbase to hid-ids.h and registers the device in
hid-universal-pidff with HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION.

> diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universa=
l-pidff.c
> index f1854cfe42d0d..bc9a0b6d7233b 100644
> --- a/drivers/hid/hid-universal-pidff.c
> +++ b/drivers/hid/hid-universal-pidff.c
> @@ -183,6 +183,8 @@ static const struct hid_device_id universal_pidff_dev=
ices[] =3D {
>  	  .driver_data =3D HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_LITE_STAR, USB_DEVICE_ID_LITE_STAR_GT987=
),
>  	  .driver_data =3D HID_PIDFF_QUIRK_PERIODIC_SINE_ONLY },
> +	{ HID_USB_DEVICE(USB_VENDOR_ID_PXN, USB_DEVICE_ID_PXN_VD10),
> +	  .driver_data =3D HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION },

[Severity: Low]
Does the PXN VD10 firmware require
HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION, or should the commit message
explain why it is set?

The commit message only mentions the extended button range and
vendor-specific reports.  In pidff_set_effect_direction(), this quirk
overrides effect->direction with PIDFF_FIXED_WHEEL_DIRECTION (0x4000)
for conditional effects, changing behavior from hid-generic.

If the wheelbase needs this quirk, it would help to note why in the
commit message; otherwise, .driver_data can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211203802.8140=
12-1-alessandroturnaturi@libero.it?part=3D1
