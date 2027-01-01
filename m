Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796124;
	b=WD44KDQ68+VSTJmOvukUWhaVV2KRJX2iRAKLMoyEqBxWH7ztAQ3xTnk0TcGRRBs+/OsX
	 iGpNTfHV7Ueb9H9sRg5R0oGzzr8oHTU+j0P4RBzmgtLqKNIQKrZWysMtpW1UWApZMhnl5
	 Zbx3Bfkp0bFH2jn4p1VDPc8jM56Ab21Wdvac4/+8unO+SNY1YMwyN372Unfp48UsqLgBJ
	 ESsGDysCkf8j060HG80P9NojT2yW155wUJ6Gik4e55v2oGL1dBlIPDAyAbLqjWhoYCrHz
	 QVBrOkSU8yrPQ7bKqiIA1exA4Pdyu+cM6qYP1tYGGh8Nwd9rTLBKnfDzktxe4MrUHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=obQc+HKbNrupviyDSw507sqMCsR7+p+pYw6I+jQ/6ME=;
	b=NZqARKQO9q2ta9K9Abtr1k3FMsC4u5hMAImBOo7ZZvZWzl89VprJqqk2hVCO4OMS4TMF
	 0Kofys68Wujm8H4fY5/MXRU8jjZ45uNIM1GsaBQbTG0pIFtj5DXTyYxBABNIjgpzdQgr1
	 Kk5l0/gEyb3ztP37c2OZkst0ZiT3JS6RG+ci+8DKxgymLATwp6gBbdCI++NbWfQLsDpgB
	 J3VDBWP7cOi3B7viz2afT4wavaAHisGJc+IoDXkWmHPiBzSJuPUPQIwHPIs2KA0/B7Cb0
	 +n3rN/N8lpeVSrE43dZ67qhyaZvivb8QGSU+YDZWMzXLZliUx8+B5nWMygVhVp1zcgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLpmj+XE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44745606A31F;
	Fri,  1 Jan 2027 09:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SLpmj+XE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B93881F000C4;
	Fri,  1 Jan 2027 09:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798796123;
	bh=obQc+HKbNrupviyDSw507sqMCsR7+p+pYw6I+jQ/6ME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SLpmj+XEkGAdj8OhZQl1tLxa/tFYGDRd8IkDq+YEkhMg9y99ELtxbUadoPNSvxEEi
	 VEVuauSSgmWLT7TcrBfV9p7Gj6tEuKo17zTJQyjMEKIDStbmryG0QAj4Y5BlpFGIQl
	 3BrR67DvIxV0WzwyipiQdoKTHXsYHCxS9VUbdKwzMnBt929TTOY1HGyEbqkNf2KDdJ
	 LHGUESDcT7cJMfwaDNrvzIYhBFh5hBWcuy/ybe0mZeYG2khhtY3bcod3hENxAgbo8+
	 mTwKqc2CkRfXqlym1c/NjL6bsQRGvKhPEz5PV9iZnD9eoUBDC2Ofg8VtaRv5wdOoS1
	 /ZJVpN1aMgHxA==
Message-ID: <sashiko-outbox-294636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/8] HID: hid-lenovo-go-s: Fix the OS mode restore
 after a device reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101084032.2345285-9-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
 <20270101084032.2345285-9-derekjohn.clark@gmail.com>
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
Date: Fri, 01 Jan 2027 09:35:23 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] HID: hid-lenovo-go-s: ignored OS mode restore error clobbers
  cached os_mode
- [Medium] HID: hid-lenovo-go-s: os_mode sysfs read clobbers cache
  before reset restore
- [Medium] HID: hid-lenovo-go-s: stale cfg_query_device() pass clobbers
  cached os_mode
- [Medium] HID: hid-lenovo-go-s: unlocked mode_restore clear races with
  resume callbacks
- [Medium] HID: hid-lenovo-go-s: hid_gos_cfg_reset_resume() misses
  suspending guard
- [Low] HID: hid-lenovo-go-s: commit message confuses gamepad mode with
  OS mode
- [Low] HID: hid-lenovo-go-s: Fixes tag cites initial driver instead of
  3524900cc571
--

commit ea1a3658da736be978602b587cd46e9710aae1c8
Author: Derek J. Clark <derekjohn.clark@gmail.com>

> HID: hid-lenovo-go-s: Fix the OS mode restore after a device reset
>
> A device reset while suspended leaves the xinput mode cached while the
> MCU defaults back to dinput, so the pad arrives out of sync with its
> attributes. Reset-resume arms a mode restore and the worker writes the
> cached mode back before the MCU queries run, serialised against a
> concurrent store. The OS mode query at the end of setup refreshes the
> cache from the device, so a mode the MCU does not accept shows up on
> the attributes on the next pass instead of staying hidden.

