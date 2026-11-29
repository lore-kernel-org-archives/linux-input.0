Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974863;
	b=G11RkHFNaPFBKRVRj7u8yJW1Tt86oFxC6/6sehJPv1vSu3XOTp891+4QrvvUiiOyUmJr
	 Vp95THJZ1eTkdT8+Sxb6XZobcKGSDD3eJ5W32JF6ketsfn1RLnTnqSuf9jDUfXk6R6IZu
	 t3SdAcBMLMIOSeK1RKskdU932aONKRjgYpT4nQRI2rfDhHGXvEhRRa7n+fU3c/Exoz1LU
	 HfdA90QNogx0XhUwQqlHLe2TQE1QY+A8T+rtUg3cUVSXZI/Vy8Ej/KhnniP9soVvvsdKn
	 iGkF65UF77rbY9CXMwd1I568gA0I3+HeWBAKmdV54sKFHtFd+9UjoiFEzX/+ZMYvZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974863;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:User-Agent:
	 MIME-Version;
	bh=RtjDwW+t2rJncOONJJJJJ3GpA/L+IlNJJUBNBB5QGYM=;
	b=DIZl6AGnFX97tZ/oiGWtuucGfI8NXFopLcVKrXeSdjKN7WicNrDR4emfxuJfKL2c91tw
	 pBu5TDB6t1vqF5BjpzJVlj3vP4q5vIzQi5L4rUxfW+trDzi5XT+GUVjKrdgvAPC6h9n8b
	 cm+YyHPVXo9w006KugNQ4iAS7kvw82lZImFHssyiATs/kWDip/uBRfXJIt2a4B41sy/Bd
	 TJ1FeYd7qIOvNj3PovOFMrAzVs+vDZ0giFvgQDf/O04Bo1yfbiIFkxoBS6jOxHd904y4l
	 5+QQ0NyYGCUJ4nfOj4LDzVdlSBBwIlX3mUJbeBJDtqFBBAN1z4mVuB/u7rCSMoaLdww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nMpgEhgs;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D709606A31C;
	Sun, 29 Nov 2026 17:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D709606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nMpgEhgs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795974862; x=1827510862;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:mime-version;
  bh=UZlg6aWMTwEHO65fuA98jrnqdlG1LoD1L04oeHn56sY=;
  b=nMpgEhgs8VnPILvXg1GrJ7qlpZwSfoH5jhrH16gRIHYtfIINNs13dfuG
   xpnytNyRx91zlCBAcTD4jGT1Y/UIgDU+rEeJ0ODY8wXYDByKY1tQfuOzN
   UUk4rIVrN77vlvdVOFcKrbv75CL5+2NTShSf1l+gOuGOWlrIec7pIQEIR
   1HKjp2OlG3RvJKYtlVS3WpiKW/BQ8NGwkDPJWzvIIy9Ug+WFz47s+8jmy
   StQmT29Nz4bfI1rgkqgAns8oMoh9DQQP65O6vsUxGxHxVvraZUGl3WkRF
   ajgvKnHkCcr3zxkqaH4ESnLU0OBKj6Ecq9RlnpsHKhEM5eXai99CLuS2h
   w==;
