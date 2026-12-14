Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262354;
	b=1MaMVXDXzUYcTV88S/er32HjYzb6cQjfe+RS13iYL9om+6pev0xtAk60HUBto+z6G3yx
	 2aJ5vgXP8rnApRUi6bzYtMDB8tVzvAttN87Png0IiQgjt+n+UHqBb+DZWuHst3+FTw3GO
	 3t2tyyLlwqgYZq+Z7ZAyD9gKRUaktKnavBJ/dbvdXZNgIHIac+GqA7PjMNYgb/qPoPU5j
	 0xRkA24E6IVOXII0+NjBD4C1StObUrY6hKoU1R6YbliFqVxHbQO9qiXh218lscaw96odC
	 w8w7+7mAnblkZviMpeGLu/ihr3/uykJbeutpCgvLCB2acamIMgcpbs+KmnFOfd2WQlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262354;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=D+tqiSc7YWQJaKd6+Dr1C6n9oh5PRH/W2D0gYD7T32A=;
	b=cCqykfTUYMSh6dHEqD1WBrUn9ah992LJzu8QgQ5Xrv3FLw91bzGbtOGQcfr6s2LFOMRq
	 Ct7Fkd8SFPxB/phu8iZWYCKHOkhNRnRB63QWemtDTSqY9HAwBwC0wjLtQAQkoSJVJ9rMv
	 b+quIPio6ZijM9fIe3+mE0QzwODjNwGznQylQT7CbmXBZvTdWhEKvev/m2Fodfp9yhXrl
	 nGW1SLDP0oTbMkE/PgYcHFP/NXBvij5VMDY5Wy4NVXHvizDsBqX04oqtB8ZRRxK339KRG
	 B/G7UkJ/uuK4+53bVmdshrC9JJwvCEiB93d1fcZOcZC+eAP+YmEZCx6aUBQoAORslCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxzCiqwO;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BBD1606A31D;
	Mon, 14 Dec 2026 15:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BBD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BxzCiqwO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797262354; x=1828798354;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=D+tqiSc7YWQJaKd6+Dr1C6n9oh5PRH/W2D0gYD7T32A=;
  b=BxzCiqwOCOeqaxw8tTppRjBm5e1yBCYCNUHno/V0Byd4ypNlAVCL1jyU
   qNDejq/yGPWuCcvDYYp+XdTNjXrC38haRCGI1w56g+A4OAlT5W/WX97iC
   mSNVhE23jomqBZysUcf5oOsZt5dZpsTk4kw8onyz1uxFkUe+RfhQwH9ez
   VDpuvpLA9LOzmSHqMubRaUnnWAz2eh/4Xr/1PAozx8ptjlfzIV4AGQc02
   e1b5EalXYnynsuTU9Qnqdnq4EnqESs/9+s0x4rKV4XkoQebbSdHtQTNC0
   XzvhkgqGQwDAOJ7/TjWriFoidVH96I2VAo0dTsAhEN8NXTAPkojC0Fn1d
   Q==;
