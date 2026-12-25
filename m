Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222309;
	b=3T+2RAE90s/hns7pXgkHkLGJXDLlWsFfBqN4h3xTrqk8rcqaMEmHOXq4UANTt+E2helD
	 hE58kzb5r/JzuZJWTNvE9micseNY3/xaw68ukO5r+FlPFk9/cE7ynDkAj5zG7ySoo/2Qj
	 Um4sIjkudS0GFdapFCKRhYrFhZb3EvlIQqTi9nOQ5cdERG8LW17/oBEirs/qDCQmdnybf
	 EiCRd/6d8cyBWaVC14+/x+RS/nitjYam+wNLmWcdl5fBr7Xmf369n5kol+hDERfd5ZaLq
	 v4y/2anKq1NClCuIL1quRPn9cNRkbwpy6uWe9XIhGTOEdEScBWDvGu4P3GSW8Oz4IlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mcwfDyFM2gNTKvFrYut8bSHrUwMWJzz7qGVas8XDjJQ=;
	b=koVgnZNNoNf9qq+qGsqEwyw0CTh73Q53p/ARVZV4L4QdqSrWImbTX4sS0wZga/rfDg5p
	 EM7ksxkj/qqEkL9GbOLigLD3Pd8JWv/VrZfE25WMr3s7QgS+TnJC2J/rZeyaWMxx2oRWV
	 B+eD4HsjqufVuue1760GidTbGVeiAUtlOgigPqOddn8RO8kwAAkJPpP43pLJf6HPImRQs
	 pNTMpeyrl4RokekmIHs2DIrS07E/GSOfcyOYiO1Oc+wMD9lT5c363e1eZ/Wl641gOUui6
	 J7LTuiwURvtreCs5mjm8q/EdtF7zVKSWtl1vBM+4qphbozpswxQebbA7eV7mFYmHCZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4CHbOG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF891606A323
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 18:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4CHbOG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9091F000DB;
	Fri, 25 Dec 2026 18:11:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798222309;
	bh=mcwfDyFM2gNTKvFrYut8bSHrUwMWJzz7qGVas8XDjJQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W4CHbOG0ABTiqHQRsIcwABYGnX9BPDBlE+bLHr0gJTtJaNI9cp11MxzMBE49hNH+m
	 WGfh7cZOnJsP4hXv52rdImVt07XAg1oF/zNEdACzKbZungIidooTRSb6VAH7JXevgI
	 1a6jNnxiWj0iiJt+ki5zSlKQ+eWmXH1OgGCMmo5yPZD1b+qjz/UU0z3NH78bnAR9mT
	 EhPjdlDZMb/mNhZyNE9z8znrIVWQMIgbMzDZc281NMZM8JUrzbI0UuXkdf2CRW0q27
	 R4284IR8OP0EGbzVJ88mkWvHDJWYK5I7a3h4F5EzK79xeuSRZACim5tszoEMwzQlMw
	 04dfTdTlmWVyw==
Message-ID: <sashiko-outbox-288392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: add Lenovo Legion M600s battery driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Brahmajit Das" <listout@listout.xyz>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261225180121.490637-1-listout@listout.xyz>
References: <20261225180121.490637-1-listout@listout.xyz>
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
Date: Fri, 25 Dec 2026 18:11:48 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] hid: missing hid_hw_power() resume around battery queries in
  legion_mouse_cmd()
- [Medium] hid: missing HID_QUIRK_INPUT_PER_APP and reset_resume on
  non-vendor interfaces
- [Medium] hid: unsafe cast of id->driver_data to const char * in
  legion_mouse_probe()
- [Medium] hid: inconsistent spin_lock() IRQ context on rx_lock in
  legion_mouse_raw_event()
--

commit 56099cdc1a696315cf5e19ba5f5a9c5d2381e948
Author: Brahmajit Das <listout@listout.xyz>

HID: add Lenovo Legion M600s battery driver

This commit adds the hid-lenovo-legion-mouse driver to report battery level,
voltage, and charging state for the Lenovo Legion M600s 2.4 GHz receiver
through the power_supply framework.

Link: https://github.com/krisgfx9/Wireless-Device-Battery-Monitor/issues/45=
48

> diff --git a/drivers/hid/hid-lenovo-legion-mouse.c b/drivers/hid/hid-leno=
vo-legion-mouse.c
> new file mode 100644
> index 0000000000000..ff14f03ddedae
> --- /dev/null
> +++ b/drivers/hid/hid-lenovo-legion-mouse.c

[ ... ]

