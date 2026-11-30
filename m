Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065398;
	b=34rG9/jXZq9Zvl/zxPkBFmZRc9J7v+GALnDBD+zTAEGiMixc/xcxdVhfD7/HsizLmMI+
	 0fYmnPVJDjZHWuvV68cYgNZWibMr/sFSn+iptEdGus1E3MMJ3my7HBw7JFyvORuyrI65v
	 dV8gR1I85Om66xyKZ2Tmr/WmqgmdwlMzX/NCGEQNOeAm9JFGM8zF4zmVXRVMfrdVoVcv/
	 9JkriTbVt68PN7Z31YKk11ctC96s4ZY+kq88LLUkMw2VW36erYMmJ/it/tzKGiM8z6Hle
	 wnEb3xsXJU3SYbz5nGaZLTRXRaYRau2vxtMBITNdBJn4nRCsLm/kdVHCl059DO5/wDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065398;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:User-Agent:
	 MIME-Version;
	bh=tTGt9doehVM0IzjC0LreLZNqeDy8K6cQhC40SC6IBFw=;
	b=Z25vxlRzZU2Zf0j0WYwri8GL6lplwhOEW9uYGLZ5pVIK2u6n014xdX+72Jc4FqOh1T1d
	 D9SEfk8bwN+WPCrzn//MIQZonkIvNL6/cv6CWog401EwftJtaqlForlFAgNsHFVHjMF0w
	 wqrub60zWL1ahZfaWnHyFEKgKu6GnrGF2mtM69KO9FQsgPwWvuv04K66cpnde1j2GO5NL
	 VPYeOagSNcZnkMowazyDXveQAjedFflHy2r16/EQjcTMzz4qyfP6JQAi0LeYf1PtXJXmV
	 vVVc+JqgaSdvS2LozCPSp6Z0GQVMWIouqoS/HwEPHbFYl9SpP/hN43gCnRKkcyqyLAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZzHMrrjf;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2D3606A320;
	Mon, 30 Nov 2026 19:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZzHMrrjf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796065397; x=1827601397;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:mime-version;
  bh=tTGt9doehVM0IzjC0LreLZNqeDy8K6cQhC40SC6IBFw=;
  b=ZzHMrrjfFdfwZvWikcR22vIxUP/4v/v/Fqh11pHIPGgYxlyEBUOASr1i
   m2dIBHeOoTEJrOtX911wkACQ+85phm5fnJUG2gSIk+PXb51CgdAM/bUbh
   bnjfP2RgKYFIQPgz2ak+JwteZ/6qiymsuTWJlnDg+bOUUq/DU/yMDF/yf
   Vw66VCPHfNdl1OD4kRjrk79gScyQrkcOulWIWhmWTyGBDKwkTWzeiKFkK
   QGlFaP/rriLRXEH8lb+AD61ybbLsueCOe/dQ+bldAlva2VvjADMqKDqN4
   KZ8VnhCqaHODQBn1prVbzLeB1B05gzC+5LjMFchZg12PdwiQku5gb36h9
   w==;
X-CSE-ConnectionGUID: 27lSFVSwSTy4UCnErbPlLQ==
X-CSE-MsgGUID: 9H8UHPK7RCad+0XkY/dVeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4876902"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208,223";a="4876902"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:03:16 -0800
X-CSE-ConnectionGUID: 8qQIDJzeSK+uupCyPzqNfg==
X-CSE-MsgGUID: M7kaW8P8TGKnOuLGPD4dew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208,223";a="13432693"
Received: from spandruv-mobl5.amr.corp.intel.com (HELO [10.124.221.124]) ([10.124.221.124])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 11:03:16 -0800
Message-ID: <4c44d7f40b820dd1cb78b77d46747d291a4fc5de.camel@linux.intel.com>
Subject: Re: iio: hid-sensor-trigger: unclamped
 msleep_interruptible(poll_value * 2) stalls runtime PM for hours on Chicony
 04F2:B872 secondary proximity sensor
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Shan Rizvi <shan@rizvi.nu>, Jonathan Cameron <jic23@kernel.org>, Jiri
 Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-input@vger.kernel.org
Date: Mon, 30 Nov 2026 11:03:14 -0800
In-Reply-To: <179606075544.1070896.11410129502695294348@rizvi.nu>
References: <179591783777.39.15448655394533903125@rizvi.nu>
	 <a3ecc200f5d706c1436a3437043fccf44f1aeebf.camel@linux.intel.com>
	 <179597320466.39.13133294134105261462@rizvi.nu>
	 <b9ac1fb0e7bf68c915b03f0fca4a56a4412e2191.camel@linux.intel.com>
	 <179597990855.41.2142056846322501706@rizvi.nu>
	 <62dfb2d336378b0df89799e6c944ba4728a2b37c.camel@linux.intel.com>
	 <179606075544.1070896.11410129502695294348@rizvi.nu>
