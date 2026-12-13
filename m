Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797149291;
	b=sHI1+O6mmw7vzIBseuwkfqwofPUs1roccX0lvn5vvtqPYBy9D8IViYV7PgHOf9EclYW0
	 vB1yALRlqaQKaTDu6kNIRJnfK3L9yZGcQEtZMXQx8VAaYCxHnDmY+8wAeCj1/jfBrtg0L
	 OwHa+I92GLSvJvFu7ypmVT1A3JcmVIfC3E6JYRF2+wetWhGGTCD2Ssns8MFUuzvbVSXZO
	 nWekO4/L1JvjDJMHD50CNfNTakDnjQYzHhPznMAIvc2810Fah++0hn373b0iccUhMHgCR
	 sTsb1T5JDNEa6qtlJNvBGzPxllM8YQUP+KrWx9yImbfgBn3HlXRX/MMSrT1L1a7o9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797149291;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JMuAT7tfvRF6CEdjQ+5tgO/Zt7maT0S2+9UI7hwrzJw=;
	b=BYGLhSD1qFioFmGP0cnxvo8haUdQcUmY2FTgdwoAkrsM8MySc7pp2vVNJWy+OXK3CRqi
	 CRSLOSD5IXdio5rCUSyqlA369hJMAtlVUKhV8ppcdlrFl6A16z3H3QIQXxDiiUShhKBDd
	 xu/HwWrx3hdBRooD43DsL+vM5Ge6O3/wTz54IQFC4ux5CzJGXyzMH5AYHh/JzPdrknOAy
	 6OHyQ3tAnBFHhQqoi61plbu1x2tHP6wA2+WWYBQ5XdapjKipTpaJkvqDVPNznoHQaF7zS
	 ceVus5QeG1DZpb+qOyeubVEXDAWqsjIIHoa649XUMvmQCpWjULuvTbUf31iyxWPxCqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaffa1Jd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C8A606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 08:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaffa1Jd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65D6D1F00936;
	Sun, 13 Dec 2026 08:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797149290;
	bh=JMuAT7tfvRF6CEdjQ+5tgO/Zt7maT0S2+9UI7hwrzJw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jaffa1Jd5wQMoAI+fdfLgyI8IjgZ3lJdqHVCYNck/SIfeGU7kxTUu3XEpOldlXPOp
	 SQm7ehs8xuxI7jih759gMrafJNtAfXz4T/hhXV2623e6xSR8BQkWm5Pp5V0EdrSHvk
	 qXC3LYDe6XHRvw9ZKcA1L/hIZqNxiGc/IzDpNcctylBuljwMRWnulFR3BLyjXridfB
	 v38TvK60m4OGcGtPybyc9Dr1FgbsOJXOf2FsmleksDmdu+H7Rch+bo9ASQBVo29CIQ
	 lJCUTVUhMyl+LLzudFTMQn44DoP9TfYctCDQM5p4yZbKWXAYFbYTbGr9Mf90vJnXUI
	 lZnLVqcFyfNDw==
Message-ID: <sashiko-outbox-266418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] HID: hp: Pause polling across suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofia Schneider" <sofia@schn.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213075115.553207-4-sofia@schn.dev>
References: <20261213075115.553207-1-sofia@schn.dev>
 <20261213075115.553207-4-sofia@schn.dev>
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
Date: Sun, 13 Dec 2026 08:08:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hp: UAF of drvdata in hp_suspend()/hp_resume() racing
  with unbind
- [Medium] HID: hp: NULL or uninit poll_work access when PM races with
  hp_probe()
- [Medium] HID: hp: UAF of drvdata on hp_probe() failure after
  hp_resume() queues work
- [Medium] HID: hp: hp_resume() during hid_hw_open() drops initial poll
  responses
--

commit 2e7924088226c8d1a4a2aeceb2389a738a5d2163
Author: Sofia Schneider <sofia@schn.dev>

HID: hp: Pause polling across suspend and resume

This commit adds suspend, resume, and reset_resume callbacks to cancel
and reschedule poll_work across power management transitions, and switches
hp_remove() to disable_delayed_work_sync() and disable_work_sync().

> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
> index 01733e5c95edb..72f2a250a6700 100644
> --- a/drivers/hid/hid-hp.c
> +++ b/drivers/hid/hid-hp.c

[ ... ]