X-CSE-ConnectionGUID: 5SS7OVloTA+a2rt0fYXhpw==
X-CSE-MsgGUID: cWHnkKeKTfKq6gO8KWE7cQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6204512"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6204512"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:32:33 -0800
X-CSE-ConnectionGUID: Qto6DRFnTV6bbd9cHdpnbA==
X-CSE-MsgGUID: VtknPtyoTLS4NWou2BqIuA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="17282520"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.239]) ([10.124.221.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:32:32 -0800
Message-ID: <52832655a045258239cf69d8572bb5d22f3911bb.camel@linux.intel.com>
Subject: Re: [PATCH v3 4/9] HID: sensor-hub: Serialise synchronous read
 teardown under data->lock
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Lee Jones <lee@kernel.org>, Jiri Kosina <jikos@kernel.org>, Jonathan
 Cameron <jic23@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, Zhang
 Lixu	 <lixu.zhang@intel.com>, Andy Shevchenko
 <andriy.shevchenko@intel.com>, 	linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 07:32:31 -0800
In-Reply-To: <20261213170910.3500930-5-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
	 <20261213170910.3500930-5-lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, 2026-12-13 at 17:08 +0000, Lee Jones wrote:
> sensor_hub_input_attr_read_values() and
> sensor_hub_input_attr_get_raw_value() set hsdev->pending.status under
> data->lock, sleep in wait_for_completion_interruptible_timeout(), and
> then clear hsdev->pending.status and consume or free
> hsdev->pending.raw_data without acquiring data->lock.=C2=A0 When a wait i=
s
> interrupted by a signal or times out while sensor_hub_raw_event()
> holds
> the same spinlock, sensor_hub_raw_event() can memcpy() into the
> caller's popped stack buffer in sensor_hub_input_attr_read_values()
> or
> race with kfree() and leak kmemdup() allocations in
> sensor_hub_input_attr_get_raw_value().
>=20
> Hold data->lock when clearing hsdev->pending.status and detaching
> hsdev->pending.raw_data in both helpers, and clear
> hsdev->pending.status in sensor_hub_raw_event() when completing the
> request so only the first matching report is consumed.
>=20
> Fixes: 401ca24fb34a ("HID: sensors: introduce sensor framework")
> Fixes: f784fcea4506 ("HID: sensor-hub: Add
> sensor_hub_input_attr_read_values() for multi-byte reads")
> Closes:
> https://sashiko.dev/#/bug/linux-5bd5ea7c-72f9-4f22-ae1d-00915390f085
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I already Acked this patch before. I think this is simple rebase.

Thanks,
Srinivas

=20
> ---
>=20
> v2 =3D> v3:
> =C2=A0- Rebase onto latest linux-next (no functional change)
>=20
> =C2=A0drivers/hid/hid-sensor-hub.c | 29 ++++++++++++++++++++++-------
> =C2=A01 file changed, 22 insertions(+), 7 deletions(-)
>=20
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-
> hub.c
> index 9b91b957d912..da89e7bc7b8b 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -345,6 +345,9 @@ int sensor_hub_input_attr_read_values(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0	long cycles;
> =C2=A0	int ret;
> =C2=A0
> +	if (flag =3D=3D SENSOR_HUB_SYNC && (!buffer || !buffer_size))
> +		return -EINVAL;
> +
> =C2=A0	report =3D sensor_hub_report(report_id, hsdev->hdev,
> HID_INPUT_REPORT);
> =C2=A0	if (!report)
> =C2=A0		return -EINVAL;
> @@ -374,7 +377,10 @@ int sensor_hub_input_attr_read_values(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0		else if (cycles < 0)
> =C2=A0			ret =3D cycles;
> =C2=A0
> +		spin_lock_irqsave(&data->lock, flags);
> =C2=A0		hsdev->pending.status =3D false;
> +		hsdev->pending.raw_data =3D NULL;
> +		spin_unlock_irqrestore(&data->lock, flags);
> =C2=A0	}
> =C2=A0	mutex_unlock(hsdev->mutex_ptr);
> =C2=A0
> @@ -414,29 +420,36 @@ int sensor_hub_input_attr_get_raw_value(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0	hid_hw_request(hsdev->hdev, report, HID_REQ_GET_REPORT);
> =C2=A0	mutex_unlock(&data->mutex);
> =C2=A0	if (flag =3D=3D SENSOR_HUB_SYNC) {
> +		u8 *raw_data;
> +
> =C2=A0		wait_for_completion_interruptible_timeout(
> =C2=A0						&hsdev-
> >pending.ready, HZ*5);
> -		switch (hsdev->pending.raw_size) {
> +		spin_lock_irqsave(&data->lock, flags);
> +		raw_data =3D hsdev->pending.raw_data;
> +		switch (raw_data ? hsdev->pending.raw_size : 0) {
> =C2=A0		case 1:
> =C2=A0			if (is_signed)
> -				ret_val =3D *(s8 *)hsdev-
> >pending.raw_data;
> +				ret_val =3D *(s8 *)raw_data;
> =C2=A0			else
> -				ret_val =3D *(u8 *)hsdev-
> >pending.raw_data;
> +				ret_val =3D *(u8 *)raw_data;
> =C2=A0			break;
> =C2=A0		case 2:
> =C2=A0			if (is_signed)
> -				ret_val =3D *(s16 *)hsdev-
> >pending.raw_data;
> +				ret_val =3D *(s16 *)raw_data;
> =C2=A0			else
> -				ret_val =3D *(u16 *)hsdev-
> >pending.raw_data;
> +				ret_val =3D *(u16 *)raw_data;
> =C2=A0			break;
> =C2=A0		case 4:
> -			ret_val =3D *(u32 *)hsdev->pending.raw_data;
> +			ret_val =3D *(u32 *)raw_data;
> =C2=A0			break;
> =C2=A0		default:
> =C2=A0			ret_val =3D 0;
> =C2=A0		}
> -		kfree(hsdev->pending.raw_data);
> +		hsdev->pending.raw_data =3D NULL;
> +		hsdev->pending.raw_size =3D 0;
> =C2=A0		hsdev->pending.status =3D false;
> +		spin_unlock_irqrestore(&data->lock, flags);
> +		kfree(raw_data);
> =C2=A0	}
> =C2=A0	mutex_unlock(hsdev->mutex_ptr);
> =C2=A0
> @@ -625,6 +638,7 @@ static int sensor_hub_raw_event(struct hid_device
> *hdev,
> =C2=A0					hsdev->pending.index +=3D
> copy_size;
> =C2=A0					if (hsdev->pending.index >=3D
> hsdev->pending.max_raw_size) {
> =C2=A0						hsdev-
> >pending.raw_size =3D hsdev->pending.index;
> +						hsdev-
> >pending.status =3D false;
> =C2=A0						complete(&hsdev-
> >pending.ready);
> =C2=A0					}
> =C2=A0				}
> @@ -634,6 +648,7 @@ static int sensor_hub_raw_event(struct hid_device
> *hdev,
> =C2=A0					hsdev->pending.raw_size =3D
> sz;
> =C2=A0				else
> =C2=A0					hsdev->pending.raw_size =3D 0;
> +				hsdev->pending.status =3D false;
> =C2=A0				complete(&hsdev->pending.ready);
> =C2=A0			}
> =C2=A0		}
