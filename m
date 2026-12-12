Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040163;
	b=YRXQ8eyw7vrc5I7H96SJiNNRr4+7mSq9WAXpn2OaRderklI+8qrZnKfmwTcvt3lkHJwI
	 B8qK4V4HliJRuehYwErmiJWMJBymUO+BLQxAeXfrKF1RP4ztF+NSYawgnhyu+lfFk6bhL
	 awSqyxara1M87tifG7tii90qcDv7ep5z0X6wp14Dl7d2w7sJe7ceeLI3CwDgR9vNHWeoY
	 /sGOtA8QcWvfvQUEIp58a1nvb1E8Uz4oi8sGJBkj+osPKsmdUIpPMBD9yBR4at3pMBGlQ
	 E6ZTkKpTogzsSb41tQpoaG3SRXg/HZONF8/Kr6M+gsk1MhjJHby5gahde38X/o/sdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040163;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hHFeQ0dUkQnOc3v8W6u9r8LWK6swRmKFwbe8m5THnbo=;
	b=VkWpIz25gCVKZ1MyZEMFXFmxtJHS13A/lI7mC39/LjkUEscMwXdnTRF8msbRt5s+PyQw
	 ht+e8R4/JBRfnWCWy3dj/hh5n/5jQk1PX2vFAcbHFlBZ+/Vt0JDrG+zwLeXrEucevk3Yd
	 STJ84sUgRlfVygkvYOIaOqyVnLDTRMFGN/yUNbCqm2LS1o03rE5Wl+8e7wGi7eiEd1i+G
	 1Pa7BM+T6w0HoiMwoRI7ZGd/XcVxS5GoBgc9mxaItrpwm3VYrJeEW6vamjLBCDooZ0w55
	 0G7xvWCsVh2/7X+72JfvtfRJdqsEJpe5jB6J0xNWP8uToMWiYj0V4g9Wb8VVxsFoQrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRTsecKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABE8606A31A;
	Sat, 12 Dec 2026 01:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRTsecKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB7D01F00936;
	Sat, 12 Dec 2026 01:49:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040162;
	bh=hHFeQ0dUkQnOc3v8W6u9r8LWK6swRmKFwbe8m5THnbo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IRTsecKcAhTMFlr7puHVhH+QKjbYM+By/EWZ0txPWBJy6fPpiK82qqbKDkm8fOgVU
	 P7AQIAZ3KTwr6/t9ApVTeZ05aCZ06QdAadhI3wIN7aVjzipFTb4TQAwC8C5lkW7mVb
	 9dEUULY7O/P8/aoxAZoafCd0iKqRqKSc5GnEfZ65vaq+zVSL9drO/Bdzj5hICP/x0x
	 jDCo7+ma7+ZwZnHoLncZ169s4GuGKz36Oh/g5BYcWn6YfNvp2wvUbdfjQjCWfvSepw
	 OW6G4zP6gn8cNOLx+8bTwlnhqXlNVtQBbVGoGw98Z+nShJLK0bTIirQiD9/AwKUJNW
	 IVkdZjsYe0yRA==
Date: Sat, 12 Dec 2026 01:49:19 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Srinivas Pandruvada
 <srinivas.pandruvada@linux.intel.com>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Sanjay Chitroda <sanjayembeddedse@gmail.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 11/12] iio: gyro: hid-sensor-gyro-3d: Validate raw_len
 before reading samples
Message-ID: <20261212014919.5ebeb6d0@jic23-hlaptop>
In-Reply-To: <20261211153035.4095032-12-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-12-lee@kernel.org>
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

On Fri, 11 Dec 2026 15:29:25 +0000
Lee Jones <lee@kernel.org> wrote:

> gyro_3d_capture_sample() unconditionally dereferences raw_data as u32
> or s64 without checking raw_len, causing out-of-bounds reads on short
> HID reports.
> 
> Handle 1-, 2-, and >= 4-byte angular velocity fields (returning -EINVAL
> on unsupported lengths), and require raw_len >= sizeof(s64) for timestamps.
> 
> Fixes: c5bdbef704ba ("iio: hid-sensors: Added Gyroscope 3D")
> Closes: https://sashiko.dev/#/bug/linux-ef1197d9-893b-4f37-b000-9abb089ea4fd
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/iio/gyro/hid-sensor-gyro-3d.c | 29 ++++++++++++++++++++++-----
>  1 file changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/iio/gyro/hid-sensor-gyro-3d.c b/drivers/iio/gyro/hid-sensor-gyro-3d.c
> index 6c1437578221..b6a77150a020 100644
> --- a/drivers/iio/gyro/hid-sensor-gyro-3d.c
> +++ b/drivers/iio/gyro/hid-sensor-gyro-3d.c
> @@ -8,6 +8,7 @@
>  #include <linux/platform_device.h>
>  #include <linux/module.h>
>  #include <linux/slab.h>
> +#include <linux/unaligned.h>
>  #include <linux/hid-sensor-hub.h>
>  #include <linux/iio/iio.h>
>  #include <linux/iio/buffer.h>
> @@ -206,18 +207,36 @@ static int gyro_3d_capture_sample(struct hid_sensor_hub_device *hsdev,
>  	switch (usage_id) {
>  	case HID_USAGE_SENSOR_ANGL_VELOCITY_X_AXIS:
>  	case HID_USAGE_SENSOR_ANGL_VELOCITY_Y_AXIS:
> -	case HID_USAGE_SENSOR_ANGL_VELOCITY_Z_AXIS:
> +	case HID_USAGE_SENSOR_ANGL_VELOCITY_Z_AXIS: {
> +		u32 sample_data;
> +
> +		switch (raw_len) {
> +		case 1:
> +			sample_data = *(u8 *)raw_data;
> +			break;
> +		case 2:
> +			sample_data = get_unaligned_le16(raw_data);
> +			break;
> +		default:
Similar to patch 12 comment. 
		case 4:

		default:
			return -EIVNAL;
seems more consistent to me.

> +			if (raw_len < sizeof(u32))
> +				return -EINVAL;
> +			sample_data = get_unaligned_le32(raw_data);
> +			break;
> +		}
>  		offset = usage_id - HID_USAGE_SENSOR_ANGL_VELOCITY_X_AXIS;
>  		gyro_state->scan.gyro_val[CHANNEL_SCAN_INDEX_X + offset] =
> -				*(u32 *)raw_data;
> +			sample_data;
>  		ret = 0;
> -	break;
> +		break;
> +	}
>  	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
> +		if (raw_len < sizeof(s64))
> +			return -EINVAL;
>  		gyro_state->timestamp =
>  			hid_sensor_convert_timestamp(&gyro_state->common_attributes,
> -						     *(s64 *)raw_data);
> +						     get_unaligned_le64(raw_data));
>  		ret = 0;
> -	break;
> +		break;
>  	default:
>  		break;
>  	}

