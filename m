Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903156;
	b=wy5DEnEPrF9PEpqd0uqUAyYhB5O45iGyJN01YOk/j7NO3H0aMcr9MIXAPdDru9rpeV4s
	 SvyPxW0xJzqVUN3w8mdIqqqUdBkbxYtOPMB+mSM4jqEVZ3w5FZca1yqQugSeTW267ZK1y
	 UbU7D9UeoOG3LoJyd4+NDnuDVE1hVz8vQvfv2wd7auioqUJ/PCfnsVqZJzsMSHREoR3cr
	 0GKNS2LAhLb4yoF5EE7cUzweEVfrsFZJBlejWw9jU50kVxwI6F122k+Z3LgU9tlwMr8R7
	 B3JbcfxmC3fgnFI4Lkc0r/JP6Hw8j1w0dD9xYuo81whptchJKxQontocaKWZefFFKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p993xc/fPBnVrpAEJQfgk3fokf8G9J7Cpwk2vvMgIzI=;
	b=U2QrfefYFJdL48hg85kSHCYVHDHeV/JoFFpgY6iZ+l5idf2dng/ZWtbrCKr0I+WAl/7b
	 aAPEY3PmXw0XeTRb2K6DpjmPK9mbknS6gmLDT3+6npcgVV3s9Hvc7xtXVlhS5sFUBTAMN
	 QOBkzZGY/LvcXw/nQD8hhXipGcz/17KWOvB3QWPS1WIdU1Zo57YEusOiLI7BPIrAhhPV6
	 AvLjkA1ahxEzn/A1cUS2fWmLWurQpDHdqY0QHgmnjHwQiqrd2Dw4XJyM8ilC7UVg6Q8Oy
	 igINIJBGVS02ZXFkA433QmcwcShm05G5dI4SIFhsWPaYVsjPGILxIa+9x3XfVaOWprA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaDEGRHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85C5606A325
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 11:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaDEGRHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568D81F0092B;
	Thu, 10 Dec 2026 11:45:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903155;
	bh=p993xc/fPBnVrpAEJQfgk3fokf8G9J7Cpwk2vvMgIzI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BaDEGRHbtyIioOPL94xS3fuHY61i5MFTOS2aHS/qS8MeZWUzib1WedCJtyZR71phb
	 +Cx4EIqlzNVLKYGfc+4PqIUnJpNJhZ7pkx5gJdlMQEXBZVXxMg+jsoqitqq/1jVVin
	 0vIN6tXdSRnrEDcY2lQ8tdCw0KGQh7iuM9tDG1vz8Z8/uIBRoNLaO9NsqLjqQqilh8
	 QgF6FmXW2W5+J92dyzPTss2oYVzYR90Zw1ULbsstQbAoUnxxZUrKgAN30MA2u3QFPI
	 iMaEEKFN4ojaRuNpDVt/hTZNuaDg0fMtqev+kxfOWDD5E2PZKg/903tprYsIP8WxgX
	 yZjpMZW0HY3Kw==
Message-ID: <sashiko-outbox-260939@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: add driver for the Lenovo Tab P12 Pro keyboard
 dock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stoicoci Mihaita" <stoicoci.mihaita@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210-q706f-kbd-upstream-v1-1-c296bac08d03@gmail.com>
References: <20261210-q706f-kbd-upstream-v1-1-c296bac08d03@gmail.com>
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
Date: Thu, 10 Dec 2026 11:45:54 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] HID: lenovo-q706f: sleeping mutex kbd->led_lock in
  q706f_handle_status()
- [Medium] HID: lenovo-q706f: unsynchronized cross-device touchpad I/O
  in q706f_tp_work()
- [Medium] HID: lenovo-q706f: missing suspend callback leaves work
  active across PM
- [Medium] HID: lenovo-q706f: q706f_resume() omits status refresh and
  LED restore
- [Medium] HID: lenovo-q706f: probe err_close stops HID before devm LED
  teardown
- [Medium] HID: lenovo-q706f: data race and TOCTOU in
  q706f_battery_get()
