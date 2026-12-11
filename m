Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960136;
	b=NEEIPpq2ZqnzZvJrkLCcjjEz6rcXcxcRgrSWmbMHQfvxcv9ItHvzpXIaI8N7FchSh0tN
	 4VbYEq63Xj96C00snNdFZBWUAdLjGcXMriyfNHcyWX6ztC2O9YPT+p0cjuARFsm2oSy/i
	 vgPs7UrX9cptUmwDTXPDkSRRoiofvigWCsFC2zNKsYNqp4qfvH8LTh9LQsFcM4QrTTNsO
	 017Sod/xWI1aUo87O7YpOP0uOc0BPfIHOEfoQ/JKTcAJx6ZDjjrysupEq6+kPAReB5Tlt
	 3Gsy4oCvIzs1ONYJ473n249vPuQh6CYBXMpqMPTZda8K6Sup8sDjyCqueKfqxRqFfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ew4ROeO5HTFSdy118AGuZendMie6IVfqvShvsPF6XyM=;
	b=5P3pvy0gRyTGnX5xW6kDvTv4QPiWmFRFhBPPlHyX+3BFW/1ghB9seS9kUXkq5vP0dd2t
	 /ipaynDStIPCNLzsViR6IC855cyOz5hNj45v7B5limu+d4rWGQrCMPfftzeKH28oymw7u
	 Yny8ZvymEWpBPJXNmbBnq+zz68H3e4P0YN0XIHe6PnkVoB9DoOizLbsAw594LX66MSiOU
	 Q6O8l/dR5ZLVCO4YPABldW4fUI2B/B/NsEAdLN4otz9WjRzkcbrJA1kkXpV9Z7Jacg6Ml
	 mRHxFOX7Hjo/7+KDA4mZ/gg3cl/YAP2PAH9+yOaIFI+OUi4ZhzcnPGc1K9ufMG3Uy0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFMUjMYj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330DC606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 03:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFMUjMYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4041F0093B;
	Fri, 11 Dec 2026 03:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796960135;
	bh=Ew4ROeO5HTFSdy118AGuZendMie6IVfqvShvsPF6XyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BFMUjMYjFjzRfpghqmjiPqmVq9N/Egj+DNgYpzmslCVHvdmjEA7LJaU1LErz/cXEA
	 EVsa/afIvAZcayIi6Zj82d/v1RvlYZj3bt3O+i9U4pItqb23iEBL+ABth+hPSog1m5
	 QYVFJY681O8LCdgvSFkxWJBDF3IISErMvkDiBTgiDkJrZh2CXkvm2PdRox/lfSgnmN
	 AkyhLSVSBH6GvRGTXYfitQwp4sQ4v6DeHWgw1zO83rQY1xq2TGbpR0Pu1GLFsjUIWh
	 UwtrJnWfKD9BY0oD6qnRfE+/FvxWaCFg7WS3LQIzUW8Nu5XgVu6tI82CmcGC2xsS+q
	 Q/sPK7puUUM1A==
Message-ID: <sashiko-outbox-262524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 41/44] HID: pidff: Add FIX_BLOCK_LOAD_ID quirk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VG9tYXN6IFBha3XFgmE=?= <tomasz.pakula.oficjalny@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211025917.2662277-42-tomasz.pakula.oficjalny@gmail.com>
References: <20261211025917.2662277-1-tomasz.pakula.oficjalny@gmail.com>
 <20261211025917.2662277-42-tomasz.pakula.oficjalny@gmail.com>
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
Date: Fri, 11 Dec 2026 03:35:35 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] HID: pidff: missing driver_input_lock in
  pidff_fetch_block_load()
- [Medium] HID: pidff: missing hid_hw_power() in
  pidff_fetch_block_load()
- [Low] HID: pidff: unnumbered report corruption in
  pidff_fetch_block_load()
- [Low] HID: pidff: hardcoded HID_FEATURE_REPORT in
  pidff_fetch_block_load()
- [Low] HID: pidff: wrong quirk macro name in pidff_fetch_block_load()
  comment
--

commit 18ebbc5249737926b1776401af7e9745080e6355
Author: William Valzelli <info@w-valzelli.dev>

HID: pidff: Add FIX_BLOCK_LOAD_ID quirk

This commit adds HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID to fetch the PID Block
Load report with hid_hw_raw_request(), restore its report ID byte, and pass
it to hid_report_raw_event() for parsing.

> diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidf=
f.c
> index 491dba00e1623..e994563ea26b5 100644
> --- a/drivers/hid/usbhid/hid-pidff.c
> +++ b/drivers/hid/usbhid/hid-pidff.c
> @@ -946,6 +946,48 @@ static void pidff_fetch_pool(struct pidff_device *pi=
dff)
>  		 pidff_get_safe(psm, 0));
>  }
> =20
> +/*
> + * Fetch the Block Load report from the device
> + *
> + * With HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_REPORT the report is read raw and
> + * its report ID byte restored before it is handed to hid-core for parsi=
ng
> + */

