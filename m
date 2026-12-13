Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198327;
	b=MMKl0+jMjQMpKy8fiSoxHGGc6CojuuiZcluT1QaOpt9CTJoHYovzouJ5eHVVAax9WUzS
	 Zov6bUUK7O0kHLmKDBkicahEa449pUDBMFnA+aiSI901otW5CjW9T/wTud3VWFvR4J+TX
	 mAJUH0C7ws8N24PqC+TfnUvN/+Cslki0JQ5FQMsNkb3qYfSuEi6WVUs7kQeH6Ts7GzGJ+
	 RUSNlF2CF12japDHxrznxgrbjnvO6hnvh8HsayE0xNamy7Pb5cZsoJ+ESuqOKRqRYuDeI
	 izBds2JZjPO9R/PJGixNccVCHXQlBKgIkuprbVyRexS+DnXpwOj4GfZoAxyKyGq7Rvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198327;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lq6jJKpbrJ1bAEi3U7gd1zauB2jA2UypCVEv2LiWUZs=;
	b=4r7KzyFSBV96Cr0hd+Yy30vd1MpdUTgjXFirDnPhf4QR4hZb0fvLlS66hCXvpK/W+hDV
	 cUu72hlltb+xgSAxpkTzfLKwG40DfelQjePQhTF5g+atktptG63V7z9rXn/i6aiEqyoiL
	 xKoKslfQvY22WP0T/+xBu6Rlb1BSV7WxJf6GILrkDfVFzlvcxJ5KVBGP3Fu+vj2TamrB0
	 TZ4YfopcgouAqztlphBdXLKaz2ijxcJ0jeLaZjVhK89sDv9yggATiGPN6Czqom6Yb6tgq
	 AeOTOttx84NA2YyVl3xN/Cf17akFikoaLiGh+szv5uHOQpuliJu3O88b0Cpv1m/WOJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5K4Qavl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4FA606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5K4Qavl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F1B61F01562;
	Sun, 13 Dec 2026 21:45:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198327;
	bh=Lq6jJKpbrJ1bAEi3U7gd1zauB2jA2UypCVEv2LiWUZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5K4QavlDsoHGx8H1L38+HaNjrbrFVib/IOU/l4wpZNzOFaQvafENDEC1fJh5sGgq
	 +PZBBzMGu/2288tLCyKdcyzx2qPr/SvDpRNsgKUUVw3bh1vyMmvA7ecoN9g1tWK2v8
	 ZKEI/bOfsd3+pETSqyv/j1+BYyIuLcjGjMJxdCx5lfYlHKwds6l2e3M+4i8H4rBpml
	 +m7TMmEOz/MVD254W/FKxOAyiXEndwk92LNdqLcE5EHV3tBli7SUM+Fe1I+feS6Q7c
	 ABBDxPrN3wNtb/DCqWTIaGPArd1p+StYIJZv8p0C5vVPP+HCtn7PPjwZRHMzPJEPfm
	 KgJoGIx7xVkJA==
Message-ID: <sashiko-outbox-267318@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 04/20] HID: asus: add support for ROG Ally handhelds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-5-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-5-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:45:26 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] HID: asus: runtime PM self-deadlock in
  hid_asus_ally_reset_resume()
- [Medium] HID: asus: missing input_dev->phys setup in
  ally_x_alloc_input_dev()
- [Medium] HID: asus: ignored hid_asus_ally_raw_event() return
  duplicates vendor keys
- [Medium] HID: asus: asus_reset_resume() omits scheduling
  intf->resume_work
- [Medium] HID: asus: wrong report type/interface for FF off in
  hid_asus_ally_init()
- [Low] HID: asus: commit message contradicts conditional build and AC
  long-press code
- [Low] HID: asus: unhandled cad_state 5 in handle_ctrl_alt_del() skips
  case 0
--

commit 76661ad9922f366c6e1dd920a7777111f78a1533
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: add support for ROG Ally handhelds

This commit adds HID support for ASUS ROG Ally and Ally X handhelds in
hid-asus, including command locking via cmd_lock, ready-state probing,
vendor key handling, Ctrl+Alt+Del remapping, and a dedicated Ally X
gamepad input device.

>     - extend functionality of hid-asus if driver is enabled
>     - initialise the device to a "ready" state
>     - implement Ally X input mapping
>     - emit a single proper event for AC button long press

[Severity: Low]
Are these two bullet points accurate for this patch?

