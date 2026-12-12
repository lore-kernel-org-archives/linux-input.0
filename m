Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114620;
	b=glhG1s6Y/R/YmkVS1frt/tNKmChAaAPGXhUBXXUflAxRcxFMovWPrSfHztTVXfDUnf1n
	 blG1O8N1awDMcoKmxjGPJE0pYRiu/jTX8x/e2L5awVCxdcAAR2nGfEoW2hk4kRs0ZLLnp
	 hiby5v2GK0WFwS0lQnASF+OD80ZRMFbV8YVy9KAADFrjMCzhYZCqg707Kq7D6zOPTvU56
	 FdZ6Lwwg+zHTU+H2HJt3R1XHlYg3InfVhmN82nUVj2TJKjv2H3CBKDcsY7iZ8cHwZV1zT
	 cl4pNLKJWW0tndNtcHiGeHaP2CuS+rYmSopmudgsBwaSo2Y/A/ERN4gd3jJx/SF2tFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114620;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pbrwqIorf6IRtwOA1/Ewx5UtXAYj+oW8w6vFAHcGp68=;
	b=URAAYc686EbIFAEZP/J65ungElXi1Sxq/OAPkesQ371rMrclt/NCFyYOpMxLcnRlBHj2
	 /REEQQ6kYN5BFbRxx6mw9lUW567tT0MQn1RlFYFerFX7F8xUaPMOMBsHJAEYyW9cDq5h7
	 g9D2vQT1yC/q7R2XD+rFq9HrMvmvJRdW14mA5bUB1VXROj4akHuOlns1p2uoDmEB4W2Ux
	 Z8wTVuFB9BxjYSLhsnLBGfj9SItUt5Z8R/UzUVyB2TJAgf37e5HIDyETXM93Wh0ZeNCFg
	 iuiY+7n0ht9x/gaErRtVfowHV4NFdXUumDbKpAeIqIMUPhjfnm26Nsg9L0JEiEGYTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPDroYEj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312E1606A325;
	Sat, 12 Dec 2026 22:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPDroYEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94DF1F00936;
	Sat, 12 Dec 2026 22:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114620;
	bh=pbrwqIorf6IRtwOA1/Ewx5UtXAYj+oW8w6vFAHcGp68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPDroYEjSMfxR2dawpi/ywfQvC2CRhKLcDeWwqxqgfaNqsXBRKFlkmHv/pFMvL1qX
	 /8u9rLM3VypLNpm+FAGpGQ1tBdnDWCynLLf5mabIPXRuDTFMsGeFSTRdhwrzoagUPQ
	 P76HLstjBQyOJXunjvQInWJ5A4eo3Vg4VQTFBBhJzGaBYZwc3Xsk/OfL5sSzejZZ2Z
	 sywHOntCSl7/cj81AyHFQUKuIjWkbvdZXRECucwmmQ3TORURmwArZ45D+GR5ebj3h1
	 Dm5rJQbX84dU9GWDR6DXnSFsKZotYZu6RFQjkWMqr1UwFU0Mw44ZUhmybCbLF8TDYX
	 yGEN8VBW/OGFg==
Message-ID: <sashiko-outbox-266090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/16] HID: ft260: workaround for TN_189 errata
 endpoint STALL after enumeration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-input@vger.kernel.org, linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261212220222.26874-12-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
 <20261212220222.26874-12-michael.zaidman@gmail.com>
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
Date: Sat, 12 Dec 2026 22:30:19 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [Medium] HID: ft260: insufficient reset lock timeout in
  ft260_reset_and_rebind()
- [Medium] HID: ft260: swallowed -ENOMEM in ft260_check_intr_ep_health()
- [Medium] HID: ft260: uncapped zero-backoff reset loop on ordered
  ft260_reset_wq
- [Medium] HID: ft260: 100 ms stall per healthy interface in
  ft260_check_intr_ep_health()
- [Medium] HID: ft260: ft260_reset_and_rebind() aborts recovery on
  autosuspended device
- [Medium] HID: ft260: ft260_reset_wq lacks WQ_FREEZABLE and races with
  suspend
- [Low] HID: ft260: ignored -ENOMEM from ft260_schedule_reset() in
  ft260_probe()
