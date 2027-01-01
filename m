Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795751;
	b=bS4Fla75yu1q+PA9dMmq/4w1BBB3rizWqZ5tPQ0iHEvybH5ywFxAbJmRyjqD/GWme7aV
	 XkwvhdjSJbueCw3FY4DSKW3hnKWGgBqp7FBMC4y805QMBsNd8SsfxramN4KiZMH5iyrBA
	 +2tFXrlYpckVvDSWjscRHx5WkW5EqboyW7IWfpvoPFh5fsy0nnDfYkNKoZYNp/ldDrTF3
	 uodH0168ArPRiN1SaZpNwwmvdAHEqwmJhQxYox9ofWlHGzXP0X/knqI5ndywTpABNXoxj
	 GjbBEQpg8dWlbUYYsiqFLETcWIp9YgX1oF+20w6XMUMMHm43pmaHWB/4r0ZUebgA3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mQZS1oD9J4AuiVaIbeM0+2LaJ9JIDsj5BIZcIxK8LeE=;
	b=t69NbG8FGJaTRnGUboPzjcYNdzX/Uhlv3+Mc+3mmh/lHdZNBHu+XTwolfCUeVTu062ev
	 BJoXx9cTh8q7maZ4sEKH7MvcfCNjO06bk/HnboVYJLZ3oSIPNv06wL3J5XKSziFS/p/jt
	 jFBsq8HUOY4IMH1FYONMxBMWVBCZ1d53Hc4IKOvKK3kgvvgochWPP0iuXganrKjddshIz
	 hccX6J2Nr81FROIa9Mh0qFhwpC2YU9M1uAIQ0lLLC4hvpvjxxSvobq8RLNrQS97ChF+lU
	 k7urJHDKvqWlAXmLpBenTccgAkgsmZ41QQw1JsEeBpqnaxDaRk97CrM71NbW32UBLBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW0S2+KQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF89606A31F;
	Fri,  1 Jan 2027 09:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW0S2+KQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77CB1F000CA;
	Fri,  1 Jan 2027 09:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795751;
	bh=mQZS1oD9J4AuiVaIbeM0+2LaJ9JIDsj5BIZcIxK8LeE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FW0S2+KQeUSlcXWaYWnHBIYZmVtSLW9GzMl+oa93DFsS5hh1u804mgVH5u9zMCrDb
	 bBNEM6l/HpKFQQ0FoqQ5p6vZnFTKcHn0iyJNFGA6HO7TJTmKKgQU9deE27uM3eGKXZ
	 UA8dmvWOGiwzX44Xw8wCTZFGThb6waJwlQmNKzUlu+k3kEEF+dZdYi9qvktc8EU6TR
	 vMV6wv5haSRgMC1Q0TrhCDrABVfDaMOA88PAJU2uzQi9KPkCaW1h3dn2rvK2v44WWI
	 +oHg/pfm8lZ/Vf4a2Bd7kOCb6rq6wPeoconWG2oUP0QCp8zA7fjFrqsBwcbJw8Qc6a
	 UTwELtKxS+H/A==
Message-ID: <sashiko-outbox-294633@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/8] HID: hid-lenovo-go-s: Let config traffic wake
 the interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101084032.2345285-7-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
 <20270101084032.2345285-7-derekjohn.clark@gmail.com>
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
Date: Fri, 01 Jan 2027 09:29:10 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: hid-lenovo-go-s: system_wq mismatch breaks cfg_setup()
  non-reentrancy
- [Medium] HID: hid-lenovo-go-s: hid_gos_cfg_reset_resume() deadlocks on
  hid_hw_power()
- [Medium] HID: hid-lenovo-go-s: PMSG_IS_AUTO skip leaves setup armed in
  system suspend
- [Medium] HID: hid-lenovo-go-s: hid_gos_cfg_resume() self-requeues
  active cfg_setup()
- [Medium] HID: hid-lenovo-go-s: suspend drain races with resume and
  reset_resume
