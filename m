Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045885;
	b=GFFtsWGkZT/grsWEPAT5KNXjsOntd+Lbd8zZOEPXZ6hXE3nVtx5R2ixDVjSL+bgNPaDF
	 vc0//mOSRWOO7JDcjHafqj9g/iS9mHXoq+lcqmt63F9BkTMMFc5w2LJHsDV5/BKOnR4MU
	 3KRrdYQsE50MBwH3KTFpehxeI+Vu6ATGhk5gGu8KY0nmvi9S4eQZ4iR61wL0ef0bUZpPx
	 4OcLWEmnbglRr76UT8A+7rv/vRp5VwNuUwVnkNpVvQxG5kbExUQ8bjo2I5tWDFd18FPi5
	 Uw0bBQ0ncLVLhHu1RlpgtgrzLVKz6n2i1AR1XvIGe7UG3zIv/Ahx7l8G7V5S+FedI7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CAuN6MY5Gc+3rE1Ap2wwxr1v0SDi8PelaCZa7TJhCKw=;
	b=l/qVK/qVLrrDoWbbfJ0L6sbbFz4DRYR4GD6PgkCTHoqotQT07GCRc/PzMCJ1L6KXpZan
	 Vca9jTOm0lhitnUuXiXiFM6BJtGTOLYgs+KJladN/q9pBrYgjtgp26U0OksWPcBrND8s7
	 OWFOKMD/N1RMW8a31suFD301phGS9BMATyGqIfmCu/zdkOj5Xiv7UirkIrRQHlzuAXB01
	 rQjg9l+j1KNi/qBimOBUJUnORn+MmeHgRdYS3F145t7q2cgLu+tFFMWg73UG/RNBZhIry
	 PdWFVxy3bQr4ZVyGV5PwnEbMuZKfhl6Vs2cfErHswGsXrSuN+JLBhgRJbjJ2mShv2FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pk4XGn/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2BA606A31D
	for <linux-input@vger.kernel.org>; Sat, 12 Dec 2026 03:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pk4XGn/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82A791F01562;
	Sat, 12 Dec 2026 03:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045884;
	bh=CAuN6MY5Gc+3rE1Ap2wwxr1v0SDi8PelaCZa7TJhCKw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pk4XGn/3Db+NmawwDoqOj+0w84FdGJ4VOUMUJgS6njH2twbUffwn3LsSG4/1qJRoz
	 3Yvb/QYO00kCQndVItK2+GD7oYLVI+w+qVsDIdRM6lLgLf5/BQmSJoHNp07TRTg2nn
	 jQnQUpySxZfLGr7R338tveacmoiYrtn7POgGG+Hl0SltEa2lyLsOGXe+KmBdvHRz7C
	 GVnh76xKDz+q3XoDY28eJhC7YlTtwL9+1HfJJMwGhlAUeuk/amT/kIivTnEZ3yaofb
	 r/bRivJDP2UtRxZ/kgn1PBrFrS/PfK1pzK6Drai0YAI65DfBGhZFAkS2n+NUKzMwU/
	 oGw1lrgaCAd7Q==
Message-ID: <sashiko-outbox-264931@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] HID: asus: Support I2C APMD0001 airplane mode LED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdullah Aamir" <abu378072@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212030549.62907-1-abu378072@gmail.com>
References: <20261212030549.62907-1-abu378072@gmail.com>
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
Date: Sat, 12 Dec 2026 03:24:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: asus: asus_suspend() races with live LED updates during
  i2c-hid remove
- [Medium] HID: asus: unpaired led_classdev_suspend() mixed with
  LED_CORE_SUSPENDRESUME
--

commit c6b39b3cbecf92fabaacd834c618ba4e135588e3
Author: Abdullah Aamir <abu378072@gmail.com>

HID: asus: Support I2C APMD0001 airplane mode LED

