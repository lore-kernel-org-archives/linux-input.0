Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716453;
	b=uSLJP6kNx6dZOIFs5PTDRwaOwjOYIscG07z0GpRbabamUZDYYiIpOBzUwEh1BUYXJRsB
	 hAU/oVBw6JFZ/ebe7cwPJ0pT7YxD2qs0Pe4qvfQbG0rbM4SvhaI4aGn8waZF9E+tS612x
	 2sUKkp7gUUncgW0CECk5SMuM38TkxnIAqe9cEBbA8pbIhA3tkEoDzn6wF1g60BxCeCp4J
	 SDphcpRX4iy78eBwnXPBSqx0CJCkhbRVI4Gt2M4ZCoxunEW2Ytl2A1b/xFJahB/KGJOdq
	 pRZvini45/FyKQOhddFGKCbA/DlGI8xsqPWdfQRQoX7oJcKL0oYBj0BOiFlbBp2pHZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716453;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=THwBqvArW2OOQd117QPwC+MXUBzNoaeAFh+ayQTbfsU=;
	b=bzNP94bnRYsJ2Ou6Rm8UN1PgcE1x5qC+MPgJUGOZAkTfVFzIGI/wz004z7J1XIL6P05K
	 Z04yDvOZ6OTjQ4NPkV9n7aK1dJkHLB9NzB4Dm5G8tch9PacNM6Pf+TsT5SesxF3zTHMrD
	 cSnKNEBapp5Y+7V239mQRzt3bVhu+BjzKsGs2W5CYCs+DdPXaNM2O4S2jIF9IZ75lBzSI
	 GrzzF9sOsLwLaSBS2MMTzEBMFL9YXGUH3dv0CrNeqh7ub3v6zxwQvow8zAJjryP/0MJhS
	 SiYx4HOM4zBL1H+T14I94/D5EnEQx100gqpuFVrcRyufPL9VPHpFAaqCNywiTbNYl5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ezax+FBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B196E606A32F
	for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 21:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ezax+FBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EAF61F000D9;
	Sat, 19 Dec 2026 21:40:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716453;
	bh=THwBqvArW2OOQd117QPwC+MXUBzNoaeAFh+ayQTbfsU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ezax+FBvsST/DauVasLjXiMyFOV++AJmPKhZlYtmd4z1Yc7iP0xluD1J/DYTzxGKv
	 A1LvszoXxaVKpPLwuLraTrX5yntZz7f5HoYbBpIJjieSBS5DyZnkMa/keu7H2HOG5b
	 L0+x3yN+KhO3d2krt/RoY6QyydNL8bAD39evzE1m+ijRBS1Fw/BtihbqWBZl4S/n/i
	 KvprQF9C674BOOx+916sJvSI8OAlDlxTY4+ZaxNfJ2itOrHINQY/VwoHCJ4TAvStFs
	 CWViBtEVkHVqCG782DzvrmENyNMg94rZKSJwYB71W3P+zVK2xYgwWmmeiX/hSnGMHe
	 OWVkCnF6j8u3g==
Message-ID: <sashiko-outbox-279836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: haptic: fix refcount imbalance and error return in
 hid_haptic_init()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261219213028.21907-1-davemadmaxxx@gmail.com>
References: <20261219213028.21907-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 21:40:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: haptic: UAF and invalid/double kfree in
  hid_haptic_init() error path
- [Low] HID: haptic: missing Fixes trailer for commit 344ff3584957
--

commit 84064c4bf2f0e1a22655584bed6d2d0a46a411de
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> HID: haptic: fix refcount imbalance and error return in hid_haptic_init()
>
> In hid_haptic_init(), ff->destroy is assigned to hid_haptic_destroy()
> before calling try_module_get(THIS_MODULE) and get_device(&hdev->dev).
> If either call fails, input_ff_destroy(dev) invokes hid_haptic_destroy(),
> which calls put_device(&hdev->dev) and module_put(THIS_MODULE) even
> though those references were not acquired (and module_put() is called
> twice on the get_device() failure path).
>
> In addition, ret is still 0 from input_ff_create() on both error paths,
> so hid_haptic_init() returns success after tearing down the force
> feedback device.
>
> Move the ff->destroy assignment after both reference acquisitions, set
> ret =3D -ENODEV on failure, and fall through to the existing buffer and
> workqueue cleanup path.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This looks like a bug fix for hid_haptic_init().  Should it include:

  Fixes: 344ff3584957 ("HID: haptic: initialize haptic device")

> diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
> index 9e50276c2dc56..20dcb895b6e07 100644
> --- a/drivers/hid/hid-haptic.c
> +++ b/drivers/hid/hid-haptic.c
> @@ -506,16 +506,18 @@ int hid_haptic_init(struct hid_device *hdev,
>  	ff->upload =3D hid_haptic_upload_effect;
>  	ff->playback =3D hid_haptic_playback;
>  	ff->erase =3D hid_haptic_erase;
> -	ff->destroy =3D hid_haptic_destroy;
>  	if (!try_module_get(THIS_MODULE)) {
>  		dev_err(&hdev->dev, "Failed to increase module count.\n");
> +		ret =3D -ENODEV;
>  		goto input_free;
>  	}
>  	if (!get_device(&hdev->dev)) {
>  		dev_err(&hdev->dev, "Failed to get hdev device.\n");
>  		module_put(THIS_MODULE);
> +		ret =3D -ENODEV;
>  		goto input_free;
>  	}
> +	ff->destroy =3D hid_haptic_destroy;
>  	return 0;
> =20
>  input_free:
> @@ -523,7 +525,6 @@ int hid_haptic_init(struct hid_device *hdev,
>  	/* Restore dev flush and event */
>  	dev->flush =3D flush;
>  	dev->event =3D event;
> -	return ret;
>  stop_buffer_free:
>  	kfree(haptic->stop_effect.report_buf);
>  	haptic->stop_effect.report_buf =3D NULL;

[Severity: Medium]
Does falling through from input_free into stop_buffer_free cause a
use-after-free on haptic?

ff->private is assigned haptic just before this hunk, and
input_ff_destroy() still calls kfree(ff->private) even when ff->destroy
is NULL.  Falling through to stop_buffer_free through usage_map then
dereferences and zeroes fields in the freed haptic struct.

In addition, mt_probe() allocates td->haptic with devm_kzalloc_obj(), so
kfree(ff->private) passes an interior devres pointer to kfree().  With
hid_haptic_init() now returning -ENODEV, mt_probe() also calls
devm_kfree() on td->haptic, causing a double free.

Deferring ff->private =3D haptic until after try_module_get() and
get_device() succeed would prevent input_ff_destroy() from freeing haptic
on this error path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219213028.2190=
7-1-davemadmaxxx@gmail.com?part=3D1
