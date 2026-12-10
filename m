Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872486;
	b=oIwbdMsXMkIodbzx5X0mBJ+yPzsqXksEdAFF0m14mojPiNfSDHHaKNduXF5yI2DOOKsh
	 b3nYYprb2hqvGm1E7KsEvpg6Tw5JEt9v6e7BDq81N0NKkizhWSScelp/XniDtkGTodjVi
	 PPcXls01QKBV9s/MN2E1CMaMndammgESk4KIhIt3nZpqr9w1wZHuPvg/KKhd+LehpIVWH
	 fqv/CUu5gmata46d6+m4XwhctX3G4CHIAcUZ9A1JJKrVO4FtcVTsbO2aWskk0TdWc4o/z
	 +Cx8bGlkVZM9v2ayPGWhqszeDkLo7jKzoPcpuiXsFKLHFbU7p2cbLfzSvKpEUfZ9TEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872486;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mDGhcky1cPvB/axNJ6CuLB1QRl5bC6A4HqF/RNT19BA=;
	b=aHSdcIzfO8qFnVjF7vFarMDgsID+GnM/yAZv8lGWEwkK+lE5ieAO5xshFSp98G0NiUMy
	 GBqtmvHfNV3qH1iDmdVf1ByTt7IlrYo3JqNlOUt5/dtlQw3zjSyge3llj/5+TdhaubGxQ
	 hGZCx1gG6iPS8wwf6wbGeyANyZOErozgxKfVHjWmLv4ocvYOacB8if6FXWtIlFIfuQuZn
	 ffN/s766WFAx2v/OwV57Ws+NC+dMaEEKc0aTCW/9xm7Rv82p01BVoFESWRGyDFeSAXNW+
	 XoCbAJ2xi0jCvtM/g93DdLLu2j6vsZ3lOKF2rrTMcv4U7srJT14TspI+bJNwqyx4Qkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeZOwN9q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D72606A31A;
	Thu, 10 Dec 2026 03:14:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eeZOwN9q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D6591F00A04;
	Thu, 10 Dec 2026 03:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872486;
	bh=mDGhcky1cPvB/axNJ6CuLB1QRl5bC6A4HqF/RNT19BA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eeZOwN9qCB9Kcfc2lkJR1nuqSjBILH/+kJoyWW3grKfYGv28Knx+Zc40eww35rFpB
	 S3ks9UqE25Aw4bULTf2QMtdhFz+cEUyIdwPFCnq2BR/ZZOCbbfI/Etp+Jh/LD+1LNH
	 BSSHY2CEzFKsYZB39lVSTWrtjfHyG7P0UEqkm+hEarCHNYnzfRvN0Bq/466fjiDOq1
	 jWHvH5G8K78yGAV3H0w6iAh7EwS63wAI0xcCcdgm5AgrvKCCfkIDGgTL082aEGCLL7
	 EO0R6/lYxOqxhac9Rf8BXGSsoqLtfTfntJiVuk4U+4MRvzCuh1FRSUrWqtZpCktWrE
	 Zzo6EbffqgORw==
Date: Thu, 10 Dec 2026 03:14:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: LeVraiArdox <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] iio: light: hid-sensor-prox: Initialize default low
 presence threshold
Message-ID: <20261210031440.4bf08d0d@jic23-hlaptop>
In-Reply-To: <20261209185634.144123-6-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
	<20261209185634.144123-6-ardox@axos-project.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Wed,  9 Dec 2026 19:56:34 +0100
LeVraiArdox <ardox@axos-project.com> wrote:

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
> Signed-off-by: LeVraiArdox <ardox@axos-project.com>
A few comments inline. 


