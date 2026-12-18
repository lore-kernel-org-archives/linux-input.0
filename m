Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604033;
	b=4GW9y9C1iKtwAgKop7MTc1OEgvO2XMbe23KY0uYyK6Ppr5WN8qKOe6pguBmCtaDaAK0f
	 1wj3kNPxUCCbJiW1W1wC9fQIZEE7ddzSRmGPf1GRDikEKCbQwOYrH7s35a3Wg2IUEsdMA
	 o3i7jOQ+oADMe+ArQ1XqcnxypNxbkBmVPhDltBiKPGh7A7/9ZB0+bdLP70eMSxijEXYoe
	 Sg0WG4VPf43HDIXdhYY/7Kv5cbMYXAL6qIxf1fTzr2zaMGmePTLOahKIbHFSBo1P2kdDW
	 tJiMtns7vudWviLj/bP9DlmXi8PffPQWBWZreTUa1d0TbYN9gi0vm3AI6ILk8BVeYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604033;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1GSlDksIOLu2jMDD3np6sNg3JcFL6GOgVGfbbh8htHI=;
	b=gY4I7DYVQeeSTDpSSAkSZ3rFChgkHWal5SoyzDSr/4oYKYYGIGM/LQBUXxVRNqq9eFKK
	 IWex94u9gzWIWZnxFKRVTQwevzJuzOIjufRrSLO1Jw4AIeZYTkuXgmGUbdaAosqwHGkQQ
	 aeaTvfAj7f/reyWevULAG4tomu5h+rRzYEYsmCxSgQVVqOK5xMMTQ4gZXD2C1njnFM/f9
	 LhUx9qCkHTm9oFcOuO2ton28ZeMLwsK0PWp7ms5fPYKWdu/Eetfnky9iRndTHDxQvjA7U
	 WC8YA6cZAeIFkr/AHPYrltANSO5yvsR+55gOq+g7rgsj/FdU7doGx7DSy/uTf0sAZCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1mfdLJt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48E8606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 14:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1mfdLJt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555591F000DB;
	Fri, 18 Dec 2026 14:27:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797604033;
	bh=1GSlDksIOLu2jMDD3np6sNg3JcFL6GOgVGfbbh8htHI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b1mfdLJtLlsBfF8fr6R5MH9mH4mT+EEVtABp1Zqr78q3nZWpEg2Qvx5sON7ZslZqZ
	 oGWaZbG2YKu3bpyeSO9MAlzvJEwbjzYY5R/2ivRwV7nxiB39+Qy2m3jfnVs4tYLsse
	 99nJpnBl8h1i2TV2i/mbY6eejSDc/kt1E9OS7wOT+Gf2BmuHJ3Ovqi0nFWEyTQMy0K
	 KxLCbztfofXGubX0AQVce4tur3pGd6OmnsE+D2jQ9MRhRTNtAi46jIQoUsm07oty+w
	 y0Ba1Ac4dmazvKGBXEhdJcuEw2DKuqTh3hj0MCqwmU95wHCE+jpg1iZ2UQOyj0tnKi
	 wfqyvvAA8KDXw==
Message-ID: <sashiko-outbox-277920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v20 11/20] HID: asus: add support to force feedback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261218141159.123734-12-denis.benato@linux.dev>
References: <20261218141159.123734-1-denis.benato@linux.dev>
 <20261218141159.123734-12-denis.benato@linux.dev>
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
Date: Fri, 18 Dec 2026 14:27:12 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] HID: asus: force feedback permanently disabled after USB
  reset-resume
- [High] HID: asus: asus_suspend() calls sleeping ally_ff_quiesce()
  under RCU
- [High] HID: asus: runtime PM and workqueue AB-BA deadlock in
  asus_suspend()
- [Medium] HID: asus: runtime autosuspend clears ff.live and drops
  rumble
- [Medium] HID: asus: hid_asus_ally_terminate() races asus_resume() on
  ff.work
- [Medium] HID: asus: hid_asus_ally_reset_resume() sends ff_off after
  unbind
--

commit 25b260f59991873c85245a18e62ec3c13416346e
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support to force feedback

