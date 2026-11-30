Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044060;
	b=JzB6+vhH7AP8Ha2tn81sp778epmQbIYAdSZ0kQflruSwbHm9pD645J4zZmBv62Lfq4uq
	 L/v3Y30w69O9FQNfXTsLvmCJEGFag55LLG1EOt6Vc0Xj4JWqAVPFhmq+hLSaFY2LjK2ni
	 h3hElM+xCCOBrwfAzVED6i1b4hVI/JY+gtWjCUCAxgamTOY16MaZmjA9XnNs3DV3z4t2r
	 87FKePMxMRdoKCir369elyKOq+LxaAgAwAPQMLJqOquhVN2OG4drD5nFcdSwQxVl4jpUw
	 Ugf49Im+okau9zCMk7FGmNRnFLJhcBrQJ0hhEcsoDVwj5HrSTEXbQwtW9UaAm5Oa8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:User-Agent:
	 MIME-Version;
	bh=zCgPoes1PFws0lesVSvpoV1dc84mOwlaghDlNFz44vE=;
	b=mktRODXxwJjXoL++0X5hA50OdQXfJpq/u20GiYVIn6Ga8RlR5vY1ojLwMXT3H5rJwC6I
	 1LbLgmJ9s7gMalx8OyGrEEnG/ihyq51Fr17EJwU42JHg2WHp1TJNBMoeY3hl8yiFmasAg
	 Kp6ayXk0gGb2pHxjbc2wXR7s7FJrWo1dRR2cAMAt8sxxhuHPMYVxPklP0liMgTBNJ8/4j
	 7gkzJzgYXiiZcHgf8n7oKEwyimxE/hrleMJBPY1XIzkuPvXHS7CsoYOXMALYAeyM76K4q
	 UUoR+oOZa3BRvQvJJaXGEOvTE9Catphs8NSPiz8sngRFPdUJB4Lnz2Iw9F12kNNDoow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="CKraZnX/";
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3432F606A320;
	Mon, 30 Nov 2026 13:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3432F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CKraZnX/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796044059; x=1827580059;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:mime-version;
  bh=zCgPoes1PFws0lesVSvpoV1dc84mOwlaghDlNFz44vE=;
  b=CKraZnX/X+lcXN8B+lfdtCH7n8UK1lygBCR/ngXENUoUjZoPrFKaBchZ
   XErFURSxm4JHLgZpdigwFEBqvCVxbk7+CTSdAnEBvZBWPrTAG7924ZVER
   nxus2EHejbXbAWVUiBJoLN7oD293onARycmmS5sdJRiXODQs+v7gWO4Hp
   2Sxg5lZMCnWsp7yaugkK3UA/PsMZlealMqFPqLNOY3zGEf3Nb3EATcKQj
   7pz9UyJKXqObeOE8Z9Koecxgvw3VtRl6J435D790XkqxXPykFwaKbaIIk
   5VIBdLWulhEZiOWmKOLv+vFnbDk/z3W6JuQaHpZFgm/Z8w//JN3krGKTZ
   A==;
X-CSE-ConnectionGUID: oNWXlVz6TEm9FJ4vczSQ2Q==
X-CSE-MsgGUID: OujXBEdfS5ijSI0FZKLjVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4934479"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208,223";a="4934479"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:07:39 -0800
X-CSE-ConnectionGUID: 4xH5/cL5Rbi/CVgFNoGH/g==
X-CSE-MsgGUID: 2CUNaL8YSS6vkfFaalEsJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208,223";a="13532785"
Received: from spandruv-desk1.amr.corp.intel.com (HELO [10.124.221.124]) ([10.124.221.124])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 05:07:38 -0800
Message-ID: <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped
 msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony
 04F2:B872 secondary proximity sensor
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Shan Rizvi <shan@rizvi.nu>, Jonathan Cameron <jic23@kernel.org>, Jiri
 Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
Date: Mon, 30 Nov 2026 05:07:36 -0800
In-Reply-To: <179597990855.41.2142056846322501706@rizvi.nu>
References: <179591783777.39.15448655394533903125@rizvi.nu>
	 <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com>
	 <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com>
	 <179597990855.41.2142056846322501706@rizvi.nu>
Content-Type: multipart/mixed; boundary="=-bljIut7Xd1sG27Qv5s7A"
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