> ---
>  drivers/iio/light/hid-sensor-prox.c | 209 +++++++++++++++++++++++++++-
>  1 file changed, 207 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
> index 5b7af46f5..67a5cf8e4 100644
> --- a/drivers/iio/light/hid-sensor-prox.c
> +++ b/drivers/iio/light/hid-sensor-prox.c
> @@ -5,8 +5,12 @@
>   */
>  #include <linux/bitops.h>
>  #include <linux/device.h>
> -#include <linux/platform_device.h>
> +#include <linux/math.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm.h>
>  #include <linux/slab.h>
>  #include <linux/hid-sensor-hub.h>
>  #include <linux/unaligned.h>
> @@ -14,6 +18,14 @@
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
> @@ -40,6 +52,9 @@ struct prox_state {
>  	int scale_precision[MAX_CHANNELS];
>  	unsigned long scan_mask[2]; /* One entry plus one terminator. */
>  	int num_channels;
> +	struct mutex threshold_lock; /* Protects threshold_configured */
> +	struct hid_sensor_hub_attribute_info threshold_low;
> +	bool threshold_configured;
>  };
>  
>  static const u32 prox_sensitivity_addresses[] = {
> @@ -80,6 +95,137 @@ static bool prox_value_in_range(const struct hid_sensor_hub_attribute_info *attr
>  	       (u32)raw_val <= (u32)attr->logical_maximum;
>  }
>  
> +/*
> + * Convert a distance in millimeters to the raw unit of a HID threshold
> + * attribute. Per HID Sensor Usages (and hid-sensor-attributes.c), when
> + * Unit is unspecified (0) the base unit for proximity distance is meters;
> + * if an explicit HID SI Linear length unit is given (0x11), the base unit
> + * is centimeters (10^-2 m). Fall back to raw millimeters if the resulting
> + * exponent is outside standard sub-meter resolutions (10^-4 m .. 10^-1 m).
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
> +	case -2: /* 1 cm */
> +		return max(1, DIV_ROUND_CLOSEST(mm, 10));
> +	case -1: /* 1 dm */

I'd express them all in mm. dm is obscure!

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
> +	mutex_lock(&st->threshold_lock);
Not much (or a at all?) used in here, but maybe a good place for
	guard(mutex)(&st->threshold_lock);

Just to be able to return directly on errors rather than gotos just
to unlock.

> +	if (st->threshold_configured)
> +		goto out_unlock;
> +
> +	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(cur_val), &cur_val);
> +	if (ret < 0)
> +		goto out_unlock;
> +
> +	if (cur_val > 0 && prox_value_in_range(&st->threshold_low, cur_val)) {
> +		st->threshold_configured = true;
> +		goto out_unlock;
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
> +	if (low_bound > high_bound)
> +		low_bound = high_bound;

	low_bound = min(low_bound, high_bound); perhaps.

> +
> +	target_val = clamp(default_val, low_bound, high_bound);
> +
> +	ret = sensor_hub_set_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(target_val), &target_val);
> +	if (ret < 0) {
> +		if (in_active_power)
> +			st->threshold_configured = true;
> +		goto out_unlock;
> +	}
> +
> +	ret = sensor_hub_get_feature(hsdev, st->threshold_low.report_id,
> +				     st->threshold_low.index,
> +				     sizeof(readback), &readback);
> +	if (ret >= 0 && readback > 0 &&
> +	    prox_value_in_range(&st->threshold_low, readback)) {
> +		st->threshold_configured = true;
> +		dev_info(&st->common_attributes.pdev->dev,
> +			 "Initialized HPD presence threshold low to %d\n",
> +			 readback);

That is rather noisy for something we expect to happen. Maybe dev_dbg
is more appropriate.

> +	} else if (in_active_power) {
> +		st->threshold_configured = true;
> +	}
> +
> +out_unlock:
> +	mutex_unlock(&st->threshold_lock);
> +}
> +
>  /* Channel read_raw handler */
>  static int prox_read_raw(struct iio_dev *indio_dev,
>  			 struct iio_chan_spec const *chan,
> @@ -105,6 +251,8 @@ static int prox_read_raw(struct iio_dev *indio_dev,
>  		hsdev = prox_state->common_attributes.hsdev;
>  		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
>  		hid_sensor_power_state(&prox_state->common_attributes, true);
> +		if (!prox_state->threshold_configured)
> +			prox_ensure_presence_threshold(prox_state, true);
>  		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
>  							      hsdev->usage,
>  							      address,
> @@ -303,6 +451,7 @@ static int hid_prox_probe(struct platform_device *pdev)
>  	platform_set_drvdata(pdev, indio_dev);
>  
>  	prox_state = iio_priv(indio_dev);
> +	mutex_init(&prox_state->threshold_lock);
	ret = devm_mutex_init(&pdev->dev, &prox_state->threshold_lock);
	if (ret)
		return ret;

Assuming that's the appropriate lifetime (looks like it)
Small advantage for debugging locks, but also cheap to do so why not?

>  	prox_state->common_attributes.hsdev = hsdev;
>  	prox_state->common_attributes.pdev = pdev;
>  
> @@ -321,6 +470,13 @@ static int hid_prox_probe(struct platform_device *pdev)
>  		return ret;
>  	}
>  
> +	sensor_hub_input_get_attribute_info(hsdev, HID_FEATURE_REPORT,
> +					    hsdev->usage,
> +					    HID_USAGE_SENSOR_HUMAN_PRESENCE |
> +						HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW,
> +					    &prox_state->threshold_low);
> +	prox_ensure_presence_threshold(prox_state, false);
> +
>  	indio_dev->num_channels = prox_state->num_channels;
>  	indio_dev->channels = prox_state->channels;
>  	indio_dev->available_scan_masks = prox_state->scan_mask;
> @@ -374,6 +530,55 @@ static void hid_prox_remove(struct platform_device *pdev)
>  	hid_sensor_remove_trigger(indio_dev, &prox_state->common_attributes);
>  }
>  
> +static int __maybe_unused hid_prox_suspend(struct device *dev)
> +{
> +	return hid_sensor_pm_ops.suspend ? hid_sensor_pm_ops.suspend(dev) : 0;
Same as case commented on below.
> +}
> +
> +static int __maybe_unused hid_prox_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct prox_state *prox_state = iio_priv(indio_dev);
> +	int ret = 0;
> +
> +	mutex_lock(&prox_state->threshold_lock);
> +	prox_state->threshold_configured = false;
> +	mutex_unlock(&prox_state->threshold_lock);
> +
> +	if (hid_sensor_pm_ops.resume)
> +		ret = hid_sensor_pm_ops.resume(dev);
> +	if (!ret)
> +		prox_ensure_presence_threshold(prox_state, false);
> +

Similar restructure to below to return early if no callback.

> +	return ret;
> +}
> +
> +static int __maybe_unused hid_prox_runtime_suspend(struct device *dev)
> +{
> +	return hid_sensor_pm_ops.runtime_suspend ?
> +	       hid_sensor_pm_ops.runtime_suspend(dev) : 0;
I'd go with similar pattern to below rather than ternary.
A little longer, but easier to read.

> +}
> +
> +static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
> +{
> +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> +	struct prox_state *prox_state = iio_priv(indio_dev);
> +	int ret = 0;

	if (!hid_sensor_pm_ops.runtime_resume)
		return 0;

	ret = hid_sensor_pm_ops.runtime_resume(dev);
	if (ret)
		return ret;

	prox_ensure_presence_threshold(prox_state, true);

	return 0;
 
> +
> +	if (hid_sensor_pm_ops.runtime_resume)
> +		ret = hid_sensor_pm_ops.runtime_resume(dev);
> +	if (!ret)
> +		prox_ensure_presence_threshold(prox_state, true);
> +
> +	return ret;
> +}

