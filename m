Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573500;
	b=3fyJJTGSMfj3S18/QMtHiJUrzgpJ6WBQES+Yt1rENihcLiZoQl0jLO9Q8XUoRMoWN2aV
	 5vOBXnb/ho3t0XcngfZAQvo6rseKmpTmpJ5heh5j/OttLDbCPH0BQeMVX1y6nRFBChnhU
	 g2r9po/3fholGZrSvx+2lKN0/6A+d3SN4nVVVWSvPpHo5qEFks+CnELTESkOa2u/vZq5x
	 pyX3h0a0rPVEXj7zuuExRHhDU0SBR0lCjwFhjgZLg3FcRU5/aUPR0AzkuLxn3dhSe8YKU
	 Kwn0O7KFkrKREllPLt0GOZDeAFt+1+scFB+oq/nZ5eFHh2oDgsVLaO/VE+YwyRz2iIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573500;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wfz3hM8e1wodE6N4CZ4IkFsxwrID4PH/xJ7w8v5n30Y=;
	b=4V04uzC8xmJ7DxazgmY1+zUBZ1F9XHbceGozyv+gFFvyEnYSMwYdIj6RUiGDqgwiWa1L
	 lMIl/R0lkVGaZm1JwIFSxX0NcyfIjp3xFWJi2RUe+kj/oUYQOBDdu7YR46+7yim4xySIS
	 OQ5sLJvJJrUhKDkDFuwpr12IpB9CWMVnnOsC9swSsSYDhjm2Liyjec/dzA5yzxaHE/RS5
	 OibJ/9jtGu28YwayXQ83xu79KctCCTO4jR2wE0ma4+LqxbfJxy77Uy/rzeGLw8pLhyfM+
	 tWcd59VkoajJXKrrzl3jibMAStU9aCm8ATgfJqrVkwABhQU+9n80HVZOoK2XrT4/4Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jskTs5gq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BD3606A31F
	for <linux-input@vger.kernel.org>; Tue, 29 Dec 2026 19:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jskTs5gq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D46F1F000D9;
	Tue, 29 Dec 2026 19:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798573500;
	bh=wfz3hM8e1wodE6N4CZ4IkFsxwrID4PH/xJ7w8v5n30Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jskTs5gqZVSk32+1h/Oi+KG2UWswGL8um77X2GFrtgv6hA+PT8w5f3zCAk+irVa1x
	 kFUFBF/Xc8aGCGVlqtijjVg03lxiHhaNWZp4GpQqFYX7lvwwEmPCPqIaKWnWFmaQ/0
	 KH5ZASsWRw9RDLQqeNkcBSV43eTbxVY6xjN0kp51II3NoB+ZOnvx2HbeIkyMbzuee0
	 GSfHs1MnPgln0ABiBlIBrPwF0LZFw9GsYejr7KVb6iJZJmn88N5ea2KN3nGXpGHhl1
	 pEH2p/1kQuFY3kvW5aLh1meeSoizxOX7o2JShZhgv1ggy2Z7/fi23tEj30ixk1wQq0
	 EbTBhwx2zMTTQ==
Message-ID: <sashiko-outbox-292023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: msi: Add battery level of the FORGE GK600 TKL
 WIRELESS
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VW11dCDDh2HEn2FuIERFTcSwUkVS?= <umutcagand@protonmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261229-hid-msi-gk600-battery-v1-1-1216f231c368@protonmail.com>
References: <20261229-hid-msi-gk600-battery-v1-1-1216f231c368@protonmail.com>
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
Date: Tue, 29 Dec 2026 19:44:59 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] HID: msi: gk600 driver misuses hid-input internals and
  mutates hid_battery
- [Medium] HID: msi: gk600_raw_event() leaves bat->status reported on
  offline expiry
- [Medium] HID: msi: gk600_battery_work_fn() drops PM_HINT_FULLON before
  IN reply
- [Medium] HID: msi: GK600 battery expiry ignores suspend time and
  resume skips poll
- [Low] HID: msi: unguarded power_supply_changed() calls when
  POWER_SUPPLY=3Dn
- [Low] HID: msi: gk600_raw_event() unconditionally calls
  power_supply_changed()
- [Low] HID: msi: unsynchronized hid_battery writes race with sysfs
  reads
--