--=-bljIut7Xd1sG27Qv5s7A
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 2026-11-29 at 14:18 -0500, Shan Rizvi wrote:
> On Sun, 2026-11-29 at 09:54 -0800, Srinivas Pandruvada wrote:
> > This may be better. Try the attached:
>=20
> That works very cleanly on the HP 8EA2 laptop!
>=20

I think I want to fix by setting report interval rather than ignoring
that sensor. Try the attached.

Thanks,
Srinivas

> With invalid_sensor.diff applied to hid-sensor-iio-common:
> - HID-SENSOR-200011.6.auto (0.000100 Hz) is cleanly rejected at probe
> =C2=A0 time before any iio:device is registered:
>=20
> =C2=A0=C2=A0=C2=A0 hid-sensor-hub 0003:04F2:B872.0001: Invalid sampling i=
nterval,
> will cause task hangs
> =C2=A0=C2=A0=C2=A0 hid_sensor_prox HID-SENSOR-200011.6.auto: failed to se=
tup common
> attributes
> =C2=A0=C2=A0=C2=A0 hid_sensor_prox HID-SENSOR-200011.6.auto: probe with d=
river
> hid_sensor_prox failed with error -22
>=20
> - The four real sensors (HID-SENSOR-200011.3.auto 10 Hz prox,
> =C2=A0 HID-SENSOR-200041.4.auto ALS, HID-SENSOR-200073.9.auto accel_3d,
> =C2=A0 HID-SENSOR-200076.10.auto gyro_3d) all probe and read normally,
> with
> =C2=A0 no runtime PM underflows and clean module unload/reload.
>=20
> Tested-by: Shan Rizvi <shan@rizvi.nu>
>=20
> Three minor review notes for the formal patch:
> 1. value is s32 (hid-sensor-attributes.c:516), so casting
> =C2=A0=C2=A0 (u64)value * 2 >=3D max_sleep_ms avoids signed 32-bit overfl=
ow for
> =C2=A0=C2=A0 descriptors with large 32-bit Report Intervals (REPORT_ID 17=
 here
> =C2=A0=C2=A0 declares max=3D2147483647).
> 2. Applying the same upper-bound check in
> =C2=A0=C2=A0 hid_sensor_write_samp_freq_value() (and checking poll_value =
> 0 in
> =C2=A0=C2=A0 hid-sensor-trigger.c:_hid_sensor_power_state()) would also p=
revent
> =C2=A0=C2=A0 userspace from configuring a hang-inducing sampling frequenc=
y
> after
> =C2=A0=C2=A0 probe or passing a negative error to msleep_interruptible().
> 3. Minor whitespace nit: "value =3D\thid_sensor_read_poll_value(st);"
> has
> =C2=A0=C2=A0 a tab after '=3D'.
>=20
> Thanks again for the fast turnaround!
>=20
> Shan Rizvi

--=-bljIut7Xd1sG27Qv5s7A
Content-Disposition: attachment;
	filename*0=0001-iio-hid-sensors-Limit-the-poll-interval-when-powerin.pat;
	filename*1=ch
Content-Transfer-Encoding: base64
Content-Type: text/x-patch;
	name="0001-iio-hid-sensors-Limit-the-poll-interval-when-powerin.patch";
	charset="UTF-8"

