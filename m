Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815296;
	b=X7IB2S6CeAyPkWOay4BPW8mGsJX523gTwYEeHtx7sFuS73teQ/wuqjqAyUZj5KhBfuFx
	 DMiYztSZsnnrJ4AIcxb8SigZol4YJsdeOyyCH+d2459M/AdrqSiKl7RT22zpKekG+iyhD
	 I0iBvyLcLMsIv1e0QBDhL1295lliacVrUWuAPbzuOjliD1mJGH/3LTLvu18Fe8aukABhW
	 E91SipSCouzDJZSsrnvPvQZljjvuTGF0DMU8GgOadwgBPUI6SiwUCXLd/UrJ1duz8EwEr
	 dZRmQrxQgqEQEuWnPb+2l7Sgb1l0tq60F80a9y/PmmbOsj7GS8pTB99gWFPLt8yk68Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iLtBbac3gX73u/JiWurli7F41t0vDenkbGJAeaMBymE=;
	b=iqHQXDD3/6v6npaDNciRuw8dk3jRrdBIk47nW9PuBr2c7E+543FNiycVYrtzwC3YmLo2
	 sjBH8p9Qz3/Ipaf+QQLou7nw0VQfnvraVniYKa33usrBUtsJj48ZzxpvAeJ2xsf0nL/FO
	 KIVFvkzOuKCo1aNVMbeOtvZkU+sdrQdKj+XYBdTxFP2eoVYa1KUblPTLyYZwzZT5bPKGf
	 c9WK7kWsZ4ZKdqgH8EwdsvnM7eZZMJDl2ExJeAVwAnNKoGLxCbCLQx9DZy8E0e2MAUGOX
	 k0qvBrCM/gRgR2/uUMYFpC3vU6tpaGbt90HjQOyMcxhFglAnmrAN4nyy2jYDKS6SURA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW2K1X7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34022606A683
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 14:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW2K1X7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFD741F000E1;
	Fri,  1 Jan 2027 14:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798815296;
	bh=iLtBbac3gX73u/JiWurli7F41t0vDenkbGJAeaMBymE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nW2K1X7zq1VkEq0SB67LtSjGVNGjufOQXdUEd2kNp0tQK0SlxWAthoLTVhEwc+28Q
	 P00wNh21bAHR2G1aro7IWjJtEZ0Su2B5G07QL6mI+ukMFZ5NdHvty2A6K98uv7wR/i
	 QNggSbYNftDPtkwyOI2SrTTxadX6Xi1eIWYI07EQ80802+QCIC/x90IzW3Lxox9hwa
	 cyRwzOURVkBGV+8zigmLKOwZusrXkEndJh/Kd2AOXUcyZ5CLhxI6+FFMg5H5mgqXwo
	 P9Nf8TMf+Dx/ZQut7XfVMdPRCtbmDq2+K8TK2nJ15eXGhvkWxMN6gL6JZUn5f2WDPZ
	 VQexNjsaTveZg==
Message-ID: <sashiko-outbox-294801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] iio: light: hid-sensor-prox: Expose presence as
 IIO event with threshold controls
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Arjoca" <ardox@axos-project.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101141939.61434-6-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
 <20270101141939.61434-6-ardox@axos-project.com>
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
Date: Fri, 01 Jan 2027 14:54:54 +0000

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [Critical] iio: hid-sensor-prox: self/AB-BA deadlock on threshold_lock
  via runtime PM
- [Medium] iio: hid-sensor-prox: event threshold ignores HID VTF units
  and unit_expo
- [Medium] iio: hid-sensor-prox: runtime suspend skips setting
  threshold_needs_restore
- [Medium] iio: hid-sensor-prox: hid_prox_resume() skips
  hid_sensor_set_power_work()
- [Medium] iio: hid-sensor-prox: hid_prox_remove() leaks
  sensor_hub_device_open ref
- [Medium] iio: hid-sensor-prox: stale event_enabled after failed
  power-off in config
- [Medium] iio: hid-sensor-prox: CONFIG_PM=3Dn threshold/raw I/O powers
  off sensor
- [Medium] iio: hid-sensor-prox: data race on last_presence and
  event_enabled
- [Medium] iio: hid-sensor-prox: corrupt narrow signed feature reads and
  <=3D0 bound checks
- [Medium] iio: hid-sensor-prox: synchronous hid_prox_resume() regresses
  resume latency
- [Medium] iio: hid-sensor-prox: resume writes threshold in D4 and stale
  cache skips retry
