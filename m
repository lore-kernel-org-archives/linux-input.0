Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187691;
	b=s+kz0fDip2wm8sitrQqABrJ2nkrzBRn+YUcmVYvkshJVcM5vYNE9Ojmqe4GV4TipOqjz
	 K4gQHcjkxFyzFNG6DbvDQMyEWjI/s+hXgmRWqC0uppH/vQ+qpwtGQ+FwwRsJbA0290ocs
	 VLVrhEW+ULAeNUqW4zG345JRrqyVJP//y3dKSQFzDHSpZmThZnqJSKYBq/f0zDnRRQa0p
	 qvVHp8MW0z7ad/7+sVj+qzSOXOQsLbwh/RZgagGXslqteBUG0uiXRsXlO0w4pl1HYYKof
	 ZVbt4Brj3iwIjZbmsziTvFGrI0rXbhbKZhGh6Po+u3wbYJ7/DF1GL6V7gRjNgdR0qaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187691;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JlWnBl3irUJhyJ+cR2u7c9lm5nhFUUR7Bqf7xsxXmLA=;
	b=2fgvXd47p5IEYT9CZOaHRwrgAUZK6RmtLPaHzM+p6q2PKjtk1I+Vs9c50jw+Bfc0tjPA
	 p0ZDhMn+YbsKl7NFg740rupwn9bbNOpOX3Yrv1qa1bUWyRGgX1i4zVOE/gizQcRR+OFMP
	 fuiK55oXyedcrJg6TdOJF9T+l/T0PY+uXFncmvBCCO3NDLyeye9UC2tI3GZc41dgOgy7L
	 XJiMC2N5cndxHYfYP7aWxFjws5ySRvyNs8MRs1J/O7v81O8xzdQzN87I3Hwi0Fd/p66ph
	 jzcz2Pt9UcDf9JFV2pGpgc5xaPCiz1uiLyYvjUY6UE7gLxUjayR15yeCNmL0DoLmawg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRJSD+HI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95C3A606A31D;
	Sun, 13 Dec 2026 18:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRJSD+HI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F2D1F00936;
	Sun, 13 Dec 2026 18:48:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797187691;
	bh=JlWnBl3irUJhyJ+cR2u7c9lm5nhFUUR7Bqf7xsxXmLA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PRJSD+HIwsIdFZBWWdcfcjBO7ykOqZWjEcUrR3ezL6ogL3GMOdtAlo0DRp2Ak8E3x
	 fpHjzW0YCdfmHc1hGDpTmuAdbboRaivH4pHdfrDdkJvEYszUroSVU4tNEY8zr4qjrN
	 cufoEaFg/WVvjQCDwS36IHQcx/NXzOCx+F73cTifO2ny+Sfgk2wpojgiFFkL7E/Nj8
	 /QUhiHI6FNMJVBYeAar9q6zy2v+uQuNPCZ9VV9h8aNXSGl6jnvHf+BaWEMQU+fHhYl
	 +ksnNyX0a3WmJgHALvOvrkpspUhCQUknCEFFOJYjX2zMaaNFuuSut2ElVgFPtVx9eU
	 /zy6s43KbWfdA==
Date: Sun, 13 Dec 2026 18:48:06 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/4] iio: light: hid-sensor-prox: Validate logical
 bounds and handle signedness
Message-ID: <20261213184806.39863534@jic23-hlaptop>
In-Reply-To: <20261210184910.14167-4-ardox@axos-project.com>
References: <20261210184910.14167-1-ardox@axos-project.com>
	<20261210184910.14167-4-ardox@axos-project.com>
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

On Thu, 10 Dec 2026 19:49:09 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> Proximity and human presence sensors can report out-of-range NullState
> sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> is uninitialized, and may declare either signed or unsigned logical
> ranges.
Makes me curious as to what they return if the sensor has full range of
the storage. E.g 8 bit or 16 bit?  Do they just not return the maximum
value except under this condition?

> 
> Validate raw readings against [logical_minimum..logical_maximum] in both
> prox_read_raw() and prox_capture_sample(), reporting 0 to IIO read_raw
> and buffered samples when an out-of-range NullState sentinel is
> encountered. Respect attribute signedness and alignment using
> get_unaligned_le*(), set the IIO scan_type format accordingly, and add
> HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses.

What does 0 mean if it isn't an out of range thing?  I assume
zero distance, so touching the sensor?  Superficially seems like
lack of reading maybe wants to represented as a max value (within
the expected range) in the buffer.

IIO generally doesn't carry status meta data because it would require
significantly more storage. As such we don't have a great answer for
corners like this.

We could define a convention for read_raw though of returning
-ERANGE to indicate out of range values. That would need documentation
and might trip up existing user space.

