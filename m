Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815602;
	b=XFXIRcWyJ3pLcaygx+xxrxf/bZ5QaB+fKGT8U0Rt0jkBV1vf59DHud1dkgl8iz9ir1cv
	 MLjfGbSRchlNg5qYJyBLwPD8iIBrfRYT8dxS8q4V35c7FaF0dBrlZc7Ks4Oib3vt3OCwj
	 oDbqodDhtYhY1vfMA9j2SnsYJ4eDWnbQvcpe84BtFAvIm7M9R1Ai6zsJtKLoA6AxHuG+Z
	 q1uOZm3FjZcUqEHBhY5pobyOUx7UXk4Lbb1fzdbru1d6A+YetZvL2DqGDn8rBJw+/F44I
	 gv3n4KCmozv6FGUUICq3PBVSVcDlagHGa7nzgDUPyo07xbR5O6PhQlIGz4Ff/bTZc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YkO0Yh1NoCJjFXCc2NIvb0MVbqMZPTDfE8zMOhyasOc=;
	b=k03vFYtANNqvul3Z9N7Gsy5lIZyb18dJ9e5d73V6S8kQYnfdUlUaPoRz1iSKdNBIMWXv
	 96yt3C1OE6Wy/DiMO3/7Pnkr5Mkf+JHf9Bwlfqp4K2Z4iitNmDcnY7YMmV8Ts86wQRI4l
	 iQ2wisMsBoKGElvHN4U5YOss759UpqY8+uBRCFmrHoZRpsTXOBj3qt+3o4LfpIxbP7l+M
	 CSoVFbL4esGYbq+LhyQQpkTp6LI4s6VvsM2Fx5KvEYnZPyB3xik1WFCMbQeUryrfKkSdt
	 4W6fREbeTL5XtViikzFG86C6sVzaLctHLRFjJyPouAjl0m3j9Ikpuao7RpTcMPR5sZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6HgAUAD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BE2606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 15:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6HgAUAD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CAA51F000C4;
	Fri,  1 Jan 2027 15:00:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798815601;
	bh=YkO0Yh1NoCJjFXCc2NIvb0MVbqMZPTDfE8zMOhyasOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E6HgAUADxIDzuP7VX02+o0LZX4zvOcF9L474OXqQTrFORu4SX3C2TmUCX+kGW/d7K
	 KietqJzKWwVJhpZlB6SIRCvU9Ql9Xyouk/OfbjlSepp25viy4g2XDBEBo/UVassj6m
	 eU8P4Hoj6ksZScNCchKVUrAu3LGBCXCD7+V7dfwEPrESTs42rVOJDzHIXT/TxzpbMs
	 ev6scFM1kuWx0/aStq6Owaa6HZur677kgv1maTK+J4cmR85KS5RWtifgHPzd/nX3Hw
	 1uyda5pM60G5vDSpqHlDRPvGsCU5EbMf+/Okms8Scxms59baWOAbUp6Rtlh89sZzd7
	 6CujfbAEk43ZA==
Message-ID: <sashiko-outbox-294806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/5] HID: hid-sensor-hub: Support Ordinal 1 fallback
 and filter NullState values
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Arjoca" <ardox@axos-project.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101141939.61434-3-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
 <20270101141939.61434-3-ardox@axos-project.com>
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
Date: Fri, 01 Jan 2027 15:00:01 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [Critical] HID: hid-sensor-hub: deferred pending->raw_data kfree()
  races with wakeup
- [High] HID: hid-sensor-hub: sensor_hub_raw_value_in_range() breaks
  negative s32
- [High] HID: hid-sensor-hub: skipping Ordinal fields corrupts
  hid-sensor-custom FIFO
- [Medium] HID: hid-sensor-hub: top-level NullState values still
  forwarded and stored
- [Medium] HID: hid-sensor-hub: skipping Ordinal fields breaks
  Ordinal-only attributes
- [Medium] HID: hid-sensor-hub: one-way report scans break Ordinal 1
  before top-level
- [Medium] HID: hid-sensor-hub: missing bounds and width checks in range
  validation
- [Medium] HID: hid-sensor-hub: Ordinal 1 helpers ignore
  field->report_offset
- [Medium] HID: hid-sensor-hub: Ordinal 1 fallback omits size and
  metadata checks
- [Medium] hid: hid-sensor-hub: O(maxfield^2) field rescans under
  IRQ-disabled lock
- [Low] hid: hid-sensor-hub: sticky any_deferred lock and extra kmemdup
  on Ordinal 1
