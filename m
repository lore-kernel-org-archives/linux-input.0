Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798901453;
	b=pD7jWdPE9rskiHvra6yi2S5ONr4zm8rYiOGiyXlT4OGYOi7FOz1kEWqZOZw74hPxUUKq
	 fIG/bUiwiDxWW/FueRnY50g7dxYw6LSh39OkH015clqcEqoelQSGD7yVbzYSL5B4tnRPC
	 4R0kMHuzzyFhwF0aVLgZzqAykZZHbOPXAcC6XPHBlDAludEvITMqFT60DZzwWkQJ0pU/l
	 HnczUCF7c4Xn56y5Es1GyzWB3kAyxEbMuJ6z5Kz4lR/YKpr6vxub2WMcxAfe4gFvAmVCI
	 7UVEEl8wSbiFeUOSGm7KGaWrU0L6DNHs6yjOzJ/5g9zsA50ToCqS07w4s92I+3LaVjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kB/arTSpVbd+2mm8OI0IaY2YgxAEzmdgqG2tCDX4yqU=;
	b=eu3O4wqeFWiVL88XSk2JJS60aLelUWSQZpU6/LzKCw7WZ+1ZamDAmRgGsMK0ZleZI2qF
	 ua9nLK9WKc/p9ZtQUxqXLZTVlBXXKzTAYhVohtWK16YE5iS8TUquMZ2vC0z6hou8FHg0t
	 YzwVDg9BVE95Wc6DpnywyJvvmVtshqFdXdPXE/lbvtBcOheMm36cRAgej+SUobmUmcPah
	 RmoRoVPDe2tQzRFWWJJ5Efmtz0ioW57f2v4THS3T9LS4TrJzg2EyrCjlgI1bQfS8gQZVD
	 IWL7Qfe7ZNj5+qj3Rw9XLdIRD6zYNDnZlPEsYedN2Mv5uxX1eNwLZGRmWpxzUDF9orA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb1AVSvV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BEE606A31F;
	Sat,  2 Jan 2027 14:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xb1AVSvV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689761F000C4;
	Sat,  2 Jan 2027 14:50:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798901453;
	bh=kB/arTSpVbd+2mm8OI0IaY2YgxAEzmdgqG2tCDX4yqU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Xb1AVSvV+d9ZnIUG5M59zmJUTxpV1t1FrO4pFWdgy8v/XT6o0LsxuNkEuQ4vzvwzJ
	 hqgasyukHDSglhsyyOpyhKXUXsXfilbr7NbibsgSF8rAFxZxYRh8PJo4Dc75SjRy8W
	 0JCSFy6sqnh5TARWVVYub9tdTSwlj3ViuLCKi8lcDouWGtNAbKeLVuisH5XyJA6Fjw
	 3eofH5OM3US3oX3FZJb+hMMH8M13dhTxs275jxQ/9onE00EQiyOmkauMefoTJhKRpk
	 go+Vp0zZzKeDzov2sCMC0PHsg9rpEC3nEk9zdf9iZE/QEOq9wl08r4VICbeKWs/YNu
	 kgQnx5sjfr6kw==
Date: Sat, 2 Jan 2027 14:50:44 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] HID: hid-sensor-hub: Refactor
 sensor_hub_raw_event() for readability
Message-ID: <20270102145044.0118afb1@jic23-hlaptop>
In-Reply-To: <20270101141939.61434-2-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
	<20270101141939.61434-2-ardox@axos-project.com>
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

