Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440779;
	b=wb8MBuxJClSmyeZpEPSfZUqrZkBnBdtNPbNi2ui4vAVkSU8dLDqTrrkgHVSkW776qHF3
	 lsX6/alRuxyX5ImgIpnlSQDxdXBHdxRhoapf8JwJ14yGdCGsjh6HkKSBsWxO11QREhbzp
	 yMClmbUS9DMqcK0tYuXE+jfJC3rKHz7pMrrcx+KSsZkzr6Mqk31zzixmX68GEk1gvJLwu
	 sBxafYZdcJgDIaCWoIMWnbL03HUvu6nqFe17kKsWJDeFTFqFb/pEMvYO75DP6lpGVrpch
	 j5RVLM+nIpinEIcFaa1liL+Zd20PjSuOSR3e+EZ7c4TS6P/v+UypVGKS2zH4FtnGoLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=knECQROIPOiDuMnUP5PLwIgpEe3hTbG3HEauu292dK0=;
	b=BE22equy9qsCb8ZpfrZeXwSzEMBRW1F4ZtghSDYipl0iv7UaGEqfv4ZYM9ZVtshnsxB7
	 waTZFJzzwQZsdKGLab1po7YZuVBAEvl6SUz8XuXvcKjx07bXJw5wnImpnB5slicwhTwlF
	 afQi/MnrBtbRK9najzSRBgtnBkSkAQhcm1lnm4V55vtm0k3QoNlVCThmVyM5lydJdJDtx
	 lQKSexGrI9QspN4diJXUW2GJYi/YflMTXrjzsFL6XeRIIT/52bcplB2X5yHit4oJoL5Il
	 +GxMkRDuxC65/JEkK0FT0rLOykdkVOXL2SMW6BkWTGamE88FexVnd0r0ePojlKfisrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUkj2VVi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC4F606A329;
	Wed, 16 Dec 2026 17:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OUkj2VVi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61991F01562;
	Wed, 16 Dec 2026 17:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440779;
	bh=knECQROIPOiDuMnUP5PLwIgpEe3hTbG3HEauu292dK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OUkj2VVigqnEJSQrAd3Fjw08IKKJ09LENxONHOCPXzr5ityS6NKNlo9GbR2udariK
	 wuR8+kBLedkaDc/qNvgE1mE7ZikeRlNC5F7RRYI5ksnueFNjN76iLNBFrVb17dJY0P
	 NdJITKuc8bFQ8IwetWTD5VD/QNjyDM8iEGAMkUK4SlQEI+gx/LMgI+mT+jqMJBE2BX
	 IhhB6WOKANAPWqBAMNGogjW/n4rJ2WSCPmRGkBQ9rj+dKgpVusRUIRyiJnogFaJqw/
	 K0mqPcC9KZBqtYSNm1Ys4iV1kR+KxVLjoNX3tlGGRUJ2pFvDIKW3k7R66ErMeUJ9+9
	 VZ4/+ZQqtnMRA==
Message-ID: <sashiko-outbox-273562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/19] USB: serial: Register USB drivers with their
 owning module
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-4-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:06:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] USB: serial: Fixes trailer cites 68e24113457e instead of
  765e0ba62613
--

commit 8918284ecc45e1370800262dc03dd63936239704
Author: Leon Romanovsky <leon@kernel.org>

> USB: serial: Register USB drivers with their owning module
>
> The USB-serial core allocates each USB driver on behalf of its serial
> module, which deregisters and frees it during module exit. Registering
> through usb_register() instead identifies the USB-serial core as its
> owner, so a module reference does not retain the driver's allocation.
>
> Pass the serial module's owner and KBUILD_MODNAME to usb_register_driver(=
).
> Keep the module name separate from the USB driver name so built-in drivers
> also link to the correct module.
>
> Fixes: 68e24113457e ("USB: serial: rework usb_serial_register/deregister_=
drivers()")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>

[Severity: Low]
Should the Fixes tag cite 765e0ba62613 ("usb-serial: new API for driver
registration") instead?

68e24113457e ("USB: serial: rework usb_serial_register/deregister_drivers()=
")
only switched udriver to a dynamic allocation and left usb_register(udriver)
unchanged.

Calling usb_register(udriver) from usb-serial.c was introduced by
765e0ba62613 ("usb-serial: new API for driver registration"), which is when
udriver started recording usbserial as its owner and mod_name:

  Fixes: 765e0ba62613 ("usb-serial: new API for driver registration")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D4