- [Low] HID: ft260: ft260_reset_and_rebind() forcibly binds all USB
  interfaces
- [Low] HID: ft260: interrupt IN URB race when hid_hw_start() precedes
  health check
--

commit 482318886ba04af66e53555a9949f22bee2db006
Author: Michael Zaidman <michael.zaidman@gmail.com>

HID: ft260: workaround for TN_189 errata endpoint STALL after enumeration

This commit adds a workaround for FTDI errata TN_189 by probing the
interrupt IN endpoint and device responsiveness during ft260_probe(),
then unbinding, resetting, and rebinding the USB device on a dedicated
workqueue when a stalled or unresponsive state is detected.

Link: https://ftdichip.com/wp-content/uploads/2026/05/TN_189-FT260-Errata-T=
echnical-Note.pdf

> diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
> index 6a16221c0b4a6..8a623efee649e 100644
> --- a/drivers/hid/hid-ft260.c
> +++ b/drivers/hid/hid-ft260.c

[ ... ]

> @@ -2418,15 +2485,307 @@ static int ft260_uart_probe(struct ft260_device =
*dev,

[ ... ]

> +static void ft260_reset_and_rebind(struct work_struct *ws)
> +{

[ ... ]

> +	for (attempt =3D 0; attempt < 10; attempt++) {
> +		ret =3D usb_lock_device_for_reset(usbdev, NULL);
> +		if (ret >=3D 0)
> +			break;
> +		if (ret =3D=3D -ENODEV || ret =3D=3D -EHOSTUNREACH) {
> +			dev_dbg(&usbif->dev,
> +				"device gone before reset (%d), abort\n", ret);
> +			ft260_chip_reset_done(rw->chip);
> +			goto out;
> +		}
> +		/* -EBUSY: someone else holds the lock; retry. */
> +	}

[Severity: Medium]
Should -EHOSTUNREACH from usb_lock_device_for_reset() really abort recovery
as if the device were disconnected?

usb_lock_device_for_reset() returns -EHOSTUNREACH specifically when
udev->state =3D=3D USB_STATE_SUSPENDED.  Because usbhid sets
.supports_autosuspend =3D 1 and stays bound with no open HID client after
ft260_probe() returns -ENODEV, a device with USB autosuspend enabled can
suspend before ft260_reset_and_rebind() runs, stranding the stalled chip in
an unusable state.  Resuming and pinning runtime PM on usbdev before
locking for reset would prevent this.

> +	if (ret < 0) {
> +		dev_err(&usbif->dev,
> +			"failed to acquire USB device lock for reset after %d attempts: %d\n",
> +			attempt, ret);
> +		ft260_chip_reset_done(rw->chip);
> +		goto out;
> +	}

[Severity: Medium]
Is the 10-attempt retry budget (~10 seconds) enough when control transfers
stop responding during enumeration?

usb_set_configuration() holds the usbdev lock across both interfaces.
After interface 0 fails fast in ft260_probe() and queues the reset,
usb_set_configuration() moves on to interface 1, where usbhid_probe() runs
blocking control transfers before ft260_probe() is reached: usb_string() on
iSerialNumber (up to 10 seconds if non-zero), then hid_add_device() ->
usbhid_parse(), which runs hid_set_idle() (5 seconds) and
hid_get_class_descriptor() (4 retries x 5 seconds).

As a result, hub_event() can hold the usbdev lock for 25 to 35 seconds.
ft260_reset_and_rebind() then gives up with -EBUSY and clears
reset_pending, while interface 1 fails inside usbhid_probe() without ever
invoking ft260_probe(), leaving the device unrecovered until replugged.

[ ... ]

> +	actconfig =3D usbdev->actconfig;
> +	for (i =3D 0; actconfig && i < actconfig->desc.bNumInterfaces; i++) {
> +		struct usb_interface *intf =3D actconfig->interface[i];
> +
> +		if (intf && intf->dev.driver)
> +			device_release_driver(&intf->dev);
> +	}

[ ... ]

> +	actconfig =3D usbdev->actconfig;
> +	for (i =3D 0; actconfig && i < actconfig->desc.bNumInterfaces; i++) {
> +		struct usb_interface *intf =3D actconfig->interface[i];
> +
> +		if (!intf)
> +			continue;
> +		ret =3D device_attach(&intf->dev);
> +		if (ret < 0)
> +			dev_err(&intf->dev,
> +				"failed to rebind USB interface: %d\n", ret);
> +	}

[Severity: Low]
Can this rebind loop attach drivers to USB interfaces that were
intentionally left unbound?

The pre-reset loop unbinds interfaces with a driver without recording which
ones were bound, and the post-reset loop calls device_attach() on every
interface in actconfig.  Unlike device_initial_probe(), device_attach()
does not check drivers_autoprobe, so it overrides drivers_autoprobe=3D0 or a
manually unbound sibling interface.  Recording which interfaces were
actually unbound before usb_reset_device() and rebinding only those matches
USB core's rebind_marked_interfaces() behavior.

[ ... ]

> +static int ft260_schedule_reset(struct usb_interface *usbif)
> +{

[ ... ]

> +	INIT_WORK(&rw->work, ft260_reset_and_rebind);
> +	queue_work(ft260_reset_wq, &rw->work);

[Severity: Medium]
What happens if an FT260 chip fails to recover across consecutive resets?

ft260_reset_and_rebind() clears reset_pending before device_attach(), which
synchronously probes the interfaces again and immediately re-queues work
with no backoff delay and no retry cap.  On a persistently faulty chip or
port, this spins in an infinite loop of USB port resets, udev unbind/rebind
uevents, and non-ratelimited hid_warn() messages from
ft260_check_intr_ep_health() and ft260_check_dev_responsive().

In addition, because ft260_reset_wq is allocated with
alloc_ordered_workqueue(), a single worker serializes all chips
system-wide, so one stuck or looping chip polling
usb_lock_device_for_reset() for up to 10 seconds head-of-line blocks
recovery of other attached FT260 chips even though reset_pending already
serializes per chip.  Using a concurrent unbound workqueue, delayed_work
backoff, and ratelimited warnings would avoid both issues.

[ ... ]

> +static int ft260_check_intr_ep_health(struct hid_device *hdev)
> +{

[ ... ]

> +	pipe =3D usb_rcvintpipe(usbdev, ep->bEndpointAddress);
> +	ret =3D usb_interrupt_msg(usbdev, pipe, buf, FT260_REPORT_MAX_LEN,
> +				&actual_length, 100);
> +	kfree(buf);

[Severity: Medium]
Does this 100 ms timeout add an unconditional 100 ms stall to every healthy
interface probe?

On a freshly enumerated healthy FT260, an idle I2C or UART interface has no
pending interrupt IN report and continuously NAKs IN tokens, so
usb_start_wait_urb() sleeps for the full 100 ms before returning
-ETIMEDOUT.  Because usb_set_configuration() probes interfaces sequentially
under the usbdev lock on usb_hub_wq, every healthy dual-interface chip
incurs a 200 ms blocking stall during enumeration and module load.  A
STALLed full-speed interrupt endpoint returns -EPIPE on the first IN token
within ep->bInterval, so scaling the timeout to ep->bInterval would avoid
most of this delay.

> +	if (ret =3D=3D -EPIPE) {
> +		hid_warn(hdev,
> +			 "interrupt IN ep %#x halted (TN_189 errata), scheduling USB reset an=
d rebind\n",
> +			 ep->bEndpointAddress);
> +		return -ENODEV;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does ft260_check_intr_ep_health() swallow -ENOMEM from usb_interrupt_msg()?

usb_interrupt_msg() delegates to usb_bulk_msg(), which allocates a URB with
usb_alloc_urb() and returns -ENOMEM on failure before any transfer reaches
the wire.  Unlike ft260_check_dev_responsive(), this helper only checks for
-EPIPE and returns 0 on all other negative errors, letting ft260_probe()
bind a potentially halted interface under memory pressure instead of
failing with -ENOMEM.

[ ... ]

> @@ -2442,18 +2801,51 @@ static int ft260_probe(struct hid_device *hdev, c=
onst struct hid_device_id *id)

[ ... ]

>  	ret =3D hid_hw_start(hdev, 0);
>  	if (ret) {
>  		hid_err(hdev, "failed to start HID HW\n");
> -		goto hid_fail;
> +		goto err_probe_end;
>  	}
> =20
> +	/*
> +	 * TN_189 errata workaround: bail out fast on a broken device so
> +	 * that hub_event releases the device lock quickly, allowing the
> +	 * scheduled reset work to acquire it and recover the device.
> +	 */
> +	ret =3D ft260_check_intr_ep_health(hdev);

[Severity: Low]
Can ft260_check_intr_ep_health() still race with usbhid's interrupt IN URB
when hid_hw_start() runs first?

When HID_QUIRK_ALWAYS_POLL is configured (for example via usbhid.quirks),
usbhid_start() already calls hid_start_in() to submit usbhid->urbin during
hid_hw_start().  On a stalled endpoint, usbhid->urbin completes with -EPIPE
and schedules hid_reset() -> usb_clear_halt() concurrently with the URB
from usb_interrupt_msg(), violating usb_clear_halt()'s requirement that
endpoint URBs be unlinked first.  Neither health check depends on
hid_hw_start(), so moving them before hid_hw_start() avoids the race.

> +	if (ret =3D=3D -ENODEV) {
> +		ft260_schedule_reset(usbif);
> +		goto err_hid_stop;
> +	}
> +	if (ret)
> +		goto err_hid_stop;
> +
> +	ret =3D ft260_check_dev_responsive(hdev);
> +	if (ret =3D=3D -ENODEV) {
> +		ft260_schedule_reset(usbif);
> +		goto err_hid_stop;
> +	}

[Severity: Low]
Is the -ENOMEM return value from ft260_schedule_reset() intentionally
ignored at both call sites?

If kmalloc_obj(*rw, GFP_KERNEL) fails inside ft260_schedule_reset(), no
reset work is queued, ft260_probe() returns -ENODEV, and nothing is logged
to contradict the earlier hid_warn() stating that a reset was scheduled,
leaving the stalled device unrecovered.  Propagating or logging the failure
(or embedding the work_struct in struct ft260_chip) avoids silently
dropping it.

[ ... ]

> @@ -2645,6 +3044,12 @@ static int __init ft260_driver_init(void)
>  		goto err_reg_driver;
>  	}
> =20
> +	ft260_reset_wq =3D alloc_ordered_workqueue("hid-ft260-reset", 0);
> +	if (!ft260_reset_wq) {
> +		ret =3D -ENOMEM;
> +		goto err_reg_driver_unreg;
> +	}

[Severity: Medium]
Should ft260_reset_wq be allocated with WQ_FREEZABLE, and should the rebind
loop guard against suspend preparation?

Without WQ_FREEZABLE, freeze_kernel_threads() does not freeze or drain
ft260_reset_wq before dpm_prepare() sets defer_all_probes =3D true and marks
devices is_prepared.  Because usb_dev_prepare() leaves usbdev->state as
USB_STATE_CONFIGURED, ft260_reset_and_rebind() can still lock and reset the
device and call device_attach(&intf->dev) while suspend is in progress:

suspend                           ft260_reset_wq
freeze_kernel_threads()
  (skips ft260_reset_wq)
dpm_prepare()
  device_block_probing()
  dev->power.is_prepared =3D true
                                  ft260_reset_and_rebind()
                                    usb_lock_device_for_reset()
                                    device_release_driver(&intf->dev)
                                    usb_reset_device(usbdev)
                                    device_attach(&intf->dev)
                                      really_probe() -> -EPROBE_DEFER
                                      driver_deferred_probe_add()
...
dpm_complete()
  device_unblock_probing()
    deferred_probe_work_func()
      bus_probe_device(&intf->dev)  <-- probes without parent usbdev lock

device_attach() then logs -EPROBE_DEFER (-517) and puts the interface on
deferred_probe_pending_list; on resume, deferred_probe_work_func() probes
usb_probe_interface() without holding the parent usbdev lock
(usb_bus_type.need_parent_lock =3D true), allowing races with
usb_disconnect(), usb_reset_device(), or usb_suspend().  Allocating the
workqueue with WQ_FREEZABLE and checking !intf->dev.power.is_prepared (as
usb_rebind_intf() does) prevents this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com?part=3D11