On Fri,  1 Jan 2027 15:19:35 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> Factor pending field handling out of sensor_hub_raw_event() into small
> helpers, introduce a local field pointer, move the report buffer pointer
> advance into the loop increment, and invert the capture_sample check to
> reduce indentation.
> 
> No functional changes intended.
> 
> Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
> ---
>  drivers/hid/hid-sensor-hub.c | 126 +++++++++++++++++++----------------
>  1 file changed, 69 insertions(+), 57 deletions(-)
> 
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
> index 6470a290e..9ef69c7be 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -519,6 +519,54 @@ static int sensor_hub_reset_resume(struct hid_device *hdev)
>  	return 0;
>  }
>  
> +static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
> +					    const u8 *ptr, int sz)
> +{
> +	struct sensor_hub_pending *pending = &hsdev->pending;
> +	u32 avail, copy_size;
> +
> +	if (pending->index >= pending->max_raw_size)

Is there a path to > ?  If so that sounds like a problem
that needs fixing. If not == 

> +		return;
> +
> +	avail = pending->max_raw_size - pending->index;
> +	copy_size = clamp(sz, 0U, avail);
> +
> +	memcpy(pending->raw_data + pending->index, ptr, copy_size);
> +	pending->index += copy_size;
> +	if (pending->index >= pending->max_raw_size) {

We should not be able to get to index > max_raw_size, so good to make
this == to act of documentation of that.

Note it has been years since I looked at this code in that much detail
so I may well be missing something fuzzy about 'max' here.


 
> +		pending->raw_size = pending->index;
> +		complete(&pending->ready);
> +	}
> +}
> +
> +static void sensor_hub_store_pending_value(struct hid_sensor_hub_device *hsdev,
> +					   const u8 *ptr, int sz)
> +{
> +	struct sensor_hub_pending *pending = &hsdev->pending;
> +
> +	pending->raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
> +	pending->raw_size = pending->raw_data ? sz : 0;
> +	complete(&pending->ready);
> +}
> +
> +static void sensor_hub_process_pending_field(struct hid_device *hdev,
> +					     struct hid_sensor_hub_device *hsdev,
> +					     const struct hid_field *field,
> +					     const u8 *ptr, int sz)
> +{
> +	struct sensor_hub_pending *pending = &hsdev->pending;
> +
> +	if (pending->attr_usage_id != field->usage->hid &&
> +	    pending->attr_usage_id != field->logical)
> +		return;
> +
> +	hid_dbg(hdev, "data was pending ...\n");
> +	if (pending->max_raw_size)
> +		sensor_hub_append_pending_chunk(hsdev, ptr, sz);
> +	else
> +		sensor_hub_store_pending_value(hsdev, ptr, sz);
> +}
> +
>  /*
>   * Handle raw report as sent by device
>   */
> @@ -534,8 +582,6 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
>  	struct hid_collection *collection = NULL;
>  	void *priv = NULL;
>  	struct hid_sensor_hub_device *hsdev = NULL;
> -	u32 copy_size;
> -	u32 avail;
>  
>  	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
>  			 report->id, size, report->type);
> @@ -549,66 +595,32 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
>  
>  	spin_lock_irqsave(&pdata->lock, flags);
>  
> -	for (i = 0; i < report->maxfield; ++i) {
> +	for (i = 0; i < report->maxfield; ++i, ptr += sz) {
> +		struct hid_field *field = report->field[i];
> +		u32 sample_id;
> +
> +		sz = (field->report_size * field->report_count) / 8;
>  		hid_dbg(hdev, "%d collection_index:%x hid:%x sz:%x\n",
> -				i, report->field[i]->usage->collection_index,
> -				report->field[i]->usage->hid,
> -				(report->field[i]->report_size *
> -					report->field[i]->report_count)/8);
> -		sz = (report->field[i]->report_size *
> -					report->field[i]->report_count)/8;
> -		collection = &hdev->collection[
> -				report->field[i]->usage->collection_index];
> -		hid_dbg(hdev, "collection->usage %x\n",
> -					collection->usage);
> +			i, field->usage->collection_index,
> +			field->usage->hid, sz);

Rewrap unless this wrapping happens to reduce churn in later patches.
If it does ignore this comment.

> +		collection = &hdev->collection[field->usage->collection_index];
> +		hid_dbg(hdev, "collection->usage %x\n", collection->usage);
>  
>  		callback = sensor_hub_get_callback(hdev,
> -				report->field[i]->physical ? report->field[i]->physical :
> -							     report->field[i]->application,
> -				report->field[i]->usage[0].collection_index,
> +				field->physical ? field->physical : field->application,

Elvis applies ?: 

> +				field->usage[0].collection_index,
>  				&hsdev, &priv);
rewrap probably as above.

> -		if (!callback) {
> -			ptr += sz;
> +		if (!callback)
>  			continue;
> -		}
> -		if (hsdev->pending.status && (hsdev->pending.attr_usage_id ==
> -					      report->field[i]->usage->hid ||
> -					      hsdev->pending.attr_usage_id ==
> -					      report->field[i]->logical)) {
> -			hid_dbg(hdev, "data was pending ...\n");
> -			if (hsdev->pending.max_raw_size) {
> -				if (hsdev->pending.index < hsdev->pending.max_raw_size) {
> -					avail = hsdev->pending.max_raw_size - hsdev->pending.index;
> -					copy_size = clamp(sz, 0U, avail);
> -
> -					memcpy(hsdev->pending.raw_data + hsdev->pending.index,
> -					       ptr, copy_size);
> -					hsdev->pending.index += copy_size;
> -					if (hsdev->pending.index >= hsdev->pending.max_raw_size) {
> -						hsdev->pending.raw_size = hsdev->pending.index;
> -						complete(&hsdev->pending.ready);
> -					}
> -				}
> -			} else {
> -				hsdev->pending.raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
> -				if (hsdev->pending.raw_data)
> -					hsdev->pending.raw_size = sz;
> -				else
> -					hsdev->pending.raw_size = 0;
> -				complete(&hsdev->pending.ready);
> -			}
> -		}
> -		if (callback->capture_sample) {
> -			if (report->field[i]->logical)
> -				callback->capture_sample(hsdev,
> -					report->field[i]->logical, sz, ptr,
> -					callback->pdev);
> -			else
> -				callback->capture_sample(hsdev,
> -					report->field[i]->usage->hid, sz, ptr,
> -					callback->pdev);
> -		}
> -		ptr += sz;
> +
> +		if (hsdev->pending.status)
> +			sensor_hub_process_pending_field(hdev, hsdev, field, ptr, sz);
> +
> +		if (!callback->capture_sample)
> +			continue;
> +
> +		sample_id = field->logical ? field->logical : field->usage->hid;

Another elvis. ?:

> +		callback->capture_sample(hsdev, sample_id, sz, ptr, callback->pdev);
>  	}
>  	if (callback && collection && callback->send_event)
>  		callback->send_event(hsdev, collection->usage,

