Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206784;
	b=PcZM00lqgonnHb9KWwBGEbVr4qzq2iK7nTsa+oUOBxHQmXrVT4v867HvpwI7TTxz335b
	 tRHfI3sxLVDcYFsd61LdEY6pTkCIPerl9tIl4oNWnBq9IoSlxJcvyJoEx65VJSnf32QIh
	 4uQ2e6fOEOBEE8m1izXOz7/DNi/GxmfxSb8hCV5voL9HLpjjyxOEYO9j8Ju+Cv2088Zyz
	 SDOdRZwdmhr5tG8fmhK67/0yub9lt1Uu63XRzivezV6TTNpfD84oc3yZT5SjccIGrzKGb
	 jCbUaVzlHQPAozrbRY6O1G9+Cl5ylmMynATYeveWU3ja2ZbZlaSezCXSxUJ9UVjOkMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206784;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=MWhlDX5aYdD4kOklFjOqLLEclIvENsEHTExTd+BO1+o=;
	b=MTBCGi7N7RzJXAGQervXpsKBWzfTGuddv5AatIfjYfBTz3I+AmN297XurV2fQ9UHkk9O
	 quQP+Q+B4zW1FFfkMPKK4BSDw5rp1qr2w2jGnXebj35WFlmzPxAx5F8j6tgleOF/+OCZ6
	 xEab/2XzKXiQmSVmoW7pXKI2bREr5NdjJmumrKrHJn2zJLF4EjzNsN5QTR19H5ZEZrD0n
	 QVFIChiQFg+bGoAUqEWRLlKBBN7X3Dt6yp+q1kvAGRkIe6H0W3mqXyvonT7X4gc4HonGJ
	 FUHnW4U9dIR3dbi596NXsu9/7NspY2Eh+jleJiWdNH01UJzhb6VONNEuYdXU5OxY9zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kXtAm9bm;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202D4606A31A;
	Fri, 25 Dec 2026 13:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kXtAm9bm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798206784; x=1829742784;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=MWhlDX5aYdD4kOklFjOqLLEclIvENsEHTExTd+BO1+o=;
  b=kXtAm9bmF9ZumR5tNKYkEREGUkKpCo7NdecaJhShVH9voHOMSilSVwaZ
   kyKYd1mlgwEQPRrD/pK/9RX4axw81viHawjIY6XgGSvMRDlbkKYf7E1Yx
   vKN/AhI76QEGbzTrI7v3+lRC55cgtBaNRFkTmi/1Lmidxj4MT/Ojs1Fom
   XwjvXHMjohYpCERh8MPOQ7Tv7qgvCm3viUq+1g92ANPoMrFCXrTG7U5J+
   w/hvbQSk/3mwLFgTyKNAhFUUSNEIwI0Leegp/6S8OM5PsDUkz7hmOAJB1
   o2lJbPlnDTCodf5HVw/+FqhGWRa07x+hhTAAVER5ukfZNqTJTZ6mlOMIQ
   Q==;
X-CSE-ConnectionGUID: /VppORASSyWJtxZLvauxQA==
X-CSE-MsgGUID: 98H342cFRBmjvAy11KDX4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7280524"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7280524"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 05:53:03 -0800
X-CSE-ConnectionGUID: sA/HQZ0iSdSMv2WrKgkInQ==
X-CSE-MsgGUID: CHG1GsALShC5OS0EXVSG8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19732946"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.223.233]) ([10.124.223.233])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 05:53:02 -0800
Message-ID: <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that
 don't fit in the field
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Ignacio Gallegos =?ISO-8859-1?Q?S=E1nchez?= <igallaecus@gmail.com>, 
 Jonathan Cameron
	 <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, David Lechner	
 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?= <nuno.sa@analog.com>, 
 Andy Shevchenko	 <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-input@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 05:53:01 -0800