- [Low] HID: hid-lenovo-go-s: mcu_property_out() mixes goto with
  guard(mutex)
--

commit 2d8e4dba1b4a7474dee0c74bcff9605f55478c5f
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-lenovo-go-s: Let config traffic wake the interface

This patch wakes the config interface via hid_hw_power() in
mcu_property_out() before taking cfg_mutex, ignores runtime autosuspend
in hid_gos_suspend(), and adds a suspending flag to keep
hid_gos_cfg_resume() from clearing suspended while
hid_gos_cfg_suspend() drains gos_cfg_setup.

> diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
> index f8a3da883b2a3..9798960487c70 100644
> --- a/drivers/hid/hid-lenovo-go-s.c
> +++ b/drivers/hid/hid-lenovo-go-s.c

[ ... ]

> @@ -474,10 +475,17 @@ static int mcu_property_out(struct hid_device *hdev=
, u8 command, u8 index,
>  	if (header_size + len > GO_S_PACKET_SIZE)
>  		return -EINVAL;
> =20
> +	/* Wake before locking cfg_mutex to avoid deadlock */
> +	ret =3D hid_hw_power(hdev, PM_HINT_FULLON);
> +	if (ret < 0)
> +		return ret;
> +
>  	guard(mutex)(&drvdata->cfg_mutex);

[Severity: Medium]
Can this hid_hw_power() call deadlock when mcu_property_out() is invoked
from hid_gos_cfg_reset_resume()?

When cfg_registered(drvdata) is true, hid_gos_cfg_reset_resume() calls
mcu_property_out() directly during USB reset-resume:

rpm_resume(&udev->dev, 0)                  /* sets RPM_RESUMING */
  usb_runtime_resume()
    usb_resume_both()
      hid_reset_resume()
        hid_gos_cfg_reset_resume()
          mcu_property_out()
            hid_hw_power(hdev, PM_HINT_FULLON)
              usb_autopm_get_interface()
                pm_runtime_resume_and_get(&intf->dev)
                  rpm_resume(&udev->dev, 0)  <-- sleeps forever

Because intf->dev has pm_runtime_no_callbacks() set and remains
RPM_SUSPENDED while its parent is RPM_RESUMING, rpm_resume(&udev->dev, 0)
waits in TASK_UNINTERRUPTIBLE for itself.  On system reset-resume,
usb_resume() likewise has not yet marked udev active, causing either the
same self-deadlock or -EACCES if direct_complete left intf->dev disabled.

Although commit "HID: hid-lenovo-go-s: Fix the OS mode restore after a
device reset" later removes the direct mcu_property_out() calls from
hid_gos_cfg_reset_resume(), this commit breaks git bisect and standalone
stable backports.  Reordering that commit before this one or using an
inner helper without hid_hw_power() from hid_gos_cfg_reset_resume() would
avoid the regression.

[ ... ]

> @@ -504,22 +514,29 @@ static int mcu_property_out(struct hid_device *hdev=
, u8 command, u8 index,
> =20
>  	ret =3D hid_hw_output_report(hdev, dmabuf, GO_S_PACKET_SIZE);
>  	if (ret < 0)
> -		return ret;
> +		goto put_power;
> =20
>  	ret =3D ret =3D=3D GO_S_PACKET_SIZE ? 0 : -EINVAL;
>  	if (ret)
> -		return ret;
> +		goto put_power;
> =20
>  	/* PL_TEST commands can take longer because they go out to another devi=
ce */
>  	timeout =3D (command =3D=3D GET_PL_TEST) ? 200 : 5;
>  	t_remaining =3D wait_for_completion_interruptible_timeout(&drvdata->sen=
d_cmd_complete,
>  								msecs_to_jiffies(timeout));
> -	if (t_remaining > 0)
> -		return drvdata->cmd_status;
> +	if (t_remaining > 0) {
> +		ret =3D drvdata->cmd_status;
> +		goto put_power;
> +	}
> =20
>  	drvdata->orphan_ack_pending =3D true;
> =20
> -	return t_remaining ?: -ETIMEDOUT;
> +	ret =3D t_remaining ?: -ETIMEDOUT;
> +
> +put_power:
> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> +
> +	return ret;
>  }

[Severity: Low]
Should mcu_property_out() avoid mixing goto put_power with guard(mutex)
and __free(kfree)?

Because guard(mutex)(&drvdata->cfg_mutex) stays held until the function
returns, hid_hw_power(hdev, PM_HINT_NORMAL) at put_power runs while
cfg_mutex is still held, inverting the PM-get and mutex acquisition order.
Wrapping the locked section in scoped_guard(mutex, &drvdata->cfg_mutex)
or an inner helper would keep the cleanup style consistent and drop
cfg_mutex before releasing the PM reference.

[ ... ]

> @@ -1721,13 +1738,17 @@ static int hid_gos_cfg_resume(struct hid_device *=
hdev)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> -	guard(mutex)(&drvdata->cfg_mutex);
> -	drvdata->suspended =3D false;
> +	scoped_guard(mutex, &drvdata->cfg_mutex) {
> +		/* A wake dispatched during the drain must not reopen the gate */
> +		if (drvdata->suspending)
> +			return 0;
> +		drvdata->suspended =3D false;
> +	}
> =20
>  	if (cfg_registered(drvdata))
>  		return 0;
> =20
> -	schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
> +	mod_delayed_work(system_wq, &drvdata->gos_cfg_setup, msecs_to_jiffies(2=
));
>  	return 0;
>  }

