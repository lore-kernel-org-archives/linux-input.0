Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951389;
	b=tuEnbuxDjH78EGMHaBrqMx9nioTf5IAd5xyhyou+BZYDDRgO1k/IFE1zSJscnqqrNU5l
	 M6Ge8zNlf5NNJYzMf0/0FBKy7DcOhqDJ+Z3ev8aGPcpCDag1nzLSuZ13agGDeTUNLbFSW
	 OfTSlyUHyeSlZYM612OTwVU62b/19MV0HIwWja3V1Zm5kR8Ytib1rXF4PTTYB3MZuq3dS
	 X0surXMLAYh99farSlgDKglHK/Cvye+gTEq2pg796n4+sqrndlTA9oWW6Ovl2A7Ubq/LM
	 4QC7BrKEmSe7JcwMnESA8N+gkK5SUV/lJNmrnzoJXEu+LI+rHAp+2oBY3WlANtsk6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qCWnNkbrFAcTHCzxCHbm2X5q57eyw25idXJ339SeRag=;
	b=mxNLF52vImkVvINWFHaE4xfKYvexWXH7fOAUIfDMwEPe/72rPTdk1y/0GIEQletcrIZK
	 +VF/g2d9WwsFRBF+1IDa5IVp9rGlwhRinQEQPdSyB7dthTKfbX97GgbBlPKrqR6zQNaBW
	 MfN+6Z8WKIbZx+mc3xBpEfu9deepeKBdSdDsTjUXWLoalwTpzT6JeODb2ojauYt/sPHY/
	 6X+AnfxBX4WCpl12Ap5MuGUS/Gd9vhCcAljvr4ud+8KJoAK3xvWTOfALvMl1ZNFN8nicg
	 TZls0g1QPza2FYg4pr47tmBn1k9pVXx8rysSbULXYClWWSXgnSkWRsD8/XzKY/pkYzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbeG94XY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACA8606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 01:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbeG94XY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99CA91F0092B;
	Fri, 11 Dec 2026 01:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951389;
	bh=qCWnNkbrFAcTHCzxCHbm2X5q57eyw25idXJ339SeRag=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gbeG94XYOIZ+Kl6jQpkDeUZJ1KUcl6SKkkcbEkZOxn02W9q1by5Plyc0AxaXc73yf
	 hUF9qdkq2zrVpOngFk/8ae7lbtzqRdIHjfHT4bt1Y+JHSbdz3+OuK1AdS2lAsUf+tE
	 ZonD6RpwtCS+qJLVD/0uxcNYucL9zqrUMQt1JBHNPhG4yUWwehGyqsgbI+EpiwITKo
	 TQhT7fMF9pad3kdRhM2f21PvXWm2imMItX09i746DBVeIMJivmIZBcmTh23Ab5Va5j
	 ULDEouVcOgIDVkW2Hv4U8Lu6gK+vxdbii59TPJdlCR+kXmu5K2v4qI2A9HKX/jpgEh
	 gcC6Dq5Q1xyEA==
Message-ID: <sashiko-outbox-262285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable
 across suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211005908.1162868-4-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
 <20261211005908.1162868-4-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 01:09:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: hid-lenovo-go-s: double LED registration on cfg_setup()
  retry
--

commit aae36e28fbf026cb1124771ff46a5cc5040b39f2
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend

This commit replaces disable_delayed_work_sync() with
cancel_delayed_work_sync() in hid_gos_cfg_suspend() so gos_cfg_setup can
be re-scheduled on resume if initial setup did not complete.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index 8363ad7266338..890b37b783b2d 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c
> @@ -1798,7 +1798,7 @@ static int hid_gos_cfg_suspend(struct hid_device *h=
dev)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> -	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
> +	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
> =20
>  	return 0;
>  }

[Severity: Medium]
Can re-scheduling gos_cfg_setup after suspend now register drvdata->led_mc
a second time if devm_device_add_group() failed on the first run?

In cfg_setup(), a failure in devm_device_add_group() leaves drvdata->led_mc
registered while drvdata->rgb_registered remains false:

drivers/hid/hid-lenovo-go-s.c:cfg_setup() {
    ...
	ret =3D devm_led_classdev_multicolor_register(&drvdata->hdev->dev, &drvdat=
a->led_mc);
	if (ret) {
		dev_err(&drvdata->hdev->dev,
			"Failed to create RGB device: %i\n", ret);
		goto update_kobjects;
	}

	ret =3D devm_device_add_group(drvdata->led_mc.led_cdev.dev, &rgb_attr_grou=
p);
	if (ret) {
		dev_err(&drvdata->hdev->dev,
			"Failed to create RGB configuration attributes: %i\n", ret);
		goto update_kobjects;
	}
    ...
}

When hid_gos_cfg_reset_resume() later sees !rgb_registered and re-queues
gos_cfg_setup, cfg_setup() calls devm_led_classdev_multicolor_register()
again on the already-registered drvdata->led_mc.

Re-registering the same led_cdev corrupts leds_list, re-initializes live
locks, and overwrites led_cdev->dev, leaking the first LED device and
causing a double led_classdev_unregister() on teardown.

Unregistering drvdata->led_mc with devm_led_classdev_multicolor_unregister()
when devm_device_add_group() fails would avoid the double registration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211005908.1162=
868-1-derekjohn.clark@gmail.com?part=3D3
