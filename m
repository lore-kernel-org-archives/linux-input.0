Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344474;
	b=zkb34cnwVvdlhOVdb/CXr6PhISc5gxkNM6a/OHSCs01JSN5LuDioIUuzjVsyojuSzc4t
	 UPJ02cru7PuIuatmA7CdvnO5cQFD1rOM02Lb0vZoP2FVxFHPNuDM+eKS/1OOH4nTGsGFC
	 ZoW07lDFKJFjXsMiHjFL/Gs28T1l9Q7xiRNHSxT4uhywETg7Mo9RI9WYV9mgn41SB9fmE
	 R5nWlGj0P36Q/duF6I50SE0tVS2hNB6dMUfhe9EryqoC9rkis3zYuCRW1JsrXv14YovI7
	 rmxBrxaVSEgtz0xBeU3M5DHua6hdAeOh5wrzk/BxUSjfwFiW/m82YsU7qPTNKHEl8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n3vP7dv0qUlQ8Grt8SNsDI3qVYbZP9BOXlwBzT9nqjc=;
	b=kpWp9Uwyv9Y+S+JKfZv6pGo63PTt/HaFXXYDcCo2Nc0OK4pucoQP3ybT0B3GF9NDOWcI
	 k7DU4+AKtzygtqeo11JZFWGlQuHEDLqphh2Al5Me4oNBTjaKf6IEp8YspLHL5qklgv9UJ
	 uwIN076d8A8z96TC/3LmPtP6V7c9BxHuT1ZhfJ9MoyQaYIVYmofLluGju2/8LBTV4IJ/r
	 EGkG1zkwq7RM/5ld6KBLTmDyvgp/ZMq6dTfKtm60amR2wgH+8AxV6G7ml1KAbciHnWt2a
	 Pt2lrAlmc2MY7Tf+rNjNGc8J1R71Je16HVEKmlWjDteiNmk2s48U/etFHTQH3Tjlo/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diFMtNYw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035AE606A33E;
	Sun, 27 Dec 2026 04:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=diFMtNYw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27BAD1F000DE;
	Sun, 27 Dec 2026 04:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344473;
	bh=n3vP7dv0qUlQ8Grt8SNsDI3qVYbZP9BOXlwBzT9nqjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=diFMtNYwQ5t3gYM20fiB9R1D939KsjHspeOgrcdUHnXMdLSGzwQ/WNgt/v5grXt1A
	 yX9+lqxKKNFpKTP//NFGc1s18/ZJEmNEoTHL1z283jCeUcmZWTOsxldvgAjyla5K0C
	 yP1hMnMu5BYxcy/0jqKmjH2fYEtbsCslGMwTF7Fjz7TbZ3+W2EbCHKPqtlAECMtEeO
	 AwMLV5ROB0YIQnSMrzKlpn4nlMMaI1Wj1FimL2x4gUtfQfuVAyaCPVM3nFjw/MPDhk
	 NFi+xpZpO0JaDK+RaMprrdqp4zGFmj8syeddkNiPzlR/pnEwyTKkHyBt1GhcEOhZRT
	 /Yu7qN8H2tPTw==
Message-ID: <sashiko-outbox-289359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add
 platform_get_match_data()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, linux-gpio@vger.kernel.org, linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com, lee@kernel.org, "Alexandre
 Belloni" <alexandre.belloni@bootlin.com>
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 04:07:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] driver core: platform: unsafe cached id_entry use in
  platform_get_match_data()
--

commit 2fc9cd068c1b782031ebeb3b1f81798ee5be5f93
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

driver core: platform: Add platform_get_match_data()

This commit adds platform_get_match_data() to look up a platform device's
match data from its firmware match table first and fall back to its platform
device ID table entry.

> diff --git a/drivers/base/platform.c b/drivers/base/platform.c
> index 7e3d874c9208d..766c77d661f07 100644
> --- a/drivers/base/platform.c
> +++ b/drivers/base/platform.c
> @@ -1232,6 +1232,32 @@ platform_match_id(const struct platform_device_id =
*id, struct platform_device *p
>  	return NULL;
>  }
> =20
> +/**
> + * platform_get_match_data - get match data of a platform device
> + * @pdev: platform device
> + *
> + * Get the data from the firmware match table of the driver and, if ther=
e is
> + * none, from its platform device ID table.
> + *
> + * Return: match data or NULL if there is none.
> + */
> +const void *platform_get_match_data(const struct platform_device *pdev)
> +{
> +	const struct platform_device_id *id;
> +	const void *data;
> +
> +	data =3D device_get_match_data(&pdev->dev);
> +	if (data)
> +		return data;
> +
> +	id =3D platform_get_device_id(pdev);
> +	if (!id)
> +		return NULL;
> +
> +	return (const void *)id->driver_data;
> +}
> +EXPORT_SYMBOL_GPL(platform_get_match_data);

[Severity: Medium]
Can falling back to the cached pdev->id_entry pointer cause a use-after-free
or return another driver's driver_data?

platform_match_id() stores a pointer into a candidate driver's id_table in
pdev->id_entry, and nothing clears it on probe failure, unbind, or
non-id_table matches.

If modular driver A matches via id_table, is unbound and unloaded, and
driver B later binds via OF or ACPI with NULL match data,
platform_get_match_data() dereferences freed module memory (or returns
driver A's driver_data if driver A is still loaded).

__driver_attach(), bind_store(), and platform_find_device_by_driver() also
call platform_match() -> platform_match_id() without device_lock(dev) or
checking dev->driver, racing with platform_get_match_data():

CPU0                              CPU1
driver_A probe()
  platform_get_match_data()
    device_get_match_data()
      -> NULL
                                  __driver_attach(driver_B)
                                    platform_match()
                                      platform_match_id()
                                        pdev->id_entry =3D id_B
    id =3D pdev->id_entry  <-- data race / wrong driver_data
    return id->driver_data

In addition, platform_match() returns early on driver_override and OF/ACPI
matches without setting pdev->id_entry, so platform_get_match_data() returns
NULL even when the bound driver has a matching id_table entry.

Instead of reading pdev->id_entry, platform_get_match_data() could search
to_platform_driver(pdev->dev.driver)->id_table directly with a read-only
helper (after checking pdev->dev.driver and id_table), matching
i2c_get_match_data() and spi_get_device_match_data().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-b4-spmi-pm=
ic-flat-v1-0-b3488aad9392@oss.qualcomm.com?part=3D5
