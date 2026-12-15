Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304023;
	b=VxusSteAFq0JRTgWkQUsKetRR6hBcmaDI4gcO7TcRH7R4iToJ3kgqxOnTX2EXy2KVuji
	 pYvvEFZ51rUrbwfCF9eAFlxg2N5Uro7hbj1OJjKjgbetwJo+pUQNRkeXL+/Jyc2ybH0AC
	 z/mU14goW2tbtv05FkTRmWWrel5tqLDqNvRtzoZZ71xjK90DglGUH+gcntyV0CkFPY9Bl
	 HGjvTeN8yql9o3A3N3nbfD2PI90WgeBIY3lbOib8qU9DRn5U6MFSxpID1xCRIQFnlJ5JV
	 /JAbdiclKvNLS7SWfC+551L9Z9k6bcSFs9aAYPigXP0FxFa4UVLMjPaIgMJaRilABOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1ii1Iu+R3j6AjsouQyv6netOstZH/cR3SiB8+mL6qNw=;
	b=sAfl2+XshcZUNCncEIeS2NHol0sIVO7GM2JQT3wdTrb5ckt1h5gD4zWgOFh2LaRLGoZN
	 6vo+8HW1g3jPANHT2N5gslmd2VUS2GwnDQm7QI1CYhi8kPEdlnkN9PUqY3XduGfD9zeLw
	 axT3j0Vc6r37M/PJD3K6goOAEIxerFQC1lapUGfN/x3Np4TGVOHdkCnHvzhblIGANdfqm
	 XVmU2HfnH5+rfMpT9SLum8ujVjRkM07h5KcT800CtUeMIfFjYuCFVEMYAT36BI7xhXOlO
	 gMRL7itfIxRhH0O96AOK1HWPzCwtjb/de29ANRvF+sxAmbo0IlUuOIgianCGrwoSo8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gav0pmhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C97606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:07:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gav0pmhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1FF1F01564;
	Tue, 15 Dec 2026 03:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304022;
	bh=1ii1Iu+R3j6AjsouQyv6netOstZH/cR3SiB8+mL6qNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gav0pmhXg6mdo/ozikRKkDD8aA816RxZ7/RvWEb72q7W40Z3Kx+Is2jOjEjxYflEm
	 jPNSDCiBefvjrEmQ195h3Sl+HhklQN6I8LYkuQKs6KK7NUp7jhsP9ft0dn9GGh5u1W
	 dT7dhJZR5826M8Gnwn7aSgcJzf1nl4cwE8HU8DreB47y9mbkjbiNbXgp8efq2NayxZ
	 7n5LhsqhVsYKTCjw5IREaQn/8XQc/hy6qpow+U8DsY0bINI4sVngvUtl8TPzeDWpDl
	 jUWNQK4PxO4GU3Q74I6qeQxJcHDVCyWGEwaRAOa2SOn+j4k7YQNe1xN4UgxhMxXsVP
	 D0IjjCBqsG/JQ==
Message-ID: <sashiko-outbox-269895@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 05/20] HID: asus: add gamepad configuration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-6-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-6-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:07:02 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] HID: asus: 0-delay resume_work re-enters usb_runtime_resume()
  during resume
- [Medium] HID: asus: UAF from unprotected rcu_access_pointer() deref in
  reset_resume
- [Medium] HID: asus: shared resume_work causes runtime PM wakeup loop
  and extra I/O
- [Low] HID: asus: hid_hw_power() called under ally_prefs.lock breaks
  lock order
--

commit 51fdfce7bd7583dc15c58a948c4d48b1394b7a50
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add gamepad configuration

