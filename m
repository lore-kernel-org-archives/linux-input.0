Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862798;
	b=2QjJXr4i4tQ+De02zIay2RbRGpJNejKdoEVVSNLMhHnO628eD0vTvpsql1Csn+4d1BjF
	 CTY0mfjDNAK1tnG86I5O+v8xIqvvoJ3igm7CLXhmV+40PJrXqHGSv/Q+3s9EVdlSZpYiW
	 ieCLwBgGkcZWH7aGFENgSrWpfEbZTUzesZdd7AhNfk1PXqdEs6nXhbe9oJ1s+nFuY7uyr
	 kid90xhNmlGAuuk/S9kGINVWe7edvoDet0oXjZx2bHiXD/f0yHNXQ0soSt2sSXi8Yy5eH
	 Ph5/4EodlY3N4btLoB8bm2m95JQjlT4do2yt5/k5fP+3W5z4gBu1QMBaoAQAfqE/WSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VGXwpyDx7gW9zRY2oQkoml39YTy8axwEe0Mi0eZlT5Y=;
	b=h6m0cWgzBulsGGDsPSLHG+W8JUc5B2AVJw4S9Ur42D3//K0IdEurS+NAXdpwHViBLoLj
	 IIC6grv8BSyAfmJyTC+CEReFkFZW2f8fFOReMlQf8Vf3y8ZF9gbLmBHDlSBTCtkDQ3DCg
	 If9Ib9LwPPwTs+ffabxFSNOVWk0dzIuI4D7oYUMcfzmX/vD7MSO1YsUcoFvKzShie1udg
	 krT4XLLYkX1TMcKuY1mmEP65oyVq6ul6rltYwYawUsDjEw2RxJZRCj5ITz1wcJpl/YSuy
	 8HNuFPw+MFI+KB8PqlCxjG91gVaVwoNGlkBSNmqG1aK9q4CDxy/dvvrHy+tV58SXO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTU+6KEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51370606A325;
	Thu, 10 Dec 2026 00:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTU+6KEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC14F1F00A04;
	Thu, 10 Dec 2026 00:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796862797;
	bh=VGXwpyDx7gW9zRY2oQkoml39YTy8axwEe0Mi0eZlT5Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XTU+6KEY1OquPBn7wbKyPaUnDGCyE3HDkUXq5Jg05cKkxohEkmM8BLi6KS/wU7pTb
	 JSFFOmC/pjfLLwhTzCFl7XgkPjvsOtirLKdgQjFKzHFpB7GduI6zKNHL7gSQP2UYKR
	 LBzROy64h/FbTVuDH8IDjQ25H0CTNoqOgsnXx+17EtXcaWybq8mGSDsZaYIjnbSdyU
	 AtdqSMf4QwcNgi6Hf7yyS00Vfqf2afWBEip8tCCWZhKSukSJ6CwdQPAGJGmi46Hmc/
	 LFokbfdwhZ1oj2FWIZJLtyO7s+ItcMIXEImSgLQBmA/585tI6yjCaAFJb3RNKzfE88
	 Q3mNW26JZX2JQ==
Message-ID: <sashiko-outbox-259926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/9] HID: hid-msi: Drain in-flight MCU traffic before
 suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <a2050dfbed8600e51bb80fef282d4546ee383046.1796595081.git.derekjohn.clark@gmail.com>
References: <cover.1796595081.git.derekjohn.clark@gmail.com>
 <a2050dfbed8600e51bb80fef282d4546ee383046.1796595081.git.derekjohn.clark@gmail.com>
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
Date: Thu, 10 Dec 2026 00:33:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: hid-msi: claw_suspend() races with cfg_resume_fn() on
  suspended gate
- [Medium] HID: hid-msi: UAF in claw_remove() cancelling rgb_queue
  before LED unregister
- [Medium] HID: hid-msi: cfg_resume_fn() clears suspended gate before
  reset resync
- [Low] HID: hid-msi: cfg_setup_fn() treats suspend -EBUSY as MCU resync
  failure
--

commit 5c3a08206d7cf8942554390e9f1d925231adf51c
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Drain in-flight MCU traffic before suspend

This commit gates MCU commands on a suspended flag across suspend and
resume, changes reply timeouts to return -ETIMEDOUT, and waits for any
outstanding orphan ACK before suspending.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index ecfb179e05f4d..7490d8f4f192f 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -1884,6 +1902,10 @@ static void cfg_resume_fn(struct work_struct *work)
>  	struct claw_drvdata *drvdata =3D container_of(dwork, struct claw_drvdat=
a, cfg_resume);
>  	bool gp_registered, rgb_registered, resync;
> =20
> +	scoped_guard(mutex, &drvdata->rom_mutex)
> +		scoped_guard(mutex, &drvdata->cfg_mutex)
> +			drvdata->suspended =3D false;
> +
>  	/* Pairs with smp_store_release from claw_resume in process context */
>  	resync =3D smp_load_acquire(&drvdata->resync);

