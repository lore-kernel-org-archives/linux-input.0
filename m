Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042896;
	b=J7iU+v0RyuZ3IjkOrXM/z+vdQrE6NAhDt/ky88mIJpLFZeCFaFCV9hhkMZe/8jw91Lhv
	 rTIFyHP5m0YC2Z53p36LCbeMvmBjyt/p4hHW1DCFca41eywkZ53HyUQLm7c82g9lWbLH0
	 J69IxQzCIQQZwHkM1pbkO8I3K3V3iSjFLqvzqClFUuMYwFe+fgA12KZ4DmGPESPhedlOh
	 RNRtKPec9gyWgxoGkNgJF7q62DgBolNuCYOZ71DFX0oELk/E37GJ9kBKCX/DGw/eAc6wC
	 ynOeAuPoO53D/ePZoD47UkAB9eEh9qdZabSr7y0JLgNAbBZhr4l1C3C17QYgRJ95mUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HYPW0tux7y8Oq5qKRtDCQN1Fr0/UW94AXr54MuOcjBI=;
	b=kioQC+/YdxIVLVzO/4Gw+fF5xpzk5SPas96pTek7Z3rc8aDziVWR9NwR5mqFgYk3N6Zn
	 d28SUK0G4E48s7h41RX+Jy2gmFI3aB852RWrdVtXxS75rdWSa/Gv88bDSaDwRZ/sQS315
	 6rkr/xdiOvt6x8Uh0zc2fvkZyQWHhWGQA+rmCqgpPA0TTGBjmxStKtLzrl2RH5QN5lDWK
	 OHPzsFKEZZht6WVPXX8yQd2LSqtAqXMK0rLDCPdM/WYSFdEas/bsVN2H+i92C82addIWJ
	 x7a55AcloPsX6ziuCwj12alI8ooSpVaMYoNZPnmxiNNwgeZ36APSV7JmIaIi3iflmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZL+Clfx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FDD5606A31A
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 02:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZL+Clfx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0331F01562;
	Sat, 12 Dec 2026 02:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797042896;
	bh=HYPW0tux7y8Oq5qKRtDCQN1Fr0/UW94AXr54MuOcjBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aZL+ClfxAMmJPIkVBQ0q00N1YCN3GejAORDku/YwVKM9S5e6JrY/zT1niGmK1D7b1
	 tO2Cs7MYFoMvUk4IyUYn8hjCFiVz3/z2C1zGGvKkmoY/uCQXuOimidAR8auB9UhMRv
	 G7EKv2OQ7Hgicpnl2Jr885yGYcQN1NAGoZvjPNr3mNgy7V1bg9vMK4M4PI3ftIIfJv
	 gdzTTLE3BYsCRaF2S2kWzOMNYmx82/Odust9K11h4lsZutY+jmG60wWxEAVSGu05ZT
	 P6U8E1U4L19T9ZTGGi+jhzhKNX+/r1L7fEH29zx+0LxiLQrisP7oe7c/Au/YXdH3t1
	 EbsrOxDIzWdJw==
Message-ID: <sashiko-outbox-264899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: asus: Support I2C APMD0001 airplane mode LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdullah Aamir" <abu378072@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212022019.54608-1-abu378072@gmail.com>
References: <20261212022019.54608-1-abu378072@gmail.com>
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
Date: Sat, 12 Dec 2026 02:34:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: asus: rfkill LED SET_REPORT sent after i2c-hid sleep in
  asus_remove()
--

commit 424bed8b61571828dde019ba69d3ba4316f858e5
Author: Abdullah Aamir <abu378072@gmail.com>

HID: asus: Support I2C APMD0001 airplane mode LED

This commit adds support for the ASUS I2C-HID APMD0001 airplane mode LED
(0B05:0220) in hid-asus by registering an "asus::airplane" LED class device
controlled via HID_FEATURE_REPORT Report ID 0x04 with the rfkill-none
trigger.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index ec08b3908465f..a50db1a9880d6 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1770,6 +1853,9 @@ static void asus_remove(struct hid_device *hdev)
>  	if (drvdata->xgm_led)
>  		devm_led_classdev_unregister(&hdev->dev, &drvdata->xgm_led->cdev);
> =20
> +	if (drvdata->rfkill_led)
> +		devm_led_classdev_unregister(&hdev->dev, &drvdata->rfkill_led->cdev);
> +
>  	asus_worker_stop(drvdata->worker);
>  	hid_hw_stop(hdev);
>  }

[Severity: Medium]
Can this send a HID_REQ_SET_REPORT transfer to the airplane LED after
i2c-hid has already put the hardware to sleep?

When the parent i2c_hid_acpi driver is unbound, i2c_hid_core_remove()
calls i2c_hid_core_suspend(ihid, true) before hid_destroy_device().
Because asus_driver has no .suspend callback, hid_driver_suspend() is a
no-op, and i2c-hid sends I2C_HID_PWR_SLEEP and powers the device down.

Since this is removal rather than system suspend, LED_SUSPENDED stays
clear.  When hid_destroy_device() then calls asus_remove(),
led_classdev_unregister() sets brightness to LED_OFF and flushes
set_brightness_work, calling asus_rfkill_led_set() while asleep.

Because hid_hw_power() is a no-op for i2c-hid, the post-sleep I2C transfer
runs anyway and can fail with errors such as -EREMOTEIO or -ETIMEDOUT,
which bypass the ret !=3D -ENODEV check and log errors from i2c-hid,
hid-asus, and the LED core.

Adding a .suspend callback to asus_driver that calls led_classdev_suspend()
on drvdata->rfkill_led->cdev (when not already LED_SUSPENDED) would turn
off the LED before I2C_HID_PWR_SLEEP and prevent led_classdev_unregister()
from issuing a transfer after sleep.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022019.5460=
8-1-abu378072@gmail.com?part=3D1
