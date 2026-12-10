Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928347;
	b=Zscx4q1r+Bz89HPDlL+PaDhVChB0DfDX9LlGN0mz0MKLbxeHmipIxYs9vSaKAjxnx4vD
	 pO/FI8nnG7yB3HsvF3eyQTC8pOTYR6JelT0uVWE/P4cujLEdL1jL6G56X9Q8epNLwiAJ0
	 FbVUNosHvmxmkUWkBohJfSXRnPj/1BC1PNRxHfMbwhjM+L2ZfMxR+2sd/N/37EQOF6km6
	 xVrToxsAtfPkkPjr9Z1vSTTogoJ4IEcMLJx0+7UQ0L/yWjXzvEmaRqZZTE6VlO/fbIGtj
	 aPBj/HHmRAfEJJ+bg8JIJNo6mXL+ZRcvyfcFeTeJQb8Cdrnb/2FpCi9mqDFm7rQpNmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928347;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7kZTnj6UyIGB8QnBC+N00sFeXtVq5DxegQh0FzODNp8=;
	b=TJ0iApkTxSxn3bGRpg+f+GugwfyzMxodUQJvGxNOgO3XPFJunLW3labfSmcIZxYR+g1h
	 pHPTd5ozLjOVWrMc+JAOvr7Ph3cpoM3IAsR1RH2vGuk+vhJ43H3TN/bmkiD4Imou0/Ljo
	 byILPHeStSiGPf5kzusgPFnXWVaJAprNyD9Vr0dZ17KeZxOpwt1G4EPnFYchGdfMxdS7F
	 IRdLfsxHsTq6ignP8vNcuuqeXQYSFE0Fy4dDBwyHLcFckVFjUBgsAEI/XUOEFISBtQAMk
	 tY7B/r51nTHgqyzAlTFJCeRb4e8ab4nDnE9ogEw7uP03wMfpzxU5mnFNvItcebvCB0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0TPIzCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F02606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 18:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0TPIzCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB351F0092B;
	Thu, 10 Dec 2026 18:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928347;
	bh=7kZTnj6UyIGB8QnBC+N00sFeXtVq5DxegQh0FzODNp8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B0TPIzCkV4OUxuKGFSSmMOZIgD6S3aOFGJIgp4LpzjJvuxvJinBiYGm1DCuCN8v30
	 7E8UuwAmbLM3V9CLJKz3ThjQJ0CeTLKiWBdh/F7JEx1PtPPGWBZNyVSUygfDj8aI3R
	 i6iVjwlthAHawvwo4AAXPd5dhvZXzEEQEHXese0SJzXQ3/YeEjKb2iMVmGGdg6+iVA
	 978Pv9+2FYO81eZ5VdKHymcJoQQ97kzqHoqGpBYeskmuebZ+VeA1TAYUV1uAngAbAR
	 fUeBio/f+GujWcw9Cl4F8/AecPfcX7ttq089ChvU1AUAGnAbRDM8G16MaNNSQtCGj4
	 avP7nFQSDXqiQ==
Message-ID: <sashiko-outbox-261872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/15] HID: haptic, multitouch: Check haptic
 prerequisite properly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rong Zhang" <i@rong.moe>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-hid-haptic-kmod-v8-5-5cdd4ade6c42@rong.moe>
References: <20261211-hid-haptic-kmod-v8-0-5cdd4ade6c42@rong.moe>
 <20261211-hid-haptic-kmod-v8-5-5cdd4ade6c42@rong.moe>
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
Date: Thu, 10 Dec 2026 18:45:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: haptic: hid_haptic_destroy() leaves devm pointer in
  ff->private
--

commit dd70901dc57a78d9a3e90ab28808dd7630238218
Author: Rong Zhang <i@rong.moe>

HID: haptic, multitouch: Check haptic prerequisite properly

This commit validates HID_DG_TIPPRESSURE annotations across usages, caches
the matching HID_DG_TOUCHPAD input device, and drops the MT_CLS_WIN_8* check
when initializing haptic support in mt_input_configured().

> diff --git a/drivers/hid/hid-multitouch.c b/drivers/hid/hid-multitouch.c
> index f63d6f6550bd8..eaa0b36a9dcee 100644
> --- a/drivers/hid/hid-multitouch.c
> +++ b/drivers/hid/hid-multitouch.c

[ ... ]

> @@ -1954,14 +1954,8 @@ static int mt_input_configured(struct hid_device *=
hdev, struct hid_input *hi)
>  	struct hid_report *report;
>  	int ret;
> =20
> -	if (td->is_haptic_touchpad && (td->mtclass.name =3D=3D MT_CLS_WIN_8 ||
> -	    td->mtclass.name =3D=3D MT_CLS_WIN_8_FORCE_MULTI_INPUT ||
> -	    td->mtclass.name =3D=3D MT_CLS_WIN_8_KEEP_LATENCY_ON_CLOSE)) {
> -		if (hid_haptic_input_configured(hdev, td->haptic, hi) =3D=3D 0)
> -			td->is_haptic_touchpad =3D false;
> -	} else {
> -		td->is_haptic_touchpad =3D false;
> -	}
> +	if (td->is_haptic_touchpad && hid_haptic_connected_to_input(td->haptic,=
 hi->input))
> +		td->is_haptic_touchpad =3D !hid_haptic_input_configured(hdev, td->hapt=
ic, hi);

[Severity: High]
Can removing the MT_CLS_WIN_8* check here expose additional multitouch
devices to an invalid free and double free of td->haptic on teardown?

mt_probe() allocates td->haptic with devm_kzalloc_obj(), which returns an
interior pointer inside struct devres, and hid_haptic_init() saves it in
ff->private.  On device removal, input_ff_destroy() calls
hid_haptic_destroy() and then kfree(ff->private) since it is not cleared.

Passing that interior devres pointer to kfree() corrupts the slab heap, and
devres_release_group() in hid_device_remove() then frees the same devres
allocation a second time.

Commit "HID: haptic: Convert to a loadable plugin module" fixes this later
in the series, but it is not tagged for stable and leaves this Cc: stable
patch with a regression for newly enabled classes.  Setting ff->private to
NULL in hid_haptic_destroy() in or before this patch would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hid-haptic=
-kmod-v8-0-5cdd4ade6c42@rong.moe?part=3D5