- [Low] iio: hid-sensor-prox: define standard HID modifier IDs in
  hid-sensor-ids.h
- [Low] iio: hid-sensor-prox: use pm_sleep_ptr() and pm_ptr() for
  hid_prox_pm_ops
- [Low] iio: hid-sensor-prox: threshold restore abandoned on
  active-power error
- [Low] iio: hid-sensor-prox: signed/unsigned mismatch in threshold
  bounds check
- [Low] iio: hid-sensor-prox: KCSAN data race on threshold_needs_restore
--

commit 122ca5688a21726828e077db61f459c161d04043
Author: Adrian Arjoca <ardox@axos-project.com>

iio: light: hid-sensor-prox: Expose presence as IIO event with threshold co=
ntrols

This commit exposes human presence transitions on HID proximity sensors as
IIO threshold events with enable and threshold value controls, and caches
and restores the configured threshold across suspend and resume cycles.

> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-=
sensor-prox.c
> index 713045c060548..7f8c1adf01dc4 100644
> --- a/drivers/iio/light/hid-sensor-prox.c
> +++ b/drivers/iio/light/hid-sensor-prox.c
> @@ -4,17 +4,27 @@
[ ... ]
> +#define HID_USAGE_SENSOR_DATA_MOD_MAXIMUM		0x2000
> +#define HID_USAGE_SENSOR_DATA_MOD_MINIMUM		0x3000
> +#define HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW		0x7000

[Severity: Low]
Should these standard HID Sensor Usage Table modifier constants be defined
in include/linux/hid-sensor-ids.h alongside HID_USAGE_SENSOR_DATA_MOD_NONE
and HID_USAGE_SENSOR_DATA_MOD_CHANGE_SENSITIVITY_* instead of locally here?
Defining them privately in a leaf driver risks macro redefinition conflicts
once other HID sensor drivers or common helpers adopt them.

[ ... ]

> @@ -139,6 +158,112 @@ static const struct iio_chan_spec_ext_info prox_ext=
_info[] =3D {
[ ... ]
> +static bool prox_threshold_in_device_bounds(struct prox_state *st, s32 v=
al)
> +{
> +	struct hid_sensor_hub_device *hsdev =3D st->common_attributes.hsdev;
> +	struct hid_sensor_hub_attribute_info bound_info;
> +	u32 min_attr =3D HID_USAGE_SENSOR_HUMAN_PRESENCE |
> +		       HID_USAGE_SENSOR_DATA_MOD_MINIMUM;
> +	u32 max_attr =3D HID_USAGE_SENSOR_HUMAN_PRESENCE |
> +		       HID_USAGE_SENSOR_DATA_MOD_MAXIMUM;
> +	s32 min_cap =3D 0, max_cap =3D 0;
> +
> +	if (!prox_value_in_range(&st->threshold_low, val))
> +		return false;
> +
> +	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
> +						hsdev->usage, min_attr,
> +						&bound_info) =3D=3D 0 &&
> +	    bound_info.units =3D=3D st->threshold_low.units &&
> +	    bound_info.unit_expo =3D=3D st->threshold_low.unit_expo &&
> +	    sensor_hub_get_feature(hsdev, bound_info.report_id,
> +				   bound_info.index, sizeof(min_cap),
> +				   &min_cap) >=3D 0 &&
> +	    min_cap > 0 && prox_value_in_range(&bound_info, min_cap) &&
> +	    val < min_cap)
> +		return false;
> +
> +	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
> +						hsdev->usage, max_attr,
> +						&bound_info) =3D=3D 0 &&
> +	    bound_info.units =3D=3D st->threshold_low.units &&
> +	    bound_info.unit_expo =3D=3D st->threshold_low.unit_expo &&
> +	    sensor_hub_get_feature(hsdev, bound_info.report_id,
> +				   bound_info.index, sizeof(max_cap),
> +				   &max_cap) >=3D 0 &&
> +	    max_cap > 0 && prox_value_in_range(&bound_info, max_cap) &&
> +	    val > max_cap)
> +		return false;
> +
> +	return true;
> +}

[Severity: Low]
Can out-of-range values bypass this bounds check due to signed/unsigned
mismatches?