> @@ -373,12 +374,12 @@ static void hp_remove(struct hid_device *hdev)
>  	struct power_supply *ps;
>  	unsigned long flags;
> =20
> -	cancel_delayed_work_sync(&drvdata->poll_work);
> +	disable_delayed_work_sync(&drvdata->poll_work);

[Severity: Medium]
Can hp_suspend() or hp_resume() still use-after-free drvdata during
driver unbind?

disable_delayed_work_sync() only prevents re-queuing while drvdata is
allocated.  hid_driver_suspend() and hid_driver_resume() run without
hdev->driver_input_lock or device_lock(&hdev->dev), and
hid_device_remove() frees drvdata before clearing hdev->driver:

CPU0                              CPU1
hid_device_remove()               usb_runtime_resume()
  hp_remove()                       ...
    disable_delayed_work_sync()     hid_driver_resume()
  devres_release_group()              if (hdev->driver && ...)
    kfree(drvdata)                    hp_resume()
                                        schedule_delayed_work(
                                          &drvdata->poll_work, 0)
                                          <-- use-after-free
  hdev->driver =3D NULL

A concurrent USB runtime PM transition on the parent USB interface can
therefore mutate drvdata->poll_work after drvdata is freed.

[ ... ]

> @@ -389,6 +390,24 @@ static void hp_remove(struct hid_device *hdev)
>  		power_supply_unregister(ps);
>  }
> =20
> +static int hp_suspend(struct hid_device *hdev, pm_message_t message)
> +{
> +	struct hp_headset_device *drvdata =3D hid_get_drvdata(hdev);
> +
> +	cancel_delayed_work_sync(&drvdata->poll_work);
> +
> +	return 0;
> +}

[Severity: Medium]
Can hp_suspend() or hp_resume() dereference a NULL drvdata or an
uninitialized poll_work if USB PM races with hp_probe()?

__hid_device_probe() sets hdev->driver before calling hp_probe(), and
HID PM callbacks do not hold hdev->driver_input_lock or
device_lock(&hdev->dev):

CPU0                              CPU1
__hid_device_probe()              usb_runtime_suspend()
  hdev->driver =3D hdrv               ...
  hp_probe()                        hid_driver_suspend()
                                      hp_suspend()
                                        drvdata =3D hid_get_drvdata()
                                        cancel_delayed_work_sync(
                                          &drvdata->poll_work)
                                          <-- NULL dereference
    hid_set_drvdata(hdev, drvdata)
    INIT_DELAYED_WORK(&drvdata->poll_work, ...)

Before hid_set_drvdata() runs, drvdata is NULL and causes a NULL pointer
dereference.  Between hid_set_drvdata() and INIT_DELAYED_WORK(),
hp_suspend() or hp_resume() operates on a zeroed, uninitialized
delayed_work, corrupting workqueue or timer state.

> +
> +static int hp_resume(struct hid_device *hdev)
> +{
> +	struct hp_headset_device *drvdata =3D hid_get_drvdata(hdev);
> +
> +	schedule_delayed_work(&drvdata->poll_work, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Can hp_resume() leave poll_work queued on a freed drvdata if hp_probe()
fails?

When probing an autosuspended USB interface, hp_probe() -> hid_hw_open()
-> usbhid_open() calls usb_autopm_get_interface(), which synchronously
invokes hid_resume() -> hp_resume() and schedules drvdata->poll_work.

If usbhid_open() then fails (for instance, hid_start_in() returns
-ENOSPC), hp_probe()'s error path only cancels battery_work and never
cancels poll_work.  __hid_device_probe() then frees drvdata via
devres_release_group(), causing a use-after-free when poll_work runs.

[Severity: Medium]
Does scheduling poll_work here cause initial poll responses to be dropped
when hp_probe() runs on an autosuspended interface?

Inside hp_probe() -> hid_hw_open() -> usbhid_open(),
usb_autopm_get_interface() synchronously calls hp_resume() before
usbhid_open() sets HID_RESUME_RUNNING and sleeps for 50 ms.

hp_headset_poll_work() runs during that window, sends the initial poll
commands, and re-arms poll_work for HYPERX_POLL_INTERVAL_MS (2 minutes).

Responses arriving while HID_RESUME_RUNNING is set are silently dropped by
hid_irq_in(), and the later schedule_delayed_work() in hp_probe() becomes
a no-op, delaying headset status and battery registration by 2 minutes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213075115.5532=
07-1-sofia@schn.dev?part=3D3
