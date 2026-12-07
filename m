Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651107;
	b=C8I0K+fEDPD/UMao46qa8WnGl3S2jHpQWX5no2aD1VBNckVs90xVmtgoGXiPow9hrTaY
	 QS/DnmZm4ZHQOCInm+FtytP8X7UnDrzHmlICxgN+5MbFREI+KGHVGvZ1jQyrswMgJUlVy
	 sgCsIJdhIpvDF/66jGu8z3wp2W+Ho89wyFxpJNg6PKHH+z//yyHN2iEsg49XZ9JfyuSLw
	 G+fk077dfrAi/1CEwd5A0psVLEB41oeKeveuUdYy7mMxvlskTZaouFGLOhimGKgIcUT8l
	 L5XNBUzNyefGyKpaGk5kcGxhftOW9aYhsbysLgFwk3s4bQ28vTIoBS7GiXeU50jJrEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651107;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=NFlC6HmlxZs8NRyCSqLbtDHJgGG9lhZv2+98KrtQ5Yw=;
	b=qVBkXRTnAjyLoYHvRPqncumjHNshMp9H5ISjOvX5HQ0N5HFYpWO6aWcqFPRuR0eqDs8p
	 POwjFgI9wWlnKpz+5/Hh9STPWjlSJSeaTQlOprINAJTYMp5sVACNGfilVO/oBhVI8mANh
	 ManpEMALcNdkV7NsLRlwBzN0in1J3YFi3+Wecdf/nEA5ruh0im8BgT2eBg3BsXaOqGqNR
	 67NzWcEal8F4ii0n5ysDBh27/kK7L65TWNCSKqQoH8XEiFVmIH1G26DLp+gCaUQIMKYfO
	 CPb0bcM6LGlfrbN0ZQUMaEsQq1m1wqG33J+b8yQ1lSPN+7c+3dRvpZcwZ//orSyl5IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og6ukB6z;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EEA3606A68B;
	Mon,  7 Dec 2026 13:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EEA3606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Og6ukB6z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796651107; x=1828187107;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=NFlC6HmlxZs8NRyCSqLbtDHJgGG9lhZv2+98KrtQ5Yw=;
  b=Og6ukB6zXGW9tFZM1k8aWVX4xQanMbAQGR50/OsGA05hVHNQtseDTe8g
   kKGzFA13fILBFhsbmLjzlGH7R3kWCrlkYztt+ls4sCvb3koXbdTUb0sF3
   EADx5FOxH3L3Kntrl6A68Ynprjxf7zi8pKl/+qnoW15kpXJ+FzDvBkuzp
   jSoyjs2jX6jzVaPQBrnHc9BbfWwi6XiTOEciSvW2smH8w5TepFyhUjYUH
   C/SjqhF8uDJObBE7XbGNFwF5ddjmQWdc0nnZMrIOEJ9FDbbADvhlBeG4W
   oVVuVcGXpHDHNKH5GKYrYAqEhaXxpN+28HDo5VTtWByfNeChW34nFH+23
   A==;
X-CSE-ConnectionGUID: M6s/X5ExRuiSdGCUsHNBVw==
X-CSE-MsgGUID: gNfQ75wsTGGd2VULt7gklg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5474063"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5474063"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:45:06 -0800
X-CSE-ConnectionGUID: IPIjLZMOTD6jepu6AE3DLQ==
X-CSE-MsgGUID: 3/baYgl2TnWh89R4BiJCtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14566836"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.220.129]) ([10.124.220.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:45:05 -0800
Message-ID: <4ffa13d9d2a1db83dfc4de151d9f245aae411d42.camel@linux.intel.com>
Subject: Re: [PATCH] HID: sensor-hub: Fix report 17 interval size on Chicony
 04f2:b872
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Jonathan Cameron <jic23@kernel.org>, Shan Rizvi <shan@rizvi.nu>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 	linux-input@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Chia-Lin Kao <acelan.kao@canonical.com>, 
	stable@vger.kernel.org
Date: Mon, 07 Dec 2026 05:45:02 -0800
In-Reply-To: <20261206212300.2d7e0aa0@jic23-hlaptop>
References: <20261203153842.565409-1-shan@rizvi.nu>
	 <20261206212300.2d7e0aa0@jic23-hlaptop>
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