[Severity: Low]
This comment refers to HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_REPORT, which does
not exist; the macro defined by this patch is
HID_PIDFF_QUIRK_FIX_BLOCK_LOAD_ID.

> +static void pidff_fetch_block_load(struct pidff_device *pidff)
> +{
> +	struct hid_report *report =3D pidff->reports[PID_BLOCK_LOAD];
> +
> +	if (!PIDFF_QUIRK(FIX_BLOCK_LOAD_ID)) {
> +		pidff_hw_get(pidff, PID_BLOCK_LOAD, true);
> +		return;
> +	}
> +
> +	struct hid_device *hid =3D pidff->hid;
> +	u32 len =3D hid_report_len(report);

[Severity: Low]
Can this corrupt unnumbered Block Load reports when report->id is 0?

When report->id is 0, hid_report_len() returns only the payload length
without a report ID byte, but usbhid_get_raw_report() still reserves
buf[0] and decrements the transfer length by one.  That truncates the
last payload byte and shifts the remaining bytes when
hid_report_raw_event() parses buf (or fails with -EINVAL if
report_enum->numbered is set).

Since an unnumbered report has no report ID byte to restore, guarding
the quirk path with !report->id avoids this.

> +	u8 *buf =3D hid_alloc_report_buf(report, GFP_KERNEL);
> +
> +	if (!buf)
> +		return;
> +
> +	int ret =3D hid_hw_raw_request(hid, report->id, buf, len,
> +				     HID_FEATURE_REPORT, HID_REQ_GET_REPORT);

[Severity: Medium]
Can hid_hw_raw_request() fail with -EHOSTUNREACH here if USB runtime PM
autosuspends the interface?

Unlike pidff_hw_get(), usbhid_get_raw_report() calls usb_control_msg()
without acquiring a USB runtime PM reference, and hid_ctrl() already
released the autopm reference from PID_CREATE_NEW_EFFECT before
hid_hw_wait() returned.  If the interface autosuspends before or during
the retry loop, every raw request fails without waking the device and
effect uploads fail with -EIO.

Wrapping the transfer in hid_hw_power(hid, PM_HINT_FULLON) and
hid_hw_power(hid, PM_HINT_NORMAL) matches how usbhid expects callers to
keep the interface resumed.

[ ... ]

> +	buf[0] =3D report->id;
> +	hid_report_raw_event(hid, HID_FEATURE_REPORT, buf, len,
> +			     min_t(u32, ret, len), 0);

[Severity: High]
Is it safe to call hid_report_raw_event() here without holding
hid->driver_input_lock?

pidff_fetch_block_load() runs from EVIOCSFF while holding evdev->mutex
(and during probe after hid_device_io_start() has released
driver_input_lock).  During USB unplug or sysfs unbind,
hid_device_remove() can acquire driver_input_lock and unlink hid->inputs
while hidinput_report_event() is traversing it locklessly:

CPU0                                CPU1
evdev_ioctl_handler()
  mutex_lock(&evdev->mutex)
  ...
  pidff_fetch_block_load()
    hid_report_raw_event()
      hidinput_report_event()
        list_for_each_entry(...)
                                    hid_device_remove()
                                      down(&hdev->driver_input_lock)
                                      ...
                                      hidinput_disconnect()
                                        list_del(&hidinput->list)
                                        input_unregister_device()
                                          ... (blocks on evdev->mutex)
        next entry -> LIST_POISON1  <-- kernel oops

On multi-input devices, hidinput_disconnect() can also free earlier
hid_input entries before blocking on evdev->mutex, causing a
use-after-free.

Without driver_input_lock, this also races with concurrent hid_irq_in()
or hid_ctrl() report processing on shared per-field buffers
(field->new_value[], field->value[], field->ignored) and can inject a
mid-frame input_sync().  Calling hid_report_raw_event() directly also
bypasses HID-BPF, debugfs report dumping, and hdrv->raw_event().

Taking down(&hid->driver_input_lock) would ABBA deadlock against
hid_device_remove() (evdev->mutex vs driver_input_lock).  Routing the
buffer through hid_safe_input_report() like hid_ctrl() uses
down_trylock() to avoid deadlock and lets the retry loop handle -EBUSY.

[Severity: Low]
Should both hid_hw_raw_request() and hid_report_raw_event() pass
report->type instead of hardcoding HID_FEATURE_REPORT?

hid_pidff_init_with_quirks() populates pidff->reports[] from both
HID_OUTPUT_REPORT and HID_FEATURE_REPORT, and pidff_hw_get() uses
report->type.  If PID_BLOCK_LOAD is an output report, hardcoding
HID_FEATURE_REPORT queries and injects the wrong report type.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211025917.2662=
277-1-tomasz.pakula.oficjalny@gmail.com?part=3D41
