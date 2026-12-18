Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604292;
	b=I9jQQ/PeQtey5xiAeYjP2Y/cHKb7xFURKDj/XXj3AptiSUBOSudKfqcVcZazxdU3Swy4
	 5+ZHCEcEMza1ZMJl4YWmB8m3pdpm8QZduTkHLbFnY8K1xF/HfD0f1LJNPXmeYbaRU4iaq
	 oxtNfQb7hotZYTHY87BVCbsFRFa4YC6r+mSeMZh0MXGsjDpAq0Fg+n+SC1dQHpEEReQgT
	 ibJGZDm3+FIAyXy9/fHjpMs4ZxDmqfrhQa2ZD4pcJUrl5caumrbvMxawR30NinGDP5ehf
	 DrauoheWJr6CEV0nj+Z2jrdCjAhyqj7NsgYaV1WVtVKcHVog6+IY7s2secJG42BM3rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604292;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PtpTJhsIP0XHs+ieUOs5yNJBNtDrLQPPo35IOxOeHr0=;
	b=lf9DCNJI9Hl+pvZq1okFowKhf2grv87WKlqMzHPKE9E4NHpoa4VDAUK4NwE+mqLCIukI
	 L6F4uA1h/gXLBHf/S1pZIHLHd7qXfbJm/eFu7tcMhzKbhuJ91RFX7QAZsegUlo5REVnE8
	 cHTp1IWB7o2XZ9RB9pmowLBbWPpP/ORRzERr9wbzkalTOidTq8ojyKJCBrrFw2QsAkfa/
	 EKd5KP6zP3f8pFwjNNexwktojveVJ1633dF1hsuFIQdO2ylUejSyny6nv/Fi3tv5/fGkb
	 bWHtWtUtWDwdrTyCqBiW0YQ9B6MPkc+CL+zTl6ui1NGMS3v05CRiekmkjwk3HqExX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVk1C8UG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492C5606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVk1C8UG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49521F000DB;
	Fri, 18 Dec 2026 14:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604291;
	bh=PtpTJhsIP0XHs+ieUOs5yNJBNtDrLQPPo35IOxOeHr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lVk1C8UGC3yUb5J++WhUvsxeNCRnQraQdg1Gdgfx+Y+kYuAjIhTPTTmcVoDh2OJ9h
	 W7i3zLg/4RWpowkOMDcr8xasJtHNz/xBICXe01wMjr1M2intaDCHppcPOZHAr2XRTA
	 VJCOyoel8u72mniFaw8tMEdHFRjRaROQwrvpT4aW71mHMOfzKetV8Nx3YjdpyAGtj0
	 kX+WRWAT+EUL9M/lyusghRNEIwiFj3JZM5i/QgaLs1ZvHU4Kzc5aTOIbSgGZ0rHJLf
	 vA8KS674xZ8zwO/TeTeKAzDDEpTj5jXshCC0fqNm6puV2OP4xFnY8mvCdNN2MS10Xy
	 iCbFoyn+wLSyA==
Message-ID: <sashiko-outbox-277938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 15/20] HID: asus: identify XG Mobile stations and
 bind the LED to the reported model
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-16-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-16-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:31:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: asus: asus_xgm_init() stalls probe retrying errors and
  drops -ENOMEM
- [Low] HID: asus: commit message and doc contradict LED name in
  asus_xgm_init()
- [Low] HID: asus: unfreed devm_kzalloc() info on early return in
  asus_xgm_init()
--

commit 2d75e81c0a984a3aadc888db8c092103a9599668
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: identify XG Mobile stations and bind the LED to the reported mod=
el

This commit queries XG Mobile stations for their identity string at probe
time and only registers the LED interface when the reported model belongs
to the GC31, GC32 or GC33 family.

> Run this query at probe time to initialize the LED interface only on
> supported models (GC31, GC32 and GC33). The LED name is the model
> followed by the bus identity (asus:xgm-<model>-<uniq>:led).

[Severity: Low]
Does asus_xgm_init() actually rename the LED?

The code leaves the LED name as asus:xgm-<uniq>:led without info->model,
and the new kernel-doc on asus_xgm_info_assign() repeats the claim that
identity fields end up in the LED name.

Keeping the existing name preserves the sysfs ABI from commit e16927855d82
("HID: asus: add support for xgm led"), and embedding info->model would
also need '/' and ':' filtered beyond isprint(), so the commit message and
comment should be updated to match the code.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 6d3f0ae179dd9..d90b5fe914388 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5530,8 +5747,41 @@ static void asus_initialize_reports(struct hid_dev=
ice *hdev)
> =20
>  static int asus_xgm_init(struct hid_device *hdev, struct asus_drvdata *d=
rvdata)
>  {
> +	struct asus_xgm_info *info;
>  	const char *name;
> -	int ret;
> +	int attempt, ret;
> +
> +	info =3D devm_kzalloc(&hdev->dev, sizeof(*info), GFP_KERNEL);
> +	if (!info)
> +		return -ENOMEM;
> +
> +	/*
> +	 * The station reports its identity through the query protocol: the
> +	 * reported model decides whether the LED interface is registered.
> +	 * One missed transfer used to leave that LED unregistered, so try
> +	 * three times and wait a second between attempts.
> +	 */
> +	for (attempt =3D 0; attempt < 3; attempt++) {
> +		ret =3D asus_xgm_get_identity(hdev, info);
> +		if (!ret)
> +			break;
> +		if (attempt < 2)
> +			ssleep(1);
> +	}
> +	if (ret < 0) {
> +		hid_warn(hdev, "Failed to query XG Mobile identity: %d\n", ret);
> +		return 0;
> +	}

[Severity: Medium]
Can this retry loop stall USB enumeration on permanent errors, and does it
drop -ENOMEM from asus_xgm_get_identity()?

Neither usbhid nor asus_driver uses PROBE_PREFER_ASYNCHRONOUS, so
asus_probe() -> asus_xgm_init() runs synchronously on the USB hub thread.
Up to three 5-second control transfers per attempt plus two ssleep(1)
delays can stall USB enumeration for 17 to 47 seconds on timeouts.

The loop also retries deterministic errors: if feature report 0x5e is
absent (asus_probe() only checks report 0x5a), asus_xgm_get_identity()
returns -EINVAL and the loop still sleeps two seconds.  Returning 0 on
-ENOMEM also silently drops allocation failure.

Checking for report 0x5e before the loop, failing fast on non-transient
errors (propagating -ENOMEM), and avoiding multi-second synchronous waits
in USB probe would avoid the stall.

> +
> +	hid_info(hdev, "XG Mobile: model %s, serial %s\n",
> +		 info->model, info->serial);
> +
> +	if (!asus_xgm_is_supported_model(info)) {
> +		hid_warn(hdev, "Unsupported XG Mobile model %s\n", info->model);
> +		return 0;
> +	}

[Severity: Low]
Does this leave the devm_kzalloc() allocation for info pinned until device
removal when the identity query fails or the model is unsupported?

Both early return 0 paths let asus_probe() succeed without storing
drvdata->xgm_info, leaving info attached to &hdev->dev until unbind.
Calling devm_kfree(&hdev->dev, info) before returning 0, or querying into
a temporary buffer until validation succeeds, avoids retaining it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D15
