Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262202;
	b=1HyVVCqsoH2vF5OKP1YwWgm6+7zR5ZAPyGXxfj/aKsdMpBj4PAvRNDNlcJbjSF1r1p0b
	 rYyFjD88B5gKBxsUdB7P6YRN+hKAdTI+NDoLU3E/cMNwMFqfRyehN/3DKjdxuUvRrr8DK
	 uTe3v0I/SBUhbS366MavRJgrPbAkVjPt8emUwu/1YcvpaPUFLLXAOpaiWA4RdHhG6MH6+
	 BpdsZRH4Jbk6Sug0CXDjLS9VIPoXJwEPQ+Kaj/cLMEF5j0xSvrLpT5DtzAW5ScpFGdMBG
	 Gk0wkRH5zKu2+vT9TISP6TBXTmRWvNJ44klVyI4NKNOTdvuZYXsfGIt7rnL0kmmInVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262202;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=i9UBBfoXHNn+MzlGrwRLuXVUL0HKtQggIr3rLviHRRs=;
	b=bMbY9GDlZFBfJPx9xVBtLXUVKGRLinnvtrWRXjZPSyI+RapjITL0J4kVHhZSsELNZbI5
	 lbvjJCoDHLyi+ddJTCji2eaxCWifPFQtsBmlJAcatrhayRWGErw74ofunDkn43MX2DMt+
	 Ovv85CFuXW3wxhE6ToV9qwBp3q9HPjbbtt1OYThBhZ9Rizgk1w2uRr6mBHNNKWGhqMAaK
	 q7cC+lObsWxG2QQoOONz+TB8MuAccGXpyYKckPBbBgHWCDh+/ChOIs0bbhpzZ1ruopzHh
	 4HbuMh1j0FYYHNb0XnqgJgK8sPKBJnM2nPHytwXKfK3TL+YgG9f1a29g7SC17ickmyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bZZMlLWy;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0361860A261F;
	Mon, 14 Dec 2026 15:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0361860A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bZZMlLWy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797262202; x=1828798202;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=i9UBBfoXHNn+MzlGrwRLuXVUL0HKtQggIr3rLviHRRs=;
  b=bZZMlLWyRBlLWYa9a72ai5ouTWWC6ezlmCaIkIEPxzLAPm1MM/rBYjR/
   TbGfQJuq/IFFML9UgDxI5m8Tkz16kYmE0HPBv3OpzRNTWXwqHHdgUSBKF
   bF11Qn2dWBeTHaJoggPIO9nw+tchdY+1A459m8P0Vd7KL/wXynUOB134h
   afBbN0FIQL0KJ6775rY8GgrGWKZ6VPi4rTWQu5+OVqq/IFUJxLlsLggTU
   XaiBgGX8TVZVEcehas5UsTaHtwgMsaXDU5eIRK0uye/g6w3qZBznkcyKc
   w7xnhV5pCqHmAMMngy0u4UPt0tjwBIcd9dJwBe5Iu49bjdHnzXOc7Evo6
   w==;
X-CSE-ConnectionGUID: wPae6wMsQSy9+GICHdrfYA==
X-CSE-MsgGUID: FL6giqoWRt6hLysGgqXoWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6311934"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6311934"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:30:01 -0800
X-CSE-ConnectionGUID: p+9vXVNdToa245ww2sWwbA==
X-CSE-MsgGUID: GrpiDx0HQRaVi3g8aH8QwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16879038"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.239]) ([10.124.221.239])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:30:00 -0800
Message-ID: <60f581b66300651c69affc696549ad0a45081671.camel@linux.intel.com>
Subject: Re: [PATCH v2 2/3] iio: gyro: hid-sensor-gyro-3d: Validate raw_len
 before reading samples
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Lee Jones <lee@kernel.org>, Jiri Kosina <jikos@kernel.org>, Jonathan
 Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno
 =?ISO-8859-1?Q?S=E1?=	 <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Sanjay Chitroda	 <sanjayembeddedse@gmail.com>, Ye Xiang
 <xiang.ye@intel.com>, 	linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Mon, 14 Dec 2026 07:29:58 -0800
