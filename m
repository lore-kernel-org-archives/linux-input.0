Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441239;
	b=UK/t0S8fzP1Ux12nmFycuLEDjHieV2OCympFZaOLmOme/4B4lV96YxjJJSDftgOu3jMV
	 52sboPZgqbpOeMoOaYi7FuVSnoZbnybJbXSRasC2iKfRlOkX7F81lcQZ2lHCgoH/IvzqY
	 O8A75TbO4hVPbVQv3/AIWXyvjs/WyWnld0z8M52j7BCprznSe7gchX9fPnBuo0/WbRjdm
	 DMq3ezn6HtoRa+IfKTAtgx7YRZ8+DaSjNA1OhDOtdtxqzaCSF5duZm9PdC14Ce0lVaSD2
	 Gev3pnT/VI1i2CYlSnYOE6XKALUas2x9Z8kEZaWEqegn4G6VjIygzhBlzwLhv9rrspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441239;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VUFX7s8KV2vYrHP0VYRAKII45leuUZlcBVFkK8yELpk=;
	b=hTFHRZuP1HAY0B9+K/UPrJZuVvkUp2QgCALKaGEyYL3pfbLyqibStQ2LQwNSL2BW5u33
	 kVHKb6jayELJC5I6drAyHcrnbh2cDuYL8kwBJLt3JvZYlS3FKlx0RhsHpLqQIFx3mPQCo
	 coABJA38frEVTfPVEIrIVPaJp3h+HHWyOo0klZMKKopQ8rV9+WBbJ29sYmrWlD0F8tscJ
	 opb/xEl4yuApwIINVSbG/rx2rrgjvAomM6B2dK5z8tmpXQ88hsPUKkC1Hh2vCP1lhU/Ev
	 nDUrWVa8QAZAXOG28UPUxKStIJD3Tq3v1nbrnxQ3lo8TGwf+qQ1sVPjtyCLA65ILtyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDWlH0Ic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADC1606A6B8;
	Wed, 16 Dec 2026 17:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDWlH0Ic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72491F01562;
	Wed, 16 Dec 2026 17:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441239;
	bh=VUFX7s8KV2vYrHP0VYRAKII45leuUZlcBVFkK8yELpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hDWlH0Ic90GSijsK+DB0D3MxXZnuf79+YmOTQn47abp2S21aOzPenKoNQjjC2LfA6
	 S/YJb1GnMyT1YbUc9qsD7iQT3M1sdi3916ze8k8cs/VHote1IYhPlfG3/RQ8nCaR/i
	 ynHzf7jEEDbgsiHpOXZKPFe1L7lVHaAiDonIUrlds8vJgvvn50svRzzjD0EleH8khC
	 u1jbbZC46X9mTd9BZs0v/ueqYmFTlv2Ber3tUvOYlbKoC3uT34Pec+qbKwAfkEwhth
	 6NezHiQ+1TZIMUD5pCUMtYzfJ8BIVYnbmtweISUr4H5i1ykU4mudO1sygrAWBIdUnS
	 MBEqnhACTfKEg==
Message-ID: <sashiko-outbox-273582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/19] USB: Release interface claims according to
 binding state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-7-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-7-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:13:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: missing WRITE_ONCE() clearing dev->driver in
  usb_unbind_claim()
--

commit 4d95fadf23880896615bad1efcb30784d10f76bb
Author: Leon Romanovsky <leon@kernel.org>

USB: Release interface claims according to binding state

This commit checks device_is_bound() instead of device_is_registered() in
usb_driver_release_interface() and moves the direct unbind path into a new
usb_unbind_claim() helper.

> diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
> index 735ae3310b45d..d902708416d06 100644
> --- a/drivers/usb/core/driver.c
> +++ b/drivers/usb/core/driver.c
> @@ -612,6 +612,15 @@ int usb_driver_claim_interface(struct usb_driver *dr=
iver,
>  }
>  EXPORT_SYMBOL_GPL(usb_driver_claim_interface);
> =20
> +static void usb_unbind_claim(struct usb_interface *iface)
> +{
> +	struct device *dev =3D &iface->dev;
> +
> +	usb_unbind_interface(dev);
> +	dev_set_drvdata(dev, NULL);
> +	dev->driver =3D NULL;
> +}

[ ... ]

> +	if (device_is_bound(dev)) {
>  		device_unlock(dev);
> +		device_release_driver(dev);
> +		return;
>  	}
> +
> +	usb_unbind_claim(iface);

[Severity: Low]
Should usb_unbind_claim() clear dev->driver with WRITE_ONCE(dev->driver, NU=
LL)
to avoid a data race with lockless readers?

Previously, the direct unbind path only ran while device_is_registered(dev)
was false.  Now usb_driver_release_interface() routes registered-but-unbound
interfaces to usb_unbind_claim(), where dev->driver is cleared while the
interface is already exposed in sysfs:

CPU0                             CPU1
usb_driver_release_interface()   uevent_show()
  device_lock(dev)                 dev_uevent()
  usb_unbind_claim(iface)            dev_driver_uevent()
    dev->driver =3D NULL;                READ_ONCE(dev->driver) <-- data ra=
ce

dev_driver_uevent() reads dev->driver with READ_ONCE() without holding
device_lock(dev), and driver core's device_set_driver() uses WRITE_ONCE()
when updating dev->driver to pair with it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D7
