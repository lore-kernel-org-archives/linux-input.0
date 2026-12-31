Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724618;
	b=egqyEwEssii2yuJ1QqK2+cgiGDU6UFYJLjke2nuiaTwxPe5VlJwMXPzl/UU9Z9PVQ5GS
	 +4Rm/omhBUGDmuVn9fq7rSA9lEEP1W2QVhZQasXpbiZXInNXQNxDFrQyABKIE3sYe+DqV
	 6XJISlwe0R0HW0HPp10IT6DZ1hjePat98A1l4XtPvWclsf+hYA9kMBBYZqT9DAFxTa0xk
	 136sFcx57iXp2ms3bXYfDaVP3eX3ONs8QLXmm2ae+Ok0G7JCbd7LUocH6He/qzHdRe2cw
	 JQv1+WcIlZgTmxO4QEjXvUB2RMfXtH5Al/HlbvfOpqep0A7SuoRfP/kDsNKvVYLsQbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724618;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=effw9pgLmMUJxjF57rQyfbVmcgG0V2QeuQQESBSSYjw=;
	b=RoL6bXgHNnuic9bLuX/0TKRI33Xs8GxJhP/Z082R7m1lDq3A8FR3Eiu0fKb8pAq9JoD7
	 YNhwdqugsi961b2X/6RjvgC+CaN8ngEO8xbfh9MNpk+V2iztA4IQU8ucZwidqG07xmLg4
	 1R/8SD76Fy5QOM7jue3z3Vw85Lb/jEzE66ok4tSuTa3JRhWIJUblesGqw3o1qIiNz8ZdY
	 c7aC7o7OjHLdwl/TdrrHLX7u8hta9A2p3jIO75EV/SrxmbGPbe/PSBIHfcFBU0siPXKaE
	 wFCh/Mf7O0ns77Ybjb+/PjFK3+8CXDlZSxds8biXquZVtKIzynjmKMguDs8Q04Cp0Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SlEBuo/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980A9606A31F;
	Thu, 31 Dec 2026 13:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlEBuo/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1671F000DA;
	Thu, 31 Dec 2026 13:43:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798724618;
	bh=effw9pgLmMUJxjF57rQyfbVmcgG0V2QeuQQESBSSYjw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SlEBuo/GzLrdMIoHddSLSDsbPVJ4tcu65zay0sZnO5y2g7pyd/WKiR37/odhQMi50
	 1OGx9/L76+EmLwKMV7/tlp4a+xMcp/7hs74l4rbfweHPHDJMbakE70Yx4Mqec3rVti
	 e3fTsOOhptc3fU5DgdzeGONPyqHwPboQg7TVBH7ojmgEJklNe2fVxN7jaKbT/M5J3P
	 +4dEtNvbveteRgcU+7b2P3J3ugwzNeEzSYAhygXzjbHYgDuWT6e2BKRExgisfQHzw8
	 YYJEB2vXGcnvsqG8PM8Y0Z/TJpBmbBtqGxhoIfGi1m/nxYrkMEyIIEGY1Ansk1WyOm
	 t/i3bu2cvpNJw==
Date: Thu, 31 Dec 2026 13:43:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/4] iio: light: hid-sensor-prox: Initialize default
 low presence threshold
