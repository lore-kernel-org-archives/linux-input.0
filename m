Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795952;
	b=la5hdBQFEn599kWxQBOEeoz33ggfBh+kdG0gVmDkEfpAIfT6vYxHedxZDGivICQPKu8T
	 ktrogdXnlWCOX/ZzZurAbiqH9Jt/7b4eEttTE0oB8kbuEt5wblwZ5uBVelc37+PVu3E4A
	 Q9VLkEwYbHv73TWdxatJ9Vo+c1rcnbWCq0GINQ4bRw2IJJa6ccYnZl5PKwuSC0e+W0aU8
	 x6L/X5h7YcChPxS7aGbmfpUP/RYXxySwboBzYHBaP5smbrYwG8zucT42AgagaIWjoHAjX
	 GlNkoGciCYR/P1coFQBTYa7Vr5C6AhlUGVpPrMS4RE89ww+UopWZFE/Kh4FMYGxx9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CLXVVpR68fbZf/t3DEfLpBT3YjpeLRAQOw0Mss/3fo0=;
	b=c6yXjoIhDi8QZ9BwMCoqf+JQzJayFveCoVXmQpUfl7Zy+idXY53FnTA6A/ZOG6Zr9xpD
	 whEtX8YggsBYAFacNgluKWgaCr0MPEJGjSKPj7dW+e4cWXN/SMaBhtjyKkzm6bjy/Q3UL
	 thqLQTVh93zE9ousjnh401Z5fUMPSqObj+6a7XWhBTd8ZAyd1kWQ6BC85LDGxqLG1O9/A
	 Ods02UvesdCLBebaWDhyrRbmtV0iORnaV8Way7UXeX/X6JTqfua3SyLfToubrVTMhssYw
	 N8GJtffozQMnTFVPmjUOmUyS1PyrXt12XiqmZ1f2yDbQSB9hULMYWoH8m8pbO2w4ZcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohuEPz1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E83606A31F;
	Fri,  1 Jan 2027 09:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ohuEPz1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 094D51F000C4;
	Fri,  1 Jan 2027 09:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795952;
	bh=CLXVVpR68fbZf/t3DEfLpBT3YjpeLRAQOw0Mss/3fo0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ohuEPz1MPBCZCJBuiuWma7Egws2M4fT69OGhZiavcTuvBtDPNsbDLP/LPbk56b6Qx
	 NjoMOPPsxjVctyWo+1mr7HcCgD65XrhTYeil78v+qsbbN1LmiQWXntlYZt8kbxUcyx
	 BL76G1zQR0fSf3cnb5iLkEgBL9O8PcighB0o7BFjjK8d2lZsnEXu/SGebxDq3eDYwd
	 3jDKh1a2jeLQPfKFGwTxtUa+YZaWio/4w6LhhjDrSeZ5fKGd+P/8zMqFlThkmlByou
	 H5exwJHuGsUytkHghi8XDcmSiIeo8gILvQ5uBDZ/Xwi83662V/ewtqEl8e4Gq8fuGf
	 t3RJuznPUtBzw==
Message-ID: <sashiko-outbox-294634@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/8] HID: hid-lenovo-go-s: Retry the device query
 when setup fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101084032.2345285-8-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
 <20270101084032.2345285-8-derekjohn.clark@gmail.com>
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
Date: Fri, 01 Jan 2027 09:32:31 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: hid-lenovo-go-s: mixed system_wq breaks cfg_setup()
  non-reentrancy
- [Medium] HID: hid-lenovo-go-s: suspend during 5th retry drops setup on
  resume
- [Medium] HID: hid-lenovo-go-s: runtime resume resets setup_retries
  mid-flight
- [Medium] HID: hid-lenovo-go-s: missing suspending guard in
  hid_gos_cfg_reset_resume()
- [Medium] HID: hid-lenovo-go-s: TOCTOU queueing gos_cfg_setup outside
  cfg_mutex
- [Medium] HID: hid-lenovo-go-s: cfg_setup() exhausts retries on -EACCES
  during suspend
--

commit 732125edd31cafd8f348fdefcf2e3ba0532164f8
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Retry the device query when setup fails

This commit moves the initial MCU queries from cfg_setup() into
cfg_query_device() and re-queues gos_cfg_setup with an increasing delay up
to GO_S_MAX_SETUP_RETRIES times when a query fails, tracking retry counts
and a session generation across suspend, resume, and reset-resume.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index 9798960487c70..ecfec0aff40cc 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c