> +static int legion_mouse_cmd(struct legion_mouse *lm, u8 cmd, u8 *resp)
> +{

[ ... ]

> +	ret =3D hid_hw_output_report(lm->hdev, buf, LEGION_REPORT_LEN + 1);
> +	kfree(buf);
> +	if (ret < 0)
> +		goto out;
> +
> +	if (!wait_for_completion_timeout(&lm->resp_done,
> +					 msecs_to_jiffies(LEGION_CMD_TIMEOUT_MS))) {
> +		ret =3D -ETIMEDOUT;
> +		goto out;
> +	}

[Severity: High]
Does legion_mouse_cmd() need to resume the receiver with hid_hw_power()
around the query?

usbhid enables USB runtime autosuspend, and usbhid_open() drops its autopm
reference right after starting the IN URB, so hid_hw_open() does not keep
the receiver awake.  When the receiver is runtime-suspended,
usbhid_output_report() submits the interrupt OUT URB without acquiring an
autopm reference, causing usb_hcd_submit_urb() to fail with -EHOSTUNREACH.

Because legion_mouse_update_battery() updates lm->last_query before calling
legion_mouse_cmd(), each failure is cached for 30 seconds, leaving battery
reporting unavailable or stale while autosuspend is active.  Calling
hid_hw_power(lm->hdev, PM_HINT_FULLON) before hid_hw_output_report() and
hid_hw_power(lm->hdev, PM_HINT_NORMAL) after waiting for the response avoids
this.

[ ... ]

> +static int legion_mouse_raw_event(struct hid_device *hdev,
> +				  struct hid_report *report, u8 *data, int size)
> +{
> +	struct legion_mouse *lm =3D hid_get_drvdata(hdev);
> +
> +	if (!lm || size !=3D LEGION_REPORT_LEN)
> +		return 0;
> +
> +	spin_lock(&lm->rx_lock);
> +	if (lm->pending_cmd && data[0] =3D=3D lm->pending_cmd) {
> +		memcpy(lm->resp, data, sizeof(lm->resp));
> +		lm->pending_cmd =3D 0;
> +		complete(&lm->resp_done);
> +	}
> +	spin_unlock(&lm->rx_lock);

[Severity: Medium]
Should legion_mouse_raw_event() use spin_lock_irqsave() on lm->rx_lock?

legion_mouse_cmd() acquires lm->rx_lock with spin_lock_irqsave(), whereas
legion_mouse_raw_event() uses plain spin_lock().  USB URB completions invoke
raw_event() in softirq context on HCD_BH host controllers and in hardirq
context on non-HCD_BH controllers, and hid_bpf_input_report() can also call
it from sleepable process context.  Acquiring lm->rx_lock with plain
spin_lock() in process or softirq context alongside softirq or hardirq
completions triggers a lockdep inconsistent lock-state splat.

[ ... ]

> +static int legion_mouse_probe(struct hid_device *hdev,
> +			      const struct hid_device_id *id)
> +{
> +	struct power_supply_config cfg =3D {};
> +	struct legion_mouse *lm;
> +	int ret;
> +
> +	if (!hid_is_usb(hdev))
> +		return -ENODEV;
> +
> +	ret =3D hid_parse(hdev);
> +	if (ret)
> +		return ret;
> +
> +	if (!legion_mouse_is_vendor_intf(hdev))
> +		return hid_hw_start(hdev, HID_CONNECT_DEFAULT);

[Severity: Medium]
Does binding the non-vendor mouse and keyboard interfaces here regress
hid-generic behavior?

Because legion_mouse_driver has no .match callback, hid_generic_match()
yields all interfaces of the receiver to this driver rather than leaving the
mouse and keyboard interfaces to hid-generic.  For those interfaces,
legion_mouse_probe() starts the device without setting
HID_QUIRK_INPUT_PER_APP as hid_generic_probe() does, merging
multi-application HID collections into a single input device.

legion_mouse_driver also omits .reset_resume, and hid_driver_reset_resume()
has no default fallback, so hidinput_reset_resume() is no longer called
after USB reset-resume to restore input state such as keyboard LEDs and
high-resolution scroll wheel multipliers.  Adding a .match callback to
reject non-vendor interfaces would let hid-generic handle them directly, or
this driver can set HID_QUIRK_INPUT_PER_APP and provide a .reset_resume
callback invoking hidinput_reset_resume().

[ ... ]

> +	lm->hdev =3D hdev;
> +	lm->model =3D (const char *)id->driver_data;

[Severity: Medium]
Is it safe to cast id->driver_data directly to a const char * pointer?

Every HID driver exposes a sysfs new_id file backed by new_id_store(), which
lets a privileged user populate id->driver_data with 0 (for a 3-field entry)
or an arbitrary unsigned long.  legion_mouse_battery_get_property() returns
lm->model for POWER_SUPPLY_PROP_MODEL_NAME, and
power_supply_format_property() passes it to sysfs_emit() as a string.

A non-zero user-supplied value is dereferenced as a kernel virtual address,
causing an oops or leaking kernel memory through uevents and sysfs, while 0
leaves lm->model NULL.  Storing a bounds-checked enum index into a static
model table (falling back to hdev->name) avoids putting a raw pointer in
driver_data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225180121.4906=
37-1-listout@listout.xyz?part=3D1