In-Reply-To: <20261213155700.3055130-3-lee@kernel.org>
References: <20261213155700.3055130-1-lee@kernel.org>
	 <20261213155700.3055130-3-lee@kernel.org>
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
> gyro_3d_capture_sample() unconditionally dereferences raw_data as u32
> or s64 without checking raw_len, causing out-of-bounds reads on short
> HID reports.
>=20
> Handle 1-, 2-, and 4-byte angular velocity fields explicitly
> (returning
> -EINVAL on unsupported lengths), and require raw_len =3D=3D sizeof(s64)
> for
> timestamps.
>=20
> Fixes: c5bdbef704ba ("iio: hid-sensors: Added Gyroscope 3D")
> Fixes: 4648cbd8fb92 ("iio: hid-sensor-gyro-3d: Add timestamp
> channel")
> Closes:
> https://sashiko.dev/#/bug/linux-ef1197d9-893b-4f37-b000-9abb089ea4fd
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

> ---
>=20
> v1 =3D> v2:
> =C2=A0- Use an explicit case 4: with default: return -EINVAL and require
> =C2=A0=C2=A0 raw_len =3D=3D sizeof(s64) for timestamps, per Jonathan Came=
ron
> =C2=A0- Add Fixes tag for the timestamp channel commit
>=20
> =C2=A0drivers/iio/gyro/hid-sensor-gyro-3d.c | 29 ++++++++++++++++++++++--=
-
> --
> =C2=A01 file changed, 24 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/iio/gyro/hid-sensor-gyro-3d.c
> b/drivers/iio/gyro/hid-sensor-gyro-3d.c
> index 6c1437578221..eb2963a826b4 100644
> --- a/drivers/iio/gyro/hid-sensor-gyro-3d.c
> +++ b/drivers/iio/gyro/hid-sensor-gyro-3d.c
> @@ -8,6 +8,7 @@
> =C2=A0#include <linux/platform_device.h>
> =C2=A0#include <linux/module.h>
> =C2=A0#include <linux/slab.h>
> +#include <linux/unaligned.h>
> =C2=A0#include <linux/hid-sensor-hub.h>
> =C2=A0#include <linux/iio/iio.h>
> =C2=A0#include <linux/iio/buffer.h>
> @@ -206,18 +207,36 @@ static int gyro_3d_capture_sample(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0	switch (usage_id) {
> =C2=A0	case HID_USAGE_SENSOR_ANGL_VELOCITY_X_AXIS:
> =C2=A0	case HID_USAGE_SENSOR_ANGL_VELOCITY_Y_AXIS:
> -	case HID_USAGE_SENSOR_ANGL_VELOCITY_Z_AXIS:
> +	case HID_USAGE_SENSOR_ANGL_VELOCITY_Z_AXIS: {
> +		u32 sample_data;
> +
> +		switch (raw_len) {
> +		case 1:
> +			sample_data =3D *(u8 *)raw_data;
> +			break;
> +		case 2:
> +			sample_data =3D get_unaligned_le16(raw_data);
> +			break;
> +		case 4:
> +			sample_data =3D get_unaligned_le32(raw_data);
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> =C2=A0		offset =3D usage_id -
> HID_USAGE_SENSOR_ANGL_VELOCITY_X_AXIS;
> =C2=A0		gyro_state->scan.gyro_val[CHANNEL_SCAN_INDEX_X +
> offset] =3D
> -				*(u32 *)raw_data;
> +			sample_data;
> =C2=A0		ret =3D 0;
> -	break;
> +		break;
> +	}
> =C2=A0	case HID_USAGE_SENSOR_TIME_TIMESTAMP:
> +		if (raw_len !=3D sizeof(s64))
> +			return -EINVAL;
> =C2=A0		gyro_state->timestamp =3D
> =C2=A0			hid_sensor_convert_timestamp(&gyro_state-
> >common_attributes,
> -						=C2=A0=C2=A0=C2=A0=C2=A0 *(s64
> *)raw_data);
> +						=C2=A0=C2=A0=C2=A0=C2=A0
> get_unaligned_le64(raw_data));
> =C2=A0		ret =3D 0;
> -	break;
> +		break;
> =C2=A0	default:
> =C2=A0		break;
> =C2=A0	}