[ ... ]

> @@ -1602,9 +1599,53 @@ static void cfg_setup(struct work_struct *work)

[ ... ]

> +	ret =3D cfg_query_device(drvdata);
> +	if (ret) {
> +		unsigned long delay;
> +		bool requeue;
> +
> +		/* The MCU may answer late right after enumeration. */
> +		scoped_guard(mutex, &drvdata->cfg_mutex) {
> +			requeue =3D drvdata->setup_gen =3D=3D gen &&
> +				  drvdata->setup_retries < GO_S_MAX_SETUP_RETRIES &&
> +				  !drvdata->suspended;
> +			if (requeue) {
> +				drvdata->setup_retries++;
> +				delay =3D msecs_to_jiffies(75 * drvdata->setup_retries);
> +				schedule_delayed_work(&drvdata->gos_cfg_setup, delay);
> +			} else if (drvdata->setup_gen =3D=3D gen && !drvdata->suspended) {
> +				dev_err(&drvdata->hdev->dev,
> +					"Giving up on device setup after %d retries\n",
> +					drvdata->setup_retries);
> +			}
> +		}

[Severity: Medium]
Can a non-reset suspend during the 5th retry silently drop setup on resume?

When the 4th retry fails, drvdata->setup_retries is incremented to
GO_S_MAX_SETUP_RETRIES (5) while scheduling the 5th retry.  If system
suspend runs hid_gos_cfg_suspend() before that 5th retry completes, it sets
drvdata->suspended and cancels or aborts the work while setup_retries stays
at 5.

On resume without a USB reset, hid_gos_cfg_resume() checks
drvdata->setup_retries < GO_S_MAX_SETUP_RETRIES (5 < 5) and skips
re-arming gos_cfg_setup.  The gamepad configuration attributes and RGB LED
then stay unregistered until a USB reset or reconnect, without logging a
give-up error.  Tracking give-up separately from the retry count (or
incrementing past GO_S_MAX_SETUP_RETRIES on give-up) would avoid overloading
the value 5.

[Severity: Medium]
Can cfg_setup() exhaust GO_S_MAX_SETUP_RETRIES on -EACCES during system
suspend without contacting the MCU?

Because hid_gos_suspend() returns early when PMSG_IS_AUTO(msg) is true, USB
runtime autosuspend leaves drvdata->suspended false and gos_cfg_setup armed.
If system suspend then runs while the USB device is already in
USB_STATE_SUSPENDED, usb_suspend_both() skips usb_suspend_interface() and
hid_gos_cfg_suspend(), while runtime PM on intf->dev is disabled.

When gos_cfg_setup fires in that state, mcu_property_out() ->
hid_hw_power(PM_HINT_FULLON) -> usb_autopm_get_interface() -> rpm_resume()
returns -EACCES.  Since drvdata->suspended is still false, cfg_setup()
charges each -EACCES against drvdata->setup_retries until it hits 5 and
gives up, so hid_gos_cfg_resume() later refuses to re-arm setup and the
attributes and RGB LED stay missing until a USB reset or rebind.

[ ... ]

> @@ -1743,9 +1785,13 @@ static int hid_gos_cfg_resume(struct hid_device *h=
dev)
>  		if (drvdata->suspending)
>  			return 0;
>  		drvdata->suspended =3D false;
> +		rearm =3D drvdata->setup_retries < GO_S_MAX_SETUP_RETRIES &&
> +			!cfg_registered(drvdata);
> +		if (rearm)
> +			drvdata->setup_retries =3D 0;
>  	}

[Severity: Medium]
Can a USB runtime resume reset drvdata->setup_retries mid-flight while
cfg_setup() is running?

Because hid_gos_suspend() returns early on runtime autosuspend,
drvdata->suspended and drvdata->suspending remain false while gos_cfg_setup
waits in its retry backoff.  When a retry runs after autosuspend,
cfg_setup() -> cfg_query_device() -> mcu_property_out() ->
hid_hw_power(hdev, PM_HINT_FULLON) synchronously triggers runtime resume
into hid_gos_cfg_resume(), which clears drvdata->setup_retries without
incrementing drvdata->setup_gen and queues gos_cfg_setup with a 2 ms delay.

