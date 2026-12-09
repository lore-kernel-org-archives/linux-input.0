Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857360;
	b=qv/lM4JtddiJmyjKzeOLiX/gLHtuiA6X4p5QAC1BkKreQDQcDqleAZLTl3CMbCwHw1zG
	 WS1RiFgZQoLHFoUM1dc6kYmBqzutLFphmv1EyhKO5uNMKy928e2r9NpnML2dG0YvU71y0
	 bXyZKh+HDAJZkr8Gag0Q0oSKIB8OyIDJ+072uX7c6HS1SPkZUQnwNwknGXyUtPv4AsJkh
	 VTXrCt6dSBv7zwvre/a0ibqydDASa4H30FuY/qoL07rQnpjgXF2sWpADK46+vWW+VxAhV
	 Z+MtyIwk2ACVtRQh9FSBHT7nK993YE6qVpD0ETdhDBz4w+ODP+ugnyV+qbbyEA7sK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857360;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=a0qr9oKk9BhVHP/KzDAicVrDo2hk0IETehmO40aX1tU=;
	b=k8WsehF0qQQSZEy/lw6FRh8pWyYjdzM38xxmOjCjbUa+JGWP4M/95/XZKrZhEVYydEDi
	 QmnVFs2SWcxZlFC2djV1yzs+ZPeCTPGwoPoo7hKkl3Aq17AfJiPhxYjlIE8mqE/PPwQCt
	 cjaYKxQPTtrRmRcEdPc51Ye4GfOhJCo1+84hwsNGe+/YVSOJ9z2aenS5rWQGzUwsH8P1T
	 ggwUi/Wg0ACSOpfE1fF4lH3sJWBUh7MCX+oGFvJacX2Hb/uHbt3Sl93NsCxuHvUxCnRyy
	 rv5oNZ1+URriou0kAkHMauja12V4Oj21smjqqqwI2x/538y4/tCX2uSib2pqRqMXNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpmfvMBG;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BAA606A31A;
	Wed,  9 Dec 2026 23:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BAA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RpmfvMBG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796857359; x=1828393359;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=a0qr9oKk9BhVHP/KzDAicVrDo2hk0IETehmO40aX1tU=;
  b=RpmfvMBG9jVilbWLR6n9KIuUnSJlbX4ELOrfeKzbTTkovQW0lAJTCqyB
   eDrk40s656kjfYAopajI/M23kWpjNN26dgZlyfOo9cN9oNMDY4XwTRvv+
   WMqTs2iQGuL4iMQKtN8rvwqv6WCOgzqX2x3Uo2IWl+z2UkyL5bYXkyjZ9
   KrSTnfZNP6EJeAbgksrZOFe5UTC89qrsT3ePrqjRITlArXFvWMJJpr1Gl
   R6m62RvLIfBMrB+2Bx3ZcL3qdGnDSBo/PQXHn6IB0aDLOy3CWRfrzNR+b
   yIHTW5uIJarxFVfZvD05lQkuRamWQ+lApc46EgpDoT11yowA31mo4fP62
   Q==;
X-CSE-ConnectionGUID: ytQV6JscQ6eIqJS0l2r2Ug==
X-CSE-MsgGUID: TSja6UxNS1S8/QAKE5e7Qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5786253"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5786253"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:02:38 -0800
X-CSE-ConnectionGUID: TyJF3fXKQViSp1WMOyzFDQ==
X-CSE-MsgGUID: 8+iHou04T0KKB53s/+q+tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15544459"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.13]) ([10.124.221.13])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 15:02:38 -0800
Message-ID: <f29a44def3bce1cbb711d6c0bebbd9d57f926e32.camel@linux.intel.com>
Subject: Re: [PATCH 1/5] HID: hid-sensor-hub: Fix pending buffer race and
 unaligned access
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: LeVraiArdox <ardox@axos-project.com>, Jiri Kosina <jikos@kernel.org>, 
 Benjamin Tissoires
	 <bentiss@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: linux-input@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 15:02:36 -0800
In-Reply-To: <20261209185634.144123-2-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
	 <20261209185634.144123-2-ardox@axos-project.com>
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

On Wed, 2026-12-09 at 19:56 +0100, LeVraiArdox wrote:
> In sensor_hub_input_attr_get_raw_value(), hsdev->pending.raw_data and
> hsdev->pending.raw_size are read and freed without holding data-
> >lock,
> racing against concurrent input reports in sensor_hub_raw_event().
> Additionally, dereferencing raw_data directly as u16/s16/u32 assumes
> natural alignment on a kmalloc'd byte stream.
>=20
> Snapshot and clear the pending buffer pointers under data->lock
> before
> freeing, protect pending.status clearing in
> sensor_hub_input_attr_read_values(), and use get_unaligned_le16() /
> get_unaligned_le32() to decode multi-byte values safely.
>=20

