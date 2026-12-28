Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476072;
	b=olzPcm3FWpeznNRdI9yhFZE4b9jBrC7gmsOvSQlMKIdl5bR0biH5MhRQYNGhBIhWMqfC
	 fybWCgz/NFrZpAkFQYuTUeWTKJDyjByFlRP0OpAAaeV8WiUUsSSHURr+SJ3OV7SbgFjyz
	 6wt7e7U62jyBieQuBMUBGY3rQ9cI+6C80pmlWi3Ug0E+fWE4o3p+jEdCWinAnPzuX7DjB
	 GC+13z2cDEeTom45w0Ey0+pVHa/0UI3AsVTcFwSZrK+uubnlxiKS3lFRQBdT8q76K9LiN
	 XewAn9/Drwq1eThgkdtnbF1z4NhD+5AWmt1CkIoHadF0ueOJQXDb0Kj/zHV7qfEb/2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476072;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EW5WHrHcYDvbCR2Hlsv678o0jy6HxPxYZ9Vjpkuv9VU=;
	b=rAVzv4Q/5hZCLwQoMhy1wLMWmlMpF81zepgPlDYs5OoMEd9fknUdq/EGRZAJGhLdNhDN
	 lr/XLu7RdHbvwhL2vUBuC8RGljMPntAWV2eYu6ETqe6qGq132MN+6yx1nNIEblPOQAQeB
	 LHB9d7SwR4JE3wINsJHut14Q/GgXnMs8KtBpO/7s3f5CnAYwCiBwwlR2cBZ5o4v4ij/UA
	 3cMtwvQKcWlrU/oyycLnvA2I2tyZIZTZTUE7TxfnoKcd0jSEMIojxpxnVtfRxwhSOCIv6
	 q3VjHftfFM9MZnqKKJQNn43IazdjzRRKX7RK3wpqyOOhdB5ADRvlVj2KYpP3L74TOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9AIAd2T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B687606A31F;
	Mon, 28 Dec 2026 16:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9AIAd2T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB861F000D9;
	Mon, 28 Dec 2026 16:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476071;
	bh=EW5WHrHcYDvbCR2Hlsv678o0jy6HxPxYZ9Vjpkuv9VU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=d9AIAd2Tt8MrXRUpWuQ/HWaZCXCAXoIRusuD6YmXnE4FLMw8JEVbTr/JW5EdHTSjI
	 t6whREGLaTLZNneCGLsZahpO7va4xaGsLrh7rNJDnxYld0KtLa3un+hgWCdFuAE4Rq
	 /FFJ6xoaPhkXau/SYCqMZq9Ju7M7lcEKqQk2TtkiKc9C5KxT57dc0o0+r2eGGuxbxC
	 U4iO2Gtp2B4JPuuY5ek8f/2lC6UPwlzIQ7IDo7sMEiQWSSlJSCMKMGtSiOIalPXbSk
	 TuvdZItL3AOshfDzC6wpSKLzJ3mIiLzNzegKa4UQOmKe6dsh9M4Ptw3XOmTDqZIgi0
	 5OpaCLbOXg9NQ==
Date: Mon, 28 Dec 2026 16:41:04 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Cong Nguyen <congnt264@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Srinivas Pandruvada
 <srinivas.pandruvada@linux.intel.com>, Benjamin Tissoires
 <bentiss@kernel.org>, linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: sensor-hub: validate report size in
 sensor_hub_raw_event()
Message-ID: <20261228164104.26472143@jic23-hlaptop>
In-Reply-To: <20261226164711.1326572-1-congnt264@gmail.com>
References: <20261226164711.1326572-1-congnt264@gmail.com>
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

On Sat, 26 Dec 2026 23:47:11 +0700
Cong Nguyen <congnt264@gmail.com> wrote:

> sensor_hub_raw_event() advances ptr across report fields using the
> descriptor-computed size sz = (report_size * report_count) / 8 and
> passes (ptr, sz) to memcpy(), kmemdup(), and callback->capture_sample()
> without checking that enough bytes remain in raw_data. A short HID input
> report therefore causes an out-of-bounds read past raw_data + size.

Is this something seen in the wild or hardening against a potential
problem / malicious device. Please make that clear in the patch description.
Generally I don't think we should consider hardening activities as fixes.
It is hard to harden a driver against every malicious input and not generally
considered worth doing (there are exceptions where the driver is audited
for this). Places where hardening is simple can be fine though.

> 
> Compute the total expected payload length across all fields before
> entering the processing loop and return early if the received report is
> shorter, avoiding both out-of-bounds reads and partial updates to
> callback or hsdev->pending state.
> 
> Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
> ---

For a patch like this, here I'd expect to see an explanation of how
you found this and whether you have a reproducer that injects such
a malformed report into the fully parsing the hid subsystem does on
incoming reports.

> Changes in v2:
> - Validate the total expected report length upfront before taking the
>   spinlock or invoking any callbacks, avoiding partial data_fifo or
>   hsdev->pending state updates on truncated multi-field reports.
I assume this is in response to sashiko?

Even when it replies quicky with feedback please wait at least
a few days for humans to take a look.  Also, when you do post a new
version it is helpful to acknowledge where each thing that changed
came from - e.g. A human or a bot.



> 
>  drivers/hid/hid-sensor-hub.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index f3592df1a8db..329f2b03623f 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -545,6 +545,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
>  	int i;
>  	u8 *ptr;
>  	int sz;
> +	u64 expected = 0;
>  	struct sensor_hub_data *pdata = hid_get_drvdata(hdev);
>  	unsigned long flags;
>  	struct hid_sensor_hub_callbacks *callback = NULL;
> @@ -560,9 +561,20 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
>  	if (report->type != HID_INPUT_REPORT)
>  		return 1;
>  
> +	if (size <= 0)
> +		return 1;

Why the < 0 part?  It seems that is defending against something that can't happen.
It is a bit odd that the callback takes a signed int though there are some arguements
in favour for detecting undersized headers more simply etc.
Seems the hid core will reject 0 size as well, so this feels like an AI bot that
got carried away.
https://elixir.bootlin.com/linux/v7.4/source/drivers/hid/hid-core.c#L2157

For any defensive code like this check if there is actually a real path to trigger it.

> +
>  	ptr = raw_data;
> -	if (report->id)
> +	if (report->id) {
>  		ptr++; /* Skip report id */
> +		expected++;
> +	}
> +
> +	for (i = 0; i < report->maxfield; ++i)
> +		expected += (u64)report->field[i]->report_size *
> +			    report->field[i]->report_count / 8;

Seems very unlikely a hid report needs an u64. If you want to defend
against that perhaps checked_add() etc are more appropriate than just
using a u64.  Given ultimately report_size is <  256 bits and report_count
can be up to HID_MAX_USAGES, this can add about 16k each time. There can be
256 iterations, of the loop, so I'm fairly sure it fits in a u32 just fine.

Is there no simpler way to do this?  Messing around with an llm suggests that
a comparison of size with hid_report_len() makes use of the parsing that
already happened and caching of the equivalent of what you have here.




> +	if (expected > size)
> +		return 1;
>  
>  	spin_lock_irqsave(&pdata->lock, flags);
>  