This commit adds ROG Ally gamepad capability detection, persistent
configuration state with an xbox_controller sysfs attribute, and a ready
check with deferred configuration restore on reset-resume.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index aa91c27246012..c6889b0fe2fa5 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -510,11 +524,25 @@ static void ally_release_vendor_keys(struct input_d=
ev *input)
>  	input_sync(input);
>  }
> =20
> +static int ally_get_endpoint_address(struct hid_device *hdev);
> +static int hid_asus_ally_init(struct hid_device *hdev);
> +
>  static void ally_resume_work_fn(struct work_struct *work)
>  {
>  	struct ally_intf *intf =3D container_of(work, struct ally_intf,
>  					      resume_work.work);
> =20
> +	/*
> +	 * On the configuration interface re-apply the stored configuration.
> +	 * hid_asus_ally_reset_resume() only ran the ready handshake: it cannot
> +	 * send the configuration commands itself because reset-resume runs
> +	 * while the parent USB device is still RPM_RESUMING, where taking a
> +	 * runtime PM reference would deadlock. This work runs in process
> +	 * context, where runtime PM is safe.
> +	 */
> +	if (ally_get_endpoint_address(intf->hdev) =3D=3D HID_ALLY_INTF_CFG_IN)
> +		hid_asus_ally_init(intf->hdev);
> +
>  	/*
>  	 * Force release vendor buttons to prevent stuck keys on resume
>  	 * (workaround for Ally X USB re-probing during suspend/resume).

[Severity: Medium]
Can sharing intf->resume_work between normal resume and reset-resume
cause a continuous runtime PM wakeup loop?

asus_resume() schedules intf->resume_work with a 500 ms delay on every
normal and runtime autosuspend resume, and asus_driver has no .suspend
callback to cancel it.  When autosuspend_delay_ms is under 500 ms, the
device autosuspends before the work fires; ally_resume_work_fn() then
calls hid_asus_ally_init() -> hid_hw_power(PM_HINT_FULLON), which
synchronously runtime-resumes the device and re-arms resume_work via
asus_resume(), repeating every 500 ms and draining battery.  Even with
longer delays, every normal runtime resume unnecessarily re-sends the
configuration feature reports.

ally_resume_work_fn() also ignores any error returned by
hid_asus_ally_init().  Separating reset-resume configuration restore from
the normal resume key-release work (or applying it directly without
runtime PM during reset-resume) would avoid both problems.

[ ... ]

> @@ -884,6 +958,313 @@ static int ally_get_endpoint_address(struct hid_dev=
ice *hdev)
>  	return ep->desc.bEndpointAddress;
>  }
> =20
> +static struct ally_prefs {
> +	/*
> +	 * Guards every field below, including across the feature report.
> +	 * Lock order: take the hid_hw_power() PM reference before this lock,
> +	 * never while holding it - hid_hw_power(FULLON) can synchronously
> +	 * runtime-resume the interface and the resume path
> +	 * (hid_asus_ally_reset_resume()) takes this lock, which would
> +	 * self-deadlock. Inside this lock only cmd_lock may be taken.
> +	 */
> +	struct mutex lock;

[ ... ]

> +static int ally_check_capability(struct hid_device *hdev,
> +				  enum ally_command_codes check_cmd)
> +{

[ ... ]

> +	ret =3D ally_gamepad_send_receive_packet(hdev, buf, buf_len);

[ ... ]

> +static int ally_set_xbox_controller(struct hid_device *hdev, bool enable=
d)
> +{

[ ... ]

> +	ret =3D ally_gamepad_send_packet(hdev, buf, buf_len);

[Severity: Low]
Do ally_check_capability() and ally_set_xbox_controller() violate the
lock-ordering rule documented on ally_prefs.lock?

Both functions run under ally_prefs.lock, yet ally_check_capability()
calls ally_gamepad_send_receive_packet() and ally_set_xbox_controller()
calls ally_gamepad_send_packet() -> ally_dev_set_report() ->
asus_kbd_set_report(), both of which call hid_hw_power().  Current
callers already hold an outer PM_HINT_FULLON reference so this does not
deadlock today, but it adds redundant PM transitions and creates a
self-deadlock trap for any future caller that does not hold an outer PM
reference.  Using ally_gamepad_send_receive_packet_locked() and a no-PM
set-report helper under ally_prefs.lock would keep the lock order intact.

[ ... ]

> @@ -1189,7 +1607,32 @@ static int hid_asus_ally_reset_resume(struct hid_d=
evice *hdev, struct ally_intf
>  	if (ep !=3D HID_ALLY_INTF_CFG_IN)
>  		return 0;
> =20
> -	return hid_asus_ally_init(hdev);
> +	/*
> +	 * The sysfs attributes stay live across suspend: hold the lock while
> +	 * running the ready handshake so xbox_controller_store() cannot
> +	 * interleave its set report between the check-ready set and get
> +	 * report, or send a command before the MCU is ready.
> +	 *
> +	 * Use the no-PM locked handshake: reset-resume runs while the parent
> +	 * USB device is still RPM_RESUMING, so taking a runtime PM reference
> +	 * here with hid_hw_power() would deadlock the resume thread.
> +	 */
> +	scoped_guard(mutex, &ally_prefs.lock)
> +		ret =3D ally_gamepad_check_ready_locked(hdev);
> +
> +	if (ret < 0) {
> +		hid_err(hdev, "ROG Ally device is not ready: %d\n", ret);
> +		return ret;
> +	}
> +
> +	/*
> +	 * Re-applying the stored configuration needs runtime PM, so defer it
> +	 * to the resume work, which runs in process context where taking a
> +	 * PM reference is safe.
> +	 */
> +	schedule_delayed_work(&intf->resume_work, 0);
> +
> +	return 0;
>  }

[Severity: High]
Can scheduling resume_work with a 0 delay from hid_asus_ally_reset_resume()
re-enter usb_resume_both() concurrently during system resume?

When the ROG Ally USB device was runtime-suspended before system sleep,
dpm_resume_early() re-enables runtime PM while udev's runtime_status is
still RPM_SUSPENDED.  usb_resume() then runs usb_resume_both() before
calling pm_runtime_set_active().  If the kworker runs while
usb_resume_both() is still resuming the remaining interfaces:

dpm_resume (CPU0)                  kworker (CPU1)
usb_resume()
  usb_resume_both(udev, PMSG_RESUME)
    udev->reset_resume =3D 1
    usb_resume_interface(cfg_intf)
      hid_asus_ally_reset_resume()
        schedule_delayed_work(..., 0)
                                   ally_resume_work_fn()
                                     hid_asus_ally_init()
                                       hid_hw_power(PM_HINT_FULLON)
                                         rpm_resume(&udev->dev, 0)
                                           usb_runtime_resume()
                                             usb_resume_both()  <-- re-entry
                                             udev->reset_resume =3D 0
    usb_resume_interface(next_intf)  <-- sees reset_resume =3D=3D 0

Because usb_runtime_resume() does not hold device_lock(&udev->dev), both
threads run usb_resume_both() concurrently on the same usb_device, and
the autoresume thread can clear udev->reset_resume before the system
resume loop reaches the remaining interfaces.  Since the device is
already powered during reset-resume, applying the stored configuration
directly with a no-PM helper would avoid scheduling resume_work.

[Severity: Medium]
Can schedule_delayed_work(&intf->resume_work, 0) cause a use-after-free
on intf when racing with driver unbind?

asus_reset_resume() loads drvdata->ally with rcu_access_pointer() outside
rcu_read_lock(), relying on hid_asus_ally_reset_resume() never
dereferencing intf.  Because hid_driver_reset_resume() does not hold
device_lock(&hdev->dev) or hdev->driver_input_lock, a concurrent HID
driver unbind can free intf while hid_asus_ally_reset_resume() sleeps in
ally_gamepad_check_ready_locked():

CPU0                               CPU1
hid_driver_reset_resume()
  asus_reset_resume()
    rcu_access_pointer(drvdata->ally)
    hid_asus_ally_reset_resume()
      ally_gamepad_check_ready_locked()
        (sleeps in USB transfer)
                                   hid_device_remove()
                                     asus_remove()
                                       hid_asus_ally_terminate()
                                       ally_free() -> kfree_rcu(intf)
                                   (RCU grace period elapses, intf freed)
      schedule_delayed_work(&intf->resume_work, 0)  <-- use-after-free

Reloading drvdata->ally with rcu_dereference() inside rcu_read_lock()
around schedule_delayed_work(), as asus_resume() does, would keep intf
alive for the dereference.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D5