- [Low] HID: hid-sensor-hub: any_deferred sweep races
  sensor_hub_remove_callback()
--

commit 1fffa530a1fd6741e0c001a6d40ea1ad8f59d37f
Author: Adrian Arjoca <ardox@axos-project.com>

HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState values

This commit skips HID_UP_ORDINAL fields during attribute lookup unless
explicitly requested, adds scalar range validation against logical bounds,
and falls back to Ordinal 1 fields when top-level input fields report zero
or out-of-range values.

> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 9ef69c7bea46e..4b440fdac91e6 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c

[ ... ]

> @@ -453,6 +454,11 @@ int sensor_hub_input_get_attribute_info(struct hid_s=
ensor_hub_device *hsdev,
>  		for (i =3D 0; i < report->maxfield; ++i) {
>  			field =3D report->field[i];
>  			if (field->maxusage) {
> +				if ((field->logical & HID_USAGE_PAGE) =3D=3D HID_UP_ORDINAL &&
> +				    (usage_id & HID_USAGE_PAGE) !=3D HID_UP_ORDINAL &&
> +				    (attr_usage_id & HID_USAGE_PAGE) !=3D HID_UP_ORDINAL)
> +					continue;
> +
>  				if ((field->physical =3D=3D usage_id ||
>  				     field->application =3D=3D usage_id) &&
>  					(field->logical =3D=3D attr_usage_id ||

[Severity: Medium]
Does unconditionally skipping HID_UP_ORDINAL fields break sensors that
expose an input or feature attribute only inside an Ordinal 1 logical
collection?

No in-tree client driver passes HID_UP_ORDINAL usages to
sensor_hub_input_get_attribute_info(), so descriptors without a duplicate
top-level field will now fail lookup with -1, causing drivers such as
hid-sensor-als to drop channels or rtc-hid-sensor-time to fail probe.
Preferring non-ordinal fields and falling back to HID_UP_ORDINAL | 1 when
no top-level match exists would avoid accidental Ordinal matches without
regressing Ordinal-only descriptors.

> @@ -519,52 +525,204 @@ static int sensor_hub_reset_resume(struct hid_devi=
ce *hdev)
>  	return 0;
>  }
> =20
> +/*
> + * Check whether a scalar raw report field value lies within its HID
> + * [logical_minimum..logical_maximum] bounds (rejecting NullState sentin=
els
> + * such as 0xFF for 0..1 or 0xFFFF for 0..65534).
> + */
> +static bool sensor_hub_raw_value_in_range(const struct hid_field *field,
> +					  const u8 *ptr, int sz, s64 *out_val)
> +{
> +	s64 val;
> +
> +	if (field->report_count !=3D 1)
> +		return false;
> +
> +	switch (sz) {
> +	case 1:
> +		val =3D field->logical_minimum < 0 ? *(const s8 *)ptr : *(const u8 *)p=
tr;
> +		break;
> +	case 2:
> +		val =3D field->logical_minimum < 0 ?
> +		      (s16)get_unaligned_le16(ptr) : (u16)get_unaligned_le16(ptr);
> +		break;
> +	case 4:
> +		val =3D field->logical_minimum < 0 ?
> +		      (s32)get_unaligned_le32(ptr) : (u32)get_unaligned_le32(ptr);
> +		break;

[Severity: High]
Does the ternary in case 4 zero-extend negative 32-bit signed values?

Under C usual arithmetic conversions, mixing s32 and u32 yields type u32,
so a negative s32 reading is converted to u32 and zero-extended into s64
val (>=3D 2147483648LL).  Because field->logical_maximum is s32, the
subsequent val <=3D field->logical_maximum check fails for every negative
32-bit measurement, causing valid negative top-level readings to be treated
as out-of-range and negative Ordinal 1 readings to be dropped.  Casting
both branches to s64 avoids the conversion.

> +	default:
> +		return false;
> +	}
> +
> +	if (out_val)
> +		*out_val =3D val;
> +
> +	if (field->logical_minimum < 0)
> +		return val >=3D field->logical_minimum && val <=3D field->logical_maxi=
mum;
> +
> +	return (u64)val >=3D (u32)field->logical_minimum &&
> +	       (u64)val <=3D (u32)field->logical_maximum;
> +}

[Severity: Medium]
Can sensor_hub_raw_value_in_range() reject valid measurements when a
descriptor omits logical bounds or uses non-1/2/4-byte field layouts?

hid_add_field() accepts descriptors that omit Logical Minimum and Logical
Maximum (leaving both 0), which is why hidinput_hid_event() guards
NullState checks with field->logical_minimum < field->logical_maximum and
HID_MAIN_ITEM_NULL_STATE; here, logical_minimum =3D=3D logical_maximum =3D=
=3D 0
rejects every non-zero reading.

In addition, checking sz without verifying field->report_size =3D=3D sz * 8
truncates non-byte-multiple fields such as 12-bit values, and rejecting
report_count !=3D 1 or sz not in {1, 2, 4} prevents Ordinal 1 fallback from
ever succeeding for 24-bit, 64-bit (for example timestamps), or multi-count
vector fields (for example quaternions).

> +/*
> + * Return true if an earlier top-level (non-logical/non-ordinal) field f=
or the
> + * same sensor collection in this INPUT report already carries an in-ran=
ge
> + * non-zero measurement for usage_hid.
> + */
> +static bool sensor_hub_global_field_has_value(struct hid_report *report,
> +					      const struct hid_sensor_hub_device *hsdev,
> +					      const u8 *raw_data, int size,
> +					      int max_idx, u32 usage_hid)
> +{
> +	int off =3D report->id ? 1 : 0;
> +
> +	for (int j =3D 0; j < max_idx; j++) {
> +		struct hid_field *gfield =3D report->field[j];
> +		int gsz =3D (gfield->report_size * gfield->report_count) / 8;
> +		s64 gval =3D 0;
> +
> +		if (off + gsz > size)
> +			break;
> +
> +		if (gfield->logical =3D=3D 0 && gfield->maxusage &&
> +		    gfield->usage[0].collection_index >=3D hsdev->start_collection_ind=
ex &&
> +		    gfield->usage[0].collection_index < hsdev->end_collection_index &&
> +		    gfield->usage[0].hid =3D=3D usage_hid) {
> +			if (sensor_hub_raw_value_in_range(gfield, raw_data + off, gsz, &gval)=
 &&
> +			    gval !=3D 0)
> +				return true;
> +		}
> +		off +=3D gsz;
> +	}
> +
> +	return false;
> +}
> +
> +/*
> + * Return true if the received INPUT packet contains a subsequent Ordina=
l 1
> + * field belonging to hsdev with the requested usage_hid.
> + */
> +static bool sensor_hub_has_ordinal1_fallback(struct hid_report *report,
> +					     const struct hid_sensor_hub_device *hsdev,
> +					     int start_idx, int start_off,
> +					     int size, u32 usage_hid)
> +{
> +	int off =3D start_off;
> +
> +	for (int j =3D start_idx; j < report->maxfield; j++) {
> +		struct hid_field *ofield =3D report->field[j];
> +		int osz =3D (ofield->report_size * ofield->report_count) / 8;
> +
> +		if (off + osz > size)
> +			break;
> +
> +		if (ofield->logical =3D=3D (HID_UP_ORDINAL | 1) && ofield->maxusage &&
> +		    ofield->usage[0].collection_index >=3D hsdev->start_collection_ind=
ex &&
> +		    ofield->usage[0].collection_index < hsdev->end_collection_index &&
> +		    ofield->usage[0].hid =3D=3D usage_hid)
> +			return true;
> +
> +		off +=3D osz;
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Can off drift from the actual wire position in
sensor_hub_global_field_has_value() and sensor_hub_has_ordinal1_fallback()?

hid_add_field() advances report->size and records each field's true bit
offset in field->report_offset, while omitting constant padding items from
report->field[].  Summing (report_size * report_count) / 8 across
report->field[] also truncates sub-byte bit-packed fields to 0, causing
raw_data + off to read the wrong bytes and miscompute the bounds check
whenever padding or sub-byte fields precede a measurement.

[Severity: Medium]
Does scanning only one direction in report->field[] break descriptors that
declare Ordinal 1 before the top-level field?

sensor_hub_global_field_has_value() inspects only indices < max_idx and
sensor_hub_has_ordinal1_fallback() inspects only indices >=3D start_idx.
When Ordinal 1 precedes the top-level field, synchronous reads complete
immediately on Ordinal 1 even if the later top-level field holds a valid
non-zero value, and streaming reports deliver the valid Ordinal 1 sample
only for the later top-level field to overwrite it with zero or NullState
in the unconditional !is_ordinal capture_sample() call.

[ ... ]

>  static void sensor_hub_store_pending_value(struct hid_sensor_hub_device =
*hsdev,
> -					   const u8 *ptr, int sz)
> +					   const u8 *ptr, int sz,
> +					   bool complete_now)
>  {
>  	struct sensor_hub_pending *pending =3D &hsdev->pending;
> =20
> +	kfree(pending->raw_data);
>  	pending->raw_data =3D kmemdup(ptr, sz, GFP_ATOMIC);
>  	pending->raw_size =3D pending->raw_data ? sz : 0;
> -	complete(&pending->ready);
> +	if (complete_now || !pending->raw_data) {
> +		pending->status =3D false;
> +		complete(&pending->ready);
> +	}
>  }

[Severity: Critical]
Can kfree(pending->raw_data) here race with
sensor_hub_input_attr_get_raw_value() waking on a signal or timeout?

When a top-level field defers completion (complete_now =3D=3D false),
pending->raw_data and pending->raw_size are published while pending->status
remains true.  Because sensor_hub_input_attr_get_raw_value() reads
pending.raw_size, dereferences and frees pending.raw_data, and clears
pending.status without holding data->lock, an unprivileged user reading a
world-readable IIO sysfs raw attribute and sending a signal can trigger a
double free or use-after-free:

CPU0 (sysfs read)                   CPU1 (HID IRQ)
sensor_hub_input_attr_get_raw_value()
  wait_for_completion_interruptible_timeout(...)
                                    sensor_hub_raw_event()
                                      spin_lock_irqsave(&pdata->lock)
                                      sensor_hub_process_pending_field()
                                        /* top-level field, deferred */
                                        pending->raw_data =3D P1
                                        pending->raw_size =3D sz
  /* wakes on signal or timeout */
  switch (hsdev->pending.raw_size)
    read *P1
                                        /* Ordinal 1 field */
                                        sensor_hub_store_pending_value()
                                          kfree(P1)
  kfree(P1)  <-- double free
                                          pending->raw_data =3D kmemdup(...)

Depending on timing, CPU0 can also read freed slab bytes from P1,
dereference NULL if kmemdup() fails before raw_size is cleared, leak the
replacement buffer, or run memset(&hsdev->pending, 0, ...) and
init_completion() on the next call concurrently with complete().
Protecting pending teardown and re-initialization in
sensor_hub_input_attr_get_raw_value() with data->lock closes these races.

[ ... ]

> @@ -613,15 +778,47 @@ static int sensor_hub_raw_event(struct hid_device *=
hdev,
>  		if (!callback)
>  			continue;
> =20
> -		if (hsdev->pending.status)
> -			sensor_hub_process_pending_field(hdev, hsdev, field, ptr, sz);
> +		is_ordinal =3D (field->logical & HID_USAGE_PAGE) =3D=3D HID_UP_ORDINAL;
> +		is_ordinal1 =3D field->logical =3D=3D (HID_UP_ORDINAL | 1);
> +
> +		if (hsdev->pending.status &&
> +		    sensor_hub_process_pending_field(hdev, report, hsdev, field,
> +						     raw_data, size, i, ptr, sz))
> +			any_deferred =3D true;
> =20
>  		if (!callback->capture_sample)
>  			continue;
> =20
> -		sample_id =3D field->logical ? field->logical : field->usage->hid;
> -		callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);
> +		if (!is_ordinal) {
> +			u32 sample_id =3D field->logical ? field->logical : field->usage->hid;
> +
> +			callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);

[Severity: Medium]
Does this still forward top-level NullState sentinels despite the commit
message claiming NullState values are filtered?

The !is_ordinal branch invokes capture_sample() without calling
sensor_hub_raw_value_in_range(), so out-of-range top-level values still
reach client drivers when no valid Ordinal 1 field follows, and produce
duplicate capture_sample() calls when one does.  Likewise,
sensor_hub_process_pending_field() still stores and returns top-level
NullState bytes whenever no valid Ordinal 1 replacement is present.

> +		} else if (is_ordinal1 &&
> +			   !sensor_hub_global_field_has_value(report, hsdev, raw_data, size, =
i,
> +							      field->usage->hid) &&
> +			   sensor_hub_raw_value_in_range(field, ptr, sz, NULL)) {
> +			callback->capture_sample(hsdev, field->usage->hid, sz, ptr,
> +						 callback->pdev);
> +		}
>  	}

[Severity: High]
Does omitting callback->capture_sample() for HID_UP_ORDINAL fields corrupt
the userspace FIFO framing in hid-sensor-custom?

hid_sensor_custom_add_field() adds every HID_INPUT_REPORT field in the
sensor's collection range, including HID_UP_ORDINAL fields, to
sensor_inst->input_report_size, and hid_sensor_capture_sample() writes a
struct hid_sensor_sample header with header.raw_len equal to that size.
Skipping Ordinal 2+ fields or filtered Ordinal 1 fields causes fewer than
header.raw_len payload bytes to be written before hid_sensor_send_event()
completes the record, permanently desynchronizing /dev/HID-SENSOR-* reads.

[Severity: Medium]
Can substituting an Ordinal 1 field without checking that its size and
metadata match the top-level attribute cause out-of-bounds reads or
corrupted values in IIO drivers?

Because sensor_hub_input_get_attribute_info() now skips Ordinal fields,
client drivers take size, signedness, unit, and unit_exponent from the
top-level field alone, while sensor_hub_raw_event() only ensures sz bytes
remain in raw_data.  Forwarding a 1-, 2-, or 4-byte Ordinal 1 field under
field->usage->hid causes fixed-width callbacks such as
dev_rot_capture_sample() (16-byte memcpy) or als_capture_sample() (4-byte
*(u32 *)raw_data read) to read past raw_data + size, and causes
synchronous reads in sensor_hub_process_pending_field() to decode values
with the wrong sign or scale.

[Severity: Medium]
Does calling sensor_hub_global_field_has_value() inside the field loop
introduce O(maxfield^2) rescans under IRQ-disabled pdata->lock?

sensor_hub_raw_event() runs per event in hid_irq_in() with interrupts
disabled and report->maxfield up to HID_MAX_FIELDS (256).  When top-level
fields emit zero or NullState, every Ordinal 1 field rescans all earlier
fields from index 0 (and twice when a synchronous read is pending), while
sensor_hub_has_ordinal1_fallback() also rescans remaining fields on every
zero or out-of-range pending top-level field even though Ordinal 1 presence
is static in the descriptor.  Tracking seen valid top-level usages during
the single pass would keep the hot path linear.

> +
> +	if (any_deferred) {
> +		struct hid_sensor_hub_callbacks_list *cb_entry;
> +		unsigned long cb_flags;
> +
> +		spin_lock_irqsave(&pdata->dyn_callback_lock, cb_flags);
> +		list_for_each_entry(cb_entry, &pdata->dyn_callback_list, list) {
> +			struct hid_sensor_hub_device *c_hsdev =3D cb_entry->hsdev;
> +
> +			if (c_hsdev->pending.status && !c_hsdev->pending.max_raw_size &&
> +			    c_hsdev->pending.raw_data) {
> +				c_hsdev->pending.status =3D false;
> +				complete(&c_hsdev->pending.ready);
> +			}
> +		}
> +		spin_unlock_irqrestore(&pdata->dyn_callback_lock, cb_flags);
> +	}

[Severity: Low]
Can this post-loop sweep miss completing a deferred pending read if
sensor_hub_remove_callback() unlinks the entry mid-report?

sensor_hub_remove_callback() takes only pdata->dyn_callback_lock without
synchronizing against pdata->lock, and hid_time_remove() calls it before
devres runs devm_rtc_unregister_device() while hid_rtc_read_time() can
still be waiting in sensor_hub_input_attr_get_raw_value():

CPU0 (driver unbind)                CPU1 (HID IRQ)
                                    sensor_hub_raw_event()
                                      spin_lock_irqsave(&pdata->lock)
                                      /* top-level field: deferred */
                                      any_deferred =3D true
hid_time_remove()
  sensor_hub_remove_callback()
    spin_lock_irqsave(&dyn_callback_lock)
    list_del(&callback->list)
    spin_unlock_irqrestore(...)
                                      /* post-loop any_deferred sweep */
                                      list_for_each_entry(dyn_callback_list)
                                        /* hsdev missing; no complete() */

When unlinked in that window, complete(&hsdev->pending.ready) is never
called, stalling the RTC read and driver unbind for the 5-second timeout.
Tracking the deferred hsdev directly during the loop avoids losing the
wakeup.

[Severity: Low]
Should any_deferred be cleared when the Ordinal 1 field completes the
request in-loop?

Right now every synchronous Ordinal 1 read allocates a GFP_ATOMIC copy for
the empty top-level field, immediately frees and reallocates it on the
Ordinal 1 field, and still takes nested pdata->dyn_callback_lock to walk
pdata->dyn_callback_list after the loop even though nothing remains
deferred.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101141939.6143=
4-1-ardox@axos-project.com?part=3D2