> 
> Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
> ---
>  drivers/iio/light/hid-sensor-prox.c | 63 +++++++++++++++++++++--------
>  1 file changed, 47 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
> index 63fd3eff1..5b7af46f5 100644
> --- a/drivers/iio/light/hid-sensor-prox.c
> +++ b/drivers/iio/light/hid-sensor-prox.c
> @@ -9,6 +9,7 @@
>  #include <linux/module.h>
>  #include <linux/slab.h>
>  #include <linux/hid-sensor-hub.h>
> +#include <linux/unaligned.h>
>  #include <linux/iio/iio.h>
>  #include <linux/iio/buffer.h>
>  #include "../common/hid-sensors/hid-sensor-trigger.h"
> @@ -44,6 +45,7 @@ struct prox_state {
>  static const u32 prox_sensitivity_addresses[] = {
>  	HID_USAGE_SENSOR_HUMAN_PRESENCE,
>  	HID_USAGE_SENSOR_DATA_PRESENCE,
> +	HID_USAGE_SENSOR_HUMAN_PROXIMITY,
>  };
>  
>  #define PROX_CHANNEL(_is_proximity, _channel) \
> @@ -67,6 +69,17 @@ static const struct iio_chan_spec prox_channels[] = {
>  	PROX_CHANNEL(false, 0),
>  };
>  
> +static bool prox_value_in_range(const struct hid_sensor_hub_attribute_info *attr,
> +				s32 raw_val)
> +{
> +	if (attr->logical_minimum < 0)
> +		return raw_val >= attr->logical_minimum &&
> +		       raw_val <= attr->logical_maximum;
> +
> +	return (u32)raw_val >= (u32)attr->logical_minimum &&
> +	       (u32)raw_val <= (u32)attr->logical_maximum;
> +}
> +
>  /* Channel read_raw handler */
>  static int prox_read_raw(struct iio_dev *indio_dev,
>  			 struct iio_chan_spec const *chan,
> @@ -77,6 +90,7 @@ static int prox_read_raw(struct iio_dev *indio_dev,
>  	int report_id;
>  	u32 address;
>  	int ret_type;
> +	s32 raw_val;
>  	s32 min;
>  
>  	*val = 0;
> @@ -91,14 +105,17 @@ static int prox_read_raw(struct iio_dev *indio_dev,
>  		hsdev = prox_state->common_attributes.hsdev;
>  		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
>  		hid_sensor_power_state(&prox_state->common_attributes, true);
> -		*val = sensor_hub_input_attr_get_raw_value(hsdev,
> -							   hsdev->usage,
> -							   address,
> -							   report_id,
> -							   SENSOR_HUB_SYNC,
> -							   min < 0);
> -		if (prox_state->channel2usage[chan->scan_index] ==
> -		    HID_USAGE_SENSOR_HUMAN_ATTENTION)
> +		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
> +							      hsdev->usage,
> +							      address,
> +							      report_id,
> +							      SENSOR_HUB_SYNC,
> +							      min < 0);
> +		if (!prox_value_in_range(&prox_state->prox_attr[chan->scan_index],
> +					 raw_val))
> +			raw_val = 0;
> +		*val = raw_val;
> +		if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
>  			*val *= 100;
>  		hid_sensor_power_state(&prox_state->common_attributes, false);
>  		ret_type = IIO_VAL_INT;
> @@ -184,7 +201,9 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
>  {
>  	struct iio_dev *indio_dev = platform_get_drvdata(priv);
>  	struct prox_state *prox_state = iio_priv(indio_dev);
> +	const struct hid_sensor_hub_attribute_info *attr;
>  	int multiplier = 1;
> +	s32 raw_val;
>  	int chan;
>  
>  	for (chan = 0; chan < prox_state->num_channels; chan++)
> @@ -196,19 +215,29 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
>  	if (usage_id == HID_USAGE_SENSOR_HUMAN_ATTENTION)
>  		multiplier = 100;
>  
> +	attr = &prox_state->prox_attr[chan];
>  	switch (raw_len) {
>  	case 1:
> -		prox_state->human_presence[chan] = *(u8 *)raw_data * multiplier;
> -		return 0;
> +		raw_val = attr->logical_minimum < 0 ?
> +			  *(s8 *)raw_data : *(u8 *)raw_data;
> +		break;
>  	case 2:
> -		prox_state->human_presence[chan] = *(u16 *)raw_data * multiplier;
> -		return 0;
> +		raw_val = attr->logical_minimum < 0 ?
> +			  (s16)get_unaligned_le16(raw_data) :
> +			  (u16)get_unaligned_le16(raw_data);
> +		break;
>  	case 4:
> -		prox_state->human_presence[chan] = *(u32 *)raw_data * multiplier;
> -		return 0;
> +		raw_val = (s32)get_unaligned_le32(raw_data);
> +		break;
> +	default:
> +		return -EINVAL;
>  	}
>  
> -	return -EINVAL;
> +	if (!prox_value_in_range(attr, raw_val))
> +		raw_val = 0;
> +
> +	prox_state->human_presence[chan] = raw_val * multiplier;
> +	return 0;
>  }
>  
>  /* Parse report which is specific to an usage id*/
> @@ -236,7 +265,9 @@ static int prox_parse_report(struct platform_device *pdev,
>  		channels[index] = prox_channels[i];
>  		channels[index].scan_index = index;
>  		channels[index].scan_type = (struct iio_scan_type) {
> -			.format = 's',
> +			.format = st->prox_attr[index].logical_minimum < 0 ?
> +				  IIO_SCAN_FORMAT_SIGNED_INT :
> +				  IIO_SCAN_FORMAT_UNSIGNED_INT,
>  			.realbits = BYTES_TO_BITS(st->prox_attr[index].size),
>  			.storagebits = BITS_PER_TYPE(u32),
>  		};

