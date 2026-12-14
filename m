Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262247;
	b=uBTG5BfM5A1K5MpEM09+nddQ+5sx97SrZcWC8k0yJl1J2dEdJ6GGNnL8QfI4a38XGuGi
	 bBOX9D6cEUfLnBiFCOIuSUhc9Ak5cxJfIEwjN/UX5FMJ2e4fTNhR3b0E5ad/a6WliII1U
	 Hw1tT2664RKVBohLAd2eJ0xbAHazQsMM5N97jETjjX9G84f/v7CCbNcHiAYcqDOvNIva2
	 esOBKttgooMZhlqO1WZjMXMoIyL4cxc1Wl/hEwuenQ3gCa4cCeetM9Z3XCfg9h4339tjW
	 rv8UdVt+wLpOankG2pUzyJjBgXu9X/qp6vbJZWQVE7gVSk2sR/xLaOedRqC+5YP8Cyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262247;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=PiQ7MgqyM07fHbOQxVgJHV8A/CxLoscaUW1htDi3esg=;
	b=jrtdicDJe2LA2LvM6EBdS15IqSRyn78pJsJX33EzDzQ/UbSNzEx5yyDzEeMPOuhZP+V4
	 ZAp/1gzSTQHfLivrhaJ6mYXwDb91ZycaJyjfczdD/YPzOC7/V2mgTHHPTlkHsRYazoF5E
	 /lv4RyeDfegIVYGHkA8wMvsjUpmlUMuwsO1Of910jADqKLA2YuihUNwViaqRHzPf7HZeM
	 ac/Nc46OyjbTgusma3gJjLz+34fE44xDFKWpxYVOUY88xMIEgcT4j6zOIKMYJpXSZ5TAW
	 kR0pNOb4/JBEGjAZwANeNQOIArQw4XmDKxtUztJu/EuQq/78Dlh8ZgAXnTYPFr3tzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NqSGoF2M;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD740606A31D;
	Mon, 14 Dec 2026 15:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD740606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NqSGoF2M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797262247; x=1828798247;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=PiQ7MgqyM07fHbOQxVgJHV8A/CxLoscaUW1htDi3esg=;
  b=NqSGoF2MU9EcSxBjimNQS6OI1mjtHCgTAMJMcJ7jOBEGinHqxKN6IwrO
   XVGLqtljNe+J5MR3WV0/j3gYoU706fYpCjKDM/oFhBGcAYOM7+jVphps+
   +aqKVDqyb+C+MT4w1crOjgn+7alirD3RZTHYOcreiv+qI41u9txqKydaG
   Kc0hLXVs+CC3rYOGnpWfBW8MH0q0BBYsa3rFoN54aXF6V8h6/rHjdpoTG
   RbO3tQfhQtzxcOJoeYiXn2tgGPL9iM6rKhv96DCfQsul8n6O1QGwhNXfR
   Ws1wk09K+74keFczkmsito21lGRv8n8zUj5COVh/OSHlXxaKDQmgyRbLm
   A==;
X-CSE-ConnectionGUID: nzBiCq6VToOQzX1dP1djJA==
X-CSE-MsgGUID: BeTtF0oaQ5GtMeUSdIUD5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6273102"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6273102"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:30:46 -0800
X-CSE-ConnectionGUID: L+dt7889TGuRVy8sc/c80Q==
X-CSE-MsgGUID: hTDlRJ4aRH6As0A5N7+9qg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="18325382"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.239]) ([10.124.221.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:30:45 -0800
Message-ID: <606be0afbb807ee1d8a23e7baf5a2e0d2c991f8c.camel@linux.intel.com>
Subject: Re: [PATCH v2 3/3] iio: pressure: hid-sensor-press: Validate
 raw_len before reading samples
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Lee Jones <lee@kernel.org>, Jiri Kosina <jikos@kernel.org>, Jonathan
 Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?ISO-8859-1?Q?S=E1?=	 <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Sanjay Chitroda	 <sanjayembeddedse@gmail.com>, Archana
 Patni <archana.patni@intel.com>, 	linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 07:30:43 -0800
In-Reply-To: <20261213155700.3055130-4-lee@kernel.org>
References: <20261213155700.3055130-1-lee@kernel.org>
	 <20261213155700.3055130-4-lee@kernel.org>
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

On Sun, 2026-12-13 at 15:56 +0000, Lee Jones wrote:
> press_capture_sample() unconditionally dereferences raw_data as u32
> or
> s64 without checking raw_len, causing out-of-bounds reads on short
> HID
> reports.
>=20
> Handle 1-, 2-, and 4-byte pressure fields explicitly (returning -
> EINVAL
> on unsupported lengths), and require raw_len =3D=3D sizeof(s64) for
> timestamps.
>=20
> Fixes: f64a799b8a49 ("iio: hid-sensors: Added Pressure Sensor
> driver")
> Closes:
> https://sashiko.dev/#/bug/linux-47e5af2a-d772-46e3-a9ec-eef6a3b60420
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

> ---
>=20
> v1 =3D> v2:
> =C2=A0- Use an explicit case 4: with default: return -EINVAL and require
> =C2=A0=C2=A0 raw_len =3D=3D sizeof(s64) for timestamps, per Jonathan Came=
ron
>=20
> =C2=A0drivers/iio/pressure/hid-sensor-press.c | 20 ++++++++++++++++++--
> =C2=A01 file changed, 18 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/iio/pressure/hid-sensor-press.c
> b/drivers/iio/pressure/hid-sensor-press.c
> index 8b41e1461993..2df8275e0432 100644
> --- a/drivers/iio/pressure/hid-sensor-press.c
> +++ b/drivers/iio/pressure/hid-sensor-press.c
> @@ -8,6 +8,7 @@
> =C2=A0#include <linux/platform_device.h>
> =C2=A0#include <linux/module.h>
> =C2=A0#include <linux/slab.h>
> +#include <linux/unaligned.h>
> =C2=A0#include <linux/hid-sensor-hub.h>
> =C2=A0#include <linux/iio/iio.h>
> =C2=A0#include <linux/iio/buffer.h>
> @@ -181,12 +182,27 @@ static int press_capture_sample(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0
> =C2=A0	switch (usage_id) {
> =C2=A0	case HID_USAGE_SENSOR_ATMOSPHERIC_PRESSURE:
> -		press_state->scan.press_data =3D *(u32 *)raw_data;
> +		switch (raw_len) {
> +		case 1:
> +			press_state->scan.press_data =3D *(u8
> *)raw_data;
> +			break;
> +		case 2:
> +			press_state->scan.press_data =3D
> get_unaligned_le16(raw_data);
> +			break;
> +		case 4:
> +			press_state->scan.press_data =3D
> get_unaligned_le32(raw_data);
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> =C2=A0		ret =3D 0;
> =C2=A0		break;
> =C2=A0	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
> +		if (raw_len !=3D sizeof(s64))
> +			return -EINVAL;
> =C2=A0		press_state->timestamp =3D
> hid_sensor_convert_timestamp(
> -			&press_state->common_attributes, *(s64
> *)raw_data);
> +			&press_state->common_attributes,
> +			get_unaligned_le64(raw_data));
> =C2=A0		break;
> =C2=A0	default:
> =C2=A0		break;