The patch modifies only drivers/hid/hid-asus.c with no Kconfig or Makefile
changes, so the ROG Ally code is compiled unconditionally rather than
controlled by a separate driver option.  Also, handle_ctrl_alt_del()
collapses the left-button Ctrl+Alt+Del sequence into F20, whereas
ally_vendor_keys() still emits two separate events for AC long press
(KEY_F17) and AC long release (KEY_F18).

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index edbc0080b5195..0625cc7bc8988 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> +	case 4:
> +		if (data[HID_INPUT_MODIFIER_OFFSET] =3D=3D 0x00 &&
> +		    data[HID_INPUT_RESERVED_OFFSET] =3D=3D 0x00 &&
> +		    data[HID_INPUT_KEY_OFFSET] =3D=3D HID_INPUT_KEY_DELETE) {
> +			intf->cad_state =3D 5;
> +			data[HID_INPUT_KEY_OFFSET] =3D 0x00;
> +			return true;
> +		}
> +		break;
> +	}
> +	intf->cad_state =3D 0;
> +	return false;
> +}

[Severity: Low]
Should case 4 reset intf->cad_state to 0 instead of 5?

The switch in handle_ctrl_alt_del() only handles states 0 through 4, so the
next report within 100 ms falls through and returns false without testing
case 0.  If a new Ctrl+Alt+Del sequence starts in that window without an
intervening release report, the raw sequence leaks to userspace.

[ ... ]