In-Reply-To: <20261222094123.30757-2-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
	 <20261222094123.30757-2-igallaecus@gmail.com>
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

On Tue, 2026-12-22 at 10:41 +0100, Ignacio Gallegos S=C3=A1nchez wrote:
> When a value is too large for an unsigned field, hid-core logs a
> warning
> and sends the low bits. For signed fields hid_set_field() returns an
> error
> instead.
>=20
> Every value that the sensor drivers write goes through
> sensor_hub_set_feature(), so this affects the report interval, the
> sensitivity, the report latency and the custom sensors. For example,
> writing a sensitivity of 70000 to a 16-bit field sets it to 4464 and
> returns success. If the low bits are 0, the sensor gets a 0, which
> selects
> the default in the case of the report interval.
>=20
> Return an error for unsigned fields too. The check only looks at the
> size
> of the field and not at its logical range, because there are sensors
> that
> adjust values out of that range themselves.
>=20

Some nits below.

> Signed-off-by: Ignacio Gallegos S=C3=A1nchez <igallaecus@gmail.com>
> ---
> =C2=A0drivers/hid/hid-sensor-hub.c | 19 +++++++++++++++----
> =C2=A01 file changed, 15 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-
> hub.c
> index 81c8e72..8ec0ba1 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -187,6 +187,17 @@ int sensor_hub_remove_callback(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0}
> =C2=A0EXPORT_SYMBOL_GPL(sensor_hub_remove_callback);
> =C2=A0
> +static int sensor_hub_set_field(struct hid_field *field, unsigned
> int offset,
> +				__s32 value)
> +{
> +	/* hid-core rejects these for signed fields, but truncates
> the others */
> +	if (field->logical_minimum >=3D 0 && field->report_size < 32
> &&
> +	=C2=A0=C2=A0=C2=A0 (u32)value >=3D BIT(field->report_size))
> +		return -EINVAL;
> +

Better to add
include <linux/bits.h>

> +	return hid_set_field(field, offset, (__force
> __s32)cpu_to_le32(value));

The return error value can be consistent in both cases (-EINVAL)
instead of -1 and -EINVAL.

Thanks,
Srinivas


> +}
> +
> =C2=A0int sensor_hub_set_feature(struct hid_sensor_hub_device *hsdev, u32
> report_id,
> =C2=A0			=C2=A0=C2=A0 u32 field_index, int buffer_size, void
> *buffer)
> =C2=A0{
> @@ -209,8 +220,8 @@ int sensor_hub_set_feature(struct
> hid_sensor_hub_device *hsdev, u32 report_id,
> =C2=A0	buffer_size =3D buffer_size / sizeof(__s32);
> =C2=A0	if (buffer_size) {
> =C2=A0		for (i =3D 0; i < buffer_size; ++i) {
> -			ret =3D hid_set_field(report-
> >field[field_index], i,
> -					=C2=A0=C2=A0=C2=A0 (__force
> __s32)cpu_to_le32(*buf32));
> +			ret =3D sensor_hub_set_field(report-
> >field[field_index],
> +						=C2=A0=C2=A0 i, *buf32);
> =C2=A0			if (ret)
> =C2=A0				goto done_proc;
> =C2=A0
> @@ -220,8 +231,8 @@ int sensor_hub_set_feature(struct
> hid_sensor_hub_device *hsdev, u32 report_id,
> =C2=A0	if (remaining_bytes) {
> =C2=A0		value =3D 0;
> =C2=A0		memcpy(&value, (u8 *)buf32, remaining_bytes);
> -		ret =3D hid_set_field(report->field[field_index], i,
> -				=C2=A0=C2=A0=C2=A0 (__force
> __s32)cpu_to_le32(value));
> +		ret =3D sensor_hub_set_field(report-
> >field[field_index], i,
> +					=C2=A0=C2=A0 value);
> =C2=A0		if (ret)
> =C2=A0			goto done_proc;
> =C2=A0	}
