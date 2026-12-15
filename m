Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359139;
	b=EkLjZWQF+Crx/yaUM1t7P98b69yHABihPmuzMbXbmdQhw/UptLIQ37W0xJODkFO3S9yV
	 AX7qmbt3GQO8rea73tzchFOv624rpRBrxHx/tKAE6JXr3Czool9gc2HC+qrn2hwbKI0J9
	 ipA45enmMXYj/H00QXfJ26cpk0hidZ5rCi4hfYvFFsD2l9xrizTfZlq0sDW5fTnU0eMvt
	 EZSWASVLOCS9z9oAOzTETr5W8VeDvxO6Oiip1xAhrs+A/XGG3PQC3fOJ5eZR0pPpyHsoV
	 NewQMtFZdWaj/gTTOWS/BzEsrGnSNAvOMAP5euPRjwZ9Nx6FknVkj7aejnZFuDmdT5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359139;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yBrVBTXueZX1hEYVg8/sAY5CsW+4r9CblUoDs57mJD8=;
	b=A/Wc0M6p29obefm8KQd2gUGzD+0+pgKQmNDht6ddBrl6ZQwCfy2uwA62QA4biFaLC0dt
	 2gg67hgLZ9E/Pfw/U37TJ9GNmcZiN7hGBb427UUg+JpQaLMxMjfqHihevzlBNLLPgYzs6
	 MTSc1q5k+rIu0nkreC8+Wf9rLjjEnMk5eiwxpvjq0uhmA6D2AUXw90FOsxLbHUl6Y/74C
	 JrI+Ov/6xnXYLwdbdiBXr9BoECAJT0FWK283SuTP8PYa+TgfNaSze9Jk3612m35oavYVc
	 diJU0lBXieP/pdhNz5IP8fjfQrvL8KKNn2A/uE9ox9XtWk8K0MxO+PRcyo7mZ1ecovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdbiK344;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B0B606A321;
	Tue, 15 Dec 2026 18:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdbiK344
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12C9F1F01565;
	Tue, 15 Dec 2026 18:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359139;
	bh=yBrVBTXueZX1hEYVg8/sAY5CsW+4r9CblUoDs57mJD8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kdbiK344q99gNy2rMqziVGPwTVDs8bLSdOhUZdERUe+UqcSv5qm/odCPSPw+0Z/5E
	 p/xu87a8wUBNuBorzlpFVk+TqiiiJ2ALdaGanj96DLPFwSDzMaGSg8ZBpEGXagai1L
	 g8YY7XbGw0TPzgC05QSp6nsmKYbZGFmWT5KzxGjVpUHydS/Tar1BTCRyR/WkZGRiey
	 d+zc6zC+rm/4ie6NtTDIUz0DocxHqXRFBqVjJf/JSu0MJx18Mf6feeZjR9PRh6j1sq
	 sZghLIhv3dEViFk0eZkRq4f3EAWIEaF4L8xtxMOidyPmwyghC5h5pSZw7XyM3jeNOq
	 ZZtY5DVJ5M6Cw==
Message-ID: <sashiko-outbox-271232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/9] HID: hid-msi: Add a commit attribute for MCU
 settings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-input@vger.kernel.org, linux-usb@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215181251.742256-6-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
 <20261215181251.742256-6-derekjohn.clark@gmail.com>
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
Date: Tue, 15 Dec 2026 18:25:38 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] HID: hid-msi: unused update_kobjects label in cfg_setup_fn()
- [Medium] HID: hid-msi: RGB rollback leaves rgb_dirty set, wedging
  commit_store()
- [Low] HID: hid-msi: failed commit attr add not retried in
  cfg_resume_fn()
- [Low] HID: hid-msi: cfg_setup_fn() omits hdev uevent on RGB-only
  commit add
- [Low] HID: hid-msi: mod_delayed_work() in claw_rgb_queue_fn() defeats
  commit flush
--

commit 18104481b1165e5d6aefb03ecede90533f7e02c7
Author: Derek J. Clark <derekjohn.clark@gmail.com>

HID: hid-msi: Add a commit attribute for MCU settings

