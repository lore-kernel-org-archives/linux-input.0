Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724413;
	b=QGEqu4Hr3TyHjJUbiCp+Q5c93oZFOs76BSpvLoSTxjWrbFrC1Q9W6JMLA7IWVbp4UCm/
	 ETXb8OIfvniKoN/fyrk9AA/pDJ4C6Mppt4ageENvIn0wJ68QPyfkT0Niag1kzC/7KZeK/
	 nsssKjz0fhXgR/qYQXfjFOjTI2aDOp4zV0CBxtOCjhyDzznvDPjqiWFqW65Zuna1X7NuR
	 Ggl3q73g3Ypsij9t6PbEAps4NyZfkk8W7VjAvKCIrN7bUpp+OzxYSMISGMKvCg2bjYZsy
	 TbmIBooecont+pZqvFbx4iM4KRpNI2ujMN4Kw5YujDvaRymP/dF4WXBubng6pByZHBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724413;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5iZwrK05TOOf7vvJJNZVq27vbGG/uHPtNMLkmNNfY6g=;
	b=4LVe9FwNizi7zzBMAA2Hu6iUSk/NgK4M1FpyO/Odx05/x9zfi6iHUA51HOUafQZt4Fwa
	 M/pJSyfZxMiGwQTRXlVpfiP1nbOz4i7v8UwOlTzEyv8D1gWQw1e5itSRFNcfTG9WDP6HS
	 OhNqvNhsHww0BOe4/vKc/bNuN0WGWVh5pvSd6kW3vzflH2uc4CnyNfvHBnBJe+/vbXyU5
	 G1hJ8gSl4ZhBEFAYUVsjPsnH9RHjAYcPle8qC3Ubmz5KzuAP0Pt0PUBY1cdFCyix2mThq
	 Fop9ewAX+3SPySR0Y503Qip1AYOxdnZaGJLSFZy7SFtwypFJRLF6Ev/SJ41f1lgRPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jriCpUy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFCA606A31F;
	Thu, 31 Dec 2026 13:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jriCpUy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5371F000DA;
	Thu, 31 Dec 2026 13:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798724412;
	bh=5iZwrK05TOOf7vvJJNZVq27vbGG/uHPtNMLkmNNfY6g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jriCpUy5pWKE2SIggzW1EoXHYrEV1Gurfy0ZJ5lGEKU3X3VwBwd2qzQzr/Adc2Voo
	 hefhu3mkdqi0wmAfjCsInf5LWiGPbSl3N7Pxh2ncf4VFn0bFgxE0LVnMFVfjXQnD+4
	 eZnouP3fbRuh+1JedcDqqmPcGqpM3NivLfRDcTQhBA0yCypFfVOP1BMS870BOxS6Ai
	 UDqX0PKEAWyK4Qe/SBTrQQtVIFHKH8TRN5EIqkAugG6nRGZVBQKXTNU2AvzbeP/9Lr
	 sogO2NpPF5uiz63dUGvkoQ3RoDVRQZ10d54LKdkNxqxJW3W3b7mfg9QIK+aokqeuhf
	 aEsxiDxH9yEsA==
Date: Thu, 31 Dec 2026 13:40:03 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 3/4] iio: light: hid-sensor-prox: Validate logical
 bounds and handle signedness
Message-ID: <20261231134003.125853bb@jic23-hlaptop>
In-Reply-To: <20261230133840.35156-4-ardox@axos-project.com>
References: <20261230133840.35156-1-ardox@axos-project.com>
	<20261230133840.35156-4-ardox@axos-project.com>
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

On Wed, 30 Dec 2026 14:38:39 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> Proximity and human presence sensors can report out-of-range NullState
> sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> is uninitialized, and may declare either signed or unsigned logical
> ranges.
> 
> Validate raw readings against [logical_minimum..logical_maximum] in both
> prox_read_raw() and prox_capture_sample(), clamping NullState sentinels
> to logical_maximum for HID_USAGE_SENSOR_HUMAN_PROXIMITY and 0 for
> HID_USAGE_SENSOR_HUMAN_PRESENCE and HID_USAGE_SENSOR_HUMAN_ATTENTION in
> IIO read_raw and buffered samples. Respect attribute signedness and
> alignment using get_unaligned_le*(), set the IIO scan_type format
> accordingly, and add HID_USAGE_SENSOR_HUMAN_PROXIMITY to
> prox_sensitivity_addresses.

This is the bit where discussion is ongoing on v2.  Enthusiasm is good
but for something complex like this go a little slower so we can keep up!

Short version is we need a proper way to describe this null state sentinels.

Jonathan


> 
> Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
> ---
>  drivers/iio/light/hid-sensor-prox.c | 75 ++++++++++++++++++++++-------
>  1 file changed, 58 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
> index 63fd3eff1..2a756cff4 100644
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
> @@ -67,6 +69,26 @@ static const struct iio_chan_spec prox_channels[] = {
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
> +static s32 prox_null_value(const struct hid_sensor_hub_attribute_info *attr,
> +			   u32 usage_id)
> +{
> +	if (usage_id == HID_USAGE_SENSOR_HUMAN_PROXIMITY)
> +		return attr->logical_maximum;
> +
> +	return 0;
> +}
> +
>  /* Channel read_raw handler */
>  static int prox_read_raw(struct iio_dev *indio_dev,
>  			 struct iio_chan_spec const *chan,
> @@ -74,9 +96,11 @@ static int prox_read_raw(struct iio_dev *indio_dev,
>  {
>  	struct prox_state *prox_state = iio_priv(indio_dev);
>  	struct hid_sensor_hub_device *hsdev;
> +	const struct hid_sensor_hub_attribute_info *attr;
>  	int report_id;
>  	u32 address;
>  	int ret_type;
> +	s32 raw_val;
>  	s32 min;
>  
>  	*val = 0;
> @@ -89,16 +113,19 @@ static int prox_read_raw(struct iio_dev *indio_dev,
>  		address = prox_state->channel2usage[chan->scan_index];
>  		report_id = prox_state->prox_attr[chan->scan_index].report_id;
>  		hsdev = prox_state->common_attributes.hsdev;
> -		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
> +		attr = &prox_state->prox_attr[chan->scan_index];
> +		min = attr->logical_minimum;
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
> +		if (!prox_value_in_range(attr, raw_val))
> +			raw_val = prox_null_value(attr, address);
> +		*val = raw_val;
> +		if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
>  			*val *= 100;
>  		hid_sensor_power_state(&prox_state->common_attributes, false);
>  		ret_type = IIO_VAL_INT;
> @@ -184,7 +211,9 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
>  {
>  	struct iio_dev *indio_dev = platform_get_drvdata(priv);
>  	struct prox_state *prox_state = iio_priv(indio_dev);
> +	const struct hid_sensor_hub_attribute_info *attr;
>  	int multiplier = 1;
> +	s32 raw_val;
>  	int chan;
>  
>  	for (chan = 0; chan < prox_state->num_channels; chan++)
> @@ -196,19 +225,29 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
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
> +		raw_val = prox_null_value(attr, usage_id);
> +
> +	prox_state->human_presence[chan] = raw_val * multiplier;
> +	return 0;
>  }
>  
>  /* Parse report which is specific to an usage id*/
> @@ -236,7 +275,9 @@ static int prox_parse_report(struct platform_device *pdev,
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