commit b5814ef8b47ddbbbbaa11fffce8d7ec9169470ab
Author: Umut =C3=87a=C4=9Fan DEM=C4=B0RER <umutcagand@protonmail.com>

HID: msi: Add battery level of the FORGE GK600 TKL WIRELESS

This commit adds battery level reporting for the MSI FORGE GK600 TKL
WIRELESS keyboard over its 2.4 GHz USB receiver by mapping a byte in the
vendor interface's input report to a HID battery usage and polling the
receiver once a minute.

Link: https://github.com/HeyOkay/HaloBattery/pull/790

> diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
> index 23d731f700c90..a6f6ce4a57fca 100644
> --- a/drivers/hid/hid-msi.c
> +++ b/drivers/hid/hid-msi.c

[ ... ]

> @@ -550,11 +558,160 @@ static int claw_raw_event(struct claw_drvdata *drv=
data, struct hid_report *repor

[ ... ]

> +static struct hid_battery *gk600_get_battery(struct hid_device *hdev)
> +{
> +#ifdef CONFIG_HID_BATTERY_STRENGTH
> +	return hid_get_battery(hdev);
> +#else
> +	return NULL;
> +#endif
> +}

[Severity: Low]
Can this fail to link with an undefined reference to power_supply_changed()
when CONFIG_POWER_SUPPLY=3Dn and CONFIG_HID_BATTERY_STRENGTH=3Dn?

HID_MSI neither selects nor depends on POWER_SUPPLY, and
include/linux/power_supply.h provides no stub for power_supply_changed()
when CONFIG_POWER_SUPPLY=3Dn.  Because gk600_get_battery() is not inline,
suppressing the unguarded power_supply_changed() calls in gk600_raw_event()
relies on compiler inlining and dead-code elimination, which can fail under
size-optimized or instrumented builds.  Guarding the battery path with
IS_ENABLED(CONFIG_HID_BATTERY_STRENGTH) (or selecting POWER_SUPPLY if the
driver registers its own power supply) avoids the link hazard.

> +
> +static void gk600_battery_work_fn(struct work_struct *work)
> +{
> +	struct gk600_drvdata *drvdata =3D container_of(work, struct gk600_drvda=
ta,
> +						     battery_work.work);
> +	struct hid_device *hdev =3D drvdata->hdev;
> +	int ret;
> +
> +	/* The receiver may be runtime suspended. */
> +	ret =3D hid_hw_power(hdev, PM_HINT_FULLON);
> +	if (!ret) {
> +		ret =3D hid_hw_output_report(hdev, drvdata->request,
> +					   sizeof(gk600_battery_request));
> +		hid_hw_power(hdev, PM_HINT_NORMAL);
> +	}

[Severity: Medium]
Can USB runtime autosuspend cancel the interrupt-IN URB before the battery
reply arrives?

usbhid_output_report() returns as soon as the OUT packet is ACKed, before
the receiver sends the asynchronous interrupt-IN reply.  Calling
hid_hw_power(hdev, PM_HINT_NORMAL) immediately invokes
usb_autopm_put_interface() -> pm_runtime_put_sync() ->
pm_runtime_autosuspend().  When power/autosuspend_delay_ms is 0 (or shorter
than the receiver response latency), usb_runtime_suspend() calls
hid_suspend() -> hid_cease_io() and kills usbhid->urbin before the reply
arrives, dropping battery updates.

Holding PM_HINT_FULLON until the reply arrives or a short completion
timeout expires (as hid-pulsar does in pulsar_send_cmd_wait()) would keep
the interface awake for the response.

[ ... ]

> +	/* The keyboard is offline. It may just be asleep, so keep the level fo=
r a while. */
> +	if (!data[3]) {
> +		if (bat->present &&
> +		    time_after(jiffies, drvdata->last_level + GK600_BATTERY_EXPIRY)) {
> +			bat->present =3D false;
> +			power_supply_changed(bat->ps);
> +		}
> +		return 0;
> +	}

[Severity: Medium]
Should offline expiry also reset bat->status to HID_BATTERY_UNKNOWN (and
clear bat->capacity)?

Once a valid level has been received, bat->status stays
HID_BATTERY_REPORTED.  In hidinput_get_battery_property(),
POWER_SUPPLY_PROP_STATUS returns bat->charge_status (Discharging) unless
bat->status =3D=3D HID_BATTERY_UNKNOWN, so after GK600_BATTERY_EXPIRY elaps=
es
sysfs reports present as 0 while status still reports Discharging and
capacity still returns the stale percentage.

[Severity: Medium]
Does using jiffies for GK600_BATTERY_EXPIRY ignore time spent in system
suspend?

Because jiffies pauses during suspend and hibernation, a keyboard powered
off during a multi-hour sleep will still appear present with its stale
pre-suspend level for up to 30 minutes of awake time after resume.  Using a
suspend-aware clock such as ktime_get_boottime_seconds() avoids this.

In addition, msi_resume() returns 0 for the GK600 without rescheduling
drvdata->battery_work and msi_driver has no reset_resume callback, so
refreshing battery state after resume can be delayed by up to
GK600_BATTERY_INTERVAL.

> +
> +	drvdata->last_level =3D jiffies;
> +	bat->present =3D true;
> +	bat->capacity =3D data[3];
> +	bat->status =3D HID_BATTERY_REPORTED;
> +	power_supply_changed(bat->ps);

[Severity: Low]
Do these unsynchronized writes to bat->present, bat->capacity, and
bat->status race with concurrent sysfs reads in
hidinput_get_battery_property()?

gk600_raw_event() runs from URB completion holding only
hdev->driver_input_lock, while hidinput_get_battery_property() reads the
same fields in process context holding only psy->epc_sem.  Because
bat->present =3D true is also written before bat->capacity and bat->status,
a reader during the initial reply can observe present =3D=3D 1 with stale
capacity =3D=3D 0 and status =3D=3D UNKNOWN:

CPU0 (sysfs read)                 CPU1 (URB completion)
hidinput_get_battery_property()   gk600_raw_event()
                                    bat->present =3D true;
  val->intval =3D bat->present;
  ...
  val->intval =3D bat->capacity;    <-- sees 0 with present =3D=3D 1
                                    bat->capacity =3D data[3];
                                    bat->status =3D HID_BATTERY_REPORTED;

Under CONFIG_KCSAN this is also a data race on the plain loads and stores.

[Severity: Low]
Should power_supply_changed(bat->ps) only be called when bat->present,
bat->status, or bat->capacity actually changes?

Right now every 60-second poll reply (and any reply triggered by a hidraw
client) schedules psy->changed_work, calls pm_stay_awake(), walks all
registered power supplies, invokes power_supply_notifier, and emits a
KOBJ_CHANGE uevent even when the battery level is unchanged.

[ ... ]

> +static int gk600_probe(struct hid_device *hdev)
> +{
> +	unsigned int connect_mask =3D HID_CONNECT_DEFAULT;
> +	struct gk600_drvdata *drvdata;
> +	int ret;

[ ... ]

> +	/* Let hid-input look at the vendor collection, see msi_input_mapping()=
 */
> +	if (hdev->collection[0].usage =3D=3D GK600_VENDOR_USAGE)
> +		connect_mask |=3D HID_CONNECT_HIDINPUT_FORCE;
> +
> +	hdev->quirks |=3D HID_QUIRK_INPUT_PER_APP;
> +	ret =3D hid_hw_start(hdev, connect_mask);
> +	if (ret || !gk600_get_battery(hdev))
> +		return ret;

[Severity: Medium]
Should the GK600 register its own power_supply via
devm_power_supply_register() instead of piggybacking on hid-input?

Forcing HID_CONNECT_HIDINPUT_FORCE on the vendor collection and rewriting
usage_index 3 to HID_BAT_ABSOLUTESTATEOFCHARGE in msi_input_mapping()
leaves no input usages mapped, so hidinput_connect() fails on
list_empty(&hid->inputs) and unwinds via hidinput_disconnect().  The
battery only survives because hidinput_disconnect() happens not to remove
devm-registered batteries created earlier in that failed call.

This also ties vendor-protocol battery support to
CONFIG_HID_BATTERY_STRENGTH (which defaults to n, silently disabling the
feature), adds a device-specific entry to core hid_battery_quirks[], and
mutates internal struct hid_battery fields directly from gk600_raw_event()
rather than owning a driver-managed power_supply like hid-steelseries or
hid-pulsar.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-hid-msi-gk=
600-battery-v1-1-1216f231c368@protonmail.com?part=3D1