When cfg_query_device() fails, cfg_setup() sees setup_gen unchanged and
setup_retries =3D=3D 0, increments it back to 1, and its 75 ms
schedule_delayed_work() is a no-op because the 2 ms work is already pending.
This defeats GO_S_MAX_SETUP_RETRIES and collapses the 75-375 ms backoff to
2 ms on an unresponsive MCU, and even on success the queued 2 ms work runs
cfg_setup() a second time redundantly.

> =20
> -	if (cfg_registered(drvdata))
> +	if (!rearm)
>  		return 0;
> =20
>  	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2=
));

[Severity: High]
Does queueing gos_cfg_setup on system_wq here while cfg_setup() uses
schedule_delayed_work() (system_percpu_wq) break non-reentrancy?

system_wq (which is also deprecated and triggers pr_warn_once()) and
system_percpu_wq are distinct workqueues, so __queue_work() does not enforce
cross-CPU non-reentrancy across them:

CPU0 (system_percpu_wq)           CPU1 (system_wq)
cfg_setup()
  cfg_query_device()
    hid_hw_power(PM_HINT_FULLON)
      hid_gos_cfg_resume()
        mod_delayed_work(system_wq, ...)
  ...                             cfg_setup()
  devm_led_classdev_multicolor_register(...)
                                  devm_led_classdev_multicolor_register(...)
                                    <-- double LED register / list corrupti=
on

Two concurrent cfg_setup() workers can double-register drvdata->led_mc,
re-initializing the live led_cdev->led_access mutex, leaking the first LED
device, and double-adding led_cdev->node into leds_list.  In addition,
disable_delayed_work_sync() in hid_gos_cfg_remove() only flushes the single
worker pool returned by get_work_pool(), so device removal can free drvdata
while the other worker is still running (use-after-free).  Using
system_percpu_wq consistently in mod_delayed_work() avoids mixing queues.

[Severity: Medium]
Can hid_gos_cfg_resume() (and hid_gos_cfg_reset_resume()) queue
drvdata->gos_cfg_setup after hid_gos_cfg_suspend() has finished draining it?

Both resume handlers drop drvdata->cfg_mutex before calling
mod_delayed_work() or schedule_delayed_work(), and USB runtime autoresume
runs usb_resume_both() without the USB device lock:

CPU0                              CPU1
hid_gos_cfg_resume()
  lock(&drvdata->cfg_mutex)
  drvdata->suspended =3D false
  rearm =3D true
  unlock(&drvdata->cfg_mutex)
                                  hid_gos_cfg_suspend()
                                    lock(&drvdata->cfg_mutex)
                                    drvdata->suspending =3D true
                                    drvdata->suspended =3D true
                                    unlock(&drvdata->cfg_mutex)
                                    cancel_delayed_work_sync(&gos_cfg_setup)
                                    drvdata->suspending =3D false
  mod_delayed_work(..., &gos_cfg_setup, ...)
    <-- armed after suspend drain

This leaves gos_cfg_setup armed during system suspend.  Queueing
gos_cfg_setup inside scoped_guard(mutex, &drvdata->cfg_mutex), as
cfg_setup() already does, closes the window.

[ ... ]

> @@ -1761,8 +1807,11 @@ static int hid_gos_cfg_reset_resume(struct hid_dev=
ice *hdev)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> -	scoped_guard(mutex, &drvdata->cfg_mutex)
> +	scoped_guard(mutex, &drvdata->cfg_mutex) {
>  		drvdata->suspended =3D false;
> +		drvdata->setup_retries =3D 0;
> +		drvdata->setup_gen++;
> +	}
> =20
>  	if (!cfg_registered(drvdata)) {
>  		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));

[Severity: Medium]
Should hid_gos_cfg_reset_resume() check drvdata->suspending under cfg_mutex,
matching hid_gos_cfg_resume()?

If an unlocked USB runtime autoresume with udev->reset_resume set races with
hid_gos_cfg_suspend() draining gos_cfg_setup, hid_gos_cfg_reset_resume()
unconditionally clears drvdata->suspended, resets setup_retries, increments
setup_gen, and queues gos_cfg_setup (or sends MCU commands), reopening the
suspend gate during system suspend.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101084032.2345=
285-1-derekjohn.clark@gmail.com?part=3D7
