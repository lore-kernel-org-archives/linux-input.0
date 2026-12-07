Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640460;
	b=DzC94QnednL0/ReOodvwKo3qEa3XAbXkr2xzNnf+Da+MTKSqMvOpFlYMWqk9KYGyI1nd
	 NifG4bWmuWjRfSHhEcSqajxmzTxcFHlo/b3iQ2xg0W9sIX2NPB/8Ff9kNC+P4QN6VzR2n
	 nnuK1GTNLA34KuWQ24NHO4UfOlprLE02I0OzlFjFiY7GFhdsLuiujOe4LbOKk/GCG7QYX
	 JfB6bUdihQcr/3v8ifetN3R7jzITgsCzT7WQMjQHVBJ1hijR1VOXaXlHfuK8QdoUmHqRk
	 70nfjtAl0mEa54ePnWVBzoG3O1PTik3J8o6nwO5hUhGoVzEiJJD7IdelsToMCmsjcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640460;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6lGLzuqtar6pYa3kJLTADeia6Lx3boLSYk7N0ZyfMZo=;
	b=v9+iFbHMB4pHr90z4tP58/MmyvS8RsnPxPWKhqO1KCUV680pvRkBZBcR0W6mrtoGWNhk
	 5YlpRgt8beTju6s9wioTMJ+D9Pcw12L7Ly5wGkO8F97QOJMwWfo47V9sFdGaYo3zrNBo6
	 zLKQolRT3PbE0kjT6wOoxth0Q58+93aNcs+5MSwDYy5K2BlsoYtT512eEaOlb6M3p6u7u
	 WUQPzXmh5zS5+ZtmNPzcv5CZIR6uSDHHIn9kIt5u28Pi38qnciWnJQP1g37iWW9az1qzj
	 bdXQW8OgiVeees10MJnyoOeOsh3fhFfA4POug3FJBKoPqem/A8ipsQgrIL3uB+09BxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlSqKKcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578C6606A31F;
	Mon,  7 Dec 2026 10:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DlSqKKcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73BF31F0093B;
	Mon,  7 Dec 2026 10:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640460;
	bh=6lGLzuqtar6pYa3kJLTADeia6Lx3boLSYk7N0ZyfMZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DlSqKKczQEZnzeWcsSs5y8qO9FJaUWVrcwGUuQ95b01317aystQ9d9d0FkGfSEksT
	 sWPOkSyBY+h5OI27HYDJJw74Gh0LSQp8PIVS4r7V++W5x69cnXDM5t4A5ujf3SpfXV
	 BijkxsyoOKB0FardNC7fAOGMOmb2/LnKEy7TRNMUBYAd6NCG9zp/gk2C1u8LJcsVm4
	 Vi5gCa6ddDL5AwCowTghZ6PUqmEM/7/Uceef4sfcTjGl/uDm6aTJQeNpZVEY8E5IAB
	 ecEzhIqRDd0CtGII0YFQXI457IlgM2Rwe1EFrHU0W9CiINjmCCXJ6B4fHnKx0+7gaY
	 Od3cgPuYm/0pw==
Message-ID: <ffca3069-3470-4b6c-a43c-882468ea0e64@kernel.org>
Date: Mon, 7 Dec 2026 11:47:35 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3] iio: magnetometer: hid-sensor-magn-3d: remove
 redundant probe errors
