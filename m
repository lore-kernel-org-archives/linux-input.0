Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304090;
	b=MJPN72DFqRTgXb/ZKnYmAHnfPFcjE/9X762yn/TU2s1r2gJsvYvvBbU0N0bWYAxSmHZs
	 bgMIo1xyEAYVThFdPsuWj6snts/HEOE9O/OEFD9PkclDj0aqWcrDkdtqcGTVAsGCX7quh
	 m2wAYmDyvnTFBIwVzNQgvbnSJojclCVlkuPKzmYGQrABGuHPW3obbxbwtnXog1eEcd6Kg
	 HYh7jjBnS3IpO3zA+kkzi810e0rmwqpor6dilygALGyJkFErLmoF5YDAVFsXsO+ougQUz
	 w0MRpdfLa1Gi2Aoi804cd7EDQzaw7tqowg8hMVMJZVM9Npql+9ka7c59yOJWYAoyBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304090;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zqy4ba3+kob1/C6Z1Fe5NA77g9s8RB5qcKguvQpvcIc=;
	b=sksydUSSR7bkGvP6ujCERWXcLGuexPO3I96v2GV5ZbawLjD2M1Hgb4d5EoSQwOs5Y5ND
	 yD8y5AADcuVlQcKVEe0qACsUgtijjJ/lTfub+EHpIrjd/T6EA+J/fQIiI7XCjru84R9qF
	 WC0OOBkg60TbOcF3WtddJZDrX/msabvWSNxM3FyluAJaNPEBbB5O/Raxdvzbt0321aWmI
	 qx3m1PsFBpbGQ5U+d2JHbjmFznXO1i/saaWrcbP3AdEkOWcUTRHnMucaHD6LP3Jusox1D
	 VrmHjtBrX77Gb7q1dSmcVL6GCvb3nwv6pxItPS8MhrhShpl49uYwBu65o2zDPDj0IZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRjy6if7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9E8606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRjy6if7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F951F00936;
	Tue, 15 Dec 2026 03:08:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304089;
	bh=zqy4ba3+kob1/C6Z1Fe5NA77g9s8RB5qcKguvQpvcIc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mRjy6if7QkJNe4n6kCtAb5AJDMmLxFSBTIw1tsOKjK3IneJlX6iHNQejCF8l/eaBX
	 EOidulppFVfXYBBJaShJ+dIHmatnkS1HUGiVnyHt3wzIIgQBr0bLFgrtM+MA83dlkQ
	 D2aaEDesLGMLKl1uUi4Vk8lLFn5PnAdjldndnpPV81qBfn+izbQ1FqCjnuq5w6ak7+
	 6E26daF54hlnSgrP37s3z72tgcdQTphJOuDsQNw2ySOiE6ytxViwuHquTFfgTGcLew
	 vUhycHzlqRCJ0VSAYB0ex5wscX9zVmKlXbK6XxI7vGWIBw9gdisuq1xTuqvXu6pKz0
	 m4xAPMAQsbaLQ==
Message-ID: <sashiko-outbox-269902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 01/20] HID: asus: size feature reports from the HID
 report descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-2-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-2-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:08:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: asus: report type mismatch in asus_has_report_id() and
  asus_report_len()
- [Low] HID: asus: redundant kzalloc() and dead min_t() clamp in
  asus_kbd_init()
--

commit 06b825670c4b47d940bb2d55975d1567c02f38f6
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: size feature reports from the HID report descriptor

