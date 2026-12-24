Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075175;
	b=fIK8Eo5HPIzp2fD/12hHctZek/OfUf7ynqzD6/6ibxKrAA9YBvIdB1Ukco/47OGapATb
	 qRagmGndd1dKVQiiiRBSMFltyyqX0xJN8Ok7mOJHwM5od706l5rPUXJ8jx/P5kQgQIyoN
	 1J3AFzCrm7rl+VxTvZhy6DKusDJpCCacnc3OaktUq5FyEykztHI2K+l6KxB0fWF2TEX4Q
	 sYiBiHn5o96Z0nwP2g0dr2vTgsyk04ELfFtrpXD5C7/mWAQbZNIPQQqQmwUYWQk01/2yF
	 xzWRN0yIeqINPf4q8Hu4c5LroZlordecAg/RV4nKvqTD/yIrbpOYaNW6nt+gonzPo0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075175;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VgIW+AIB7loiLY6ARl25G2sxMd+wC90+hMk5subSr2k=;
	b=Q5SWwlJJhbyHT46O8mzlrJNZy8sV2rknexUESZasQRS44Oo+eMoXU+Op2Rp5oxjBhtIT
	 aR9KrbzWGhmNZFljQ4Ry0YZVPZuR/RgEd8yLGxEk4N2u8T/8EY01Mub+03fAB+bKowe9W
	 RLrIhzkuFAzITcObqcRBOoMBdnwiJp3VvQunAc94swA7k1Ds2FagvA00gUQcXwU2KoDqK
	 YVNQjEPAby8H0qA7QEuUIOvKiJJ7VPpm+Uz3cbkpNjEHfCM7z5eCN1JLu0FMqa0XZlyh9
	 UqiuCIL/ucgg6PXlYUL8+dp7TbLL3raE7Crtj5gt9k0Ssm9unlLZxh41sZZDWErhFjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKulbHrk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133DC606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 01:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKulbHrk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 693311F000D9;
	Thu, 24 Dec 2026 01:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075174;
	bh=VgIW+AIB7loiLY6ARl25G2sxMd+wC90+hMk5subSr2k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SKulbHrkmTRrGAFYDRHrCI9JiinISZQu7ESfpvtPs/zhgdTZme3G6S9R887oSk7f+
	 L8fAyYzD3VmwopIOhDyXH15dCuG0VyyW1Lrs9+QOxWOcI+N6iQk+ckWrJeZKp2bexW
	 2phhGQuFrAPmDCHMHi3a8QT2HxldL2/oyzmZWVlLc8Eo22E3He8+lHDJpddViEwIL/
	 coazxADgvOUcq5UerWeuKxYvFDKK3xVYdZD3EDJFxEonMkONQ6wYok2xXbbCn9Tne1
	 DC+SOG7UJBiQ+P2N2sKWxXuYdtQIqeMRF3hgOAJMcPbwpL8YeGVl+CGmm6nsE/PfyC
	 VikLvMi5xkoqg==
Message-ID: <sashiko-outbox-286695@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] HID: hp: Add support for HyperX Cloud Alpha
 Wireless
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brian Mak" <brian@bmak.me>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261224005825.1716517-5-brian@bmak.me>
References: <20261224005825.1716517-1-brian@bmak.me>
 <20261224005825.1716517-5-brian@bmak.me>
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
Date: Thu, 24 Dec 2026 01:19:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: hp: direct pointer cast of sysfs new_id driver_data in
  hp_probe()
- [Medium] HID: hp: poll_work disable count leaks after failed
  hid_post_reset()
--

commit 4a232f42dec5f8a90be16f77f06298b56019923e
Author: Brian Mak <brian@bmak.me>

HID: hp: Add support for HyperX Cloud Alpha Wireless

This commit adds support for the HyperX Cloud Alpha Wireless headset to
hid-hp, including conditional polling while connected and disabling
poll_work across suspend and resume.

> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
> index 524d8b5034845..1a2fe560e296a 100644
> --- a/drivers/hid/hid-hp.c
> +++ b/drivers/hid/hid-hp.c

[ ... ]

> @@ -448,7 +481,8 @@ static int hp_suspend(struct hid_device *hdev, pm_mes=
sage_t message)
>  	if (!drvdata)
>  		return 0;
> =20
> -	cancel_delayed_work_sync(&drvdata->poll_work);
> +	/* Reports can still arrive, and a new connection would queue it again =
*/
> +	disable_delayed_work_sync(&drvdata->poll_work);
> =20
>  	return 0;
>  }
> @@ -460,6 +494,7 @@ static int hp_resume(struct hid_device *hdev)
>  	if (!drvdata)
>  		return 0;
> =20
> +	enable_delayed_work(&drvdata->poll_work);
>  	schedule_delayed_work(&drvdata->poll_work, 0);
> =20
>  	return 0;

[Severity: Medium]
Can poll_work's disable count leak if a USB reset-resume fails?

In drivers/hid/usbhid/hid-core.c, hid_reset_resume() skips hp_resume() when
hid_post_reset() fails (for example on a transient USB transfer error).
usb_resume_interface() logs the error without unbinding the driver, leaving
poll_work disabled with depth 1.

Later suspend/resume cycles then move the depth between 2 and 1, so it
never returns to 0.  Battery and connection polling remain permanently
disabled until the dongle is unplugged or rebound.

> @@ -468,6 +503,8 @@ static int hp_resume(struct hid_device *hdev)
>  static const struct hid_device_id hp_devices[] =3D {
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_III_WI=
RELESS),
>  	  .driver_data =3D (kernel_ulong_t)&cloud_iii_info },
> +	{ HID_USB_DEVICE(USB_VENDOR_ID_HP, USB_DEVICE_ID_HP_HYPERX_CLOUD_ALPHA_=
WIRELESS),
> +	  .driver_data =3D (kernel_ulong_t)&cloud_alpha_info },
>  	{}
>  };

[Severity: High]
Does storing a raw pointer in driver_data allow arbitrary pointer
dereference via sysfs new_id?

new_id_store() in drivers/hid/hid-core.c accepts an arbitrary unsigned long
driver_data from /sys/bus/hid/drivers/hp/new_id and passes it straight to
hp_probe(), which casts any non-zero value directly to a
struct hp_headset_info pointer.

Writing a small integer such as 1 to new_id causes an immediate kernel oops
when hp_headset_poll_work() dereferences drvdata->info.  Pointing
driver_data at readable kernel memory with header_len >=3D report_size can
also overflow the buffer allocated in hp_headset_send_command().

Storing a bounds-checked enum index in driver_data instead of a raw pointer
would avoid the invalid dereference and make new_id safe to use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224005825.1716=
517-1-brian@bmak.me?part=3D4
