Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304061;
	b=n3stLqY8fdR8AH2vQZVcTgei8T/N7tJV7ZCnYopcRJlxIyrGDqj6UM3mOXdahu0q05gA
	 N4rPfqYkDveqGWmwdtlsgy/z265MfUexeHXvbaBVya2KteFlcwxEA8uR5MVud20HTLTnn
	 9xF5nGQPqcq7BYPPJRMwf5eoUFDBdo6IoRnyXz6++1G76l2IDFbi4JIaXjQqXQfBziPgD
	 JX7rtxm8DO4Vz7I8ZUOx4cv/8KX/rf1ccJsjfJejGSkggBxyxLCYxe+zp3NpsA7s3mVBl
	 7wORSvR3KZk6+KbBIMucl0nqf6jeelsI/aaoeIEPoTCB3iD+mokL1wucgpM9upOj65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jk3nEfb4cvpK6yaG8u/tSjmFmTX+sTeBfBhvMigSy+c=;
	b=n35LiDMzsdxknrI1b0+Ul72LNZtdh7tc00GGVtp7AMUA7CAlZ1J5YMxWctytLioCpAE6
	 kzG4kwz+0h57tZWtijanU9pPd8DTFQq0e9ccuimpgSnUTOoQzKxXb0eXBVE0PmB8ZtUOK
	 GH0dUcDeQ69uT5SaMERySy7mY3bqV+O9oq6udilW++QHOuBaNcWjUozDYPmZZ/9H5AZjU
	 7suiOoGOgdU9uxKFALedmyPZL9+9AUGzU2hpqOVqWPy0OdgeGVJeRsclTyfZ98EcCBDO7
	 bWRS2juHeTnpQrtZTzTp+bG6NgwUs1IcjWkdJbajJAgLt9pFi/n53qYpWuDv1+bFLqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVMAfgQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D8F606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVMAfgQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8531F00936;
	Tue, 15 Dec 2026 03:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304061;
	bh=Jk3nEfb4cvpK6yaG8u/tSjmFmTX+sTeBfBhvMigSy+c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVMAfgQY2k0UAvPGKs3TIume+4qoFOZcg5bA73xCbFtGpV0DNo7gAoZ2UJ9LEcZ7n
	 GU0t77/iujZ7cy/F9lxIyUbDTA9uBR6Jj56tzkIW2MHlhe3m8NQuXiLTKqO7OghKp3
	 cXKq+srN20Jfo9pIWrcQmoFx1CxjB8w3Kilg7meUNgT81XMMzO3zelTi5wqBVAGx3d
	 lZJu8iohoIbHW9v1iodMu0fRSRCaxgqmgRa2OawiWOvOZWZZR2eMSBXlJHz6cr3+df
	 fpLDlXphx3SY3ovz9Fmhm08cekV7OfXYaADjK8oOYu+IKlu8SQiJFr1UuowXJqfkp7
	 Bl1fk+ZAPySBA==
Message-ID: <sashiko-outbox-269897@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 04/20] HID: asus: add support for ROG Ally handhelds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-5-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-5-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:07:40 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] HID: asus: unused ally_gamepad_send_packet() breaks -Werror
  build
- [Medium] HID: asus: ignored hid_asus_ally_raw_event() return
  duplicates vendor keys
- [Medium] HID: asus: asus_reset_resume() omits scheduling
  intf->resume_work
- [Medium] HID: asus: incomplete undeclared feature report fallback in
  report helpers
- [Medium] HID: asus: unclamped ret in asus_kbd_get_report_locked()
  allows OOB read
- [Low] HID: asus: undisclosed Ctrl+Alt+Del rewrite and resume work in
  commit message
- [Low] HID: asus: unhandled cad_state 5 in handle_ctrl_alt_del() and
  dead branch
- [Low] HID: asus: ally_alloc_cmd() conflates invalid report size with
  -ENOMEM
--

commit 693bc7eb7b34cc612c8c56e45922b410c0a0a3d0
Author: Denis Benato <denis.benato@linux.dev>