This commit adds a write-only commit sysfs attribute that sends
SYNC_TO_ROM on demand and removes automatic SYNC_TO_ROM writes from the
M-key, rumble intensity, and RGB state update paths.

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index f81dba86e9bae..8426cc85983ea 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -863,6 +864,45 @@ static ssize_t reset_store(struct device *dev, struc=
t device_attribute *attr,
>  }
>  static DEVICE_ATTR_WO(reset);
> =20
> +static ssize_t commit_store(struct device *dev, struct device_attribute =
*attr,
> +			    const char *buf, size_t count)
> +{

[ ... ]

> +	flush_delayed_work(&drvdata->rgb_queue);
> +
> +	guard(mutex)(&drvdata->rom_mutex);
> +
> +	/* Pairs with smp_store_release from claw_rgb_schedule_locked */
> +	if (smp_load_acquire(&drvdata->rgb_dirty))
> +		return -EAGAIN;

[Severity: Low]
Can mod_delayed_work() in claw_rgb_queue_fn() defeat this flush and make
commit_store() return a spurious -EAGAIN?

When an earlier RGB work run is still in claw_write_rgb_state() while
userspace writes a new RGB setting and then writes commit:

kworker (rgb_queue run 1)         userspace (commit_store)
claw_apply_rgb_state()            [RGB store sets gen=3D2, rgb_dirty=3Dtrue]
  claw_write_rgb_state(gen=3D1)     commit_store()
                                    flush_delayed_work(&rgb_queue)
                                      timer_delete_sync()
                                      __queue_work() (queues run 2)
                                      insert_wq_barrier() after run 2
  rgb_dirty stays true (gen!=3D1)
  mod_delayed_work(..., 50ms)
    try_to_grab_pending()
      list_del_init(&work->entry) <-- steals run 2 back onto timer
                                    wq_barrier completes early
                                    rgb_dirty is still true  <-- -EAGAIN

Using queue_delayed_work() instead of mod_delayed_work() in
claw_rgb_queue_fn() avoids pulling an already-queued work item back onto
a timer.

[ ... ]

> @@ -1878,14 +1898,14 @@ static void cfg_setup_fn(struct work_struct *work)
>  						       &drvdata->led_mc);
>  		if (ret) {
>  			dev_err(&drvdata->hdev->dev, "Failed to create led device: %d\n", ret=
);
> -			goto update_kobjects;
> +			goto try_commit;
>  		}
> =20
>  		ret =3D device_add_group(drvdata->led_mc.led_cdev.dev, &claw_rgb_attr_=
group);
>  		if (ret) {
>  			dev_err(&drvdata->hdev->dev, "Failed to create RGB attrs: %d\n", ret);
>  			led_classdev_multicolor_unregister(&drvdata->led_mc);
> -			goto update_kobjects;
> +			goto try_commit;
>  		}

[Severity: Medium]
Can this rollback leave drvdata->rgb_dirty stuck true and permanently
wedge commit_store()?

claw_probe() leaves LED_RETAIN_AT_SHUTDOWN unset on led_cdev.flags, so
led_classdev_multicolor_unregister() calls led_set_brightness(led_cdev,
LED_OFF) -> claw_led_brightness_set(), which sets rgb_brightness to 0 and
rgb_dirty to true while rgb_registered remains false.

Jumping to try_commit then exposes commit for the gamepad interface, while
claw_rgb_queue_fn() returns early when rgb_registered is false and never
clears rgb_dirty.  Every subsequent write to commit fails with -EAGAIN
until a suspend/resume cycle succeeds in registering RGB (at which point
cfg_setup_fn() also sees rgb_dirty set, skips claw_read_rgb_config(), and
pushes brightness 0 to the MCU).

[ ... ]

> @@ -1895,6 +1915,27 @@ static void cfg_setup_fn(struct work_struct *work)
>  		}
>  	}
> =20
> +	/* The commit attribute serves whichever interface registered */
> +try_commit:
> +	if (gp_registered || rgb_registered) {
> +		scoped_guard(spinlock_irqsave, &drvdata->registration_lock)
> +			/* Pairs with smp_store_release from below */
> +			commit_registered =3D smp_load_acquire(&drvdata->commit_registered);
> +
> +		if (!commit_registered) {
> +			ret =3D device_add_group(&drvdata->hdev->dev, &claw_commit_attr_group=
);
> +			if (ret) {
> +				dev_err(&drvdata->hdev->dev,
> +					"Failed to create commit attr: %d\n", ret);
> +			} else {
> +				scoped_guard(spinlock_irqsave, &drvdata->registration_lock) {
> +					/* Pairs with the loads in cfg_setup_fn and claw_remove */
> +					smp_store_release(&drvdata->commit_registered, true);
> +				}
> +			}
> +		}
> +	}

[Severity: Low]
Should cfg_resume_fn() also check !commit_registered so a failed commit
attribute registration is retried on resume?

If device_add_group(&drvdata->hdev->dev, &claw_commit_attr_group) fails
after both gamepad and RGB registered, gp_registered and rgb_registered
stay true while commit_registered remains false.  Because cfg_resume_fn()
only reschedules cfg_setup when !gp_registered || !rgb_registered,
userspace is left with writable attributes and no way to persist changes
to flash across normal suspend/resume cycles.

>  update_kobjects:

[Severity: Medium]
Is the update_kobjects label unused now?  Both goto update_kobjects paths
in cfg_setup_fn() were redirected to try_commit, so this triggers a
-Wunused-label warning under -Wall and fails the build with
CONFIG_WERROR=3Dy.

>  	if (gp_registered)
>  		kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE);

[Severity: Low]
Should hdev->dev.kobj also get a KOBJ_CHANGE uevent when commit is added
without gp_registered?

When only the RGB interface registers, claw_commit_attr_group is added to
drvdata->hdev->dev, while the local commit_registered variable is not
updated and kobject_uevent(&drvdata->hdev->dev.kobj, KOBJ_CHANGE) only
fires when gp_registered is true.  Udev rules watching the HID device will
not be notified of the new commit attribute.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215181251.7422=
56-1-derekjohn.clark@gmail.com?part=3D5