On Sun, 2026-12-06 at 21:23 +0000, Jonathan Cameron wrote:
> On Thu,=C2=A0 3 Dec 2026 10:38:42 -0500
> Shan Rizvi <shan@rizvi.nu> wrote:
>=20
> > On the Chicony HP 5MP Camera sensor hub (04f2:b872, bcdDevice
> > 0x1020,
> > HP OmniBook X Flip 16 8EA2, BIOS F.07), probing the secondary
> > proximity
> > sensor (feature report 17) via iio_info or iio-sensor-proxy stalls
> > runtime PM resume for hours.
>=20
> This is too much detail.
>=20
> All we really need is that it reports the wrong size and that the
> symptom
> of misaligned parsing is that we get a very wrong timing value
> leading
> to runtime PM stall for hours.
>=20
> >=20
> > All byte offsets below include the leading report ID at byte 0.
> > Report
> > 17 declares Report Interval (usage 0x030e) and Minimum Report
> > Interval
> > (usage 0x0304) as 32-bit fields for a 122-byte report. On the wire,
> > GET_REPORT returns 120 bytes: a 16-bit Report Interval at bytes
> > 6..7
> > followed immediately by the 32-bit Minimum Report Interval (100 ms)
> > at
> > bytes 8..11 and the remaining fields, shifting every subsequent
> > field
> > left by two bytes (including Friendly Name and Persistent Unique
> > ID):
> >=20
> > =C2=A0 parsed at declared offsets (bytes 26..57): "P AI SENSOR"
> > =C2=A0 actual wire layout=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 (bytes 24..55): "HP AI SENSOR"
> >=20
> > Because hid-sensor-hub parses Report Interval as 32 bits, the
> > default
> > wire bytes (d0 07 64 00) decode as 6,555,600 ms instead of 2000 ms,
> > causing in_proximity0_sampling_frequency to read 0.000100 and
> > stalling
> > hid-sensor-trigger's runtime PM resume in
> > msleep_interruptible(poll_value * 2) for ~3.64 hours. On the write
> > path,
> > hid-sensor-hub likewise constructs a 122-byte SET_REPORT with every
> > field after Report Interval shifted right by two bytes. Because
> > this
> > device exposes working ALS (report 10) and primary proximity
> > (report 1)
> > sensors, adding 04f2:b872 to hid_ignore_list would regress working
> > sensors.
> >=20
> > Fix report 17's Report Size (32 -> 16) and Logical Maximum
> > (0x7fffffff -> 0x0000ffff) in-place in sensor_hub_report_fixup(),
> > matching the 1846-byte descriptor and the 18-byte item sequence at
> > offset 1553.
> >=20
> > Tested on kernel 7.2.15 with stock hid-sensor-trigger:
> > in_proximity0_sampling_frequency reads 0.500000 and round-trips
> > across
> > 10, 1, and 0.5 Hz; raw HIDIOCGFEATURE dumps confirm SET_REPORT
> > updates
> > bytes 6..7 without altering trailing fields; warm reads of
> > in_proximity0_raw return a live value (~212 ms) without stalling
> > runtime PM resume. After runtime autosuspend, a raw read can still
> > hit
> > the pre-existing 5 s completion timeout in
> > sensor_hub_input_attr_get_raw_value() (returning 0), which is a
> > separate issue not addressed by this patch. Primary proximity and
> > ALS
> > continue working.
>=20
> Move this bit under the ---=C2=A0 Testing stuff doesn't need to be in the
> commit log unless the situation is very unusual and so changed how
> the
> patch was written.=C2=A0 It is useful for review discussion though.
>=20
>=20
> >=20
> > Link:
> > https://lore.kernel.org/r/179591783777.39.15448655394533903125@rizvi.nu
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Shan Rizvi <shan@rizvi.nu>
> > ---
> > Notes:
> > - Based on hid.git for-next; runtime-tested on 7.2.15 against stock
> > =C2=A0 hid-sensor-trigger.
> > - In the linked thread, Srinivas noted he plans to send a generic
> > =C2=A0 hid-sensor-trigger poll-interval clamp. Even with trigger-side
> > =C2=A0 clamping, report 17 still needs this descriptor fixup so
> > GET_REPORT
> > =C2=A0 and SET_REPORT field offsets align.
> > - Kept in-kernel in sensor_hub_report_fixup() rather than HID-BPF
> > =C2=A0 because probing this sensor can stall runtime PM resume for hour=
s
> > on
> > =C2=A0 systems without udev-hid-bpf installed.
> > =C2=A0drivers/hid/hid-ids.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=
=C2=A0 1 +
> > =C2=A0drivers/hid/hid-sensor-hub.c | 28 ++++++++++++++++++++++++++++
> > =C2=A02 files changed, 29 insertions(+)
> >=20
> > diff --git a/drivers/hid/hid-ids.h b/drivers/hid/hid-ids.h
> > index f841667..a6d84a7 100644
> > --- a/drivers/hid/hid-ids.h
> > +++ b/drivers/hid/hid-ids.h
> > @@ -349,6 +349,7 @@
> > =C2=A0#define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA	0xb824
> > =C2=A0#define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA2	0xb82c
> > =C2=A0#define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA3	0xb882
> > +#define USB_DEVICE_ID_CHICONY_HP_5MP_CAMERA4	0xb872
> > =C2=A0
> > =C2=A0#define USB_VENDOR_ID_CHUNGHWAT		0x2247
> > =C2=A0#define USB_DEVICE_ID_CHUNGHWAT_MULTITOUCH	0x0001
> > diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-
> > hub.c
> > index 2a7f247..8fdee5a 100644
> > --- a/drivers/hid/hid-sensor-hub.c
> > +++ b/drivers/hid/hid-sensor-hub.c
> > @@ -674,6 +674,34 @@ static const __u8
> > *sensor_hub_report_fixup(struct hid_device *hdev, __u8 *rdesc,
> > =C2=A0		rdesc[917] =3D rdesc[938] =3D rdesc[959] =3D 0xff;
> > =C2=A0	}
> > =C2=A0
> > +	/*
> > +	 * Chicony HP 5MP Camera (04f2:b872) declares report 17's
> > Report
> > +	 * Interval (usage 0x030e) as 32-bit, but firmware sends
> > and expects
> > +	 * 16 bits (119-byte feature payload instead of 121). Fix
> > Report Size
> > +	 * and Logical Maximum so report 17 matches the wire
> > layout.
> > +	 */
> > +	if (hdev->vendor =3D=3D USB_VENDOR_ID_CHICONY &&
> > +	=C2=A0=C2=A0=C2=A0 hdev->product =3D=3D USB_DEVICE_ID_CHICONY_HP_5MP_=
CAMERA4
> > &&
> > +	=C2=A0=C2=A0=C2=A0 *rsize =3D=3D 1846) {
> > +		static const __u8 report17_interval[] =3D {
> > +			0x0a, 0x0e, 0x03,=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 /* Usage
> > (Report Interval) */
> > +			0x15, 0x00,=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Logical
> > Minimum (0) */
> > +			0x27, 0xff, 0xff, 0xff, 0x7f, /* Logical
> > Maximum (0x7fffffff) */
> > +			0x75, 0x20,=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Report
> > Size (32) */
> > +			0x95, 0x01,=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Report
> > Count (1) */
> > +			0x55, 0x00,=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Unit
> > Exponent (0) */
> > +			0xb1, 0x02,=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Feature
> > (Data,Var,Abs) */
> > +		};
> > +
> > +		if (!memcmp(&rdesc[1553], report17_interval,
> > +			=C2=A0=C2=A0=C2=A0 sizeof(report17_interval))) {
> > +			hid_info(hdev, "fixing up Chicony HP 5MP
> > Camera report 17 interval size\n");
> > +			rdesc[1561] =3D 0x00;
> > +			rdesc[1562] =3D 0x00;
> > +			rdesc[1564] =3D 0x10;
> > +		}
> > +	}

This is not unusual to fix up like this as we had to do for ThinkPad.
My fix is still required for better handling of long report interval.

Thanks,
Srinivas


> > +
> > =C2=A0	return rdesc;
> > =C2=A0}
> > =C2=A0
> > base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