To: Sanjay Chitroda <sanjayembeddedse@gmail.com>, andy@kernel.org
Cc: linux-iio@vger.kernel.org, Jiri Kosina <jikos@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, linux-input@vger.kernel.org
References: <20261207-19-oct-hid-iio-unified-print-framework-v3-1-ec0385912bce@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261207-19-oct-hid-iio-unified-print-framework-v3-1-ec0385912bce@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 07-Dec-26 8:20, Sanjay Chitroda wrote:
> The probe path emits error messages for failures where the returned
> error code already identifies the cause, or where existing debug
> messages from magn_3d_parse_report() provide sufficient context.
> 
> Remove the redundant error messages to reduce log noise and simplify
> the error handling path.
> 
> Also replace the attr_count and *chan_count checks from <= 0 to == 0.
> Both variables represent counts and cannot contain negative error
> values, so checking for zero is sufficient to detect failure.
> 
> Signed-off-by: Sanjay Chitroda <sanjayembeddedse@gmail.com>
> ---
> This series provides consistent support for logs in probe() path for
> HID IIO drivers with suggestion and input from Jonathan.
> 
> This is followup series on top of multiple sub-series submitted for HID
> IIO device drivers which included fixes, devm support, cleanup and using
> preferred kernel coding style. This series adopts a common logging
> approach throughout the HID IIO device drivers in probe path and from v2
> 6/7 commits are part of the iio/testing branch.
> 
> Testing:
>   - Compiled with W=1 for each patch in series
> PS:
> - Sashiko reported an issue in a different driver and noted that it is not
>   introduced by this series. I have taken this feedback into account and
>   will address the actual issue in a separate series focus on that driver.
> 
> To: Jiri Kosina <jikos@kernel.org>
> To: Jonathan Cameron <jic23@kernel.org>
> To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> To: David Lechner <dlechner@baylibre.com>
> To: Nuno Sá <nuno.sa@analog.com>
> To: Andy Shevchenko <andy@kernel.org>
> Cc: linux-input@vger.kernel.org
> Cc: linux-iio@vger.kernel.org
> ---
> Changes in v3:
> - Following Andy's review comments, replace the <= 0 checks for
>   attr_count and *chan_count with == 0, as these variables represent
>   counts and cannot contain negative error values.
> - Keep this as part of the same commit since the count checks are in
>   the probe error-handling path being cleaned up and do not represent
>   an independent functional change.
> - From v2 series 6/7 changes are part of iio/testing branch.
> - Link to v2: https://patch.msgid.link/20261127-19-oct-hid-iio-unified-print-framework-v2-0-3f476fe1a940@gmail.com
> 
> Changes in v2:
> - Following suggestion of Joshua, remove the comparison and change the
>   checks to `if (ret)` as respective devm_*() API `return 0` on success.
> - Link to v1: https://patch.msgid.link/20261105-19-oct-hid-iio-unified-print-framework-v1-0-0b360d9552d9@gmail.com
> 
> To: Jiri Kosina <jikos@kernel.org>
> To: Jonathan Cameron <jic23@kernel.org>
> To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
> To: David Lechner <dlechner@baylibre.com>
> To: Nuno Sá <nuno.sa@analog.com>
> To: Andy Shevchenko <andy@kernel.org>
> Cc: linux-input@vger.kernel.org
> Cc: linux-iio@vger.kernel.org
> ---
>  drivers/iio/magnetometer/hid-sensor-magn-3d.c | 15 +++------------
>  1 file changed, 3 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/iio/magnetometer/hid-sensor-magn-3d.c b/drivers/iio/magnetometer/hid-sensor-magn-3d.c
> index 8d6327628c59..9e8385420d97 100644
> --- a/drivers/iio/magnetometer/hid-sensor-magn-3d.c
> +++ b/drivers/iio/magnetometer/hid-sensor-magn-3d.c
> @@ -357,11 +357,8 @@ static int magn_3d_parse_report(struct platform_device *pdev,
>  			attr_count++;
>  	}
>  
> -	if (attr_count <= 0) {
> -		dev_err(&pdev->dev,
> -			"failed to find any supported usage attributes in report\n");
> +	if (attr_count == 0)
>  		return  -EINVAL;
> -	}
>  
>  	dev_dbg(&pdev->dev, "magn_3d Found %d usage attributes\n", attr_count);
>  	dev_dbg(&pdev->dev, "magn_3d X: %x:%x Y: %x:%x Z: %x:%x\n",
> @@ -373,11 +370,8 @@ static int magn_3d_parse_report(struct platform_device *pdev,
>  	/* Setup IIO channel array */
>  	_channels = devm_kzalloc_objs(&pdev->dev, struct iio_chan_spec,
>  				      attr_count);
> -	if (!_channels) {
> -		dev_err(&pdev->dev,
> -			"failed to allocate space for iio channels\n");
> +	if (!_channels)
>  		return -ENOMEM;
> -	}
>  
>  	for (i = 0, *chan_count = 0;
>  	i < MAGN_3D_CHANNEL_MAX && *chan_count < attr_count;
> @@ -401,11 +395,8 @@ static int magn_3d_parse_report(struct platform_device *pdev,
>  		}
>  	}
>  
> -	if (*chan_count <= 0) {
> -		dev_err(&pdev->dev,
> -			"failed to find any magnetic channels setup\n");
> +	if (*chan_count == 0)
>  		return -EINVAL;
> -	}
>  
>  	*channels = _channels;
>  
> 
> ---

LGTM.

Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts

