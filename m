Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798724294;
	b=SlHBILqZR+YDJVNoYjZZxTce3jicMgV+rcSZS8cwAukXlU5uYzbWBpU001SK1C/SFLNv
	 OF571VXtwKDRduIAfeLHtadGaFSkSYa5mK+pCxqOy1CD1Jhfhtg7JrUMo4tc1wMpsi4VT
	 nU7z15PZfzirSz8YeZi5Xvu3RduYcm3v8IJFC17neL9Mu9/ccRGSsERBzfBJ9T3zSeY5f
	 3IAH6k/xqi8zd+WC+rKReLwwigFV+tsVi1NanbK160RHdZb6b5LuMdXVT8gsrM8pUfr73
	 517mky8OJx+P16jDJc9SSFMPpLP8GHZ51KXwiwQo/sYMyRDFOOUZ5g+U0Yy6/JGYndQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798724294;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LDit3ohbeyW7LgbDn3bl6rdsOYeP2f5bO8QOeeZF5aw=;
	b=P3YOLvYYRC8R9c7thGxvppzfAiBW4dwczKMNyXcQ0a8BuruicBmgmV6PJkN+fGRkh+/Q
	 He/PFizPBhyHmMctc7nz0jKgDq+4tgh79wgwm37MoZTFCkG4N2bWoXnzfM+Q3/+3u1cTH
	 1tpkuhJ9w3GSWxXE8lYEP6d1nbzm3mRQrcPCKisGsslFpYTRDZqhWqOi1hB9hVcZnRDkZ
	 0OOU74EQo4CD1qe6678/BYM4Crq+ufjEYHBEIV858cMWecZohqRPIwJqwSJgIzHztmWdf
	 2RCD2imr+IX5sCYKS5hz/Yytmyq9TbTZ1Gcl5v546+uJSKPHCOzHnt9t7Xv76WR10Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSrED9wO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BEB606A31F;
	Thu, 31 Dec 2026 13:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fSrED9wO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B66581F000DB;
	Thu, 31 Dec 2026 13:38:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798724293;
	bh=LDit3ohbeyW7LgbDn3bl6rdsOYeP2f5bO8QOeeZF5aw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fSrED9wOWzuZheLgHs4beU8WDVeNarpOCSN/U4ODsz9wN7SMJraJhtLPDAv+CEPKI
	 plyIwluBpoPMrPldGAZitoyFNGxkxTuIbtHI6WnHt3+D7Od7RbPjksbP42Qs0pzeTu
	 lECFkjrUJ2NV+x9+7aqSrKO3ZbVC9ImQndeE28j0dmw7EwoPRQT6s4XaJy9szY2oi/
	 yUER/7jRW/G8kCWQ+OkCWlu/LOFTg3y3JmYFJG4setdcabjMe5KdOt5LIAIwVIj4SM
	 bxLodLjZkyRx28+7Wsy/IKosPPGiOklQ3nOD32GuOLkWO5PNuj2gC88/QB6/K2rhzA
	 A2N6Ua83u9ILg==
Date: Thu, 31 Dec 2026 13:38:04 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Adrian Arjoca <ardox@axos-project.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] HID: hid-sensor-hub: Support Ordinal 1 fallback
 and filter NullState values
Message-ID: <20261231133804.4b3409d4@jic23-hlaptop>
In-Reply-To: <20261230133840.35156-2-ardox@axos-project.com>
References: <20261230133840.35156-1-ardox@axos-project.com>
	<20261230133840.35156-2-ardox@axos-project.com>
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

On Wed, 30 Dec 2026 14:38:37 +0100
Adrian Arjoca <ardox@axos-project.com> wrote:

> Some HID sensor hubs expose primary measurements under an Ordinal 1
> logical collection (HID_UP_ORDINAL | 1) alongside top-level fields that
> emit zero or out-of-range NullState sentinels (e.g., 0xFF or 0xFFFF).
> Currently, sensor_hub_input_get_attribute_info() can match Ordinal fields
> unintentionally, and sensor_hub_raw_event() completes synchronous reads
> prematurely on empty top-level fields or forwards NullState values.
> 
> Ignore HID_UP_ORDINAL fields unless explicitly requested, validate
> scalar field values against [logical_minimum..logical_maximum], and
> defer completion to the Ordinal 1 field when a top-level field carries
> no valid non-zero measurement.
> 
> Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
> Signed-off-by: Adrian Arjoca <ardox@axos-project.com>

