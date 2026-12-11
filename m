Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959551;
	b=dqLpdYzif9IVgqPvGh3ybaJdbefcKUaKHDnD93+Z7UcaGUtlBIyRF2o6KRVk/pPjSVnT
	 +eOEezVIR9WcKzHuMGQE/W8IDSKkvxOU3rjkeJYNfr/a8UcpfxyIfERyBQ/sMKEUFTPyx
	 QTQAAYxbBtUvNhx3d6ucNad+Vq/L24hNFHS6dG8MMcb1hVJI23wXExapQSoi3Op8KKXtk
	 0u2dph7zYh5LQrLLSzXieOc3ACiylOr4Lzscr55+s+SfoUnLZ5jAJAY2Z9ZS3FkJtJIzD
	 DUM0+svqCo2Al6hTOY5sQW5NgfLMQSMjItVtPn2ej1mee2Cx1s3X0M1VhRzVsN9b2uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/yMWQ0sBUZNBm+pbl5oRZj3rhWLB79yJ8+QWaCGJexw=;
	b=NhlZ8W4TtNCpzybjLndj7V4tFB36gZynrn6Iwn2+ocAXOqq4kpwU1EUfXnfwkCjSAlYG
	 uaaxMWXxj7n8XuwILAta2rt9wZ0XG6IsJk/anPP/fEsmOpEMi0KKl2gVMFONaJJf0VMgt
	 2JuCDMS5U6wnpYo3FRYi0J/uZVjg/PAtVJXw+juxGEo4x55HZIHs1iQjkLZBDb2GPx9bL
	 UpUFSQJmwHwz9rE+Y5fDwWhmmH+hLu7WvU01W5b27L/N31NllZpGrdxfZMJojTsD2H6cv
	 +WXFr0SCo/4mvIhfNeWkjyeaAbsVE9Ybp3sQi0G85apB0KuTPlwyFJQpenSc2bS/9IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/xsGzV1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15291606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/xsGzV1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83AA61F0092B;
	Fri, 11 Dec 2026 03:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959550;
	bh=/yMWQ0sBUZNBm+pbl5oRZj3rhWLB79yJ8+QWaCGJexw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a/xsGzV10RMFAb/JutksCmCZGZNhHmaSHfWGB7HDQR0xtsB4e9nl1zVkqvjMP9JBG
	 44tXqV6JD77EPVZnQWciO5+CaLvUaVtYxjupbhkgYmOSBusIL+VCG41uWrcPlX+Vdm
	 U/T9z16Yw7suYoUxghUwO+9KV3C+nyhY4g+K4BLLogkFd//lD35EaDevhMMoMnb5lQ
	 4vQTDUyk0hfWfQGFScuhEpPEudMLyIgxGa6ASQHhzV//ZOPPRWE53aJVNp5zHgK6Br
	 5KZ6UzQvE8zEUCKymGUNCKpmWVbh0zutP0b48u15a6+9oNi6IaLFXfSxA1aiBkEXz1
	 50/pdkS7dtU6g==
Message-ID: <sashiko-outbox-262484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 31/44] HID: pidff: Refactor fetch_pool
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-32-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-32-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:25:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] HID: pidff: pidff_fetch_pool() skips PID_POOL fetch without
  SIMULTANEOUS_MAX
- [Medium] HID: pidff: u8 truncation of max_effects in
  hid_pidff_init_with_quirks()
--

commit 834d01a79076efd43d3f7e0eed68a602e84135cc
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Refactor fetch_pool

This commit converts pidff_fetch_pool() to use the pidff_check(),
pidff_hw_get(), and pidff_get_safe() helpers and moves the
PID_SIMULTANEOUS_MAX presence check before the retry loop.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index ec6cb5cb7db05..c089e69ace128 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -930,21 +930,19 @@ static void pidff_reset(struct pidff_device *pidff)
>   */
>  static void pidff_fetch_pool(struct pidff_device *pidff)
>  {
> -	int i;
> -	struct hid_device *hid =3D pidff->hid;
> +	struct pidff_usage *psm =3D &pidff->pool[PID_SIMULTANEOUS_MAX];
> =20
> -	/* Repeat if PID_SIMULTANEOUS_MAX < 2 to make sure it's correct */
> -	for (i =3D 0; i < 20; i++) {
> -		hid_hw_request(hid, pidff->reports[PID_POOL], HID_REQ_GET_REPORT);
> -		hid_hw_wait(hid);
> +	if (!pidff_check(psm))
> +		return;
> =20
> -		if (!pidff->pool[PID_SIMULTANEOUS_MAX].value)
> -			return;
> -		if (pidff->pool[PID_SIMULTANEOUS_MAX].value[0] >=3D 2)
> +	/* Repeat if PID_SIMULTANEOUS_MAX < 2 to make sure it's correct */
> +	for (int i =3D 0; i < PIDFF_FETCH_POOL_RETRIES; i++) {
> +		pidff_hw_get(pidff, PID_POOL, true);

[Severity: High]
Does moving the pidff_check(psm) check above the loop skip fetching the
PID_POOL report entirely when a device omits PID_SIMULTANEOUS_MAX?

pidff_init_fields() parses PID_POOL non-strictly, so a device can expose
PID_DEVICE_MANAGED_POOL or PID_RAM_POOL_SIZE without PID_SIMULTANEOUS_MAX.
Previously, following 1f650dcec32d ("HID: pidff: Make sure to fetch pool
before checking SIMULTANEOUS_MAX"), the report was always fetched once
before checking PID_SIMULTANEOUS_MAX.

Without that initial fetch, those field values stay zero-initialized, so
hid_pidff_init_with_quirks() sees PID_DEVICE_MANAGED_POOL as 0 and fails
probe with -EPERM (and logs 0 bytes for PID_RAM_POOL_SIZE).  Issuing
pidff_hw_get(pidff, PID_POOL, true) once before returning when
!pidff_check(psm) would preserve the initial fetch.

[Severity: Medium]
Unrelated to this patch but introduced earlier in this series by commit
"HID: pidff: Keep track of device's max effects", can storing the
unclamped range into u8 pidff->max_effects truncate to 0 and break probe?

drivers/hid/usbhid/hid-pidff.c:hid_pidff_init_with_quirks() {
    ...
	pidff->max_effects =3D
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_maximum -
	    pidff->block_load[PID_EFFECT_BLOCK_INDEX].field->logical_minimum +
	    1;

	pidff->max_effects =3D umin(pidff->max_effects, PID_EFFECTS_MAX);
    ...
}

When logical_minimum is 0 and logical_maximum is 255, the span of 256
truncates modulo 256 to 0 in u8 before umin() runs, so input_ff_create()
rejects the device with -EINVAL.  A malformed descriptor with
logical_maximum < logical_minimum also wraps a negative span into a
positive value instead of failing, and extreme s32 bounds can overflow the
signed subtraction.

Computing the span in a wider signed type (such as s64), rejecting values
<=3D 0, and clamping to PID_EFFECTS_MAX before assigning to
pidff->max_effects avoids both the truncation and overflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D31
