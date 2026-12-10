Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872739;
	b=0eE6onHvqal+IWJ2PTYYvx+va6bYxwBihJolWYTg1ho3TgERgQD7GytdkUfCaxSAbqsh
	 RIb/oIfD1RNNdvLTArKaMPI6e/SRvZxGm9mns4ag9Slsq11UV3refrycBfGweYJdn6que
	 6hh9SubrCt84i475j7YfOo9vcDTcRvfSdwqhl52aODptIH8WiwMSph57qSQGXsvZstXWv
	 z+OpGpbjbbROeI8OJNT59xm6sIFjnrmpZs+GdVMCP2lwHAa+BI05Tgel94Htap1yTg4gt
	 nntna+HglTa09NG8SX3bupi4JaHWd0omUWgsx8R/R49SYHVgfMGFs6PoxldSecEvOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=al6+AZHrtEYMEsL8Hv+Unxj+ZZz7bjvSP7mGMbxWhZE=;
	b=RLu3QrLdvSuLZTgukWEuIRUCrXlA7wtnsVhk/4sclU9Tr8PrgeL1nktYQJx3taHhnQao
	 1fq/Rq0FScvw0++lpxYB80WWwavHmgXYaZxlibbNWV5kAHP01I4Lj8crdoHEkZWHAE747
	 Q+/0mMnHhqEg/qgMLC62lBeeARBIFzd0+BdnUAHjmdzQUAyz4lI45Pa0FN13qKqw+pyvF
	 Yg3UyUB+0tkHt2oPvqWRxOLKeBBCSf1coJcfbtFglUJW+ttMIscAIrIKtImULw4T76eh8
	 pzWVka7eydjP76CeS+1ALNej062xLBn6bzuE65N9kIPqFFIeC/sJzzda4wNZw2IVOnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eepvr12S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06CA606A32D;
	Thu, 10 Dec 2026 03:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eepvr12S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2791F0092B;
	Thu, 10 Dec 2026 03:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872738;
	bh=al6+AZHrtEYMEsL8Hv+Unxj+ZZz7bjvSP7mGMbxWhZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eepvr12S6gjGpihzAgL0I4poE9tauzzpTFl6AtFvE3+tJ0NTbDLAXPL4kHqEzqyIx
	 MMXyl3YpNPeZ9oMcpJAsAE+nMlDUnqV81lH9CxGiFKpeN5wpxIRxEaLlOP/oX8yVM2
	 q5NFYd6iy9unEAl6EyqVgPVO+0s4rDe8Ynw+ZflH7ctrqV+ePW+q5Ur3JuXxOveuwb
	 6ndB7NW2wu69lfi3lsYtgMslY1JFV6U+os1Udu0V99UaIrnzM3ReG+ByDcJ1d42WkC
	 ggDVC9XX+nyQ5Ae//27xtnTKrghlc3h6V9vgQl5IQVGUGyYe91Qq8LF+6ZM36iQAdO
	 4t3sSi2fbmUkA==
Message-ID: <sashiko-outbox-260055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] HID: add support for the Xiaomi Elish detachable
 keyboard
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianfeng Liu" <liujianfeng1994@gmail.com>, linux-input@vger.kernel.org, linux-usb@vger.kernel.org, devicetree@vger.kernel.org
Cc: bpf@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261210025628.3190701-4-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
 <20261210025628.3190701-4-liujianfeng1994@gmail.com>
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
Date: Thu, 10 Dec 2026 03:18:58 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] HID: xiaomi-elish: missing child PM callback and wakeup/idle
  forwarding
- [Medium] HID: xiaomi-elish: returning -EBUSY in elish_suspend() loops
  autosuspend
- [Medium] HID: xiaomi-elish: elish_probe() races driver_input_lock via
  query_work
- [Medium] HID: xiaomi-elish: stale notified_state drops notification
  after poll
- [Medium] HID: xiaomi-elish: elish_remove() stalls 1000 ms on
  teardown/unload
- [Medium] hid: elish_child_power() leaks USB runtime PM usage count on
  hidraw detach
- [Low] HID: xiaomi-elish: split reply_lock in elish_query() drops late
  replies
- [Low] hid: elish_raw_event() drops short reports via legacy
  hid_input_report()
- [Low] HID: xiaomi-elish: elish_raw_event() return 1 and
  HID_CONNECT_DRIVER reparse
--

commit 8ecc2db6fb6eb3525f104abd8c2e87a4e0fe925e
Author: Jianfeng Liu <liujianfeng1994@gmail.com>

HID: add support for the Xiaomi Elish detachable keyboard