- [Medium] HID: lenovo-q706f: stale tp_off not reset on detach in
  q706f_handle_status()
- [Low] HID: lenovo-q706f: unlocked read of kbd->led_bits in
  q706f_handle_status()
- [Low] HID: lenovo-q706f: deprecated system_wq and workqueue mismatch
  for tp_work
- [Low] HID: lenovo-q706f: unconditional power_supply_changed() on
  status reports
--

commit fd4e8e862684e7e76d30e2849c44a2edd22ce1aa
Author: Stoicoci Mihaita <stoicoci.mihaita@gmail.com>

HID: add driver for the Lenovo Tab P12 Pro keyboard dock

This commit adds a HID driver for the detachable Lenovo Tab P12 Pro
(TB-Q706F) pogo keyboard dock, exposing a tablet mode switch, keyboard
battery power supply, mute key LEDs, touchpad toggle notifications, and
touchpad PTP re-initialization after MCU reset.

> diff --git a/drivers/hid/hid-lenovo-q706f.c b/drivers/hid/hid-lenovo-q706=
f.c
> new file mode 100644
> index 0000000000000..5ca03639ae728
> --- /dev/null
> +++ b/drivers/hid/hid-lenovo-q706f.c

[ ... ]

> +static void q706f_tp_work(struct work_struct *work)
> +{
> +	struct q706f_kbd *kbd =3D container_of(to_delayed_work(work),
> +					     struct q706f_kbd, tp_work);
> +	struct device *dev;
> +	int ret =3D -ENODEV;
> +
> +	dev =3D bus_find_device(&hid_bus_type, NULL, NULL, q706f_tp_match);
> +	if (dev) {
> +		device_lock(dev);
> +		/* Only once hid-multitouch has started it. */
> +		if (dev->driver)
> +			ret =3D q706f_tp_start(to_hid_device(dev));
> +		device_unlock(dev);
> +		put_device(dev);
> +	}

[Severity: Medium]
Can q706f_tp_work() send I2C feature requests to a powered-down or
suspending touchpad?

Holding device_lock(dev) on the child hid_device does not serialize
against the parent i2c_client's removal or async PM lifecycle:

CPU0                              CPU1 (kworker)
i2c_hid_core_remove()
  i2c_hid_core_suspend(..., true)
    i2c_hid_set_power(SLEEP)
    disable_irq(...)
    i2c_hid_core_power_down()
                                  q706f_tp_work()
                                    device_lock(dev)
                                    if (dev->driver)
                                      q706f_tp_start() <-- I2C while off
  hid_destroy_device(hid)
    ... device_lock(dev)

The same race applies to async suspend/resume on the parent i2c_client
since hid_bus_type has no PM callbacks.  In addition, q706f_tp_start()
unconditionally enables normal latency and touchpad reporting,
overriding hid-multitouch's mt_on_hid_hw_close() state when the touchpad
is closed, and q706f_tp_match() does not check that the matched device
shares the same parent I2C adapter.

> +	if (!ret)
> +		hid_dbg(kbd->hdev, "touchpad started\n");
> +	else if (++kbd->tp_tries < Q706F_TP_INIT_TRIES)
> +		schedule_delayed_work(&kbd->tp_work,
> +				      msecs_to_jiffies(Q706F_TP_INIT_DELAY_MS));
> +	else
> +		hid_warn(kbd->hdev, "touchpad not started: %d\n", ret);
> +}
> +
> +static void q706f_tp_schedule(struct q706f_kbd *kbd)
> +{
> +	kbd->tp_tries =3D 0;
> +	/* The touchpad does not answer for a moment after an MCU reset. */
> +	mod_delayed_work(system_wq, &kbd->tp_work,
> +			 msecs_to_jiffies(Q706F_TP_INIT_DELAY_MS));
> +}

[Severity: Low]
Will mod_delayed_work(system_wq, ...) trigger a deprecation warning on
every probe?

