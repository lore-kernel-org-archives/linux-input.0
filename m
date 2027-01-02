Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901914;
	b=qkYwNDgeexIE2ezl1NrZ5ySRzFAPes08pn5/dk+H95ZTSxMppGBi9FECAL2D2l5JEKxx
	 7a5BqE4bwQi9XXRbddW2wx1T477kafWtj0kYQqyVBWbNuQTgVtcNGJa05rMggHvOVD6Zw
	 ftyl+MCmMSexejCOXp0DJQoKku7RCm2DV6R0g8XvcXHGDjoo+hO/Y0ya5USTpLepEFM4j
	 3KB6LEffHvZFIHm7ViQc5BgJA+5EWDjxIEPfQYwdWfoOuYzNP1EXZmM1P7+tEnZvki2EA
	 Fqkq8FJmzGPuuhzZAu4l1r/ADWZLZIWRbLPXD9X8kx+V795PB3o0Dz/KNUePywcFTaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901914;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4S29bHjIayicUuEPfUERiZkvnHkFPEX5x144biLJets=;
	b=IA0NmMXdRwB1KiQJiE74lIW/282FTekI1LAwYnLMaUPIHDkX/HguHHy1NEj4n/7AKspw
	 B3vK2gwbwFQwwOGMxC3iRB7OCa8zmbeo/LTb/DmtEAB6sHtjMjnwCjMTCdFWgAjsrUl+x
	 YIyqb0eM4vn6sE+08Y3KH/laINWAkKthPVKIaILUg7By/ILWtmzIuiB7mvYfyxfEtgAW3
	 5wehYvRlOsVdiv0G95xr4Yu8vYs3H85ETCIF+7K50ofE6jp5vKowqBgtnnuF/i6O6VkCN
	 2OwoLV9wAQ5haTtFl2KsQpXMRICup/gjpRaZaxuiBY1KrrQi0RlrV6MLPyqLt2WANCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCKzxilz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01564606A31F;
	Sat,  2 Jan 2027 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCKzxilz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 977111F000CA;
	Sat,  2 Jan 2027 14:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901913;
	bh=4S29bHjIayicUuEPfUERiZkvnHkFPEX5x144biLJets=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oCKzxilzVtD7wmRu2DiUWfoza9z0KUsjNwJ7T3w2/6uRWZK/GFja7sLCCm0gabquC
	 sBvpPBlsolOUuPJXp4OwK5qlspKkWgBBxi08ceedyMH9uK2dgEA3tKQhHoBLixguR/
	 N3o9u8PMSRcXYsz2oqBtqHy/DtU10AMZiq8kcFGL5CifWQuzCf5cDvtACsSvJ0ofDU
	 Y0V0t6FmzfZmRtdE1fbVcV+WeTmLEdKplWtzr48zmaDlSmyrtNvLgWt1pusHE4IQhi
	 NRgSSkwttgwNHVzO+h9Y3w1qV0l0I8wXmGfwnXl2I1cHefwMIRJkDzj4SlTOPimQbU
	 4OHx8+43yoQTw==
Date: Sat, 2 Jan 2027 14:58:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/5] iio: light: hid-sensor-prox: Handle signedness,
 alignment, and expose NullState nodataval
Message-ID: <20270102145825.73f4061f@jic23-hlaptop>
In-Reply-To: <20270101141939.61434-5-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
	<20270101141939.61434-5-ardox@axos-project.com>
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

On Fri,  1 Jan 2027 15:19:38 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> Proximity and human presence sensors can report out-of-range NullState
> sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
> is uninitialized, and may declare either signed or unsigned logical
> ranges.
> 
> Instead of clamping out-of-range NullState readings to 0 or
> logical_maximum, normalize them to a deterministic per-channel sentinel
> value (all-ones for unsigned fields, minimum representable value for
> signed fields) and expose that sentinel to userspace via a new
> in_proximity*_nodataval sysfs attribute whenever the declared logical
> range is narrower than the sample storage width.

Spilt this patch up. 

A) Sign fixes and anything else that was just wrong previously.
B) The introduction of the new ABI to the IIO core.
C) The driver part.

That will hopefully make it more obvious there is new core ABI in here.

Add it to the main enum as a channel info mask element rather than doing
it via custom ABI.  I think we've had a few other drivers that could have
used this in the past so it feels like a reasonably common requirement.

> 
> Also respect attribute signedness and alignment using
> get_unaligned_le*(), set the IIO scan_type format accordingly, add
> HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses, and
> document the nodataval ABI.
> 
> Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
> ---
>  Documentation/ABI/testing/sysfs-bus-iio |  13 +++
>  drivers/iio/light/hid-sensor-prox.c     | 139 +++++++++++++++++++++---
>  2 files changed, 135 insertions(+), 17 deletions(-)

> diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
> index 63fd3eff1..713045c06 100644
> --- a/drivers/iio/light/hid-sensor-prox.c
> +++ b/drivers/iio/light/hid-sensor-prox.c
> @@ -9,6 +9,8 @@
>  #include <linux/module.h>
>  #include <linux/slab.h>
>  #include <linux/hid-sensor-hub.h>
> +#include <linux/sysfs.h>
> +#include <linux/unaligned.h>

New to this patch?

>  #include <linux/iio/iio.h>
>  #include <linux/iio/buffer.h>



>  /* Parse report which is specific to an usage id*/
> @@ -235,8 +332,16 @@ static int prox_parse_report(struct platform_device *pdev,
>  		st->scan_mask[0] |= BIT(index);
>  		channels[index] = prox_channels[i];
>  		channels[index].scan_index = index;
> +		if (channels[index].type == IIO_PROXIMITY) {
> +			s32 nodata;
> +
> +			if (prox_nodataval(&st->prox_attr[index], &nodata))
> +				channels[index].ext_info = prox_ext_info;

As above. I'd bring this in as a new IIO_CHAN_INFO_...
element min the main infomask bitmaps.


> +		}
>  		channels[index].scan_type = (struct iio_scan_type) {
> -			.format = 's',
> +			.format = st->prox_attr[index].logical_minimum < 0 ?

Unrelated to the new NULL stuff I think.

> +				  IIO_SCAN_FORMAT_SIGNED_INT :
> +				  IIO_SCAN_FORMAT_UNSIGNED_INT,
>  			.realbits = BYTES_TO_BITS(st->prox_attr[index].size),
>  			.storagebits = BITS_PER_TYPE(u32),
>  		};

