Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545382;
	b=E3EBD+OSimF5Xso+I7fNA2neOmwYmhN64ECpMTeaNvvram0qjomwfbM2MF9QwSa6yIdS
	 5yurTLyUL1HuZf1IiIdEw2TCGV8Y1Btgtwl1NyPB9/oLTA8Gl3hPMbdZAyGgke3apzQzS
	 JYVRubiv+P2SO3SDck20oIRNH4jO4ehB77dsF9L/ReU3Wz50gb0sY1XRDQjDq43QszSIB
	 KyZAeAITw+sAFIR5m5MoUuv/gM7j3SCyY1+AhFstVYTgwBe5vJWrDolGOy29gjDDGRaNr
	 yuXMK+WDGf5GSvWVS6ZGvBMsUFldg8VgG6QB9i+Ly68wQxGhliCyUCaRbvTDtvFNzpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545382;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JUCIOf39JUi1X/vp3CL3+P39d1Azq4IWBpEKZK7GUYk=;
	b=rmqkHohLhGPqqs2Cj0AguvPOJltp+O1BSrNIF3cpqVE7/YcVKHHPrTKILGCw5n0vSfhn
	 xZEQoHeNPYYkwPqQ7pu5wfeqYMw2/B/0zB5OoplwkjC4Vbw+ucb5F7z3K38k7sOZqh3DL
	 CHVLOcxOEJ5J5MpiAR8AR/cCWGs5RMtYQNmaRJy5T8qjYcpTjn53O9qoGxj/0Q62boVKm
	 tN4Su4lgc0V89OsjdFPAxsb3WHXA1GJ7WQnw0rAoKLqMpqM8/y9YKVjSkIteiisaZPa8k
	 NlUyqKV+W8jMtsrquFF9L+Yje1AIn9miOMZfpZBArUm5BrDbFHtvExMgaknr/CyQ4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1Krplvh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833A1606A31D
	for <linux-input@vger.kernel.org>; Thu, 17 Dec 2026 22:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1Krplvh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444F21F000D9;
	Thu, 17 Dec 2026 22:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797545382;
	bh=JUCIOf39JUi1X/vp3CL3+P39d1Azq4IWBpEKZK7GUYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W1Krplvhja14B2gdA0F8Od/dDNil/vDpecUDEJVsYgabwwIb5npmdBC11GG93mTcN
	 P/fAElwwaBwvz9Ee3PmGkwWaoLGNJIdkzohUjxgh6Zbczby1ulOBg9psZsZA/bNk/G
	 G1Y1fiep/nLAq5IzGY1kWdAnX3pR3/GYu4bhJAYRx27RMk2yNzV64gMNRG0geq1YCh
	 r4jS/mdu8XAbjhYqh+m46d0ex58JLZCx9dIwtxhrwMDXGZom2xOwqhgNFpifUv0ViN
	 OxiJ/I+JIlUd/YKlfHt7QF2YNmCtkg79vT45R9Ko7cQZ4W0hSL+UC/pXqgMnalT2/x
	 xPKt7fOwb0gRw==
Message-ID: <sashiko-outbox-276314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] HID: hp: Pause polling across suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofia Schneider" <sofia@schn.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261217215752.707057-4-sofia@schn.dev>
References: <20261217215752.707057-1-sofia@schn.dev>
 <20261217215752.707057-4-sofia@schn.dev>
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
Date: Thu, 17 Dec 2026 22:09:41 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: hp: UAF of drvdata in hp_suspend() and hp_resume()
  racing with unbind
- [Medium] HID: hp: race between hp_probe() and hp_suspend() schedules
  poll_work
- [Medium] HID: hp: hp_resume() queues poll_work before parent HID
  device resumes
--

commit 3efe1a796259a2255eb5328e809d6f74d72f8eca
Author: Sofia Schneider <sofia@schn.dev>

HID: hp: Pause polling across suspend and resume

This commit adds suspend, resume, and reset_resume callbacks to hid-hp to
cancel poll_work during suspend and reschedule it on resume, moves
hid_set_drvdata() after hid_hw_open(), and switches hp_remove() to
disable_delayed_work_sync() and disable_work_sync().

> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
> index 01733e5c95edb..4140f0c2c849b 100644
> --- a/drivers/hid/hid-hp.c
> +++ b/drivers/hid/hid-hp.c

[ ... ]

> @@ -317,6 +317,8 @@ static int hp_probe(struct hid_device *hdev, const st=
ruct hid_device_id *id)
>  		goto err_stop_hw;
>  	}
> =20
> +	hid_set_drvdata(hdev, drvdata);
> +
>  	schedule_delayed_work(&drvdata->poll_work, 0);
> =20
>  	return 0;

[Severity: Medium]
Can hp_probe() still schedule poll_work after a concurrent hp_suspend() has
already run?

