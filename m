Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958999;
	b=B5FlAVgiGFh9A1jX4Z7frAfop5n2KxpuKhanV8uI7AuNEarQJICPJm0TbTgRxALnkLiR
	 8TWCyHdK189HlVUorPnK8kNTIfY5bXRCIxwBWqP+HkDamXMSYvhiXo6IogFJCeakOqBTn
	 2zBE2BqZaJcmf+jt5VJ1wEviuv+JKhHxzpKr0IBRvZIEV7a/tmSTQy5SuIQaJpYhwjJjS
	 Ipa8BzF5e8DmmtCChsyGwO8F7OKYC+ZMQ+ynTxyoK6hMttxIA7M+v5pAAMvsfilR2Us7W
	 ovSuj7lLbOBZ9A58zaTBhaMBxBJakTHI2DxLguwtLl2T+g4xvSv4ui+kx2lLtyoNVxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958999;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nAwnQtvR83X4O7AHnikQ17uJUXNwywIHe/coos7snIY=;
	b=UekLt6zpOAWPEP3vjAjQH/nBrcCJPl0P0X+52lEAI+RdSiaPQYVNhgTrmkypXE8FaCSg
	 cwI02s40jdSBsoKXTSMihd+dZZYtVNvsHQQyulTNm+VsVT4gYOZ0xVu3KmXfdDkEfNTDX
	 /5/IZOsevZoZK/W+7ao4KR4cg5A1/D/Ne/2d8RnOq49S31mq7aTrkyAA3/Edylj++6NFV
	 Swlvt76vB6LAipOIeE9TP0cnuu/Bpfl7E8u9CdQjUfGpWreuHEAGZ/ZyD6nBXtjAJvR9r
	 CilG4EeaHz0jy6MgvK4MiOTA/OtrgumQtiujSfnAfR3p8pi2clnE57jFOeyr4TzoWBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZsZcB9C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E64606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZsZcB9C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635021F0092B;
	Fri, 11 Dec 2026 03:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796958999;
	bh=nAwnQtvR83X4O7AHnikQ17uJUXNwywIHe/coos7snIY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TZsZcB9CpKhcJNoKLP423mLkTNDZMF69+uhznZnBadVIYffpbplQvPxrTECb+UUuo
	 hAD1RMZJ0yN5rfO5HQoVfNjXY+npOvSaCIx6OnMynzY8NeFSOBJSY0xF8Fv8tg3bYE
	 rcupZ5SAb3eTdREn2aXzHLoXYffYdkH6uqEVj8Hb5rkH5F+OOX/2CnnWbklgd9oS9R
	 niidWk5BAF1mvF+bVPmTCsrIiLTWJUZH4JG0diYL1+rp/BrdUBiYjsCq1wmtBd9wfC
	 ccWN5Wdg56jjb+Uqrol7GNlFcH/DT8kYtO15j49Jj5aGmWT8giYm29HexyefNudyEF
	 FCDePP87MNGIg==
Message-ID: <sashiko-outbox-262452@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 16/44] HID: pidff: Add quirk helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-17-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-17-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:16:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] HID: pidff: unused PIDFF_SET_QUIRK macro relies on implicit
  pidff variable
--

commit a942c08b89990f34b524807486f375ff8132ffa4
Author: Tomasz Paku=C5=82a <tomasz.pakula.oficjalny@gmail.com>

HID: pidff: Add quirk helpers

This commit adds PIDFF_SET_QUIRK, PIDFF_QUIRK, and PIDFF_SET_IF_EXISTS
helper macros to hid-pidff.c and converts pidff_get_effect_type_id() to
use PIDFF_QUIRK.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index f5a83d492a2d5..218162c1e4b0e 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -249,6 +249,12 @@ struct pidff_device {
>  	u8 axis_count;
>  };
> =20
> +/* Set HID_PIDFF_QUIRK_@quirk */
> +#define PIDFF_SET_QUIRK(quirk) ({ pidff->quirks |=3D HID_PIDFF_QUIRK_ ##=
 quirk; })

[Severity: Low]
Is PIDFF_SET_QUIRK used anywhere?  It has no callers in this patch or
later in the series, leaving it as dead code.

Because it relies on an implicit pidff variable, it also cannot be used
in pidff_find_fields(), the only place in hid-pidff.c that sets
individual quirk bits (via PIDFF_MISSING_FIELD on a u32 *quirks
parameter).  Can PIDFF_SET_QUIRK be dropped?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D16