This commit introduces asus_report_len() and asus_kbd_get_report() to size
feature report transfers from the HID report descriptor instead of hardcoded
lengths, and updates asus_kbd_set_report() to zero-pad short payloads to the
declared report size.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index e41874df54003..c5faffbccf0be 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +static size_t asus_report_len(struct hid_device *hdev, u8 report_id)
> +{
> +	struct hid_report *report;
> +
> +	report =3D asus_find_report(hdev, HID_FEATURE_REPORT, report_id);
> +
> +	return report ? hid_report_len(report) : 0;
> +}
> +
>  static int asus_kbd_set_report(struct hid_device *hdev, const u8 *buf, s=
ize_t buf_size)
>  {
> +	size_t hw_len;
>  	int ret;
> -	struct hid_report *report;
> +
> +	if (!buf || !buf_size)
> +		return -EINVAL;
> +
> +	hw_len =3D asus_report_len(hdev, buf[0]);
> +
> +	/* The payload (including the report ID) must fit the device report. */
> +	if (!hw_len || buf_size > hw_len)
> +		return -EINVAL;

[Severity: Medium]
Can this cause a regression on devices that declare report 0x5a, 0x5d, or
0x5e only as an Input or Output report rather than a Feature report?

Since commit 62fc76876294 ("HID: asus: Do not send feature reports larger
than declared"), asus_kbd_set_report() fell back to buf_size when no feature
report existed and capped longer payloads.  Now asus_report_len() returns 0
for missing feature reports, causing callers to fail immediately with -EINV=
AL.

Meanwhile asus_has_report_id() still matches Input and Output reports even
though its callers only gate feature-report paths.  On the ASUS T90CHI dock,
where report 0x5a is an Input-only item, asus_initialize_reports() now logs
-EINVAL warnings on every probe and reset_resume.

Similarly, an XG Mobile interface declaring 0x5a without a 0x5e feature
report now fails asus_probe() via err_stop_hw.

Commit "HID: asus: add support for ROG Ally handhelds" later adds a !hw_len
fallback in the report helpers, but asus_kbd_init(), asus_kbd_get_functions=
(),
and mcu_request_version() still return -EINVAL when asus_report_len() is 0
and asus_xgm_led_set() still checks ret against asus_report_len().

[ ... ]

> @@ -681,19 +768,20 @@ static int asus_kbd_init(struct hid_device *hdev, u=
8 report_id)
>  		return ret;
>  	}
> =20
> -	u8 *readbuf __free(kfree) =3D kzalloc(FEATURE_KBD_REPORT_SIZE, GFP_KERN=
EL);
> +	u8 *readbuf __free(kfree) =3D kzalloc(hw_len, GFP_KERNEL);
>  	if (!readbuf)
>  		return -ENOMEM;
> =20
> -	ret =3D hid_hw_raw_request(hdev, report_id, readbuf,
> -				 FEATURE_KBD_REPORT_SIZE, HID_FEATURE_REPORT,
> -				 HID_REQ_GET_REPORT);
> +	ret =3D asus_kbd_get_report(hdev, report_id, readbuf, hw_len);
>  	if (ret < 0) {
>  		hid_warn(hdev, "Asus handshake %02x failed to receive ack: %d\n",
>  			 report_id, ret);
> -	} else if (memcmp(readbuf, buf, sizeof(buf)) !=3D 0) {
> -		hid_warn(hdev, "Asus handshake %02x returned invalid response: %*ph\n",
> -			 report_id, FEATURE_KBD_REPORT_SIZE, readbuf);
> +	} else {
> +		cmp_len =3D min_t(size_t, sizeof(buf), hw_len);
> +		if (memcmp(readbuf, buf, cmp_len) !=3D 0) {
> +			hid_warn(hdev, "Asus handshake %02x returned invalid response: %*ph\n=
",
> +				 report_id, (int)cmp_len, readbuf);
> +		}
>  	}

[Severity: Low]
Does asus_kbd_init() still need to heap-allocate readbuf or clamp cmp_len
with min_t()?

asus_kbd_get_report() already allocates its own hw_len-byte DMA bounce
buffer and copies min(buf_size, hw_len) bytes into the caller buffer, while
asus_kbd_init() only inspects sizeof(buf) (16) bytes.  Using a stack buffer
u8 readbuf[sizeof(buf)] avoids the extra kzalloc() and -ENOMEM path.

Also, asus_kbd_set_report() already rejects buf_size > hw_len with -EINVAL,
so hw_len >=3D sizeof(buf) is guaranteed here and cmp_len is always sizeof(=
buf).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D1
