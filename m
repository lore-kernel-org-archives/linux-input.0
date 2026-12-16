Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440752;
	b=K8QIF2/r6VqptR75yHIjX+V8sowX2WG7U5gmqto0zu9jVOH2OQILJebggNAD3E/c+6Xj
	 ZWsqpAG0YhDnL6qIuYcRxWwmQboatHbj7xGoB7pvXiA9kpQzB5R8rIenHERew4bBVU1dl
	 6oRPdrlvi0/vizS4RuAfWi+QjbspKDfFie8xH4Hmheh8ovvt6ZHGGWdK8oPUZYJ9dhExt
	 QbivDcEWfAdBDW2ggCKI97PBf2ikPVWoGAt4NI18m5Jx00QUffFToBkEdT6XV4+Wcp/vr
	 t6mP9BTJjcXgNRRakDXmmkGA+Csjl2oCBVy85s+NrVT+ymde1s6pvvFiawBwDOYnWGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KZGDm22X5CHB+DfPTFC4xJw+q7R8zfn1Nz/cyUORhuk=;
	b=ObcZSMvujzt3HwsJyR/tstOhBt72DzCHllz6hyrG9QDDPO3M6/AlqioXuYyAJ4EjAXuM
	 f7kfy0zqJrI+3DztKsOv5pZqxVUaGsDGdQ/+NlftiKdRDYJeSXypKgY6BM+fzwr2i6zdE
	 +CpKpGLAKsDJQ8bj5tWACtKbahRXPz7oqS3ka1HRA2ybWcrMx52n53v/rC/CLULnc4bmd
	 y+JpB++hPXEGSlRLjRzCX2wagKSEyYS/6lEwh6aqfgseUFvLGsQiGqs6Zt/BS1QTARYSb
	 A+1VD6qj1jA/DOu6tbUM+XW4G2EBdnUJyLe4dSrtGhmDbCqoxXH5OmcEQx7gSPlkrWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQVI0pz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43A5606A31D;
	Wed, 16 Dec 2026 17:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQVI0pz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 393AA1F01565;
	Wed, 16 Dec 2026 17:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440752;
	bh=KZGDm22X5CHB+DfPTFC4xJw+q7R8zfn1Nz/cyUORhuk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nQVI0pz0XWciZKy9u57zYfmRhFBy8WAeKj5NzI3Rs4oNRGmG+skQFs/GX/2hv8qsy
	 0Jnhe6qwUzbuWEuLFAM3SmGsXrp5X+pmGK4QIiQBN0EL8d9XEytiLiY8+P9hxbu5C4
	 vIgyptIQgqW8mWNAq5L3sVVZ/bmW68gzMQLBI9zSkBOHVqRM57OmWnDOPY4R9ZRBP8
	 xQ4afX0yrHoDrc1Ljnkze+7++Ze/tG7oLizbQzItX2MbuRkIBG2llz/sQccSLAVS+c
	 jLrU4tTMN+MUunzYhBa7xVOy1Zh8LwB8O5UHLc/+dmSNHK2sXUl91f0UQZsNs9czSO
	 GcMBw+f5yOtJQ==
Message-ID: <sashiko-outbox-273561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 01/19] wifi: mac80211_hwsim: lock device for manual
 driver binding
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-1-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-1-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:05:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] wifi: mac80211_hwsim: assign data->dev->driver under
  device_lock()
--

commit 7882af740b30bfe97386006a3ded3d9f8fda5544
Author: Leon Romanovsky <leon@kernel.org>

wifi: mac80211_hwsim: lock device for manual driver binding

This commit wraps the device_bind_driver() call in
mac80211_hwsim_new_radio() with device_lock() and device_unlock().

> diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers=
/net/wireless/virtual/mac80211_hwsim_main.c
> index 49ec2948c68ab..0ff5e97fcb916 100644
> --- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
> +++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
> @@ -5769,7 +5769,9 @@ static int mac80211_hwsim_new_radio(struct genl_inf=
o *info,
>  		goto failed_drvdata;
>  	}
>  	data->dev->driver =3D &mac80211_hwsim_driver.driver;
> +	device_lock(data->dev);
>  	err =3D device_bind_driver(data->dev);
> +	device_unlock(data->dev);
>  	if (err !=3D 0) {
>  		pr_debug("mac80211_hwsim: device_bind_driver failed (%d)\n",
>  		       err);

[Severity: Low]
Should device_lock(data->dev) be acquired before assigning
data->dev->driver?

device_create() has already published data->dev into devices_kset, so a
concurrent device_shutdown() can lock data->dev and read dev->driver
while this unlocked store runs:

CPU0                                  CPU1
mac80211_hwsim_new_radio()
  device_create(...)
                                      device_shutdown()
                                        device_lock(dev)
  data->dev->driver =3D ...;              if (dev->driver && ...) <-- data =
race
  device_lock(data->dev)

That creates a data race against device_shutdown() and also leaves the
store without WRITE_ONCE() for lockless READ_ONCE() readers such as
dev_driver_string().

In addition, if device_bind_driver() fails, data->dev->driver remains
set after device_unlock(data->dev), whereas driver-core callers like
__device_attach() clear dev->driver under device_lock().  Moving
device_lock(data->dev) before WRITE_ONCE(data->dev->driver, ...), and
clearing it on bind failure before unlocking, avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D1