__hid_device_probe() publishes hdev->driver before calling hp_probe(), and
hid_driver_suspend() invokes hp_suspend() without holding
hdev->driver_input_lock or device_lock(&hdev->dev).  Inside hp_probe(),
hid_hw_open() calls usbhid_open(), which drops its runtime PM reference via
usb_autopm_put_interface() and then sleeps for 50 ms, leaving a window for
USB autosuspend or system suspend to run concurrently:

CPU0 (hp_probe)                   CPU1 (USB suspend)
__hid_device_probe()
  hdev->driver =3D hdrv
hp_probe()
  hid_hw_open()
    usbhid_open()
      usb_autopm_put_interface()
      msleep(50)
                                  hid_driver_suspend()
                                    hp_suspend()
                                      drvdata =3D=3D NULL -> return 0
  hid_set_drvdata(hdev, drvdata)
  schedule_delayed_work(&drvdata->poll_work, 0)  <-- polls while suspended

The same thing happens if hp_suspend() runs between hid_set_drvdata() and
schedule_delayed_work(), since cancel_delayed_work_sync() sees an unqueued
work item and does not prevent hp_probe() from queueing it next.  poll_work
then runs while the device is suspended, logging failing hid_hw_raw_request=
()
calls every two minutes until resume.

Tracking suspended state under a lock or using disable_delayed_work_sync()
in hp_suspend() and enable_delayed_work() in hp_resume() would close both
windows.

[ ... ]

> @@ -373,12 +378,12 @@ static void hp_remove(struct hid_device *hdev)
>  	struct power_supply *ps;
>  	unsigned long flags;
> =20
> -	cancel_delayed_work_sync(&drvdata->poll_work);
> +	disable_delayed_work_sync(&drvdata->poll_work);
> =20
>  	hid_hw_close(hdev);
>  	hid_hw_stop(hdev);
> =20
> -	cancel_work_sync(&drvdata->battery_work);
> +	disable_work_sync(&drvdata->battery_work);
> =20
>  	spin_lock_irqsave(&drvdata->lock, flags);
>  	ps =3D drvdata->battery;
> @@ -389,6 +394,30 @@ static void hp_remove(struct hid_device *hdev)
>  		power_supply_unregister(ps);
>  }
> =20
> +static int hp_suspend(struct hid_device *hdev, pm_message_t message)
> +{
> +	struct hp_headset_device *drvdata =3D hid_get_drvdata(hdev);
> +
> +	if (!drvdata)
> +		return 0;
> +
> +	cancel_delayed_work_sync(&drvdata->poll_work);
> +
> +	return 0;
> +}

[Severity: Medium]
Can hp_suspend() and hp_resume() trigger a use-after-free on drvdata when
racing with driver unbind or module unload?

Because hid_allocate_device() leaves hdev->dev.type NULL, unbinding the HID
driver locks only &hdev->dev and not the parent USB interface, while USB PM
callbacks call hid_driver_suspend() and hid_driver_resume() without
hdev->driver_input_lock or device_lock(&hdev->dev).  In hid_device_remove(),
devres_release_group() frees the devm-allocated drvdata before hdev->driver
is set to NULL and before device_unbind_cleanup() clears dev->driver_data:

CPU0 (unbind / rmmod)             CPU1 (USB PM)
hid_device_remove()
  hp_remove()
    disable_delayed_work_sync(...)
                                  hid_driver_resume()
                                    hp_resume()
                                      drvdata =3D hid_get_drvdata(hdev)
  devres_release_group()
    kfree(drvdata)
                                      schedule_delayed_work(
                                        &drvdata->poll_work, 0)
                                        <-- use-after-free
  hdev->driver =3D NULL

A PM callback entering between devres_release_group() and hdev->driver =3D =
NULL
also reads the dangling non-NULL drvdata pointer and operates on
&drvdata->poll_work in freed slab memory.  Disabling poll_work in hp_remove=
()
only prevents queueing while drvdata is still live and does not prevent
slab or workqueue memory corruption once drvdata is freed.

> +
> +static int hp_resume(struct hid_device *hdev)
> +{
> +	struct hp_headset_device *drvdata =3D hid_get_drvdata(hdev);
> +
> +	if (!drvdata)
> +		return 0;
> +
> +	schedule_delayed_work(&drvdata->poll_work, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Can queueing poll_work immediately in hp_resume() cause
power_supply_register() to add a child device while hdev->dev is still
suspended?

During system resume, usb_resume_both() invokes hid_resume() or
hid_reset_resume(), which calls hid_restart_io() and hp_resume() before
device_resume(&hdev->dev) has cleared hdev->dev.power.is_prepared.  Because
schedule_delayed_work() uses the non-freezable system_percpu_wq, poll_work
can run immediately; if the headset powered on while the host was suspended,
the reply triggers hp_headset_battery_work() -> power_supply_register() ->
device_pm_add() on &hdev->dev while hdev->dev.power.is_prepared is still
set, logging a "parent should not be sleeping" warning and adding the new
child to dpm_list under a still-suspended parent.

Queueing poll_work and battery_work on system_freezable_wq would defer them
until system resume finishes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217215752.7070=
57-1-sofia@schn.dev?part=3D3