This commit adds a HID driver for the Xiaomi Elish USB keyboard MCU that
claims the physical interfaces and dynamically creates or destroys
BUS_VIRTUAL child HID devices based on MCU attach/detach replies.

> diff --git a/drivers/hid/hid-xiaomi-elish.c b/drivers/hid/hid-xiaomi-elis=
h.c
> new file mode 100644
> index 0000000000000..428ddbf8bfa22
> --- /dev/null
> +++ b/drivers/hid/hid-xiaomi-elish.c

[ ... ]

> +static int elish_child_power(struct hid_device *child, int level)
> +{
> +	return hid_hw_power(child->driver_data, level);
> +}

[Severity: Medium]
Can forwarding .power here leak a USB runtime PM usage reference on the
physical interface when a child's /dev/hidrawX node is open across cover
detach?

When userspace opens the virtual child's hidraw node, hidraw_open() calls
hid_hw_power(dev->hid, PM_HINT_FULLON), which delegates through
usbhid_power() to usb_autopm_get_interface().  If the cover detaches while
that descriptor is still open, elish_destroy_child() -> hidraw_disconnect()
-> drop_ref(hidraw, 1) calls hid_hw_close() without calling
hid_hw_power(hidraw->hid, PM_HINT_NORMAL), and the later hidraw_release()
skips PM_HINT_NORMAL because hidraw->exist is already 0.  Because the
physical usb_interface stays bound across child teardown and recreation,
each such detach permanently leaks +1 on intf->dev.power.usage_count.

Since elish_child_raw_request() and elish_child_output_report() already
bracket transfers with usb_autopm_get/put_interface(), omitting .power from
elish_child_ll_driver (or tracking and releasing per-child power references
on teardown) would avoid the leak.

[ ... ]

> +	/* Keep the DMA buffer separate from fields changed by receive callback=
s. */
> +	ret =3D hid_hw_output_report(hdev, elish->command, ELISH_QUERY_SIZE);
> +	if (ret =3D=3D ELISH_QUERY_SIZE) {
> +		wait_for_completion_timeout(&elish->reply,
> +					    msecs_to_jiffies(ELISH_REPLY_TIMEOUT_MS));
> +		spin_lock_irqsave(&elish->reply_lock, flags);
> +		ret =3D elish->state;
> +		spin_unlock_irqrestore(&elish->reply_lock, flags);
> +	} else if (ret >=3D 0) {
> +		ret =3D -EIO;
> +	}
> +	spin_lock_irqsave(&elish->reply_lock, flags);
> +	elish->pending =3D false;
> +	spin_unlock_irqrestore(&elish->reply_lock, flags);

[Severity: Low]
Can splitting the reply_lock critical section here drop a late MCU reply
that elish_raw_event() already accepted?

CPU0 (elish_query)                  CPU1 (elish_raw_event)
wait_for_completion_timeout() -> 0
spin_lock(&elish->reply_lock)
ret =3D elish->state  /* -ETIMEDOUT */
spin_unlock(&elish->reply_lock)
                                    spin_lock(&elish->reply_lock)
                                    if (elish->pending) {  /* still true */
                                      elish->state =3D state;
                                      elish->pending =3D false;
                                      complete(&elish->reply);
                                    }
                                    spin_unlock(&elish->reply_lock)
spin_lock(&elish->reply_lock)
elish->pending =3D false
spin_unlock(&elish->reply_lock)
return -ETIMEDOUT  <-- reply lost

Clearing elish->pending in the same reply_lock critical section that reads
elish->state (and in the error path) closes the window and avoids taking
reply_lock twice per query.

[ ... ]

> +	if (iface->number < ELISH_INPUT_INTERFACES) {
> +		rcu_read_lock();
> +		child =3D rcu_dereference(iface->child);
> +		if (child)
> +			hid_input_report(child, report->type, data, size, 1);
> +		rcu_read_unlock();
> +		return 1;
> +	}

[Severity: Low]
Will forwarding through legacy hid_input_report() drop short input reports?

On USB devices, hid_irq_in() calls hid_safe_input_report() with bufsize set
to urb->transfer_buffer_length so hid_report_raw_event() can zero-pad short
packets.  Because __hid_input_report() calls hdrv->raw_event() before
hid_report_raw_event() pads the buffer, passing size as bufsize via
hid_input_report() causes hid_report_raw_event() on the child to reject any
short packet with -EINVAL.  Padding short packets into a buffer sized to
the maximum input report length and calling hid_safe_input_report() matches
native usbhid behavior.

[ ... ]

