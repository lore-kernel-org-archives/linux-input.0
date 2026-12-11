Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984299;
	b=mY87VJw6CJNTFfnNPwiaSg9su/eDoAHaV3j/aHp+vraC7U8t1GxVblSWBA1hzWAM3si3
	 QXwhDAtvbOysaDwT7a1zGDk+1D8r7+5/SV2AYcIQnvSjS3YNFtryoSmqDEKDYvnr/YqHX
	 S/khYYpI5OQR9j/zo2DN6X7ZAytBXZJGN7Mwv5I/JXAuFfV0YUKxO7X+pW09jSU9VJttV
	 5cIzBC6vPzO7otIY1kzGfAeUvpIU0plWQemIXYuON1eiNKA2J/P7TScxMMRUL/wKyy34g
	 BZPv/BTefrTqdYaHfk/LQTnqWJtTqNZBdvrffyBsVqLtB2cHDeheiHwwo3ytubnu5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984299;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ggbtxlDd8HK2i+bPFTjdF+tMvdDyiLrlqVFcW58Qc9Q=;
	b=QTPomNGvusyIQTeSho91Uewhe5KqLgoC0NBVYagwQCSMdMpuRn7bZ74rJPV+6YXtRgGP
	 qP9pP2t/v2Q3MgqFtqMU0vSNBnv0R0gYkJMgfmufRYDK2qk+eCq4juqmUcPIAjYMgVGym
	 9gx+ZPyL1Rvlfi1jcf3nZd1YUnKfXcfH52wFLcCr97ihF5nzKT86AWlPn7dZwy4HtmhH0
	 HvBM379BVo8fKtOIDvup36dExqNeOjwMPBB0Pl8g0JMy0m9X+Tuir9IvE2kmxSxzcQqJe
	 bTZwd4fn+CIeCbCUxt3J3/r+KDf3sAUH6+fL3P2KQtfxb+8Cx6ZY+71AHVeXlxg5Atg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laE7fo1P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929DB606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 10:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=laE7fo1P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1821F0092B;
	Fri, 11 Dec 2026 10:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984299;
	bh=ggbtxlDd8HK2i+bPFTjdF+tMvdDyiLrlqVFcW58Qc9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=laE7fo1PEAL2+HWfAjKQZRPtia9VxETBWze/Bx52UHjYxhUbTUwprxAuU+328wEzK
	 u4UnKgh6SeH5jfz3eybsryhd44HwnBiljEJVb7VD+vjwt/oWJsJS7b4XpWmwe4OrRF
	 k0LSgZRAgmXqbl1y1Ic0dlBwiM11auh1lEoeOfdsjTdlxZ+HO3SYZNKke8gv1DhXG/
	 XkpG7l5sRV/zudIgjuixVFz17dbHkYeWEhwi6hFhEdiuW5JvCoK6ZbTb1/RfFGgtmL
	 kEyV+Eikws/KocMkiASIGS44XfxirpDcFza/xmPgw0tbzyRwiofSkqd13fX09m2xoP
	 blDk/huoR4Gfw==
Message-ID: <sashiko-outbox-263073@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: lenovo: create tpkbd sysfs files after driver data
 is set
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261211093412.604162-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211093412.604162-1-yuanfuxie@stu.pku.edu.cn>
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
Date: Fri, 11 Dec 2026 10:18:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: lenovo: unpaired sysfs_remove_group() on OOM in
  lenovo_probe_tpkbd()
--

commit 586dbfff095c90ae057165bee7f0fecde744dd69
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

HID: lenovo: create tpkbd sysfs files after driver data is set

This commit moves sysfs_create_group() in lenovo_probe_tpkbd() after
devm_kzalloc_obj() and hid_set_drvdata() so the sysfs attribute callbacks do
not dereference a NULL driver data pointer during probe.

> diff --git a/drivers/hid/hid-lenovo.c b/drivers/hid/hid-lenovo.c
> index c53e2143c6c70..9fc8e8b7786a4 100644
> --- a/drivers/hid/hid-lenovo.c
> +++ b/drivers/hid/hid-lenovo.c
> @@ -1450,10 +1450,6 @@ static int lenovo_probe_tpkbd(struct hid_device *h=
dev)
>  	if (!hid_validate_values(hdev, HID_OUTPUT_REPORT, 3, 0, 2))
>  		return -ENODEV;
> =20
> -	ret =3D sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tpkbd);
> -	if (ret)
> -		hid_warn(hdev, "Could not create sysfs group: %d\n", ret);
> -
>  	data_pointer =3D devm_kzalloc_obj(&hdev->dev, struct lenovo_drvdata);
>  	if (data_pointer =3D=3D NULL) {
>  		hid_err(hdev, "Could not allocate memory for driver data\n");
> @@ -1467,6 +1463,10 @@ static int lenovo_probe_tpkbd(struct hid_device *h=
dev)
> =20
>  	hid_set_drvdata(hdev, data_pointer);
> =20
> +	ret =3D sysfs_create_group(&hdev->dev.kobj, &lenovo_attr_group_tpkbd);
> +	if (ret)
> +		hid_warn(hdev, "Could not create sysfs group: %d\n", ret);
> +
>  	ret =3D lenovo_register_leds(hdev);
>  	if (ret)
>  		goto err;

[Severity: Low]
When devm_kzalloc_obj() fails, does the error path now call
sysfs_remove_group() on lenovo_attr_group_tpkbd before sysfs_create_group()
has run?

The allocation failure branch still jumps to the err label, which
unconditionally calls sysfs_remove_group().  That violates the
sysfs_remove_group() contract and performs unnecessary kernfs lookups for
nonexistent attributes; returning -ENOMEM directly avoids the unpaired call.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211093412.6041=
62-1-yuanfuxie@stu.pku.edu.cn?part=3D1