[Severity: Low]
Should the first sentence refer to linux and windows rather than xinput
and dinput?  xinput and dinput are FEATURE_GAMEPAD_MODE values, whereas
this patch only caches and restores FEATURE_OS_MODE (windows/linux).

> Fixes: a23f3497bf20 ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series=
 HID Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>

[Severity: Low]
Commit a23f3497bf20 ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series
HID Driver") did not have FEATURE_OS_MODE or hid_gos_cfg_reset_resume().
Should this cite:

  Fixes: 3524900cc571 ("HID: hid-lenovo-go-s: restore OS_TYPE after resume =
from s2idle")

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index ecfec0aff40cc..0a37a349da3b2 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c

[ ... ]

> @@ -723,7 +742,7 @@ static ssize_t gamepad_property_show(struct device *d=
ev,
>  		count =3D sysfs_emit(buf, "%s\n", feature_enabled_text[i]);
>  		break;
>  	case FEATURE_OS_MODE:
> -		i =3D drvdata->os_mode;
> +		i =3D READ_ONCE(drvdata->os_mode);
>  		if (i >=3D ARRAY_SIZE(os_type_text))
>  			return -EINVAL;
>  		count =3D sysfs_emit(buf, "%s\n", os_type_text[i]);

[Severity: Medium]
Can reading the world-readable os_mode sysfs attribute clobber
drvdata->os_mode before gos_cfg_setup restores it?

gamepad_property_show() queries GET_GAMEPAD_CFG without taking
os_mode_mutex or checking mode_restore.  On a runtime-suspended device
needing reset-resume, hid_hw_power(hdev, PM_HINT_FULLON) runs
hid_gos_cfg_reset_resume(), arming mode_restore and deferring the worker.

mcu_property_out() then immediately queries the unrestored MCU, so
hid_gos_gamepad_cfg_event() overwrites drvdata->os_mode with the
post-reset default (windows).  When gos_cfg_setup runs next, it writes
that default back to the MCU, losing the configured OS mode.

> @@ -1557,8 +1576,30 @@ static struct mc_subled gos_rgb_subled_info[] =3D {
> =20
>  static int cfg_query_device(struct gos_cfg_drvdata *drvdata)
>  {
> +	bool restore;
> +	u8 os_mode;
>  	int ret;
> =20
> +	/* Write the cached os_mode. Query during setup call will return
> +	 * actual state after.
> +	 */
> +	scoped_guard(mutex, &drvdata->os_mode_mutex) {
> +		scoped_guard(mutex, &drvdata->cfg_mutex) {
> +			restore =3D drvdata->mode_restore;
> +			os_mode =3D READ_ONCE(drvdata->os_mode);
> +		}
> +
> +		if (restore) {
> +			ret =3D mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
> +					       FEATURE_OS_MODE, &os_mode, 1);
> +			if (ret)
> +				dev_warn(&drvdata->hdev->dev,
> +					 "Failed to restore OS mode %d\n", os_mode);

[Severity: Medium]
Can swallowing a SET_GAMEPAD_CFG error here overwrite the cached
drvdata->os_mode and prevent a retry?

If the resetting MCU is not ready within the 5 ms timeout,
mcu_property_out() returns -ETIMEDOUT and sets orphan_ack_pending.
Falling through into GET_MCU_ID waits up to 25 ms to drain the orphan
ack, giving the MCU time to come ready.

GET_GAMEPAD_CFG(FEATURE_OS_MODE) then succeeds with the post-reset
default, overwriting drvdata->os_mode, and cfg_query_device() returns 0
without retrying.  drvdata->mode_restore also stays true, so later normal
resumes needlessly re-arm gos_cfg_setup with the overwritten default.

> +			else
> +				drvdata->mode_restore =3D false;
> +		}
> +	}

[Severity: Medium]
Does clearing drvdata->mode_restore without cfg_mutex race with
hid_gos_cfg_resume() and hid_gos_cfg_reset_resume()?

hid_gos_suspend() returns early on PMSG_IS_AUTO(msg) without cancelling
gos_cfg_setup, and mcu_property_out() drops PM_HINT_FULLON and releases
cfg_mutex before returning.  A runtime reset-resume can therefore run
concurrently under cfg_mutex alone:

CPU0 (kworker)                    CPU1 (runtime reset-resume)
cfg_query_device()
  lock(&os_mode_mutex)
  lock(&cfg_mutex)
  restore =3D mode_restore
  unlock(&cfg_mutex)
  mcu_property_out(...)
                                  hid_gos_cfg_reset_resume()
                                    lock(&cfg_mutex)
                                    setup_gen++
                                    mode_restore =3D true
                                    unlock(&cfg_mutex)
                                    mod_delayed_work(..., gos_cfg_setup)
  mode_restore =3D false            <-- data race, clears new restore

The queued post-reset pass then sees mode_restore =3D=3D false and skips
restoring the OS mode.  Snapshotting setup_gen under cfg_mutex and only
clearing mode_restore under cfg_mutex when setup_gen still matches would
close this race.

[ ... ]

> @@ -1602,6 +1643,9 @@ static int cfg_query_device(struct gos_cfg_drvdata =
*drvdata)
>  		return ret;
>  	}
> =20
> +	scoped_guard(mutex, &drvdata->cfg_mutex)
> +		WRITE_ONCE(drvdata->os_mode_valid, true);
> +
>  	return 0;
>  }

[Severity: Medium]
Can a stale cfg_query_device() pass clobber drvdata->os_mode if a runtime
reset-resume occurs mid-flight?

Because hid_gos_suspend() skips cancelling gos_cfg_setup on
PMSG_IS_AUTO(msg) and mcu_property_out() drops PM_HINT_FULLON after each
command, a runtime reset-resume can run between the restore block and the
GET_GAMEPAD_CFG(FEATURE_OS_MODE) call just above.

cfg_query_device() does not check drvdata->setup_gen or mode_restore
before that query, so the stale pass reads the post-reset default into
drvdata->os_mode.  The newly queued gos_cfg_setup pass then writes that
default back to the MCU instead of the saved OS mode.

[ ... ]

> @@ -1801,8 +1846,6 @@ static int hid_gos_cfg_resume(struct hid_device *hd=
ev)
>  static int hid_gos_cfg_reset_resume(struct hid_device *hdev)
>  {
>  	struct gos_cfg_drvdata *drvdata =3D hid_get_drvdata(hdev);
> -	u8 os_mode;
> -	int ret;
> =20
>  	if (!drvdata)
>  		return -ENODEV;
> @@ -1811,29 +1854,12 @@ static int hid_gos_cfg_reset_resume(struct hid_de=
vice *hdev)
>  		drvdata->suspended =3D false;
>  		drvdata->setup_retries =3D 0;
>  		drvdata->setup_gen++;
> +		/* Only a value from a store or a GET reply is worth restoring */
> +		if (READ_ONCE(drvdata->os_mode_valid))
> +			drvdata->mode_restore =3D true;
>  	}
> =20
> -	if (!cfg_registered(drvdata)) {
> -		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
> -		return 0;
> -	}
> -
> -	os_mode =3D drvdata->os_mode;
> -
> -	ret =3D mcu_property_out(drvdata->hdev, SET_GAMEPAD_CFG,
> -			       FEATURE_OS_MODE, &os_mode, 1);
> -	if (ret < 0)
> -		return ret;
> -
> -	ret =3D mcu_property_out(drvdata->hdev, GET_GAMEPAD_CFG,
> -			       FEATURE_OS_MODE, NULL, 0);
> -	if (ret < 0)
> -		return ret;
> -
> -	if (drvdata->os_mode !=3D os_mode)
> -		return -ENODEV;
> -
> -	kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);
> +	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2=
));
>  	return 0;
>  }