> +	if (iface->number =3D=3D ELISH_NOTIFY_IF) {
> +		state =3D elish_notification_state(data, size);
> +		if (state =3D=3D -EPROTO || state =3D=3D -EBADMSG)
> +			return 0;
> +		spin_lock_irqsave(&elish->reply_lock, flags);
> +		/* Ignore repeated status echoes, including any caused by a query. */
> +		if (elish->notified_state =3D=3D state) {
> +			spin_unlock_irqrestore(&elish->reply_lock, flags);
> +			return 0;
> +		}
> +		elish->notified_state =3D state;
> +		elish->generation++;
> +		spin_unlock_irqrestore(&elish->reply_lock, flags);

[Severity: Medium]
Can elish->notified_state go stale after a recovery poll and drop the next
valid cover notification?

elish_query_work() updates elish->gate and elish->last_state from validated
poll replies, but never updates elish->notified_state.  If the cover is
connected (notified_state =3D=3D 1), a detach notification is missed, and t=
he
5-second recovery poll confirms detach, notified_state remains 1.  When the
cover is later reattached, the MCU's state =3D=3D 1 notification is dropped=
 here
as a duplicate echo, delaying reconnect until the next 5-second poll.

Updating elish->notified_state under elish->reply_lock when elish_query_wor=
k()
applies a validated state without a concurrent generation change keeps the
deduplication state in sync.

[ ... ]

> +	ret =3D hid_hw_start(hdev, HID_CONNECT_DRIVER |
> +			   (number >=3D ELISH_INPUT_INTERFACES ? HID_CONNECT_HIDRAW : 0));
> +	if (ret)
> +		goto err_put;

[Severity: Low]
Does passing HID_CONNECT_DRIVER here together with returning 1 from
elish_raw_event() cause every physical report to be parsed unnecessarily?

elish_driver defines neither .event nor .report, yet HID_CONNECT_DRIVER sets
HID_CLAIMED_DRIVER on all four physical interfaces, allocating unused
report->field_entries and making hid->claimed !=3D HID_CLAIMED_HIDRAW true =
on
the vendor interfaces.  On the input interfaces, __hid_input_report() only
skips hid_report_raw_event() when raw_event() returns a negative value, so
returning 1 falls through and runs full hid_process_report() parsing a
second time in interrupt context on the physical device.

Omitting HID_CONNECT_DRIVER and returning a negative value (such as -1) from
elish_raw_event() on input interfaces avoids the duplicate parsing.

[ ... ]

> +	mutex_lock(&elish->lock);
> +	elish->interfaces[number] =3D iface;
> +	if (number =3D=3D ELISH_COMMAND_IF) {
> +		memset(&elish->gate, 0, sizeof(elish->gate));
> +		elish_invalidate_state(elish);
> +		mod_delayed_work(system_freezable_wq, &elish->query_work, 0);
> +		hid_info(hdev, "MCU hotplug monitor active; recovery poll=3D%u ms\n",
> +			 ELISH_POLL_INTERVAL_MS);
> +	} else if (elish->gate.attached) {
> +		/* The input interfaces may probe after the MCU query completed. */
> +		mod_delayed_work(system_freezable_wq, &elish->query_work, 0);
> +	}
> +	mutex_unlock(&elish->lock);
> +	return 0;

[Severity: Medium]
Can queueing query_work with delay 0 before hid_device_probe() releases
hdev->driver_input_lock drop the initial MCU reply?

CPU0 (hid_device_probe)             CPU1 (elish_query_work)
down(&hdev->driver_input_lock)
elish_probe()
  mod_delayed_work(..., 0)
  mutex_unlock(&elish->lock)
                                    mutex_lock(&elish->lock)
                                    hid_hw_output_report() /* sends A1 */
                                    <irq> __hid_input_report()
                                      down_trylock(driver_input_lock)
                                        <-- -EBUSY, A2 reply dropped
up(&hdev->driver_input_lock)

Because elish_probe() never calls hid_device_io_start(hdev), the initial
query can time out after 1000 ms, log a warning, and withhold input devices
until the 5-second recovery poll.  Calling hid_device_io_start(hdev) before
queueing query_work avoids this race.

[ ... ]

> +	mutex_lock(&elish->lock);
> +	if (iface->number =3D=3D ELISH_COMMAND_IF) {
> +		elish_invalidate_state(elish);
> +		memset(&elish->gate, 0, sizeof(elish->gate));
> +		for (i =3D 0; i < ELISH_INPUT_INTERFACES; i++)
> +			if (elish->interfaces[i])
> +				elish_destroy_child(elish->interfaces[i]);
> +	} else if (iface->number < ELISH_INPUT_INTERFACES) {
> +		elish_destroy_child(iface);
> +	}
> +	elish->interfaces[iface->number] =3D NULL;
> +	if (elish->interfaces[ELISH_COMMAND_IF])
> +		mod_delayed_work(system_freezable_wq, &elish->query_work, 0);
> +	mutex_unlock(&elish->lock);

[Severity: Medium]
Does queuing query_work during interface removal stall teardown for 1000 ms
on module unload or USB disconnect?

On rmmod, driver_detach() removes bound interfaces in LIFO order, so
interface 3 is removed right before interface 2:

CPU0 (rmmod / driver_detach)        CPU1 (elish_query_work)
elish_remove(if3)
  mod_delayed_work(..., 0)
                                    mutex_lock(&elish->lock)
                                    hid_hw_output_report() /* sends A1 */
                                    wait_for_completion_timeout(&reply)
hid_device_remove(if2)
  down(&hdev->driver_input_lock)
  elish_remove(if2)
    mutex_lock(&elish->lock)
      <-- blocks on CPU1
                                    <irq> __hid_input_report(if2)
                                      down_trylock(driver_input_lock)
                                        <-- -EBUSY, stalls 1000 ms

Because hid_device_remove() holds driver_input_lock while elish_remove()
waits on elish->lock, the reply cannot be delivered and elish_query() sits
until the full 1000 ms timeout expires.  Skipping mod_delayed_work() during
removal and aborting/completing any pending elish->reply before acquiring
elish->lock when removing ELISH_COMMAND_IF avoids the stall.

[ ... ]

> +static int elish_suspend(struct hid_device *hdev, pm_message_t message)
> +{
> +	/* USB runtime resume can leave the MCU in a persistent TRX fault. */
> +	return PMSG_IS_AUTO(message) ? -EBUSY : 0;
> +}

[Severity: Medium]
Does returning -EBUSY for autosuspend here cause an endless periodic
autosuspend retry loop while the tablet is idle?

Because neither elish_probe() nor elish_query_work() retains a runtime PM
usage reference, all interfaces sit at usage_count =3D=3D 0.  Every
autosuspend_delay_ms (default 2 seconds), autosuspend_check() arms
dev->power.suspend_timer, usb_runtime_suspend() -> hid_suspend() ->
elish_suspend() returns -EBUSY, hid_suspend() rolls back via
hid_resume_common() -> hid_restart_io(), usb_runtime_suspend() refreshes
last_busy via usb_mark_last_busy(), and rpm_suspend() immediately re-arms
the timer.

Holding a runtime PM reference via hid_hw_power(hdev, PM_HINT_FULLON) in
elish_probe() and releasing it with PM_HINT_NORMAL in elish_remove() keeps
usage_count > 0 so autosuspend_check() prevents the timer from being armed
at all while still allowing system sleep.

> +static struct hid_driver elish_driver =3D {
> +	.name =3D "xiaomi-elish",
> +	.id_table =3D elish_devices_table,
> +	.probe =3D elish_probe,
> +	.remove =3D elish_remove,
> +	.raw_event =3D elish_raw_event,
> +	.suspend =3D pm_ptr(elish_suspend),
> +};

[Severity: Medium]
Are system suspend, resume, and reset_resume callbacks ever delivered to
the BUS_VIRTUAL child HID devices?

hid_bus_type defines no dev_pm_ops, so HID drivers only receive .suspend,
.resume, and .reset_resume when the parent driver calls
hid_driver_suspend(), hid_driver_resume(), and hid_driver_reset_resume().
Because elish_suspend() returns 0 without forwarding to iface->child and
elish_driver omits .resume and .reset_resume, resuming with the cover
attached never invokes mt_reset_resume() or hid_generic_reset_resume()
(elish_create_child() sees iface->child is already non-NULL).  After a USB
reset-resume or power loss across sleep, mt_reset_resume() never calls
mt_release_contacts() or mt_set_modes(), which can leave stuck touch slots
or leave a Win8 precision touchpad stuck in mouse-emulation mode.

Two related gaps show up on the same path: elish_child_ll_driver omits
.may_wakeup (so hid_hw_may_wakeup() checks the usb_interface instead of the
usb_device via usbhid_may_wakeup()) and .idle (making hid_hw_idle() in
mt_resume() a no-op).  Without .resume and .reset_resume invalidating
notified_state and gate.detach_pending and scheduling an immediate
query_work, cover changes during sleep also wait up to 5 seconds for the
recovery poll and a pre-sleep detach_pending timestamp can bypass the
two-query debounce.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210025628.3190=
701-1-liujianfeng1994@gmail.com?part=3D3
