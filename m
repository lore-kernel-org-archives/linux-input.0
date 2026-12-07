Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660573;
	b=1RD8GdrhfwbS95jcqU81bK9cT0hm8/Rz/rFgiwcpDHIhjYLL6hKCNqo3R6XqjIFT59gH
	 HtFMNr1ZRlHQ1AVPQu8ymGpYf3+MDxVj6IMIUXprH8tsKfQn33rHRDPbC8xIklrAVJlPY
	 s4ypQ8kPZzEJMPVtw8FYGbgQsiakn3iT5jW6zez+zgIkoiUg3aGBznq3v2iUICTbFRGuJ
	 8StRwkxzL25CXsBmvJ2mKHT8MqLmNiR421JBrffyKQQzu9CyKVz4dNhGUareVOYn/GKg0
	 eb+hr8YAJpzXsu1A+91a03Ubxf3m0ezYkjJk3HRhqgRfnyDo0UoW8mjd2JbBYxqmXXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660573;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=fU3IM7EmvN7wWFrfeM79Wrwg1Kq6HNb5RZ0uE4tX92E=;
	b=s34WVXD7qjRioE1oSRInQouWaHvRd7GRXu8PUzpvHJ49tNCly5ux/wig6+pt6mw47mOP
	 jVV8ziifGHS6PAnccFkI/r69etvqvV8GWgUaeyKsYC9YFuN6GkElZtWvegN6/5G1lcteg
	 cHHLkXL3RF4BbzFqDpK/7z33LS9BmZ3ReBMsAFvdyM48z6aD6oBdQGgcuGHHU2D0I7U7e
	 scZknw7BzGMe6V1sjJPN6kAvpRPRWsOdYdkgkBCICv4REp+tJsKKSKjjPqIpZCz6eYabD
	 Xkl6h7O1wjTny6cS2iXEjKKpU4dyKRFWQ7wy+GmNtMCpLBEoT0Ua2jxqzRLWUbBf50Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qUTgiZTy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com [165.173.180.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C94606A321;
	Mon,  7 Dec 2026 16:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C94606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qUTgiZTy
ARC-Seal: i=1; a=rsa-sha256; t=1796660545; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=I8B2PzVJKhunpWSwq77ECPhRz4+61SqQ2bEP9ePyq3jhYJG8z6/tP8xvt2T93jxylLIoLdJGyinClGgrUyhdl3UQ3Wj2rrUWnB/j+OcKx/v/v4ZP72tMzsVBGb0uOzADgwtxWD7i0aDaRFmQzciBLeqUsFv3KFkrsQQ1Qqb8/vQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796660545; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fU3IM7EmvN7wWFrfeM79Wrwg1Kq6HNb5RZ0uE4tX92E=; 
	b=fy0KzIZR0HoGAJrUv9KdGGaeqWuYK/ESdMIWUdKKoBlM1bIC3xnp9xycsQnOAwJfuT86FFT9FeLj08MfuUMFNCnnlUgN/SLYkPyzMcas4dVHTp2WtHhvsVAW2WNPnKQcYAYPb9trqbyO/O8Ex7pNixEc3d4cEnkTYJGJ0W7gCSs=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=qUTgiZTytbp7aVZ13KyEIpK6k1q26nDLbTFz7KSoR5AORyeSteBl+wHuPP8yG13wlK1XUNGFWuK4nsxedPDm+asJU21MwLScP4WXycUJwhO/ND2wS24vG/3X9SRStFkXsgABe+YtTv5RCwzdtdtlxO4Sj7kDjaCMaUx2LYYz8yP2/Cc1lR1RSuWjGD68AyjOkgP4t8Qo1HNx53BRuATjPYhIFalWFIZt1Zf8XmcEis1faFcGppSVLjL0oTUoaPGEWEJ+yN6PWeO3mpTkvlI2yS8YrcLlZ8dudb1X1UoSP2TS9eedhoAWQt1UQ2IQwyeGhtOnII/CPRYlkIOyca7dFw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=fU3IM7EmvN7wWFrfeM79Wrwg1Kq6HNb5RZ0uE4tX92E=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796660541782777.4995640820546;
	Mon, 7 Dec 2026 08:22:21 -0800 (PST)
Message-ID: <9657f122c07b9a933632d2447112b9c5707a79ff.camel@rong.moe>
Subject: Re: [PATCH 2/3] leds: multicolor: Refuse multi_intensity writes
 while sysfs is disabled
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>, Lee Jones
 <lee@kernel.org>,  Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede
 <hansg@kernel.org>,  Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires
 <bentiss@kernel.org>, Corentin Chary	 <corentin.chary@gmail.com>, "Luke D.
 Jones" <luke@ljones.dev>, Denis Benato	 <denis.benato@linux.dev>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?=	 <ilpo.jarvinen@linux.intel.com>, David Lee
 <david.lee@trailofbits.com>,  James Ye <jye836@gmail.com>, Armin Wolf
 <W_Armin@gmx.de>, Dominik 'Disconnect3d' Czarnota	
 <dominik.czarnota@trailofbits.com>, linux-input@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-leds@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
	 <20260709103011.60FE51F000E9@smtp.kernel.org>
	 <20260723112813.GA3363113@google.com>
	 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
	 <20261207-leds-unregister-v1-2-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:21:35 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Adrian,

On Mon, 2026-12-07 at 15:04 +0100, Adrian Ambrozewicz wrote:
> multi_intensity_store() takes led_access but, unlike the brightness and
> trigger stores, never checks led_sysfs_is_disabled(). It ends in
> led_set_brightness(), which queues set_brightness_work for an LED with
> brightness_set_blocking(), so a write that races led_classdev_unregister(=
)
> can still leave the work queued against an LED its driver is about to
> free. It also ignores led_sysfs_disable().
>=20
> Refuse the write with -EBUSY, as the other LED class stores do. The
> unregistration case depends on patch 1 of this series.
>=20
> Fixes: 55d5d3b46b08 ("leds: multicolor: Introduce a multicolor class defi=
nition")
> Cc: stable@vger.kernel.org
> Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
> ---
>  drivers/leds/led-class-multicolor.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/drivers/leds/led-class-multicolor.c b/drivers/leds/led-class=
-multicolor.c
> index 59d46f8a90d..06def87e0fb 100644
> --- a/drivers/leds/led-class-multicolor.c
> +++ b/drivers/leds/led-class-multicolor.c
> @@ -80,6 +80,11 @@ static ssize_t multi_intensity_store(struct device *de=
v,
> =20
>  =09mutex_lock(&led_cdev->led_access);
> =20
> +=09if (led_sysfs_is_disabled(led_cdev)) {
> +=09=09ret =3D -EBUSY;
> +=09=09goto err_out;
> +=09}
> +

Thanks for working on this. I am actually planing to submit a series to
align the behavior between multi_intensity and brightness. Since it will
anyway conflict with yours, could you kindly integrate my patches into
your series?

I will reply with my series soon.

Thanks,
Rong

>  =09for (i =3D 0; i < mcled_cdev->num_colors; i++) {
>  =09=09ret =3D sscanf(buf + offset, "%u%n",
>  =09=09=09     &intensity_value[i], &nrchars);