This commit adds FF_RUMBLE force-feedback support for the ROG Ally X gamepad
interface using ff-memless and a workqueue to send output report 0x0D, along
with suspend, resume, and reset-resume hooks to quiesce and silence rumble.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index f85badd0be53d..7b2d239cf972f 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -2363,6 +2395,96 @@ static struct input_dev *ally_x_alloc_input_dev(st=
ruct hid_device *hdev,
>  	return input_dev;
>  }
> =20
> +static int ally_ff_output(struct hid_device *hdev, const void *buf, size=
_t len)
> +{
> +	u8 *dmabuf __free(kfree) =3D kmemdup(buf, len, GFP_KERNEL);
> +
> +	if (!dmabuf)
> +		return -ENOMEM;
> +
> +	return hid_hw_output_report(hdev, dmabuf, len);
> +}
> +
> +static int ally_ff_off(struct hid_device *hdev)
> +{
> +	return ally_ff_output(hdev, ally_force_feedback_off,
> +			      sizeof(ally_force_feedback_off));
> +}
> +
> +static void ally_ff_work_fn(struct work_struct *work)
> +{
> +	struct ally_intf *intf =3D container_of(work, struct ally_intf, ff.work=
);
> +	struct ally_ff_report report;
> +	bool update =3D false;
> +	int ret;
> +
> +	/* Resume first: a reset-resume ff_off must not lose to a stale packet.=
 */
> +	ret =3D hid_hw_power(intf->hdev, PM_HINT_FULLON);

[Severity: High]
Can this deadlock against USB runtime autosuspend?

usbhid_open() drops its autopm reference via usb_autopm_put_interface(), so
an open gamepad interface can runtime-autosuspend while ally_ff_work_fn() is
running:

CPU0                              CPU1
----                              ----
usb_runtime_suspend()
  udev->power =3D RPM_SUSPENDING
  ...
  asus_suspend()
    ally_ff_quiesce()
      cancel_work_sync(&ff.work)
                                  ally_ff_work_fn()
                                    hid_hw_power(PM_HINT_FULLON)
                                      usb_autopm_get_interface()
                                        rpm_resume(parent)
                                          wait(udev->power.wait_queue)
                                            <-- deadlock

Both the runtime PM worker and the system_percpu_wq kworker block
uninterruptibly forever, wedging the USB device and blocking later system
suspend or USB teardown.  Skipping ally_ff_quiesce() when PMSG_IS_AUTO(msg)
avoids this cycle.

[ ... ]

> @@ -2625,6 +2774,30 @@ static int hid_asus_ally_reset_resume(struct hid_d=
evice *hdev,
>  		return 0;
> =20
>  	ep =3D ally_get_endpoint_address(hdev);
> +	if (ep =3D=3D HID_ALLY_X_INTF_IN) {
> +		/*
> +		 * Drop a pending rumble update so the off report cannot race
> +		 * with it and leave the motors on across resume. No PM
> +		 * reference and no cancel_work_sync() here: reset-resume can
> +		 * run inside ff.work's own runtime PM get, and cancelling the
> +		 * work from there would deadlock. Re-read the interface under
> +		 * the RCU read lock: the pointer passed in may be stale if a
> +		 * concurrent unbind already ran.
> +		 */
> +		rcu_read_lock();
> +		intf =3D rcu_dereference(drvdata->ally);
> +		if (intf) {
> +			scoped_guard(spinlock_irqsave, &intf->ff.lock)
> +				intf->ff.update =3D false;
> +		}
> +		rcu_read_unlock();
> +
> +		ret =3D ally_ff_off(hdev);

[Severity: Medium]
Should this return early without calling ally_ff_off() if intf is NULL?

If a concurrent unbind already cleared drvdata->ally, asus_remove() can be
running hid_hw_stop() -> usbhid_stop(), which frees and NULLs usbhid->urbou=
t.
Calling ally_ff_off() -> usbhid_output_report() then dereferences
usbhid->urbout->pipe without usbhid->mutex, risking a use-after-free or NULL
pointer dereference.

> +		if (ret < 0)
> +			hid_warn(hdev, "Failed to disable force-feedback: %d\n", ret);
> +		return 0;
> +	}

[Severity: High]
Does force feedback stay permanently disabled after a USB reset-resume?

asus_suspend() clears intf->ff.live via ally_ff_quiesce(), and only
asus_resume() sets it back to true.  USB reset-resume calls
hid_driver_reset_resume() -> asus_reset_resume() without invoking
asus_resume(), and neither hid_asus_ally_reset_resume() nor
ally_resume_work_fn() restores intf->ff.live, so every later ally_ff_play()
silently drops rumble requests until the device is re-probed.

[ ... ]

> @@ -2687,6 +2860,7 @@ static struct ally_intf *hid_asus_ally_terminate(st=
ruct asus_drvdata *drvdata)
>  	rcu_assign_pointer(drvdata->ally, NULL);
> =20
>  	ally_quiesce(ally);
> +	ally_ff_quiesce(ally);
>  	ally_unregister_gamepad(ally);
>  	ally_sysfs_remove(drvdata->hdev, ally);

[Severity: Medium]
Can a concurrent asus_resume() re-enable ff.live and let ff.work be re-queu=
ed
after ally_ff_quiesce()?

hid_driver_resume() runs without driver_input_lock or device_lock(), so
asus_resume() can race with asus_remove().  Because ally_ff_quiesce() runs
before ally_unregister_gamepad() and uses non-sticky cancel_work_sync()
instead of disable_work_sync(), a concurrent resume can flip intf->ff.live
back to true before input_unregister_device() tears down ff-memless:

CPU0                              CPU1
asus_resume()
  rcu_read_lock()
  intf =3D rcu_dereference(...)
                                  asus_remove()
                                    drvdata->ally =3D NULL
                                    ally_ff_quiesce(ally)
                                      ff.live =3D false
                                      cancel_work_sync(&ff.work)
  ff.live =3D true
  rcu_read_unlock()
                                    ally_unregister_gamepad(ally)
                                      input_ff_flush()
                                        ally_ff_play()
                                          schedule_work(&ff.work)
                                    hid_hw_stop(hdev)
                                    ally_free(ally)  /* kfree_rcu */
                                  ally_ff_work_fn()
                                    hid_hw_power(intf->hdev, ...)
                                      <-- use-after-free

When ally_ff_work_fn() runs after hid_hw_stop() and ally_free(), it
dereferences freed ally_intf memory and calls into the stopped HID device.
Unregistering the gamepad before tearing down force feedback and using
disable_work_sync() closes this window.

[ ... ]

> @@ -4077,13 +4251,35 @@ static int __maybe_unused asus_resume(struct hid_=
device *hdev)

[ ... ]

> +static int __maybe_unused asus_suspend(struct hid_device *hdev, pm_messa=
ge_t msg)
> +{
> +	struct asus_drvdata *drvdata =3D hid_get_drvdata(hdev);
> +	struct ally_intf *intf;
> +
> +	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
> +		rcu_read_lock();
> +		intf =3D rcu_dereference(drvdata->ally);
> +		if (intf && ally_get_endpoint_address(hdev) =3D=3D HID_ALLY_X_INTF_IN)
> +			ally_ff_quiesce(intf);
> +		rcu_read_unlock();
> +	}

[Severity: High]
Isn't ally_ff_quiesce() sleeping inside an RCU read-side critical section
here?

ally_ff_quiesce() calls cancel_work_sync(), kmemdup(..., GFP_KERNEL), and
hid_hw_output_report() -> usb_interrupt_msg(), all of which sleep.  On every
suspend of the Ally X gamepad interface this triggers sleep-in-atomic
warnings, stalls RCU grace periods across blocking USB I/O, and on
non-preemptible RCU kernels creates a quiescent state that allows a
concurrent asus_remove() to free intf via kfree_rcu() before
ally_ff_quiesce() dereferences intf->hdev.

> +
> +	return 0;
> +}

[Severity: Medium]
Does calling ally_ff_quiesce() on runtime autosuspend break on-demand rumble
wakeup?

asus_suspend() does not check PMSG_IS_AUTO(msg), so USB runtime autosuspend
clears intf->ff.live and silences active motors even while the gamepad evdev
node is open.  While the interface stays runtime-suspended, ally_ff_play()
returns early on !intf->ff.live without scheduling intf->ff.work, silently
dropping rumble requests instead of letting ally_ff_work_fn() wake the devi=
ce
via hid_hw_power().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218141159.1237=
34-1-denis.benato@linux.dev?part=3D11