[Severity: Medium]
Is hid_gos_cfg_reset_resume() missing the drvdata->suspending guard from
hid_gos_cfg_resume()?

A runtime reset-resume can still run concurrently with system suspend
after pm_runtime_barrier(), while hid_gos_cfg_suspend() is draining
gos_cfg_setup:

CPU0 (system suspend)             CPU1 (runtime reset-resume)
hid_gos_cfg_suspend()
  lock(&cfg_mutex)
  suspending =3D true
  suspended =3D true
  unlock(&cfg_mutex)
  cancel_delayed_work_sync(...)
                                  hid_gos_cfg_reset_resume()
                                    lock(&cfg_mutex)
                                    suspended =3D false  <-- reopens gate
                                    unlock(&cfg_mutex)
                                    mod_delayed_work(..., gos_cfg_setup)
  lock(&cfg_mutex)
  suspending =3D false
  unlock(&cfg_mutex)

Because hid_gos_cfg_suspend() does not re-set drvdata->suspended after
the drain, the device enters system suspend with drvdata->suspended
false and gos_cfg_setup re-armed.  When drvdata->suspending is true,
arming mode_restore while leaving suspended true and skipping
mod_delayed_work() would preserve the suspend gate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101084032.2345=
285-1-derekjohn.clark@gmail.com?part=3D8