Content-Type: multipart/mixed; boundary="=-+qAYLnRc/qqqobcMxxLs"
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

--=-+qAYLnRc/qqqobcMxxLs
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-11-30 at 12:45 -0500, Shan Rizvi wrote:
> On Mon, 2026-11-30 at 05:07 -0800, Srinivas Pandruvada wrote:
> > I think I want to fix by setting report interval rather than
> > ignoring
> > that sensor. Try the attached.
>=20
> Tested on the HP 8EA2 (Chicony 04F2:B872) against 7.2.15:
>=20
> - Initial HID-SENSOR-200011.6.auto sampling frequency: 0.000100 Hz.
> - First read of in_proximity0_raw returned 0 in 9560 ms
> (runtime_status
> =C2=A0 transitioned to active, no hung task, no runtime PM underflow).
> - Two concurrent reads of in_proximity0_raw both returned 0 cleanly
> in
> =C2=A0 10237 ms with no D-state block.
> - After runtime autosuspend (4 s idle -> suspended), a subsequent
> read
> =C2=A0 returned 0 in 9303 ms and in_proximity0_sampling_frequency updated
> =C2=A0 from 0.000100 Hz to 0.500000 Hz (2000 ms).
> - The working sensors (HID-SENSOR-200011.3.auto 10 Hz prox and
> =C2=A0 HID-SENSOR-200041.4.auto 10 Hz ALS) continued reading normally, an=
d
> =C2=A0 module unload/reload completed cleanly.
>=20
> One small observation: in_proximity0_sampling_frequency still read
> 0.000100 Hz immediately after the first read and only switched to
> 0.500000 Hz after the post-autosuspend power-on (likely because
> hid_sensor_limit_poll_value() runs before power_state/report_state
> are
> written on the first D0 transition). Either way, the sleep was
> bounded
> at 4 s from the very first read and the hang is completely gone.
>=20
Changed the order, please try.

Thanks,
Srinivas

> Tested-by: Shan Rizvi <shan@rizvi.nu>
>=20
> Thanks,
> Shan

--=-+qAYLnRc/qqqobcMxxLs
Content-Disposition: attachment;
	filename*0=0001-iio-hid-sensors-Limit-the-poll-interval-when-powerin.pat;
	filename*1=ch
Content-Transfer-Encoding: base64
Content-Type: text/x-patch;
	name="0001-iio-hid-sensors-Limit-the-poll-interval-when-powerin.patch";
	charset="UTF-8"