system_wq is marked __WQ_DEPRECATED, so __queue_work() emits a
pr_warn_once() when kbd->tp_work fires, while schedule_delayed_work() in
q706f_tp_work() requeues the same work item on system_percpu_wq.  Using
system_dfl_wq or system_percpu_wq consistently in both places avoids the
warning and the workqueue mismatch.

[ ... ]

> +	switch (psp) {
> +	case POWER_SUPPLY_PROP_PRESENT:
> +		val->intval =3D kbd->online && kbd->capacity >=3D 0;
> +		return 0;
> +	case POWER_SUPPLY_PROP_CAPACITY:
> +		if (!kbd->online || kbd->capacity < 0)
> +			return -ENODATA;
> +		val->intval =3D kbd->capacity;
> +		return 0;

[Severity: Medium]
Can POWER_SUPPLY_PROP_CAPACITY return 0 with a negative capacity (-1)
during a keyboard detach?

q706f_battery_get() reads kbd->online and kbd->capacity without locking
or READ_ONCE(), and loads kbd->capacity twice:

CPU0 (sysfs reader)               CPU1 (HID status report)
q706f_battery_get()
  if (!kbd->online ||
      kbd->capacity < 0) // false
                                  q706f_handle_status()
                                    kbd->online =3D false
                                    kbd->capacity =3D -1
  val->intval =3D kbd->capacity     <-- returns -1 with status 0

Synchronizing reads and writes of kbd->online and kbd->capacity (or
reading kbd->capacity once into a local variable under a shared lock)
prevents both the data race and the invalid negative value.

[ ... ]

> +	if (online) {
> +		int tp_off =3D !!(data[1] & Q706F_STATUS_TP_OFF);
> +
> +		/* Only changes: nothing to show at attach or probe. */
> +		if (kbd->tp_off >=3D 0 && tp_off !=3D kbd->tp_off)
> +			q706f_report_key(kbd->input, tp_off ? KEY_TOUCHPAD_OFF :
> +							      KEY_TOUCHPAD_ON);
> +		kbd->tp_off =3D tp_off;
> +	}

[Severity: Medium]
Should kbd->tp_off be reset to -1 when the keyboard is detached?

When !online, kbd->tp_off keeps its pre-detach value instead of
returning to -1 (unknown).  If the touchpad state differs when the
keyboard is re-attached, kbd->tp_off >=3D 0 && tp_off !=3D kbd->tp_off
triggers a spurious KEY_TOUCHPAD_ON or KEY_TOUCHPAD_OFF event on attach,
contrary to the comment above.

> +	scoped_guard(mutex, &kbd->led_lock) {
> +		was_online =3D kbd->online;
> +		kbd->online =3D online;
> +	}

[Severity: Medium]
Can q706f_handle_status() sleep in atomic context when acquiring
kbd->led_lock?

The comment a few lines below notes that this function can run in atomic
context, and a HID-BPF hook can indeed reach it under rcu_read_lock()
via dispatch_hid_bpf_device_event() -> hid_bpf_try_input_report() ->
__hid_input_report() -> q706f_raw_event() -> q706f_handle_status(),
triggering might_sleep() warnings or deadlocks if contended.

Even on the normal i2c-hid threaded IRQ path, q706f_led_set() and
q706f_led_work() hold kbd->led_lock across kmalloc() and blocking I2C
hid_hw_output_report() transfers, stalling incoming status reports while
hdev->driver_input_lock is held and the keyboard IRQ remains masked.
Protecting online and led_bits with a spinlock separate from the
sleeping I/O serialization avoids both issues.

> +	if (capacity >=3D 0 || !online)
> +		kbd->capacity =3D capacity;
> +	power_supply_changed(kbd->battery);

[Severity: Low]
Is power_supply_changed() needed when neither online nor capacity
changed?

Report 6 also fires for unrelated changes such as idle sleep/wake,
touchpad toggle, or cover state.  Calling power_supply_changed()
unconditionally triggers wakeup-source churn, notifier callbacks, and a
KOBJ_CHANGE uevent on every status report even though only PRESENT and
CAPACITY are dynamic properties.

> +	/* This can run in atomic context, the LED update sleeps. */
> +	if (online && !was_online && kbd->led_bits)
> +		schedule_work(&kbd->led_work);

[Severity: Low]
Does reading kbd->led_bits here race with q706f_led_set()?

kbd->led_lock was already released above, while q706f_led_set() updates
kbd->led_bits under kbd->led_lock without holding driver_input_lock.
Snapshot kbd->led_bits inside the same critical section that updates
kbd->online to avoid the data race.

[ ... ]

> +	q706f_read_status(kbd);
> +
> +	ret =3D q706f_register_led(kbd, &kbd->led_mute, "mute", "audio-mute",
> +				 q706f_led_mute_set);
> +	if (!ret)
> +		ret =3D q706f_register_led(kbd, &kbd->led_micmute, "micmute",
> +					 "audio-micmute",
> +					 q706f_led_micmute_set);
> +	if (ret)
> +		goto err_close;
> +
> +	q706f_tp_schedule(kbd);
> +
> +	return 0;
> +
> +err_close:
> +	hid_hw_close(hdev);
> +err_stop:
> +	hid_hw_stop(hdev);
> +	return ret;

[Severity: Medium]
If registering kbd->led_micmute fails while the keyboard is attached,
can devm teardown send an output report after hid_hw_stop()?

q706f_read_status() sets kbd->online to true, and err_close closes and
stops hdev without clearing kbd->online first (unlike q706f_remove()).
When __hid_device_probe() then releases devres, led_classdev_unregister()
for kbd->led_mute calls led_set_brightness(LED_OFF) ->
q706f_led_mute_set() -> q706f_leds_write() -> hid_hw_output_report() on
the already stopped HID device.

[ ... ]

> +static int q706f_resume(struct hid_device *hdev)
> +{
> +	q706f_tp_schedule(hid_get_drvdata(hdev));
> +
> +	return 0;
> +}

[Severity: Medium]
Does q706f_resume() leave dock status stale and active mute LEDs off
after a suspend/resume cycle?

i2c_hid_core_suspend() sleeps and powers down the MCU with the IRQ
disabled, and i2c_hid_core_resume() invokes reset_resume.  Because
q706f_resume() does not call q706f_read_status(), attach/detach or
battery changes during suspend are missed since the MCU only sends
report 6 on state changes.

Also, q706f_register_led() does not set LED_CORE_SUSPENDRESUME on
led->flags, so the LED core neither blocks brightness writes while
suspended nor restores brightness on resume, and q706f_resume() never
resends kbd->led_bits.

[ ... ]

> +static struct hid_driver q706f_driver =3D {
> +	.name =3D "lenovo-q706f",
> +	.id_table =3D q706f_devices,
> +	.probe =3D q706f_probe,
> +	.remove =3D q706f_remove,
> +	.raw_event =3D q706f_raw_event,
> +	.resume =3D pm_ptr(q706f_resume),
> +	.reset_resume =3D pm_ptr(q706f_resume),
> +};

[Severity: Medium]
Without a .suspend callback, can kbd->tp_work and kbd->led_work run
against sleeping or powered-down hardware during suspend and removal?

Both work items run on non-freezable workqueues (system_wq and
system_percpu_wq), and i2c_hid_core_suspend() puts the device to sleep,
disables its IRQ, and powers it down both during system suspend and in
i2c_hid_core_remove() before q706f_remove() runs.  An active tp_work
(retrying for up to 15 seconds) or led_work can therefore issue I2C HID
transfers to sleeping or powered-down hardware.

In addition, without cancelling kbd->tp_work before suspend,
q706f_resume() -> q706f_tp_schedule() writes kbd->tp_tries =3D 0
concurrently with ++kbd->tp_tries in an in-flight q706f_tp_work(), which
can prematurely abort post-resume touchpad retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-q706f-kbd-=
upstream-v1-1-c296bac08d03@gmail.com?part=3D1