> HID: asus: add support for ROG Ally handhelds
>
> Implement the core functionality for ASUS handhelds:
> - initialise the device to a "ready" state
> - implement Ally X input mapping
> - emit separate press and release events for the AC button long press
>
> Each interface keeps its own state and reports on its own evdev.
>
> In order to properly implement the ROG ally core code new
> synchronization must be added to avoid interleaving commands:
> do so while also modernizing older code such as
> asus_start_multitouch().
>
> Signed-off-by: Khamunetri Clark <khamunetriclark@gmail.com>
> Signed-off-by: Denis Benato <denis.benato@linux.dev>
> Signed-off-by: Matthew Schwartz <matthew.schwartz@linux.dev>
> Co-developed-by: Luke Jones <luke@ljones.dev>
> Signed-off-by: Luke Jones <luke@ljones.dev>
> Signed-off-by: Jonathan LoBue <jlobue10@gmail.com>

[Severity: Low]
Does the commit message omit two userspace-visible changes in this patch?

The diff also rewrites Ctrl+Alt+Del keyboard sequences into F20 in
handle_ctrl_alt_del(), and schedules a 500 ms delayed work item on
asus_resume() to force-release vendor keys via ally_resume_work_fn().

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 9d47b2aca5d65..aa91c27246012 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> -	/* The payload (including the report ID) must fit the device report. */
> -	if (!hw_len || buf_size > hw_len)
> +	/*
> +	 * The payload (including the report ID) must fit the device report.
> +	 * Devices that do not declare a feature report for the ID (e.g. the
> +	 * T90CHI dock declares 0x5a only as an input report) accept the
> +	 * transfer anyway: fall back to the requested size for them.
> +	 */
> +	if (hw_len && buf_size > hw_len)
>  		return -EINVAL;
> +	if (!hw_len)
> +		hw_len =3D buf_size;

[Severity: Medium]
Can devices without a declared feature report for 0x5A (such as the T90CHI
dock) actually reach this fallback during init?

asus_kbd_init() still rejects hw_len =3D=3D 0 with -EINVAL, and
asus_kbd_get_functions() rejects hw_len < 7 with -EINVAL before calling
asus_kbd_set_report_locked() or asus_kbd_get_report_locked().  That also
leaves the matching fallback in asus_kbd_get_report_locked() unreachable,
and this non-Ally behavioral change is not mentioned in the commit message.

[ ... ]

> @@ -297,7 +402,7 @@ static int asus_kbd_get_report(struct hid_device *hde=
v, u8 report_id,
>  	/* The device may return less than requested (short read). */
>  	memcpy(buf, dmabuf, min(buf_size, hw_len));
> =20
> -	return 0;
> +	return ret;
>  }

[Severity: Medium]
Can returning the raw hid_hw_raw_request() count here cause an out-of-bounds
read in asus_kbd_get_functions()?

asus_kbd_get_report_locked() only copies min(buf_size, hw_len) bytes into
buf, yet returns ret unclamped.  Because dispatch_hid_bpf_raw_requests()
forwards a HID-BPF hid_hw_request program's return value without bounding it
to the buffer length, a program returning ret > hw_len on a device with
hw_len < 64 (such as a 16-byte report 0x5A) causes hid_dbg() with "%*ph" in
asus_kbd_get_functions() to read up to 64 bytes past readbuf when dynamic
debug is enabled.  Clamping the return value to
min_t(size_t, ret, min(buf_size, hw_len)) would protect all callers.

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

[Severity: Low]
Why does case 4 set intf->cad_state =3D 5 when the switch has no case 5?

If the next keyboard report arrives within 100 ms (for instance if a
trailing all-zero release report is dropped before a new sequence starts),
it misses every switch arm, resets cad_state to 0, and returns false without
checking case 0, letting the raw LCTRL press leak through.

Separately, in hid_asus_ally_raw_event(), the HID_ALLY_INTF_KEYBOARD_IN
branch checks handle_ctrl_alt_del() only to return false in both paths.

[ ... ]