X-CSE-ConnectionGUID: IYfMVxyfQKuqbeWMCCwhxw==
X-CSE-MsgGUID: wVWAbS82Qii9gh/a8CNtvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4659251"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="diff'?scan'208";a="4659251"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 09:54:21 -0800
X-CSE-ConnectionGUID: RvRsPzQCSY6uz3MGyU9o7g==
X-CSE-MsgGUID: XtWfyuspS76bKtwufnvJKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="diff'?scan'208";a="13072797"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.96]) ([10.124.221.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 09:54:21 -0800
Message-ID: <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped
 msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony
 04F2:B872 secondary proximity sensor
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Shan Rizvi <shan@rizvi.nu>, Jonathan Cameron <jic23@kernel.org>, Jiri
 Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
Date: Sun, 29 Nov 2026 09:54:19 -0800
In-Reply-To: <179597320466.39.13133294134105261462@rizvi.nu>
References: <179591783777.39.15448655394533903125@rizvi.nu>
	 <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com>
	 <179597320466.39.13133294134105261462@rizvi.nu>
Content-Type: multipart/mixed; boundary="=-o4EgvwWKt/fw62YrLeX7"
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

--=-o4EgvwWKt/fw62YrLeX7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2026-11-29 at 12:26 -0500, Shan Rizvi wrote:
> On Sun, 2026-11-29 at 06:37 -0800, Srinivas Pandruvada wrote:
> > Try this:
> >=20
> > Replace:
> > =C2=A0=C2=A0=C2=A0 if (state && poll_value)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 msleep_interruptible(poll_va=
lue * 2);
> >=20
> > with
> >=20
> > if (state && poll_value > 0) {
> > 	unsigned long max_sleep_ms =3D 120 * MSEC_PER_SEC;
> > 	unsigned long sleep_ms;
> >=20
> > 	if (IS_ENABLED(CONFIG_DETECT_HUNG_TASK) &&
> > 	=C2=A0=C2=A0=C2=A0 CONFIG_DEFAULT_HUNG_TASK_TIMEOUT > 0)
> > 		max_sleep_ms =3D CONFIG_DEFAULT_HUNG_TASK_TIMEOUT *
> > MSEC_PER_SEC;
> >=20
> > 	if (poll_value * 2 > max_sleep_ms)
> > 		return -EIO;
> >=20
> > 	sleep_ms =3D min_t(u64, (u64)poll_value * 2, max_sleep_ms);
> > 	msleep_interruptible(sleep_ms);
> > }
>=20
> Thanks for the quick reply!
>=20
> I built and tested this on the HP 8EA2 laptop (with (u64)poll_value *
> 2
> in the if condition as well, since poll_value is s32 and REPORT_ID 17
> declares max=3D2147483647, so s32 * 2 could overflow).
>=20
> Good news:
> - The multi-hour stall and rpm_resume() D-state hang on
> =C2=A0 HID-SENSOR-200011.6.auto are gone, and the working 10 Hz proximity
> =C2=A0 sensor (HID-SENSOR-200011.3.auto) and ALS (HID-SENSOR-
> 200041.4.auto)
> =C2=A0 continue to work normally.
>=20
> However, testing turned up a side effect from returning -EIO inside
> _hid_sensor_power_state():
>=20
> Every read of HID-SENSOR-200011.6.auto now triggers a runtime PM
> underflow in dmesg:
>=20
> =C2=A0 hid_sensor_prox HID-SENSOR-200011.6.auto: Runtime PM usage count
> underflow!
>=20
> Tracing why:
> 1. drivers/iio/light/hid-sensor-prox.c:prox_read_raw() (lines 93,
> 103)
> =C2=A0=C2=A0 calls hid_sensor_power_state(..., true) without checking the
> return
> =C2=A0=C2=A0 value, proceeds into sensor_hub_input_attr_get_raw_value() (=
~5s
> sync
> =C2=A0=C2=A0 timeout -> returns 0), and then unconditionally calls
> =C2=A0=C2=A0 hid_sensor_power_state(..., false). Because
> =C2=A0=C2=A0 pm_runtime_resume_and_get() already dropped the usage count =
on -
> EIO,
> =C2=A0=C2=A0 the paired pm_runtime_put_autosuspend() underflows on every =
read.
> 2. Returning -EIO at line 146 also runs after
> sensor_hub_device_open(),
> =C2=A0=C2=A0 atomic_inc(&st->data_ready), powering the sensor to D0/ALL_E=
VENTS,
> =C2=A0=C2=A0 and atomic_inc(&st->user_requested_state) in
> hid_sensor_power_state()
> =C2=A0=C2=A0 without unwinding them on the error path (affecting callers =
like
> =C2=A0=C2=A0 buffer_postenable() that do check the return value), and lat=
ches
> =C2=A0=C2=A0 dev->power.runtime_error =3D -EIO.
>=20
> Two small additional notes:
> - Capping sleep_ms to CONFIG_DEFAULT_HUNG_TASK_TIMEOUT (120s) could
> =C2=A0 still let a concurrent reader in rpm_resume() trip the 120s hung-
> task
> =C2=A0 warning if a device reports e.g. poll_value =3D 60000 ms; capping
> lower
> =C2=A0 (or returning 0 after a smaller clamped sleep, e.g. a few seconds)
> =C2=A0 would avoid both the hung-task warning and the -EIO
> unwind/underflow
> =C2=A0 issues above.
> - While unloading the unpatched stock module before this test,
> =C2=A0 modprobe -r hid_sensor_prox also hit the same multi-hour
> =C2=A0 msleep_interruptible() stall via __device_release_driver() ->
> =C2=A0 pm_runtime_get_sync() -> hid_sensor_runtime_resume() once runtime
> PM
> =C2=A0 had previously been enabled on HID-SENSOR-200011.6.auto (woken by
> =C2=A0 SIGINT).
>=20
> Would you prefer:
> (a) clamping the sleep in _hid_sensor_power_state() and returning 0
> =C2=A0=C2=A0=C2=A0 (no runtime PM error/underflow, e.g. capping at a few =
seconds or
> =C2=A0=C2=A0=C2=A0 half of hung_task timeout), or



> (b) keeping the -EIO rejection, checking poll_value before
> =C2=A0=C2=A0=C2=A0 sensor_hub_device_open() (and decrementing user_reques=
ted_state
> on
> =C2=A0=C2=A0=C2=A0 failure), plus checking hid_sensor_power_state() retur=
n values in
> =C2=A0=C2=A0=C2=A0 hid-sensor-prox (and other hid-sensor-* callers)?
>=20
This may be better. Try the attached:

Thanks,
Srinivas

> Happy to test either approach on this hardware and send a patch if
> you'd
> like.
>=20
> Thanks,
> Shan Rizvi

--=-o4EgvwWKt/fw62YrLeX7
Content-Disposition: attachment; filename="invalid_sensor.diff"
Content-Transfer-Encoding: base64
Content-Type: text/x-patch; name="invalid_sensor.diff"; charset="UTF-8"

ZGlmZiAtLWdpdCBhL2RyaXZlcnMvaWlvL2NvbW1vbi9oaWQtc2Vuc29ycy9oaWQtc2Vuc29yLWF0
dHJpYnV0ZXMuYyBiL2RyaXZlcnMvaWlvL2NvbW1vbi9oaWQtc2Vuc29ycy9oaWQtc2Vuc29yLWF0
dHJpYnV0ZXMuYwppbmRleCBjYjc3MTM2NDZlMjEuLmI5OTViYmUwODExZiAxMDA2NDQKLS0tIGEv
ZHJpdmVycy9paW8vY29tbW9uL2hpZC1zZW5zb3JzL2hpZC1zZW5zb3ItYXR0cmlidXRlcy5jCisr
KyBiL2RyaXZlcnMvaWlvL2NvbW1vbi9oaWQtc2Vuc29ycy9oaWQtc2Vuc29yLWF0dHJpYnV0ZXMu
YwpAQCAtNTE4LDYgKzUxOCwxOCBAQCBpbnQgaGlkX3NlbnNvcl9wYXJzZV9jb21tb25fYXR0cmli
dXRlcyhzdHJ1Y3QgaGlkX3NlbnNvcl9odWJfZGV2aWNlICpoc2RldiwKIAlpbnQgaTsKIAogCWhp
ZF9zZW5zb3JfZ2V0X3JlcG9ydGluZ19pbnRlcnZhbChoc2RldiwgdXNhZ2VfaWQsIHN0KTsKKwl2
YWx1ZSA9CWhpZF9zZW5zb3JfcmVhZF9wb2xsX3ZhbHVlKHN0KTsKKwlpZiAodmFsdWUgPiAwKSB7
CisJCXVuc2lnbmVkIGxvbmcgbWF4X3NsZWVwX21zID0gMTIwICogTVNFQ19QRVJfU0VDOyAvKiBk
ZWZhdWx0IGh1bmcgdGFzayB0aW1lb3V0ICovCisKKwkJaWYgKElTX0VOQUJMRUQoQ09ORklHX0RF
VEVDVF9IVU5HX1RBU0spICYmIENPTkZJR19ERUZBVUxUX0hVTkdfVEFTS19USU1FT1VUID4gMCkK
KwkJCW1heF9zbGVlcF9tcyA9IENPTkZJR19ERUZBVUxUX0hVTkdfVEFTS19USU1FT1VUICogTVNF
Q19QRVJfU0VDOworCisJCWlmICh2YWx1ZSAqIDIgPj0gbWF4X3NsZWVwX21zKSB7CisJCQloaWRf
ZXJyKGhzZGV2LT5oZGV2LCAiSW52YWxpZCBzYW1wbGluZyBpbnRlcnZhbCwgd2lsbCBjYXVzZSB0
YXNrIGhhbmdzXG4iKTsKKwkJCXJldHVybiAtRUlOVkFMOworCQl9CisJfQogCiAJc2Vuc29yX2h1
Yl9pbnB1dF9nZXRfYXR0cmlidXRlX2luZm8oaHNkZXYsCiAJCQkJCUhJRF9GRUFUVVJFX1JFUE9S
VCwgdXNhZ2VfaWQsCg==


--=-o4EgvwWKt/fw62YrLeX7--
