Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959005;
	b=DTwrpSM1toGFg6tiJilif8m607MOMvM8UqQclPAwHMDD6gSnA7SImgi3pRqaMEkW13B9
	 HyFigziA1SKVRcX5gLcWKdliIA7L+Ro4IuliImGIbV7AmXLpV6EV5NqIY4anIwCO9a0T6
	 5UmU8bXr1L/qfIEWMQxlhMwNTbUmTrINWyNUyuB/9quXIlxhaW5xMpmGylmXAf0YrgCq3
	 sUEZGPEMWqza7tzl3Ud30L35mRoMQBb7dRykxf+0CM06T5LXtAkU2VaZmqi4TYsuXdwkr
	 d0Be4vAwVUeuCfftJkQtqVNyB+xZey4++1OtasbD5T8RlfdRA9VRZQxWf3x5Fp8qAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959005;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=en35QIgF3yUpjdzU20X265ygw9suVW7r6EJVRJESNoI=;
	b=U9dGPEnqxhYOG7jN7CKuWHfs6wudlih07AmDtfGuyd6ww9bXnRUZtR8GP4fTdkhzDIiI
	 PNodMVYiotq1c4GxaZHJAfdZ3I7padAtHSquXdxK7ovY8Q2mkf1/S92zOtEMds+tSUhn/
	 GflXwq++LWJ4HnXGRfKairjYnstuVf3cQ4TtqWvKGYH7RomnyWsg0VoL84hpvQJ0TFBXh
	 1sXZNbECt3B+EQ8L3XvfsgU582oTpc9XFn1ibaEiUClIjeCpVShS/fZZkm/68GZijJQ6w
	 saBNnpr5Ju+iPEUwI/YFzDp4w/cQDa7ePyLyFiVeuBb5a4isFz8UWc/0W0Wk7iJCZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UVkP/IoH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA2F606A336
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVkP/IoH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00EB71F00A04;
	Fri, 11 Dec 2026 03:16:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959005;
	bh=en35QIgF3yUpjdzU20X265ygw9suVW7r6EJVRJESNoI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UVkP/IoHZqaAGWlNE4PGVmkAW8jeWK2MBNm29ZTZ25CzHd9/SC/CbE9X5zC6fT5F5
	 TwF/oe5veM2bvE0n1TfRBIAHy5KLiBZyfNRuyOQ1l+smJF7HSbsPFSI1OmIK52QNKO
	 Jw0K6i76DPsx5riT4vxoc0zyMlUaebwkFXVfnBLjc0HMMgargwEinSTc1NKYo9MvPi
	 6m139bSLWyi4Va3J2GAMNS2vRuPI24TdKZtMHyo03rh/dB8KZIqIUHtf+vQ9UPz23R
	 ZNlGZOXt6Ftehu8PRXGvzcTqIAKQTVmB5WGozHeTOGm+o2bCf+SXvzqV2SZDnzx4OM
	 Eis/hDqP91mmw==
Message-ID: <sashiko-outbox-262453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/44] HID: pidff: Add hid hw helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-18-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-18-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:16:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: pidff: unused static pidff_hw_set() and pidff_hw_get()
  break builds
--

commit 8aa96052d55fa616875fee71102ba98c73991e1c
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Add hid hw helpers

This commit adds static helper functions pidff_hw_request(),
pidff_hw_set(), and pidff_hw_get() to wrap hid_hw_request() and
hid_hw_wait() calls in hid-pidff.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 218162c1e4b0e..74a8030278014 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -255,6 +255,26 @@ struct pidff_device {
>  /* Check if HID_PIDFF_QUIRK_@quirk is set */
>  #define PIDFF_QUIRK(quirk) (pidff->quirks & HID_PIDFF_QUIRK_ ## quirk)
> =20
> +/* HID helpers */
> +
> +static void pidff_hw_request(struct pidff_device *pidff, u8 report, bool=
 wait,
> +			     enum hid_class_request request)
> +{
> +	hid_hw_request(pidff->hid, pidff->reports[report], request);
> +	if (wait)
> +		hid_hw_wait(pidff->hid);
> +}
> +
> +static void pidff_hw_set(struct pidff_device *pidff, u8 report, bool wai=
t)
> +{
> +	pidff_hw_request(pidff, report, wait, HID_REQ_SET_REPORT);
> +}
> +
> +static void pidff_hw_get(struct pidff_device *pidff, u8 report, bool wai=
t)
> +{
> +	pidff_hw_request(pidff, report, wait, HID_REQ_GET_REPORT);
> +}

[Severity: Medium]
Do the unused static functions pidff_hw_set() and pidff_hw_get() break
builds with CONFIG_WERROR=3Dy?

Neither helper has any callers in this commit, which triggers
-Wunused-function errors under CONFIG_WERROR=3Dy and breaks git
bisectability.

The first callers are only added later in commit "HID: pidff: Refactor
set_envelope_report" and commit "HID: pidff: Refactor fetch_pool".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D17