> +static int ally_dev_set_report(struct hid_device *hdev, const u8 *buf, s=
ize_t len)
> +{
> +	return asus_kbd_set_report(hdev, buf, len);
> +}

[ ... ]

> +static int ally_gamepad_send_packet(struct hid_device *hdev, const u8 *b=
uf, size_t len)
> +{
> +	return ally_dev_set_report(hdev, buf, len);
> +}

[Severity: Medium]
Does defining ally_gamepad_send_packet() without any callers break
CONFIG_WERROR=3Dy builds?

scripts/Makefile.warn enables -Wunused unconditionally, so this unused
static function fails compilation on this commit (and removing it also
leaves ally_dev_set_report() unused).  Similarly, ally_force_feedback_off[]
has no users yet and triggers -Wunused-const-variable under W=3D1.  Later
patches in this series (commit "HID: asus: add gamepad configuration" and
commit "HID: asus: add support to force feedback") add callers, so this
breaks bisection across the intermediate commits.

[ ... ]

> +static u8 *ally_alloc_cmd(struct hid_device *hdev, u8 cmd, const u8 *pay=
load,
> +			  u8 payload_size, size_t *size)
> +{
> +	size_t hw_len =3D asus_report_len(hdev, FEATURE_KBD_REPORT_ID);
> +	u8 *hidbuf;
> +
> +	/*
> +	 * The payload is written after the 4-byte command header:
> +	 * reject one that would spill past the end of the report.
> +	 */
> +	if (hw_len < 4 || payload_size > hw_len - 4)
> +		return NULL;
> +
> +	hidbuf =3D kzalloc(hw_len, GFP_KERNEL);
> +	if (!hidbuf)
> +		return NULL;

[ ... ]

> +	for (int i =3D 0; i < HID_ALLY_READY_MAX_TRIES; i++) {
> +		u8 *buf __free(kfree) =3D ally_alloc_cmd(hdev, CMD_CHECK_READY,
> +						       payload, sizeof(payload),
> +						       &buf_len);
> +		if (!buf)
> +			return -ENOMEM;

[Severity: Low]
Should ally_alloc_cmd() distinguish an invalid or undersized report
descriptor from an allocation failure?

Returning NULL for both causes ally_gamepad_check_ready() to report -ENOMEM
when feature report 0x5A is missing or shorter than 4 + payload_size bytes,
rather than -EINVAL like asus_kbd_init() and asus_kbd_get_functions().
Returning ERR_PTR(-EINVAL) and ERR_PTR(-ENOMEM) would keep the two errors
distinct.

[ ... ]

> @@ -677,6 +1534,19 @@ static int asus_raw_event(struct hid_device *hdev,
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
Does ignoring the return value of hid_asus_ally_raw_event() cause vendor
buttons to be reported twice on the same input device?

ally_vendor_keys() emits KEY_PROG1, KEY_F16, KEY_F17, and KEY_F18 on
intf->input and returns true assuming hid-core will not see those codes
pressed.  Because asus_raw_event() discards the return value and returns 0,
and asus_input_mapping() still maps usages 0x38, 0x93, 0xa6, 0xa7, and 0xa8
(unlike HID_ALLY_X_INPUT_REPORT), hid-core processes the same 0x5A report
again on intf->input, emitting duplicate events and desynchronizing
hid-core's field->value[] state whenever ally_release_vendor_keys() runs on
resume.

[ ... ]

> @@ -1693,6 +2624,22 @@ static int __maybe_unused asus_reset_resume(struct=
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
Should asus_reset_resume() also schedule intf->resume_work on Ally
interfaces?

On a USB reset-resume, usbhid calls hid_reset_resume() ->
asus_reset_resume() instead of asus_resume(), so ally_resume_work_fn() never
runs and stuck vendor buttons are not released after wake.  Even after the
later patch "HID: asus: add gamepad configuration" schedules resume_work for
HID_ALLY_INTF_CFG_IN, HID_ALLY_X_INTF_IN and HID_ALLY_INTF_KEYBOARD_IN are
still skipped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D4