> +static struct input_dev *ally_x_alloc_input_dev(struct hid_device *hdev,
> +						struct ally_intf *intf)
> +{
> +	struct input_dev *input_dev =3D input_allocate_device();
> +
> +	if (!input_dev)
> +		return ERR_PTR(-ENOMEM);
> +
> +	input_dev->dev.parent =3D &hdev->dev;
> +	input_dev->id.bustype =3D hdev->bus;
> +	input_dev->id.vendor =3D hdev->vendor;
> +	input_dev->id.product =3D hdev->product;
> +	input_dev->id.version =3D hdev->version;
> +	input_dev->uniq =3D hdev->uniq;
> +	input_dev->name =3D "ASUS ROG Ally X Gamepad";

[Severity: Medium]
Should ally_x_alloc_input_dev() also set input_dev->phys =3D hdev->phys?

Leaving phys NULL causes EVIOCGPHYS to fail with -ENOENT and leaves the
sysfs phys attribute empty, unlike the generic hid-input gamepad node that
asus_input_mapping() suppresses.  Userspace tools like udev or SDL that
match the evdev node back to its HID interface cannot correlate it.

[ ... ]

> +static int hid_asus_ally_init(struct hid_device *hdev)
> +{
> +	int ret;
> +
> +	/*
> +	 * Only the Ally X gets a gamepad node whose rumble is driven by this
> +	 * driver; on the first-gen Ally xpad handles rumble, so there is no
> +	 * force-feedback output report to silence. Failure at this point is
> +	 * non-critical. The packet goes to this interface.
> +	 */
> +	if (hdev->product =3D=3D USB_DEVICE_ID_ASUSTEK_ROG_NKEY_ALLY_X) {
> +		ret =3D ally_gamepad_send_packet(hdev, ally_force_feedback_off,
> +					       sizeof(ally_force_feedback_off));
> +		if (ret < 0)
> +			hid_err(hdev, "Ally failed to init force-feedback off: %d\n", ret);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Is hid_asus_ally_init() sending ally_force_feedback_off with the wrong
report type and on the wrong interface?

hid_asus_ally_init() only runs on the configuration endpoint
(HID_ALLY_INTF_CFG_IN), and ally_gamepad_send_packet() routes through
asus_kbd_set_report_locked(), which looks up report 0x0D as a
HID_FEATURE_REPORT via asus_report_len().

ally_force_feedback_off is a HID_OUTPUT_REPORT for the Ally X gamepad
interface (HID_ALLY_X_INTF_IN), and mcu_request_version() notes that
reading report 0x0D's length is unreliable.  This either fails with -EINVAL
or sends a feature report to the wrong interface instead of stopping rumble.

[ ... ]

> +static int hid_asus_ally_reset_resume(struct hid_device *hdev, struct al=
ly_intf *intf)
> +{
> +	int ep;
> +
> +	/*
> +	 * The extensions failed to probe and the device is operating as a
> +	 * generic HID device: do not fail the resume because of that.
> +	 */
> +	if (!intf)
> +		return 0;
> +
> +	ep =3D ally_get_endpoint_address(hdev);
> +	if (ep !=3D HID_ALLY_INTF_CFG_IN)
> +		return 0;
> +
> +	return hid_asus_ally_init(hdev);
> +}

[Severity: High]
Can calling hid_asus_ally_init() from hid_asus_ally_reset_resume() deadlock
in runtime PM on ROG Ally X?

On Ally X, hid_asus_ally_init() sends ally_force_feedback_off through
asus_kbd_set_report(), which calls hid_hw_power(hdev, PM_HINT_FULLON) while
the parent USB device is still in RPM_RESUMING:

rpm_resume(&udev->dev, 0)         [sets runtime_status =3D RPM_RESUMING]
  usb_runtime_resume()
    usb_resume_both()
      ...
        hid_reset_resume()
          asus_reset_resume()
            hid_asus_ally_reset_resume()
              hid_asus_ally_init()
                asus_kbd_set_report()
                  hid_hw_power(hdev, PM_HINT_FULLON)
                    usb_autopm_get_interface()
                      rpm_resume(&intf->dev, RPM_GET_PUT)
                        rpm_resume(&udev->dev, 0)  <-- sleeps forever

Because udev->dev is already RPM_RESUMING, rpm_resume() waits in
TASK_UNINTERRUPTIBLE for its own resume callback to finish, wedging the
resume thread.  On system resume where runtime PM is still disabled on
intf->dev, pm_runtime_resume_and_get() fails with -EACCES instead.

Using the locked report helper without hid_hw_power(), as asus_kbd_init()
and asus_start_multitouch() do, avoids taking a runtime PM reference during
reset-resume.

[ ... ]

> @@ -677,6 +1540,19 @@ static int asus_raw_event(struct hid_device *hdev,
>  	if (drvdata->quirks & QUIRK_MEDION_E1239T)
>  		return asus_e1239t_event(drvdata, data, size);
> =20
> +	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
> +		/*
> +		 * Don't return -1 here: hid-core would drop the report before
> +		 * hidraw sees it. The generic gamepad node is suppressed in
> +		 * asus_input_mapping() instead. The RCU read lock keeps the
> +		 * interface alive if this races with asus_remove().
> +		 */
> +		rcu_read_lock();
> +		intf =3D rcu_dereference(drvdata->ally);
> +		hid_asus_ally_raw_event(hdev, intf, data, size);
> +		rcu_read_unlock();
> +	}

[Severity: Medium]
Does discarding the return value of hid_asus_ally_raw_event() cause vendor
button reports to be processed twice?

ally_vendor_keys() reports KEY_PROG1 and KEY_F16..KEY_F18 directly on
intf->input and returns true assuming hid-core will not see those codes.
Because asus_raw_event() returns 0 and asus_input_mapping() still maps
usages 0x38, 0x93, and 0xa6..0xa8, hid-core processes the same report again.

This emits duplicate SYN_REPORT and MSC_SCAN events on every vendor button
press and desynchronizes hid-core's field state from ally_vendor_keys() and
ally_release_vendor_keys().

Suppressing those usages in asus_input_mapping() for Ally devices while
still registering their key capabilities, as QUIRK_MEDION_E1239T does,
would avoid double reporting without blocking hidraw.

[ ... ]

> @@ -1675,6 +2609,22 @@ static int __maybe_unused asus_reset_resume(struct=
 hid_device *hdev)
>  	if (drvdata->tp)
>  		return asus_start_multitouch(hdev);
> =20
> +	if (drvdata->quirks & QUIRK_ROG_ALLY_XPAD) {
> +		/*
> +		 * hid_asus_ally_reset_resume() only NULL-tests the interface,
> +		 * it never dereferences it: rcu_access_pointer() suffices and
> +		 * does not need an RCU read-side section, which would be
> +		 * illegal here anyway as the reset resume sleeps in the raw
> +		 * request it sends to the device.
> +		 */
> +		ret =3D hid_asus_ally_reset_resume(hdev,
> +						 rcu_access_pointer(drvdata->ally));
> +		if (ret) {
> +			hid_err(hdev, "Failed to resume ROG Ally HID extensions: %d\n", ret);
> +			return ret;
> +		}
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Should asus_reset_resume() also schedule intf->resume_work to release
vendor keys?

On USB reset-resume, usb_resume_interface() and hid_reset_resume() invoke
only asus_reset_resume() and never asus_resume().  Without scheduling
intf->resume_work here, vendor buttons can remain stuck pressed after a
suspend/resume cycle that resets the USB device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D4