[Severity: High]
Does queueing gos_cfg_setup onto system_wq break cross-CPU non-reentrancy
with schedule_delayed_work()?

schedule_delayed_work() in hid_gos_cfg_probe() and
hid_gos_cfg_reset_resume() queues onto system_percpu_wq, which is a
distinct workqueue from the deprecated system_wq (and queueing onto
system_wq triggers a __WQ_DEPRECATED warning).  Because __queue_work()
only enforces non-reentrancy when the work item is re-queued on the same
workqueue_struct, two cfg_setup() instances can execute concurrently:

CPU0 (system_percpu_wq)         CPU1 (system_wq)
cfg_setup()
  mcu_property_out()
    hid_hw_power(...)
      hid_gos_cfg_resume()
        mod_delayed_work(system_wq, ...)
  ... (more MCU queries)        cfg_setup()
  sysfs_create_groups()           sysfs_create_groups()
  led_mc register                 led_mc register  <-- races on led_mc

Both workers can observe gp_registered and rgb_registered as false, race
on sysfs_create_groups(), and concurrently mutate and register the
embedded drvdata->led_mc via devm_led_classdev_multicolor_register(),
corrupting LED or devres state.  Using system_percpu_wq here matches
schedule_delayed_work().

[Severity: Medium]
Can hid_gos_cfg_resume() re-queue gos_cfg_setup while cfg_setup() is
already running?

Even on the same workqueue, when cfg_setup() wakes a runtime-suspended
interface via mcu_property_out() -> hid_hw_power(hdev, PM_HINT_FULLON),
cfg_registered(drvdata) is still false, so hid_gos_cfg_resume()
unconditionally queues another gos_cfg_setup run.

Because cfg_setup() does not check cfg_registered(drvdata) at entry, the
extra pass repeats all six synchronous MCU queries and emits duplicate
KOBJ_CHANGE uevents.  If an MCU query fails with autosuspend_delay_ms set
to 0, dropping the PM reference at put_power lets the device autosuspend
before the 2 ms work fires, creating an unbounded resume/timeout/suspend
loop.

[ ... ]