[Severity: Medium]
Can clearing drvdata->suspended here allow stale RGB state to overwrite
the MCU profile before a post-reset resync finishes?

On a reset-resume, claw_resume() sets drvdata->resync and schedules
cfg_resume_fn() 500 ms later.  cfg_resume_fn() clears drvdata->suspended
but defers cfg_setup_fn() by another 500 ms.  Unlike claw_switch_mode(),
claw_write_rgb_state() only checks drvdata->suspended and not
drvdata->resync.

An RGB sysfs write during that 500 ms window schedules rgb_queue and
pushes stale pre-reset RGB state (for example all-zero frames when
drvdata->rgb_enabled was false) onto the MCU before cfg_setup_fn() runs
claw_read_rgb_config() and restores drvdata->rgb_enabled.

[ ... ]

> @@ -2131,14 +2153,39 @@ static int msi_reset_resume(struct hid_device *hd=
ev)
>  static int claw_suspend(struct hid_device *hdev)
>  {
>  	struct claw_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	bool orphaned;
> =20
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> +	/* Close the gate before the cancels. claw_write_rgb_state() holds
> +	 * rom_mutex, so the locks must be dropped before the cancels.
> +	 */
> +	{
> +		guard(mutex)(&drvdata->rom_mutex);
> +		guard(mutex)(&drvdata->cfg_mutex);
> +		drvdata->suspended =3D true;
> +	}
> +
>  	cancel_delayed_work_sync(&drvdata->cfg_resume);

[Severity: Medium]
Can an in-flight cfg_resume_fn() reopen drvdata->suspended after this
block drops rom_mutex and cfg_mutex?

CPU0 (claw_suspend)             CPU1 (cfg_resume_fn)
lock(rom_mutex, cfg_mutex)
drvdata->suspended =3D true
unlock(cfg_mutex, rom_mutex)
                                lock(rom_mutex, cfg_mutex)
                                drvdata->suspended =3D false  <-- reopens g=
ate
                                unlock(cfg_mutex, rom_mutex)
cancel_delayed_work_sync(
  &drvdata->cfg_resume)

claw_suspend() never sets drvdata->suspended =3D true again after
re-acquiring the mutexes, so it returns 0 with the gate open across
suspend and the next 500 ms post-resume settle window.  Sysfs accesses
then send HID output reports to a suspending or unready MCU.

Cancelling cfg_resume before taking the mutexes and setting
drvdata->suspended =3D true avoids this race, since cfg_resume is only
scheduled from claw_resume() and sends no MCU traffic.

>  	cancel_delayed_work_sync(&drvdata->cfg_setup);

[Severity: Low]
Can closing drvdata->suspended before cancelling cfg_setup cause an
in-flight cfg_setup_fn() to treat -EBUSY as an MCU resync failure?

When claw_hw_output_report() returns -EBUSY here, cfg_setup_fn() logs
dev_err() messages and consumes a retry in drvdata->resync_attempts, or
clears drvdata->resync on the final attempt so a non-reset resume skips
the interrupted resync.

>  	cancel_delayed_work_sync(&drvdata->rgb_queue);

[Severity: Medium]
In a related path in claw_remove() from commit "HID: hid-msi: Keep RGB
state in driver memory", can cancelling drvdata->rgb_queue before
led_classdev_multicolor_unregister() cause a use-after-free?

claw_led_brightness_set() drops registration_lock after checking
drvdata->rgb_registered and before calling mod_delayed_work() on
drvdata->rgb_queue, while LED sysfs attributes and triggers stay active
until led_classdev_multicolor_unregister() runs:

CPU0 (claw_remove)              CPU1 (claw_led_brightness_set)
                                lock(registration_lock)
                                rgb_registered =3D=3D true
                                unlock(registration_lock)
rgb_registered =3D false
cancel_delayed_work_sync(
  &drvdata->rgb_queue)
                                mod_delayed_work(..., &drvdata->rgb_queue)
led_classdev_multicolor_unregister()
... devres frees drvdata
                                claw_rgb_queue_fn()  <-- use-after-free

Calling disable_delayed_work_sync(&drvdata->rgb_queue) or cancelling
rgb_queue after led_classdev_multicolor_unregister() prevents re-arming.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796595081.gi=
t.derekjohn.clark@gmail.com?part=3D6