This commit adds support for the ASUS I2C APMD0001 airplane mode LED by
registering an asus::airplane LED class device driven via HID feature
report 0x04 and adding an asus_suspend() callback to suspend the LED
before i2c-hid puts the device to sleep.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index ec08b3908465f..13cf4eeb5fdd1 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -1557,6 +1594,50 @@ static int asus_xgm_init(struct hid_device *hdev, =
struct asus_drvdata *drvdata)
>  	return ret;
>  }
> =20
> +static int asus_rfkill_led_init(struct hid_device *hdev,
> +				struct asus_drvdata *drvdata)
> +{
> +	struct asus_rfkill_led *led;
> +	int ret;
> +
> +	led =3D devm_kzalloc_obj(&hdev->dev, *led);
> +	if (!led)
> +		return -ENOMEM;
> +
> +	led->hdev =3D hdev;
> +	led->cdev.name =3D "asus::airplane";
> +	led->cdev.brightness =3D LED_OFF;
> +	led->cdev.max_brightness =3D LED_ON;
> +	led->cdev.brightness_set_blocking =3D asus_rfkill_led_set;
> +	led->cdev.default_trigger =3D "rfkill-none";
> +	led->cdev.flags =3D LED_CORE_SUSPENDRESUME;

[Severity: Medium]
Can mixing LED_CORE_SUSPENDRESUME here with an unpaired
led_classdev_suspend() in asus_suspend() below leave LED_SUSPENDED stuck
set?

On a non-DPM suspend/resume cycle such as
i2c_hid_core_panel_follower_suspend() -> i2c_hid_core_suspend() ->
hid_driver_suspend() -> asus_suspend(), LED core PM ops do not run, so
asus_suspend() sets LED_SUSPENDED.  When i2c_hid_core_resume() later runs
hid_driver_reset_resume() -> asus_reset_resume(), nothing calls
led_classdev_resume(), leaving LED_SUSPENDED set so
led_set_brightness_nosleep() and led_set_brightness_sync() silently drop
all future trigger and sysfs updates.

Additionally, if i2c_hid_core_resume() fails to power the device back on
during system resume and skips hid_driver_reset_resume(),
LED_CORE_SUSPENDRESUME still runs led_resume() and attempts an I2C
SET_REPORT on the unpowered device.

Dropping LED_CORE_SUSPENDRESUME, calling led_classdev_suspend()
unconditionally in asus_suspend() without inspecting LED_SUSPENDED, and
pairing it with led_classdev_resume() in asus_resume() and
asus_reset_resume() would keep suspend and resume symmetric.

[ ... ]

> +static int __maybe_unused asus_suspend(struct hid_device *hdev,
> +				       pm_message_t message)
> +{
> +	struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +
> +	if (drvdata->rfkill_led &&
> +	    !(drvdata->rfkill_led->cdev.flags & LED_SUSPENDED))
> +		led_classdev_suspend(&drvdata->rfkill_led->cdev);
> +
> +	return 0;
> +}

[Severity: Medium]
Does calling led_classdev_suspend() here race with live LED updates during
parent i2c-hid removal?

During i2c_hid_core_remove(), i2c_hid_core_suspend() invokes
asus_suspend() and sends I2C_HID_PWR_SLEEP before hid_destroy_device()
unregisters the LED, while userspace, triggers, and blink timers are still
active.  Because led_classdev_suspend() sets LED_SUSPENDED without
synchronization against led_set_brightness_nosleep(), a concurrent update
can slip past flush_work():

CPU0                                 CPU1
i2c_hid_core_remove()
  i2c_hid_core_suspend()             led_set_brightness_nosleep()
    hid_driver_suspend()               if (flags & LED_SUSPENDED) // false
      asus_suspend()
        led_classdev_suspend()
          flags |=3D LED_SUSPENDED
          flush_work(...)
    i2c_hid_set_power(...SLEEP)
    i2c_hid_core_power_down()
                                       led_set_brightness_nopm()
                                         queue_work(set_brightness_work)
                                     set_brightness_delayed()
                                       asus_rfkill_led_set() <-- post-sleep

Two other paths also bypass the post-sleep guard: led_classdev_suspend()
performs an unlocked non-atomic read-modify-write on led_cdev->flags that
races with __led_trigger_set() clearing LED_INIT_DEFAULT_TRIGGER and can
lose LED_SUSPENDED, and it does not stop software blinking so
led_set_brightness() queues set_brightness_work without checking
LED_SUSPENDED when LED_BLINK_SW is active.

Finally, when CONFIG_PM is disabled, hid_driver_suspend() is a no-op stub
and pm_ptr(asus_suspend) resolves to NULL, while i2c_hid_core_remove()
still calls i2c_hid_core_suspend() before hid_destroy_device(), so
devm_led_classdev_unregister() still issues a SET_REPORT after
I2C_HID_PWR_SLEEP.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212030549.6290=
7-1-abu378072@gmail.com?part=3D1