For unsigned fields (logical_minimum >=3D 0), prox_value_in_range() casts
both the value and bounds to u32.  On an unsigned 32-bit threshold_low
whose logical_maximum has bit 31 set, a negative input such as -1 wraps to
0xFFFFFFFF and passes prox_value_in_range(), then passes the signed check
val > max_cap (-1 > max_cap is false) when min_cap is absent or 0.
Gating the checks on min_cap > 0 and max_cap > 0 also skips enforcement for
valid bounds that are <=3D 0 on signed fields or have bit 31 set on unsigned
32-bit fields.

[Severity: Medium]
Does sensor_hub_get_feature() corrupt 1- or 2-byte signed feature reads
here, in prox_restore_presence_threshold_locked(), and in
prox_read_event_value()?

sensor_hub_get_feature() zeroes the caller's s32 buffer and copies only
field_size bytes from host-endian field->value[0] without sign-extending:

drivers/hid/hid-sensor-hub.c:sensor_hub_get_feature() {
    ...
	for (i =3D 0; i < field->report_count && copied < report_size; ++i) {
		to_copy =3D min(field_size, report_size - copied);
		memcpy(&((u8 *)buffer)[copied], &field->value[i], to_copy);
		copied +=3D to_copy;
	}
    ...
}

For a 1- or 2-byte signed field on little-endian hosts, a negative value
like -1 reads back as 255 or 65535, so prox_read_event_value() returns a
corrupted positive value, readback =3D=3D st->threshold_val fails on restor=
e,
and min_cap/max_cap are misread (and on big-endian hosts, narrow reads copy
the leading zero bytes).  Independently, requiring min_cap > 0 and
max_cap > 0 skips validation whenever a valid device bound is 0 or
negative.  Decoding feature reads according to attr->size and signedness,
as prox_capture_sample() does, would avoid this.

> +static void prox_restore_presence_threshold_locked(struct prox_state *st,
> +						   bool in_active_power)
> +{
> +	struct hid_sensor_hub_device *hsdev =3D st->common_attributes.hsdev;
> +	s32 readback =3D 0;
> +	int ret;
> +
> +	if (!prox_has_threshold_low(st) || !st->threshold_set ||
> +	    !st->threshold_needs_restore)
> +		return;
> +
> +	ret =3D sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(st->threshold_val),
> +				     &st->threshold_val);
> +	if (ret < 0) {
> +		if (in_active_power)
> +			st->threshold_needs_restore =3D false;
> +		return;
> +	}
> +
> +	ret =3D sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(readback), &readback);
> +	if (ret >=3D 0 && readback =3D=3D st->threshold_val) {
> +		st->threshold_needs_restore =3D false;
> +		dev_dbg(&st->common_attributes.pdev->dev,
> +			"Restored HPD presence threshold low to %d\n",
> +			readback);
> +	} else if (in_active_power) {
> +		st->threshold_needs_restore =3D false;
> +	}
> +}

[Severity: Low]
Why clear threshold_needs_restore when set_feature fails or readback does
not match under in_active_power?

Every active-power caller (hid_prox_runtime_resume(), prox_read_raw(),
prox_write_event_config(), and prox_read_event_value()) passes
in_active_power =3D true, so a transient transport error or firmware settli=
ng
delay silently abandons restoration and leaves the hardware at threshold 0
until the next system sleep or manual rewrite.

[ ... ]