> @@ -1740,12 +1761,14 @@ static int hid_gos_cfg_reset_resume(struct hid_de=
vice *hdev)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> -	if (!cfg_registered(drvdata))
> -		return hid_gos_cfg_resume(hdev);
> -
>  	scoped_guard(mutex, &drvdata->cfg_mutex)
>  		drvdata->suspended =3D false;
> =20
> +	if (!cfg_registered(drvdata)) {
> +		schedule_delayed_work(&drvdata->gos_cfg_setup, msecs_to_jiffies(2));
> +		return 0;
> +	}
> +
>  	os_mode =3D drvdata->os_mode;

[ ... ]

> @@ -1862,10 +1885,17 @@ static int hid_gos_cfg_suspend(struct hid_device =
*hdev)
>  	if (!drvdata)
>  		return -ENODEV;
> =20
> -	scoped_guard(mutex, &drvdata->cfg_mutex)
> +	/* Keep the gate closed while the drain waits for an in-flight pass */
> +	scoped_guard(mutex, &drvdata->cfg_mutex) {
> +		drvdata->suspending =3D true;
>  		drvdata->suspended =3D true;
> +	}
> +
>  	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
> =20
> +	scoped_guard(mutex, &drvdata->cfg_mutex)
> +		drvdata->suspending =3D false;
> +
>  	return 0;
>  }

[Severity: Medium]
Can a concurrent runtime resume still clear drvdata->suspended or re-arm
gos_cfg_setup after hid_gos_cfg_suspend() finishes draining it?

USB autoresume (usb_runtime_resume() -> usb_resume_both()) runs without
udev's device lock and can overlap with system suspend.  Because
hid_gos_cfg_resume() drops cfg_mutex before calling mod_delayed_work(),
gos_cfg_setup can be re-queued after cancel_delayed_work_sync() returns:

CPU0 (runtime resume)             CPU1 (system suspend)
hid_gos_cfg_resume()
  lock(cfg_mutex)
  suspending =3D=3D false
  suspended =3D false
  unlock(cfg_mutex)
                                  hid_gos_cfg_suspend()
                                    lock(cfg_mutex)
                                    suspending =3D true
                                    suspended =3D true
                                    unlock(cfg_mutex)
                                    cancel_delayed_work_sync(...)
                                    lock(cfg_mutex)
                                    suspending =3D false
                                    unlock(cfg_mutex)
  mod_delayed_work(...)  <-- work armed during system suspend

Two related holes remain in the same state machine.  First,
hid_gos_cfg_reset_resume() does not check drvdata->suspending and queues
gos_cfg_setup outside cfg_mutex, so a concurrent runtime reset-resume can
reopen the gate during the drain.  Second, clearing drvdata->suspending
right after cancel_delayed_work_sync() lets a preempted runtime
hid_gos_cfg_resume() acquire cfg_mutex afterward, clear
drvdata->suspended, and re-arm gos_cfg_setup while system suspended.

> @@ -1874,6 +1904,9 @@ static int hid_gos_suspend(struct hid_device *hdev,=
 pm_message_t msg)
>  	int ret;
>  	u8 ep;
> =20
> +	if (PMSG_IS_AUTO(msg))
> +		return 0;
> +
>  	/* Safe assumption. SET_INTERFACE ioctl can't be used while driver is b=
ound */
>  	ret =3D get_endpoint_address(hdev);
>  	if (ret <=3D 0)

[Severity: Medium]
Does skipping hid_gos_cfg_suspend() on PMSG_IS_AUTO leave gos_cfg_setup
armed and drvdata->suspended false during system suspend?

When the USB device is already runtime-suspended (USB_STATE_SUSPENDED)
with unchanged wakeup settings, usb_suspend_both() returns early without
invoking interface suspend callbacks, so hid_gos_cfg_suspend() never runs
for system sleep.

A pending gos_cfg_setup work item on a non-freezable workqueue can then
fire after device_prepare(&hdev->dev) has marked the parent prepared,
wake the USB device via mcu_property_out(), and register drvdata->led_mc
under a sleeping parent, triggering the PM core warning in
device_pm_add() ("parent ... should not be sleeping").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101084032.2345=
285-1-derekjohn.clark@gmail.com?part=3D6