Check this:

https://lore.kernel.org/all/20261127170712.3163443-5-lee@kernel.org/

Thanks,
Srinivas

> Signed-off-by: LeVraiArdox <ardox@axos-project.com>
> ---
> =C2=A0drivers/hid/hid-sensor-hub.c | 55 +++++++++++++++++++++++----------=
-
> --
> =C2=A01 file changed, 35 insertions(+), 20 deletions(-)
>=20
> diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-
> hub.c
> index 6470a290e..1905c1dda 100644
> --- a/drivers/hid/hid-sensor-hub.c
> +++ b/drivers/hid/hid-sensor-hub.c
> @@ -12,6 +12,7 @@
> =C2=A0#include <linux/list.h>
> =C2=A0#include <linux/hid-sensor-ids.h>
> =C2=A0#include <linux/hid-sensor-hub.h>
> +#include <linux/unaligned.h>
> =C2=A0#include "hid-ids.h"
> =C2=A0
> =C2=A0#define HID_SENSOR_HUB_ENUM_QUIRK	0x01
> @@ -335,7 +336,9 @@ int sensor_hub_input_attr_read_values(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0		else if (cycles < 0)
> =C2=A0			ret =3D cycles;
> =C2=A0
> +		spin_lock_irqsave(&data->lock, flags);
> =C2=A0		hsdev->pending.status =3D false;
> +		spin_unlock_irqrestore(&data->lock, flags);
> =C2=A0	}
> =C2=A0	mutex_unlock(hsdev->mutex_ptr);
> =C2=A0
> @@ -375,29 +378,41 @@ int sensor_hub_input_attr_get_raw_value(struct
> hid_sensor_hub_device *hsdev,
> =C2=A0	hid_hw_request(hsdev->hdev, report, HID_REQ_GET_REPORT);
> =C2=A0	mutex_unlock(&data->mutex);
> =C2=A0	if (flag =3D=3D SENSOR_HUB_SYNC) {
> +		u8 *raw_buf;
> +		int raw_sz;
> +
> =C2=A0		wait_for_completion_interruptible_timeout(
> =C2=A0						&hsdev-
> >pending.ready, HZ*5);
> -		switch (hsdev->pending.raw_size) {
> -		case 1:
> -			if (is_signed)
> -				ret_val =3D *(s8 *)hsdev-
> >pending.raw_data;
> -			else
> -				ret_val =3D *(u8 *)hsdev-
> >pending.raw_data;
> -			break;
> -		case 2:
> -			if (is_signed)
> -				ret_val =3D *(s16 *)hsdev-
> >pending.raw_data;
> -			else
> -				ret_val =3D *(u16 *)hsdev-
> >pending.raw_data;
> -			break;
> -		case 4:
> -			ret_val =3D *(u32 *)hsdev->pending.raw_data;
> -			break;
> -		default:
> -			ret_val =3D 0;
> -		}
> -		kfree(hsdev->pending.raw_data);
> +		spin_lock_irqsave(&data->lock, flags);
> +		raw_buf =3D hsdev->pending.raw_data;
> +		raw_sz =3D hsdev->pending.raw_size;
> +		hsdev->pending.raw_data =3D NULL;
> +		hsdev->pending.raw_size =3D 0;
> =C2=A0		hsdev->pending.status =3D false;
> +		spin_unlock_irqrestore(&data->lock, flags);
> +
> +		if (raw_buf) {
> +			switch (raw_sz) {
> +			case 1:
> +				if (is_signed)
> +					ret_val =3D *(s8 *)raw_buf;
> +				else
> +					ret_val =3D *(u8 *)raw_buf;
> +				break;
> +			case 2:
> +				if (is_signed)
> +					ret_val =3D
> (s16)get_unaligned_le16(raw_buf);
> +				else
> +					ret_val =3D
> get_unaligned_le16(raw_buf);
> +				break;
> +			case 4:
> +				ret_val =3D
> get_unaligned_le32(raw_buf);
> +				break;
> +			default:
> +				ret_val =3D 0;
> +			}
> +			kfree(raw_buf);
> +		}
> =C2=A0	}
> =C2=A0	mutex_unlock(hsdev->mutex_ptr);
> =C2=A0