RnJvbSAwODIyYmMzZjI4MGRkYWYwNDdmYzNjYzUwZjZkMDM2MmNiNjFkZWNmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTcmluaXZhcyBQYW5kcnV2YWRhIDxzcmluaXZhcy5wYW5kcnV2
YWRhQGxpbnV4LmludGVsLmNvbT4KRGF0ZTogTW9uLCAzMCBOb3YgMjAyNiAwNTowMzowNiAtMDgw
MApTdWJqZWN0OiBbUEFUQ0ggdjJdIGlpbzogaGlkLXNlbnNvcnM6IExpbWl0IHRoZSBwb2xsIGlu
dGVydmFsIHdoZW4gcG93ZXJpbmcgb24KCldoZW4gYSBzZW5zb3IgaXMgcG93ZXJlZCBvbiwgX2hp
ZF9zZW5zb3JfcG93ZXJfc3RhdGUoKSB3YWl0cyBmb3IgdHdpY2UKdGhlIHBvbGwgaW50ZXJ2YWwg
cmVhZCBmcm9tIHRoZSBzZW5zb3IsIHNvIHRoYXQgdGhlIGZpcnN0IHNhbXBsZSBpcwphdmFpbGFi
bGUuIE9uIHNvbWUgcGxhdGZvcm1zIHRoZSBwb2xsIGludGVydmFsIGlzIG5vdCBpbml0aWFsaXpl
ZCBhbmQKaGFzIGEgdmVyeSBsYXJnZSB2YWx1ZS4gVGhpcyByZXN1bHRzIGluIGEgdmVyeSBsb25n
IHNsZWVwIGluCm1zbGVlcF9pbnRlcnJ1cHRpYmxlKCksIGFuZCB0aGUgdXNlciBzcGFjZSBwcm9j
ZXNzIHJlYWRpbmcgdGhlIHNlbnNvcgphcHBlYXJzIHRvIGhhbmcuCgpSYXcgc2FtcGxlIHJlYWRz
IHRpbWUgb3V0IGFmdGVyIDUgc2Vjb25kcyBpbgpzZW5zb3JfaHViX2lucHV0X2F0dHJfZ2V0X3Jh
d192YWx1ZSgpLCBzbyB0aGVyZSBpcyBubyBwb2ludCBpbiB3YWl0aW5nCmxvbmdlciB0aGFuIHRo
YXQuIFdoZW4gdGhlIHBvbGwgaW50ZXJ2YWwgaXMgbW9yZSB0aGFuIDIgc2Vjb25kcywgc2V0CnRo
ZSBwb2xsIGludGVydmFsIHRvIDIgc2Vjb25kcywgd2hpY2ggbGltaXRzIHRoZSB3YWl0IHRvIDQg
c2Vjb25kcy4KClJlYWQgYW5kIHNldCB0aGUgcG9sbCBpbnRlcnZhbCBhZnRlciB0aGUgcG93ZXIg
c3RhdGUgYW5kIHJlcG9ydGluZwpzdGF0ZSBhcmUgc2V0LCBhcyB0aGUgc2Vuc29yIG1heSBub3Qg
YWNjZXB0IGEgbmV3IHBvbGwgaW50ZXJ2YWwgd2hpbGUKaXQgaXMgbm90IHBvd2VyZWQgb24uCgpB
bHNvIHdoZW4gcmVhZGluZyB0aGUgcG9sbCBpbnRlcnZhbCBmYWlscywgaGlkX3NlbnNvcl9yZWFk
X3BvbGxfdmFsdWUoKQpyZXR1cm5zIC1FSU5WQUwsIHdoaWNoIGlzIHBhc3NlZCB0byBtc2xlZXBf
aW50ZXJydXB0aWJsZSgpIGFzIGEgaHVnZQp1bnNpZ25lZCB2YWx1ZS4gRG9uJ3Qgd2FpdCBpbiB0
aGlzIGNhc2UuCgpGaXhlczogMmI4OTYzNWU5YTllICgiaWlvOiBoaWRfc2Vuc29yX2h1YjogQ29t
bW9uIFBNIGZ1bmN0aW9ucyIpCkNvLUF1dGhvcmVkLUJ5OiBDbGF1ZGUgT3B1cyA1LjUgPG5vcmVw
bHlAYW50aHJvcGljLmNvbT4KLS0tCiAuLi4vY29tbW9uL2hpZC1zZW5zb3JzL2hpZC1zZW5zb3It
dHJpZ2dlci5jICAgfCA0MyArKysrKysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMzgg
aW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL2lpby9j
b21tb24vaGlkLXNlbnNvcnMvaGlkLXNlbnNvci10cmlnZ2VyLmMgYi9kcml2ZXJzL2lpby9jb21t
b24vaGlkLXNlbnNvcnMvaGlkLXNlbnNvci10cmlnZ2VyLmMKaW5kZXggNjA4MDhlMjQzMGNhLi44
ZTVjMDZkNTlkNjMgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvaWlvL2NvbW1vbi9oaWQtc2Vuc29ycy9o
aWQtc2Vuc29yLXRyaWdnZXIuYworKysgYi9kcml2ZXJzL2lpby9jb21tb24vaGlkLXNlbnNvcnMv
aGlkLXNlbnNvci10cmlnZ2VyLmMKQEAgLTgyLDExICs4Miw0MCBAQCBzdGF0aWMgY29uc3Qgc3Ry
dWN0IGlpb19kZXZfYXR0ciAqaGlkX3NlbnNvcl9maWZvX2F0dHJpYnV0ZXNbXSA9IHsKIAlOVUxM
LAogfTsKIAorLyoKKyAqIFJhdyBzYW1wbGUgcmVhZHMgdGltZSBvdXQgYWZ0ZXIgNSBzZWNvbmRz
LCBhbmQgdGhlIHBvd2VyIG9uIHBhdGggd2FpdHMgZm9yCisgKiB0d2ljZSB0aGUgcG9sbCBpbnRl
cnZhbC4gTGltaXQgdGhlIHBvbGwgaW50ZXJ2YWwsIHNvIHRoYXQgdGhlIHdhaXQgaXMgd2l0aGlu
CisgKiB0aGUgdGltZW91dC4KKyAqLworI2RlZmluZSBISURfU0VOU09SX01BWF9QT0xMX0lOVEVS
VkFMX01TCTIwMDAKKworc3RhdGljIHMzMiBoaWRfc2Vuc29yX2xpbWl0X3BvbGxfdmFsdWUoc3Ry
dWN0IGhpZF9zZW5zb3JfY29tbW9uICpzdCkKK3sKKwlzMzIgcG9sbF92YWx1ZSwgdmFsdWU7CisK
Kwlwb2xsX3ZhbHVlID0gaGlkX3NlbnNvcl9yZWFkX3BvbGxfdmFsdWUoc3QpOworCWlmIChwb2xs
X3ZhbHVlIDwgMCkKKwkJcmV0dXJuIDA7CisKKwlpZiAocG9sbF92YWx1ZSA8PSBISURfU0VOU09S
X01BWF9QT0xMX0lOVEVSVkFMX01TKQorCQlyZXR1cm4gcG9sbF92YWx1ZTsKKworCWlmIChzdC0+
cG9sbC51bml0cyA9PSBISURfVVNBR0VfU0VOU09SX1VOSVRTX1NFQ09ORCkKKwkJdmFsdWUgPSBI
SURfU0VOU09SX01BWF9QT0xMX0lOVEVSVkFMX01TIC8gTVNFQ19QRVJfU0VDOworCWVsc2UKKwkJ
dmFsdWUgPSBISURfU0VOU09SX01BWF9QT0xMX0lOVEVSVkFMX01TOworCisJaWYgKCFzZW5zb3Jf
aHViX3NldF9mZWF0dXJlKHN0LT5oc2Rldiwgc3QtPnBvbGwucmVwb3J0X2lkLAorCQkJCSAgICBz
dC0+cG9sbC5pbmRleCwgc2l6ZW9mKHZhbHVlKSwgJnZhbHVlKSkKKwkJc3QtPnBvbGxfaW50ZXJ2
YWwgPSB2YWx1ZTsKKworCXJldHVybiBISURfU0VOU09SX01BWF9QT0xMX0lOVEVSVkFMX01TOwor
fQorCiBzdGF0aWMgaW50IF9oaWRfc2Vuc29yX3Bvd2VyX3N0YXRlKHN0cnVjdCBoaWRfc2Vuc29y
X2NvbW1vbiAqc3QsIGJvb2wgc3RhdGUpCiB7CiAJaW50IHN0YXRlX3ZhbDsKIAlpbnQgcmVwb3J0
X3ZhbDsKLQlzMzIgcG9sbF92YWx1ZSA9IDA7CiAKIAlpZiAoc3RhdGUpIHsKIAkJaWYgKHNlbnNv
cl9odWJfZGV2aWNlX29wZW4oc3QtPmhzZGV2KSkKQEAgLTEwMiw4ICsxMzEsNiBAQCBzdGF0aWMg
aW50IF9oaWRfc2Vuc29yX3Bvd2VyX3N0YXRlKHN0cnVjdCBoaWRfc2Vuc29yX2NvbW1vbiAqc3Qs
IGJvb2wgc3RhdGUpCiAJCQlzdC0+cmVwb3J0X3N0YXRlLnJlcG9ydF9pZCwKIAkJCXN0LT5yZXBv
cnRfc3RhdGUuaW5kZXgsCiAJCQlISURfVVNBR0VfU0VOU09SX1BST1BfUkVQT1JUSU5HX1NUQVRF
X0FMTF9FVkVOVFNfRU5VTSk7Ci0KLQkJcG9sbF92YWx1ZSA9IGhpZF9zZW5zb3JfcmVhZF9wb2xs
X3ZhbHVlKHN0KTsKIAl9IGVsc2UgewogCQlpbnQgdmFsOwogCkBAIC0xNDMsOCArMTcwLDE0IEBA
IHN0YXRpYyBpbnQgX2hpZF9zZW5zb3JfcG93ZXJfc3RhdGUoc3RydWN0IGhpZF9zZW5zb3JfY29t
bW9uICpzdCwgYm9vbCBzdGF0ZSkKIAlzZW5zb3JfaHViX2dldF9mZWF0dXJlKHN0LT5oc2Rldiwg
c3QtPnBvd2VyX3N0YXRlLnJlcG9ydF9pZCwKIAkJCSAgICAgICBzdC0+cG93ZXJfc3RhdGUuaW5k
ZXgsCiAJCQkgICAgICAgc2l6ZW9mKHN0YXRlX3ZhbCksICZzdGF0ZV92YWwpOwotCWlmIChzdGF0
ZSAmJiBwb2xsX3ZhbHVlKQotCQltc2xlZXBfaW50ZXJydXB0aWJsZShwb2xsX3ZhbHVlICogMik7
CisJaWYgKHN0YXRlKSB7CisJCXMzMiBwb2xsX3ZhbHVlOworCisJCS8qIFRoZSBzZW5zb3IgbWF5
IGlnbm9yZSB0aGUgcG9sbCBpbnRlcnZhbCB3aGVuIG5vdCBwb3dlcmVkIG9uICovCisJCXBvbGxf
dmFsdWUgPSBoaWRfc2Vuc29yX2xpbWl0X3BvbGxfdmFsdWUoc3QpOworCQlpZiAocG9sbF92YWx1
ZSkKKwkJCW1zbGVlcF9pbnRlcnJ1cHRpYmxlKHBvbGxfdmFsdWUgKiAyKTsKKwl9CiAKIAlyZXR1
cm4gMDsKIH0KLS0gCjIuNTYuMAoK


--=-+qAYLnRc/qqqobcMxxLs--