Message-ID: <20261231134331.51b94228@jic23-hlaptop>
In-Reply-To: <20261230133840.35156-5-ardox@axos-project.com>
References: <20261230133840.35156-1-ardox@axos-project.com>
	<20261230133840.35156-5-ardox@axos-project.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 14:38:40 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> On some HID Human Presence Detection (HPD) sensors (such as the
> Shinetech ASUS HPD sensor), the low presence distance threshold
> feature defaults to 0 on cold boot and after system resume, preventing
> presence state transitions from firing.
> 
> Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
> resume; if unset or out of range, initialize it to a sensible default
> (1200 mm, clamped to the device's reported min/max feature bounds and
> converted to the attribute's HID linear unit exponent).
> 
> Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
Given discussion about what was reported (see v2) I'm less convinced
this makes sense as a default.  We should be working out how to report
the event correctly and adding the userspace controls necessary rather
than hard coding an initial threshold.

That still needs the stuff to restore it across power saving and to
access what the threshold is actually set to. So much of the code will
remain, just a change to the interface.

Short story from that other thread is that presence detection to me seems
like it should be an event, with conventional even threshold controls.

For the main datastream to make sense we need to let userspace know about
the sentinel values.  With both in place we 'should' have a fairly sensible
user interface.

Thanks,

Jonathan

> ---
>  drivers/iio/light/hid-sensor-prox.c | 212 +++++++++++++++++++++++++++-
>  1 file changed, 210 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
> index 2a756cff4..2e3cd3c52 100644
> --- a/drivers/iio/light/hid-sensor-prox.c
> +++ b/drivers/iio/light/hid-sensor-prox.c
> @@ -4,9 +4,15 @@
>   * Copyright (c) 2014, Intel Corporation.
>   */
>  #include <linux/bitops.h>
> +#include <linux/cleanup.h>
>  #include <linux/device.h>
> -#include <linux/platform_device.h>
> +#include <linux/math.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm.h>
> +#include <linux/pm_runtime.h>
>  #include <linux/slab.h>
>  #include <linux/hid-sensor-hub.h>
>  #include <linux/unaligned.h>
> @@ -14,6 +20,14 @@
>  #include <linux/iio/buffer.h>
>  #include "../common/hid-sensors/hid-sensor-trigger.h"
>  
> +#define HID_USAGE_SENSOR_DATA_MOD_MAXIMUM		0x2000
> +#define HID_USAGE_SENSOR_DATA_MOD_MINIMUM		0x3000
> +#define HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW		0x7000
> +
> +#define PROX_DEFAULT_PRESENCE_THRESHOLD_MM		1200
> +#define PROX_MIN_PRESENCE_THRESHOLD_MM			50
> +#define PROX_MAX_PRESENCE_THRESHOLD_MM			6000
> +
>  static const u32 prox_usage_ids[] = {
>  	HID_USAGE_SENSOR_HUMAN_PRESENCE,
>  	HID_USAGE_SENSOR_HUMAN_PROXIMITY,
> @@ -40,6 +54,9 @@ struct prox_state {
>  	int scale_precision[MAX_CHANNELS];
>  	unsigned long scan_mask[2]; /* One entry plus one terminator. */
>  	int num_channels;
> +	struct mutex threshold_lock; /* Protects threshold_configured */
> +	struct hid_sensor_hub_attribute_info threshold_low;
> +	bool threshold_configured;
>  };
>  
>  static const u32 prox_sensitivity_addresses[] = {
> @@ -89,6 +106,134 @@ static s32 prox_null_value(const struct hid_sensor_hub_attribute_info *attr,
>  	return 0;
>  }
>  
> +/*
> + * Convert a distance in millimeters to the raw unit of a HID threshold
> + * attribute. Per HID Sensor Usages (and hid-sensor-attributes.c), when
> + * Unit is unspecified (0) the base unit for proximity distance is meters;
> + * if an explicit HID SI Linear length unit is given (0x11), the base unit
> + * is centimeters (10^-2 m). Fall back to raw millimeters if the resulting
> + * exponent is outside standard sub-meter resolutions (0.1 mm .. 100 mm).
> + */
> +static s32 prox_mm_to_threshold_raw(const struct hid_sensor_hub_attribute_info *attr,
> +				    s32 mm)
> +{
> +	int meter_exp;
> +
> +	if (attr->units == HID_USAGE_SENSOR_UNITS_NOT_SPECIFIED)
> +		meter_exp = hid_sensor_convert_exponent(attr->unit_expo);
> +	else if (attr->units == HID_USAGE_SENSOR_UNITS_CENTIMETER)
> +		meter_exp = hid_sensor_convert_exponent(attr->unit_expo) - 2;
> +	else
> +		return mm;
> +
> +	switch (meter_exp) {
> +	case -4: /* 0.1 mm */
> +		return mm * 10;
> +	case -3: /* 1 mm */
> +		return mm;
> +	case -2: /* 10 mm */
> +		return max(1, DIV_ROUND_CLOSEST(mm, 10));
> +	case -1: /* 100 mm */
> +		return max(1, DIV_ROUND_CLOSEST(mm, 100));
> +	default:
> +		return mm;
> +	}
> +}
> +
> +static void prox_ensure_presence_threshold(struct prox_state *st,
> +					   bool in_active_power)
> +{
> +	struct hid_sensor_hub_device *hsdev = st->common_attributes.hsdev;
> +	struct hid_sensor_hub_attribute_info min_info, max_info;
> +	u32 min_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
> +		       HID_USAGE_SENSOR_DATA_MOD_MINIMUM;
> +	u32 max_attr = HID_USAGE_SENSOR_HUMAN_PRESENCE |
> +		       HID_USAGE_SENSOR_DATA_MOD_MAXIMUM;
> +	s32 low_bound, high_bound, default_val;
> +	s32 cur_val = 0, target_val, readback = 0;
> +	s32 min_cap = 0, max_cap = 0;
> +	int ret;
> +
> +	if (st->threshold_low.report_id < 0 || st->threshold_low.index < 0)
> +		return;
> +
> +	guard(mutex)(&st->threshold_lock);
> +
> +	if (st->threshold_configured)
> +		return;
> +
> +	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(cur_val), &cur_val);
> +	if (ret < 0)
> +		return;
> +
> +	if (cur_val > 0 && prox_value_in_range(&st->threshold_low, cur_val)) {
> +		st->threshold_configured = true;
> +		return;
> +	}
> +
> +	low_bound = prox_mm_to_threshold_raw(&st->threshold_low,
> +					     PROX_MIN_PRESENCE_THRESHOLD_MM);
> +	high_bound = prox_mm_to_threshold_raw(&st->threshold_low,
> +					      PROX_MAX_PRESENCE_THRESHOLD_MM);
> +	default_val = prox_mm_to_threshold_raw(&st->threshold_low,
> +					       PROX_DEFAULT_PRESENCE_THRESHOLD_MM);
> +
> +	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
> +						hsdev->usage, min_attr,
> +						&min_info) == 0 &&
> +	    min_info.units == st->threshold_low.units &&
> +	    min_info.unit_expo == st->threshold_low.unit_expo &&
> +	    sensor_hub_get_feature(hsdev, min_info.report_id, min_info.index,
> +				   sizeof(min_cap), &min_cap) >= 0 &&
> +	    min_cap > 0 && prox_value_in_range(&min_info, min_cap))
> +		low_bound = max(low_bound, min_cap);
> +
> +	if (sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
> +						hsdev->usage, max_attr,
> +						&max_info) == 0 &&
> +	    max_info.units == st->threshold_low.units &&
> +	    max_info.unit_expo == st->threshold_low.unit_expo &&
> +	    sensor_hub_get_feature(hsdev, max_info.report_id, max_info.index,
> +				   sizeof(max_cap), &max_cap) >= 0 &&
> +	    max_cap > 0 && prox_value_in_range(&max_info, max_cap))
> +		high_bound = min(high_bound, max_cap);
> +
> +	if (st->threshold_low.logical_minimum >= 0 &&
> +	    (u32)st->threshold_low.logical_maximum > 0)
> +		high_bound = (s32)min_t(u32, (u32)high_bound,
> +					(u32)st->threshold_low.logical_maximum);
> +	else if (st->threshold_low.logical_maximum > 0)
> +		high_bound = min(high_bound, st->threshold_low.logical_maximum);
> +
> +	low_bound = min(low_bound, high_bound);
> +
> +	target_val = clamp(default_val, low_bound, high_bound);
> +
> +	ret = sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(target_val), &target_val);
> +	if (ret < 0) {
> +		if (in_active_power)
> +			st->threshold_configured = true;
> +		return;
> +	}
> +
> +	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(readback), &readback);
> +	if (ret >= 0 && readback > 0 &&
> +	    prox_value_in_range(&st->threshold_low, readback)) {
> +		st->threshold_configured = true;
> +		dev_dbg(&st->common_attributes.pdev->dev,
> +			"Initialized HPD presence threshold low to %d\n",
> +			readback);
> +	} else if (in_active_power) {
> +		st->threshold_configured = true;
> +	}
> +}