I think this needs to be split. There is too much refactoring combined with
fixing the bug. If fixing the bug then refactoring is too noisy (even if we
just skip past the ordinals?) then do the refactor (no functional changes
bugs still there) as a precursor.  A few hints inline on how to perhaps
do that with minimal churn.  Unfortunately what you have here is currently
very hard to review. Splitting it up should make it manageable.

thanks,

Jonathan


> +/*
> + * Return true if an earlier top-level (non-logical/non-ordinal) field for the
> + * same sensor collection in this INPUT report already carries an in-range
> + * non-zero measurement for usage_hid.
> + */
> +static bool sensor_hub_global_field_has_value(struct hid_report *report,
> +					      const struct hid_sensor_hub_device *hsdev,
> +					      const u8 *raw_data, int size,
> +					      int max_idx, u32 usage_hid)
> +{
> +	int off = report->id ? 1 : 0;
> +	int j;
> +
> +	for (j = 0; j < max_idx; j++) {

	for (int j = 0; j < max...

Is fine in modern kernel code and it keeps the scope of j well defined as well
as saving us a line.

> +		struct hid_field *gfield = report->field[j];
> +		int gsz = (gfield->report_size * gfield->report_count) / 8;
> +		s64 gval = 0;
> +
> +		if (off + gsz > size)
> +			break;
> +
> +		if (gfield->logical == 0 && gfield->maxusage &&
> +		    gfield->usage[0].collection_index >= hsdev->start_collection_index &&
> +		    gfield->usage[0].collection_index < hsdev->end_collection_index &&
> +		    gfield->usage[0].hid == usage_hid) {
> +			if (sensor_hub_raw_value_in_range(gfield, raw_data + off,
> +							  gsz, &gval) &&
> +			    gval != 0)
> +				return true;
> +		}
> +		off += gsz;
> +	}
> +
> +	return false;
> +}
> +
> +/*
> + * Return true if the received INPUT packet contains a subsequent Ordinal 1
> + * field belonging to hsdev with the requested usage_hid.
> + */
> +static bool sensor_hub_has_ordinal1_fallback(struct hid_report *report,
> +					     const struct hid_sensor_hub_device *hsdev,
> +					     int start_idx, int start_off,
> +					     int size, u32 usage_hid)
> +{
> +	int off = start_off;
> +	int j;
> +
> +	for (j = start_idx; j < report->maxfield; j++) {

	for (int j = ..

> +		struct hid_field *ofield = report->field[j];
> +		int osz = (ofield->report_size * ofield->report_count) / 8;
> +
> +		if (off + osz > size)
> +			break;
> +
> +		if (ofield->logical == (HID_UP_ORDINAL | 1) &&
> +		    ofield->maxusage &&
> +		    ofield->usage[0].collection_index >= hsdev->start_collection_index &&
> +		    ofield->usage[0].collection_index < hsdev->end_collection_index &&
> +		    ofield->usage[0].hid == usage_hid)
> +			return true;
> +
> +		off += osz;
> +	}
> +
> +	return false;
> +}
> +
> +static void sensor_hub_append_pending_chunk(struct hid_sensor_hub_device *hsdev,
> +					    const u8 *ptr, int sz)
> +{
> +	struct sensor_hub_pending *pending = &hsdev->pending;
> +	u32 avail, copy_size;
> +
> +	if (sz <= 0 || pending->index >= pending->max_raw_size)
> +		return;
> +
> +	avail = pending->max_raw_size - pending->index;
> +	copy_size = min_t(u32, (u32)sz, avail);
> +	memcpy(pending->raw_data + pending->index, ptr, copy_size);
> +	pending->index += copy_size;
> +	if (pending->index >= pending->max_raw_size) {
> +		pending->raw_size = pending->index;
> +		pending->status = false;
> +		complete(&pending->ready);
> +	}
> +}
> +
> +static void sensor_hub_store_pending_value(struct hid_sensor_hub_device *hsdev,
> +					   const u8 *ptr, int sz,
> +					   bool complete_now)
> +{
> +	struct sensor_hub_pending *pending = &hsdev->pending;
> +
> +	kfree(pending->raw_data);
> +	pending->raw_data = kmemdup(ptr, sz, GFP_ATOMIC);
> +	pending->raw_size = pending->raw_data ? sz : 0;
> +	if (complete_now || !pending->raw_data) {
> +		pending->status = false;
> +		complete(&pending->ready);
> +	}
> +}
> +
> +static bool sensor_hub_process_pending_field(struct hid_device *hdev,
> +					     struct hid_report *report,
> +					     struct hid_sensor_hub_device *hsdev,
> +					     const struct hid_field *field,
> +					     const u8 *raw_data, int size,
> +					     int field_idx, const u8 *ptr,
> +					     int sz)
This is mostly a factor out.  In a precursor patch you could add
a bunch of local variables for stuff that isn't handled in the refactor
to avoid having to reindent later.

	const is_ordinal = false; /* Not yet handled */
> +{
> +	struct sensor_hub_pending *pending = &hsdev->pending;
> +	u32 attr_id = pending->attr_usage_id;
> +	bool want_ordinal = (attr_id & HID_USAGE_PAGE) == HID_UP_ORDINAL;
> +	bool is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
> +	bool is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
> +	bool has_fallback;
> +	bool valid_nonzero;
> +	int next_off;
> +	s64 val = 0;
> +
> +	if (!pending->status)

That feels unnecessarily defensive given the callsite presumably always
checks before calling this.


> +		return false;
> +
> +	if (want_ordinal) {
> +		if (attr_id != field->logical)
> +			return false;
> +		if (pending->max_raw_size)
> +			sensor_hub_append_pending_chunk(hsdev, ptr, sz);
> +		else
> +			sensor_hub_store_pending_value(hsdev, ptr, sz, true);
> +		return false;
> +	}
> +
> +	if (!is_ordinal) {
> +		if (attr_id != field->usage->hid && attr_id != field->logical)
> +			return false;
> +
> +		hid_dbg(hdev, "data was pending ...\n");
> +		if (pending->max_raw_size) {
> +			sensor_hub_append_pending_chunk(hsdev, ptr, sz);
> +			return false;
> +		}
> +
> +		valid_nonzero = sensor_hub_raw_value_in_range(field, ptr, sz,
> +							      &val) &&

Go long on lines where wrapping hurts readability like this. Just stay under 100 chars.

> +				val != 0;
> +		next_off = (ptr - raw_data) + sz;
> +		has_fallback = !valid_nonzero &&
> +			       sensor_hub_has_ordinal1_fallback(report, hsdev,
> +								field_idx + 1,
> +								next_off, size,
> +								attr_id);
> +		sensor_hub_store_pending_value(hsdev, ptr, sz, !has_fallback);
> +		return has_fallback && pending->status;
> +	}
> +
> +	if (!is_ordinal1 || pending->max_raw_size ||
> +	    attr_id != field->usage->hid)
> +		return false;
> +
> +	if (!sensor_hub_global_field_has_value(report, hsdev, raw_data, size,
> +					       field_idx, field->usage->hid) &&
> +	    sensor_hub_raw_value_in_range(field, ptr, sz, NULL)) {
> +		sensor_hub_store_pending_value(hsdev, ptr, sz, true);
> +	} else if (pending->raw_data) {
> +		pending->status = false;
> +		complete(&pending->ready);
> +	}
> +
> +	return false;
> +}
> +
>  /*
>   * Handle raw report as sent by device
>   */
> @@ -534,8 +760,7 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
>  	struct hid_collection *collection = NULL;
>  	void *priv = NULL;
>  	struct hid_sensor_hub_device *hsdev = NULL;
> -	u32 copy_size;
> -	u32 avail;
> +	bool any_deferred = false;
>  
>  	hid_dbg(hdev, "sensor_hub_raw_event report id:0x%x size:%d type:%d\n",
>  			 report->id, size, report->type);
> @@ -549,67 +774,77 @@ static int sensor_hub_raw_event(struct hid_device *hdev,
>  
>  	spin_lock_irqsave(&pdata->lock, flags);
>  
> -	for (i = 0; i < report->maxfield; ++i) {
> +	for (i = 0; i < report->maxfield; ++i, ptr += sz) {

the ptr += sz could be dragged out ahead of the real changes.

> +		struct hid_field *field = report->field[i];
> +		bool is_ordinal;
> +		bool is_ordinal1;
> +
> +		sz = (field->report_size * field->report_count) / 8;
> +		if ((ptr - raw_data) + sz > size)
> +			break;
> +		if (!field->maxusage)
> +			continue;
> +
>  		hid_dbg(hdev, "%d collection_index:%x hid:%x sz:%x\n",
> -				i, report->field[i]->usage->collection_index,
> -				report->field[i]->usage->hid,
> -				(report->field[i]->report_size *
> -					report->field[i]->report_count)/8);
> -		sz = (report->field[i]->report_size *
> -					report->field[i]->report_count)/8;
> -		collection = &hdev->collection[
> -				report->field[i]->usage->collection_index];
> +				i, field->usage->collection_index,
> +				field->usage->hid, sz);
> +		collection = &hdev->collection[field->usage->collection_index];

I guess it would be a bit churn heavy to pull out the introduction of the
local variable field as a precursor.  Worth considering though as it
is rather hard to spot what is actually changing in here.

Unless it is very messy I think that would still be a good thing to do.
Basically have a no functional changes refactor patch followed by another
one that does the fix.


>  		hid_dbg(hdev, "collection->usage %x\n",
>  					collection->usage);
>  
>  		callback = sensor_hub_get_callback(hdev,
> -				report->field[i]->physical ? report->field[i]->physical :
> -							     report->field[i]->application,
> -				report->field[i]->usage[0].collection_index,
> +				field->physical ? field->physical :
> +						  field->application,
> +				field->usage[0].collection_index,
>  				&hsdev, &priv);
> -		if (!callback) {
> -			ptr += sz;
> +		if (!callback)
>  			continue;
> +
> +		is_ordinal = (field->logical & HID_USAGE_PAGE) == HID_UP_ORDINAL;
> +		is_ordinal1 = field->logical == (HID_UP_ORDINAL | 1);
> +
> +		if (hsdev->pending.status &&
> +		    sensor_hub_process_pending_field(hdev, report, hsdev, field,
> +						     raw_data, size, i, ptr, sz))
> +			any_deferred = true;
> +
> +		if (!callback->capture_sample)

This inversion of the logic is nice, but complicates seeing what has changed.
So another one for the precursor, even if it will end up creating some churn in the
following.

> +			continue;
> +
> +		if (!is_ordinal) {
> +			u32 sample_id = field->logical ? field->logical :
> +							 field->usage->hid;
> +
> +			callback->capture_sample(hsdev, sample_id, sz, ptr,
> +						 callback->pdev);
> +		} else if (is_ordinal1 &&
> +			   !sensor_hub_global_field_has_value(report, hsdev,
> +							      raw_data, size, i,
> +							      field->usage->hid) &&
> +			   sensor_hub_raw_value_in_range(field, ptr, sz, NULL)) {
> +			callback->capture_sample(hsdev, field->usage->hid, sz,
> +						 ptr, callback->pdev);
>  		}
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
> +	}
> +
> +	if (any_deferred) {
> +		struct hid_sensor_hub_callbacks_list *cb_entry;
> +		unsigned long cb_flags;
> +
> +		spin_lock_irqsave(&pdata->dyn_callback_lock, cb_flags);
> +		list_for_each_entry(cb_entry, &pdata->dyn_callback_list, list) {
> +			struct hid_sensor_hub_device *c_hsdev = cb_entry->hsdev;
> +
> +			if (c_hsdev->pending.status &&
> +			    !c_hsdev->pending.max_raw_size &&
> +			    c_hsdev->pending.raw_data) {
> +				c_hsdev->pending.status = false;
> +				complete(&c_hsdev->pending.ready);
>  			}
>  		}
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
> +		spin_unlock_irqrestore(&pdata->dyn_callback_lock, cb_flags);
>  	}
> +
>  	if (callback && collection && callback->send_event)
>  		callback->send_event(hsdev, collection->usage,
>  				callback->pdev);