> @@ -167,6 +292,8 @@ static int prox_read_raw(struct iio_dev *indio_dev,
>  		attr =3D &prox_state->prox_attr[chan->scan_index];
>  		min =3D attr->logical_minimum;
>  		hid_sensor_power_state(&prox_state->common_attributes, true);
> +		if (READ_ONCE(prox_state->threshold_needs_restore))
> +			prox_restore_presence_threshold(prox_state, true);
>  		raw_val =3D sensor_hub_input_attr_get_raw_value(hsdev,

[Severity: Low]
Is this lockless READ_ONCE() paired with plain stores to
threshold_needs_restore in prox_restore_presence_threshold_locked(),
prox_write_event_value(), and hid_prox_resume()?  Concurrent raw reads
and threshold updates will trigger a KCSAN data race unless all writes to
threshold_needs_restore use WRITE_ONCE().

[ ... ]

> @@ -236,9 +363,139 @@ static int prox_write_raw(struct iio_dev *indio_dev,
[ ... ]
> +static int prox_write_event_config(struct iio_dev *indio_dev,
> +				   const struct iio_chan_spec *chan,
> +				   enum iio_event_type type,
> +				   enum iio_event_direction dir,
> +				   bool state)
> +{
> +	struct prox_state *prox_state =3D iio_priv(indio_dev);
> +	int ret;
> +
> +	if (chan->type !=3D IIO_PROXIMITY || chan->channel !=3D HID_HUMAN_PRESE=
NCE ||
> +	    type !=3D IIO_EV_TYPE_THRESH || dir !=3D IIO_EV_DIR_EITHER)
> +		return -EINVAL;
> +
> +	guard(mutex)(&prox_state->threshold_lock);
> +
> +	if (state =3D=3D prox_state->event_enabled)
> +		return 0;
> +
> +	ret =3D hid_sensor_power_state(&prox_state->common_attributes, state);

[Severity: Critical]
Does holding threshold_lock across hid_sensor_power_state(..., true)
deadlock on the first read or write when runtime PM is enabled?

Under CONFIG_PM=3Dy, hid_sensor_power_state(..., true) calls
pm_runtime_resume_and_get(&st->pdev->dev).  Because the platform device
starts in RPM_SUSPENDED and returns there after autosuspend, this
synchronously invokes hid_prox_runtime_resume() on the same thread:

prox_read_event_value()   [or prox_write_event_config/value()]
  mutex_lock(&prox_state->threshold_lock)
  hid_sensor_power_state(..., true)
    pm_runtime_resume_and_get(&st->pdev->dev)
      hid_prox_runtime_resume()
        prox_restore_presence_threshold()
          mutex_lock(&st->threshold_lock)  <-- self-deadlock

Any unprivileged local user reading world-readable
in_proximity0_thresh_either_value triggers this hang deterministically on
sensors with THRESHOLD_LOW, leaving threshold_lock held and the device
stuck in RPM_RESUMING (blocking suspend and driver removal).  Even when
the device is not initially suspended, a concurrent prox_read_raw() in
hid_prox_runtime_resume() creates an ABBA deadlock between RPM_RESUMING
and threshold_lock.

> +	if (ret < 0)
> +		return ret;
> +
> +	if (state) {
> +		prox_state->last_presence =3D -1;
> +		prox_restore_presence_threshold_locked(prox_state, true);
> +	}
> +
> +	WRITE_ONCE(prox_state->event_enabled, state);
> +
> +	return 0;
> +}

[Severity: Medium]
Does this leave prox_state->event_enabled stale as true when
hid_sensor_power_state(..., false) returns an error?

In hid_sensor_power_state(..., false), atomic_dec(&st->user_requested_state)
and rpm_drop_usage_count() run before rpm_suspend() can return a negative
error such as -EAGAIN (for example on a concurrent prox_read_raw()) or
-EPERM (when pm_qos_resume_latency_us is 0).  Returning early keeps
event_enabled set, so retrying event disable or running hid_prox_remove()
decrements both reference counts a second time and underflows them.

> +static int prox_read_event_value(struct iio_dev *indio_dev,
> +				 const struct iio_chan_spec *chan,
> +				 enum iio_event_type type,
> +				 enum iio_event_direction dir,
> +				 enum iio_event_info info,
> +				 int *val, int *val2)
> +{
[ ... ]
> +	ret =3D hid_sensor_power_state(&prox_state->common_attributes, true);
> +	if (ret < 0)
> +		return ret;
> +
> +	prox_restore_presence_threshold_locked(prox_state, true);
> +	ret =3D sensor_hub_get_feature(hsdev, prox_state->threshold_low.report_=
id,
> +				     prox_state->threshold_low.index,
> +				     sizeof(cur_val), &cur_val);
> +	hid_sensor_power_state(&prox_state->common_attributes, false);

[Severity: Medium]
On a CONFIG_PM=3Dn kernel, does this hid_sensor_power_state(..., false) call
(and the matching calls in prox_write_event_value() and prox_read_raw())
power off the sensor while presence events are enabled?

When CONFIG_PM is disabled, hid_sensor_power_state() does not reference-
count power users and calls _hid_sensor_power_state(st, false) directly.
That puts the sensor into D4_POWER_OFF and NO_EVENTS as soon as any user
reads in_proximity0_thresh_either_value or in_proximity0_raw, silently
stopping event delivery while event_enabled remains true.

> +	if (ret < 0)
> +		return ret;
> +
> +	*val =3D cur_val;
> +	*val2 =3D 0;
> +
> +	return IIO_VAL_INT;
> +}
> +
> +static int prox_write_event_value(struct iio_dev *indio_dev,
> +				  const struct iio_chan_spec *chan,
> +				  enum iio_event_type type,
> +				  enum iio_event_direction dir,
> +				  enum iio_event_info info,
> +				  int val, int val2)
> +{
[ ... ]
> +	if (chan->type !=3D IIO_PROXIMITY || chan->channel !=3D HID_HUMAN_PRESE=
NCE ||
> +	    type !=3D IIO_EV_TYPE_THRESH || dir !=3D IIO_EV_DIR_EITHER ||
> +	    info !=3D IIO_EV_INFO_VALUE || val2 !=3D 0 ||
> +	    !prox_has_threshold_low(prox_state))
> +		return -EINVAL;

[Severity: Medium]
Should prox_read_event_value() and prox_write_event_value() account for
threshold_low.units and threshold_low.unit_expo instead of exposing raw
unscaled integers?

Channel 0 reports presence as a boolean 0/1 value with default scale 1.0,
while threshold_low is a HID feature report with its own units and
unit_expo metadata (which prox_threshold_in_device_bounds() itself checks).
Returning cur_val as IIO_VAL_INT and rejecting val2 !=3D 0 ignores HID VTF
scaling (unlike hid_sensor_read/write_raw_hyst_value() using
convert_from/to_vtf_format()) and provides no IIO_EV_INFO_SCALE attribute,
leaving userspace with firmware-dependent raw numbers on a new IIO ABI.

[ ... ]

> @@ -249,6 +506,25 @@ static int prox_proc_event(struct hid_sensor_hub_dev=
ice *hsdev,
>  	struct prox_state *prox_state =3D iio_priv(indio_dev);
> =20
>  	dev_dbg(&indio_dev->dev, "prox_proc_event\n");
> +	if (READ_ONCE(prox_state->event_enabled) &&
> +	    prox_state->presence_chan >=3D 0 && prox_state->presence_valid) {
> +		int cur =3D !!prox_state->human_presence[prox_state->presence_chan];
> +
> +		if (cur !=3D prox_state->last_presence) {
> +			enum iio_event_direction dir =3D
> +				cur ? IIO_EV_DIR_RISING : IIO_EV_DIR_FALLING;
> +
> +			prox_state->last_presence =3D cur;
> +			iio_push_event(indio_dev,
> +				       IIO_UNMOD_EVENT_CODE(IIO_PROXIMITY,
> +							    HID_HUMAN_PRESENCE,
> +							    IIO_EV_TYPE_THRESH,
> +							    dir),
> +				       iio_get_time_ns(indio_dev));
> +		}
> +	}
> +	prox_state->presence_valid =3D false;

[Severity: Medium]
Is there a data race on last_presence and missing ordering on
event_enabled between prox_write_event_config() and prox_proc_event()?

prox_proc_event() runs from sensor_hub_raw_event() under an IRQ-disabled
spinlock without holding threshold_lock, so plain reads and writes of
last_presence race with prox_write_event_config():

CPU0                                CPU1
prox_write_event_config()           sensor_hub_raw_event()
                                      prox_proc_event()
                                        if (READ_ONCE(event_enabled))
  /* disable, then re-enable */
  last_presence =3D -1;
  WRITE_ONCE(event_enabled, true);
                                          last_presence =3D cur; <-- race
                                          iio_push_event(...)

On weakly ordered architectures, the lack of release/acquire ordering
between last_presence =3D -1 and event_enabled =3D true also allows
prox_proc_event() to observe a stale last_presence and drop the initial
event.  Protecting event_enabled and last_presence with an IRQ-safe
spinlock would serialize both paths.

[ ... ]

> @@ -445,9 +753,63 @@ static void hid_prox_remove(struct platform_device *=
pdev)
> =20
>  	iio_device_unregister(indio_dev);
>  	sensor_hub_remove_callback(hsdev, hsdev->usage);
> +	if (prox_state->event_enabled)
> +		hid_sensor_power_state(&prox_state->common_attributes, false);
>  	hid_sensor_remove_trigger(indio_dev, &prox_state->common_attributes);
>  }

[Severity: Medium]
Does hid_prox_remove() leak a sensor_hub_device_open() reference when
events are enabled under CONFIG_PM=3Dy?

hid_sensor_power_state(..., false) calls pm_runtime_put_autosuspend(),
which arms the 3-second autosuspend timer without running
hid_prox_runtime_suspend().  hid_sensor_remove_trigger() immediately calls
pm_runtime_disable() and pm_runtime_set_suspended(), canceling the timer
without executing _hid_sensor_power_state(..., false), which leaks
data->ref_cnt on the parent HID sensor hub and leaves the sensor powered
on.

> +static int __maybe_unused hid_prox_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev =3D dev_get_drvdata(dev);
> +	struct prox_state *prox_state =3D iio_priv(indio_dev);
> +	int ret;
> +
> +	scoped_guard(mutex, &prox_state->threshold_lock) {
> +		if (prox_state->threshold_set)
> +			prox_state->threshold_needs_restore =3D true;
> +	}
> +
> +	ret =3D pm_runtime_force_resume(dev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Does replacing hid_sensor_pm_ops.resume with pm_runtime_force_resume()
regress system sleep resume by skipping hid_sensor_set_power_work()?

Previously, hid_sensor_resume() scheduled attrb->work to restore
poll_interval, raw_hystersis, and latency_ms after system sleep.
pm_runtime_force_resume() only invokes hid_sensor_runtime_resume(), so
those userspace-configured settings are now silently lost across suspend
and resume.  When the sensor was active, it also enables ALL_EVENTS and
sleeps in _hid_sensor_power_state() before the threshold is restored.

[Severity: Medium]
Does calling pm_runtime_force_resume() and
prox_restore_presence_threshold() synchronously here regress system resume
latency?

Commit 7f6cf7414538 ("iio: hid-sensors: use asynchronous resume")
specifically moved HID sensor resume into attrb->work to avoid stalling
S3/S0ix resume.  Running _hid_sensor_power_state(..., true) synchronously
now executes blocking HID feature transfers plus
msleep_interruptible(poll_value * 2) directly in the system resume
callback whenever the sensor is active, and still blocks on two feature
transfers when threshold_set is true.

> +	prox_restore_presence_threshold(prox_state, false);
> +
> +	return 0;
> +}

[Severity: Medium]
Can this call write the threshold while the sensor is still closed in D4
and then falsely clear threshold_needs_restore?

If the sensor autosuspended before system sleep, pm_runtime_force_resume()
returns 0 without powering it on.  prox_restore_presence_threshold() then
issues sensor_hub_set_feature(), which updates the in-kernel
field->value[0] cache before sending SET_REPORT and returns 0 even if the
transport rejects or drops it while closed.  The immediate
sensor_hub_get_feature() readback leaves field->value[0] untouched on a
failed GET_REPORT, so readback =3D=3D st->threshold_val evaluates true and
clears threshold_needs_restore permanently while hardware remains at 0.

> +static int __maybe_unused hid_prox_runtime_suspend(struct device *dev)
> +{
> +	if (!hid_sensor_pm_ops.runtime_suspend)
> +		return 0;
> +
> +	return hid_sensor_pm_ops.runtime_suspend(dev);
> +}

[Severity: Medium]
Should hid_prox_runtime_suspend() set threshold_needs_restore =3D true when
threshold_set is true?

Right now threshold_needs_restore is only set in hid_prox_resume().  After
configuring a threshold and letting the sensor autosuspend to D4_POWER_OFF,
hid_prox_runtime_resume() calls prox_restore_presence_threshold(), which
immediately returns because threshold_needs_restore is false, leaving the
threshold unrestored across runtime PM cycles.

> +static const struct dev_pm_ops hid_prox_pm_ops =3D {
> +	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, hid_prox_resume)
> +	SET_RUNTIME_PM_OPS(hid_prox_runtime_suspend,
> +			   hid_prox_runtime_resume, NULL)
> +};
[ ... ]
> @@ -465,7 +827,7 @@ static struct platform_driver hid_prox_platform_drive=
r =3D {
>  	.id_table =3D hid_prox_ids,
>  	.driver =3D {
>  		.name	=3D KBUILD_MODNAME,
> -		.pm	=3D &hid_sensor_pm_ops,
> +		.pm	=3D &hid_prox_pm_ops,
>  	},

[Severity: Low]
Can hid_prox_pm_ops use SYSTEM_SLEEP_PM_OPS() / RUNTIME_PM_OPS() (or
DEFINE_RUNTIME_DEV_PM_OPS()) with pm_ptr(&hid_prox_pm_ops) so the
__maybe_unused annotations can be dropped and the compiler can eliminate
the PM callbacks when CONFIG_PM or CONFIG_PM_SLEEP is disabled?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101141939.6143=
4-1-ardox@axos-project.com?part=3D5