RnJvbSBlYzAyODdjNDMxMDU1Mjk5MDNhMzM1ZGJhY2Y1Nzc1ZGJlYTczYzQ2IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTcmluaXZhcyBQYW5kcnV2YWRhIDxzcmluaXZhcy5wYW5kcnV2
YWRhQGxpbnV4LmludGVsLmNvbT4KRGF0ZTogTW9uLCAzMCBOb3YgMjAyNiAwNTowMzowNiAtMDgw
MApTdWJqZWN0OiBbUEFUQ0hdIGlpbzogaGlkLXNlbnNvcnM6IExpbWl0IHRoZSBwb2xsIGludGVy
dmFsIHdoZW4gcG93ZXJpbmcgb24KCldoZW4gYSBzZW5zb3IgaXMgcG93ZXJlZCBvbiwgX2hpZF9z
ZW5zb3JfcG93ZXJfc3RhdGUoKSB3YWl0cyBmb3IgdHdpY2UKdGhlIHBvbGwgaW50ZXJ2YWwgcmVh
ZCBmcm9tIHRoZSBzZW5zb3IsIHNvIHRoYXQgdGhlIGZpcnN0IHNhbXBsZSBpcwphdmFpbGFibGUu
IE9uIHNvbWUgcGxhdGZvcm1zIHRoZSBwb2xsIGludGVydmFsIGlzIG5vdCBpbml0aWFsaXplZCBh
bmQKaGFzIGEgdmVyeSBsYXJnZSB2YWx1ZS4gVGhpcyByZXN1bHRzIGluIGEgdmVyeSBsb25nIHNs
ZWVwIGluCm1zbGVlcF9pbnRlcnJ1cHRpYmxlKCksIGFuZCB0aGUgdXNlciBzcGFjZSBwcm9jZXNz
IHJlYWRpbmcgdGhlIHNlbnNvcgphcHBlYXJzIHRvIGhhbmcuCgpSYXcgc2FtcGxlIHJlYWRzIHRp
bWUgb3V0IGFmdGVyIDUgc2Vjb25kcyBpbgpzZW5zb3JfaHViX2lucHV0X2F0dHJfZ2V0X3Jhd192
YWx1ZSgpLCBzbyB0aGVyZSBpcyBubyBwb2ludCBpbiB3YWl0aW5nCmxvbmdlciB0aGFuIHRoYXQu
IFdoZW4gdGhlIHBvbGwgaW50ZXJ2YWwgaXMgbW9yZSB0aGFuIDIgc2Vjb25kcywgc2V0CnRoZSBw
b2xsIGludGVydmFsIHRvIDIgc2Vjb25kcywgd2hpY2ggbGltaXRzIHRoZSB3YWl0IHRvIDQgc2Vj
b25kcy4KCkFsc28gd2hlbiByZWFkaW5nIHRoZSBwb2xsIGludGVydmFsIGZhaWxzLCBoaWRfc2Vu
c29yX3JlYWRfcG9sbF92YWx1ZSgpCnJldHVybnMgLUVJTlZBTCwgd2hpY2ggaXMgcGFzc2VkIHRv
IG1zbGVlcF9pbnRlcnJ1cHRpYmxlKCkgYXMgYSBodWdlCnVuc2lnbmVkIHZhbHVlLiBEb24ndCB3
YWl0IGluIHRoaXMgY2FzZS4KCkZpeGVzOiAyYjg5NjM1ZTlhOWUgKCJpaW86IGhpZF9zZW5zb3Jf
aHViOiBDb21tb24gUE0gZnVuY3Rpb25zIikKU2lnbmVkLW9mZi1ieTogU3Jpbml2YXMgUGFuZHJ1
dmFkYSA8c3Jpbml2YXMucGFuZHJ1dmFkYUBsaW51eC5pbnRlbC5jb20+Ci0tLQogLi4uL2NvbW1v
bi9oaWQtc2Vuc29ycy9oaWQtc2Vuc29yLXRyaWdnZXIuYyAgIHwgMzIgKysrKysrKysrKysrKysr
KysrLQogMSBmaWxlIGNoYW5nZWQsIDMxIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRp
ZmYgLS1naXQgYS9kcml2ZXJzL2lpby9jb21tb24vaGlkLXNlbnNvcnMvaGlkLXNlbnNvci10cmln
Z2VyLmMgYi9kcml2ZXJzL2lpby9jb21tb24vaGlkLXNlbnNvcnMvaGlkLXNlbnNvci10cmlnZ2Vy
LmMKaW5kZXggNjA4MDhlMjQzMGNhLi4zM2QzOGVhN2IzMDggMTAwNjQ0Ci0tLSBhL2RyaXZlcnMv
aWlvL2NvbW1vbi9oaWQtc2Vuc29ycy9oaWQtc2Vuc29yLXRyaWdnZXIuYworKysgYi9kcml2ZXJz
L2lpby9jb21tb24vaGlkLXNlbnNvcnMvaGlkLXNlbnNvci10cmlnZ2VyLmMKQEAgLTgyLDYgKzgy
LDM2IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgaWlvX2Rldl9hdHRyICpoaWRfc2Vuc29yX2ZpZm9f
YXR0cmlidXRlc1tdID0gewogCU5VTEwsCiB9OwogCisvKgorICogUmF3IHNhbXBsZSByZWFkcyB0
aW1lIG91dCBhZnRlciA1IHNlY29uZHMsIGFuZCB0aGUgcG93ZXIgb24gcGF0aCB3YWl0cyBmb3IK
KyAqIHR3aWNlIHRoZSBwb2xsIGludGVydmFsLiBMaW1pdCB0aGUgcG9sbCBpbnRlcnZhbCwgc28g
dGhhdCB0aGUgd2FpdCBpcyB3aXRoaW4KKyAqIHRoZSB0aW1lb3V0LgorICovCisjZGVmaW5lIEhJ
RF9TRU5TT1JfTUFYX1BPTExfSU5URVJWQUxfTVMJMjAwMAorCitzdGF0aWMgczMyIGhpZF9zZW5z
b3JfbGltaXRfcG9sbF92YWx1ZShzdHJ1Y3QgaGlkX3NlbnNvcl9jb21tb24gKnN0KQoreworCXMz
MiBwb2xsX3ZhbHVlLCB2YWx1ZTsKKworCXBvbGxfdmFsdWUgPSBoaWRfc2Vuc29yX3JlYWRfcG9s
bF92YWx1ZShzdCk7CisJaWYgKHBvbGxfdmFsdWUgPCAwKQorCQlyZXR1cm4gMDsKKworCWlmIChw
b2xsX3ZhbHVlIDw9IEhJRF9TRU5TT1JfTUFYX1BPTExfSU5URVJWQUxfTVMpCisJCXJldHVybiBw
b2xsX3ZhbHVlOworCisJaWYgKHN0LT5wb2xsLnVuaXRzID09IEhJRF9VU0FHRV9TRU5TT1JfVU5J
VFNfU0VDT05EKQorCQl2YWx1ZSA9IEhJRF9TRU5TT1JfTUFYX1BPTExfSU5URVJWQUxfTVMgLyBN
U0VDX1BFUl9TRUM7CisJZWxzZQorCQl2YWx1ZSA9IEhJRF9TRU5TT1JfTUFYX1BPTExfSU5URVJW
QUxfTVM7CisKKwlpZiAoIXNlbnNvcl9odWJfc2V0X2ZlYXR1cmUoc3QtPmhzZGV2LCBzdC0+cG9s
bC5yZXBvcnRfaWQsCisJCQkJICAgIHN0LT5wb2xsLmluZGV4LCBzaXplb2YodmFsdWUpLCAmdmFs
dWUpKQorCQlzdC0+cG9sbF9pbnRlcnZhbCA9IHZhbHVlOworCisJcmV0dXJuIEhJRF9TRU5TT1Jf
TUFYX1BPTExfSU5URVJWQUxfTVM7Cit9CisKIHN0YXRpYyBpbnQgX2hpZF9zZW5zb3JfcG93ZXJf
c3RhdGUoc3RydWN0IGhpZF9zZW5zb3JfY29tbW9uICpzdCwgYm9vbCBzdGF0ZSkKIHsKIAlpbnQg
c3RhdGVfdmFsOwpAQCAtMTAzLDcgKzEzMyw3IEBAIHN0YXRpYyBpbnQgX2hpZF9zZW5zb3JfcG93
ZXJfc3RhdGUoc3RydWN0IGhpZF9zZW5zb3JfY29tbW9uICpzdCwgYm9vbCBzdGF0ZSkKIAkJCXN0
LT5yZXBvcnRfc3RhdGUuaW5kZXgsCiAJCQlISURfVVNBR0VfU0VOU09SX1BST1BfUkVQT1JUSU5H
X1NUQVRFX0FMTF9FVkVOVFNfRU5VTSk7CiAKLQkJcG9sbF92YWx1ZSA9IGhpZF9zZW5zb3JfcmVh
ZF9wb2xsX3ZhbHVlKHN0KTsKKwkJcG9sbF92YWx1ZSA9IGhpZF9zZW5zb3JfbGltaXRfcG9sbF92
YWx1ZShzdCk7CiAJfSBlbHNlIHsKIAkJaW50IHZhbDsKIAotLSAKMi41Ni4wCgo=


--=-bljIut7Xd1sG27Qv5s7A--
