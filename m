Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649950;
	b=3jyj7E7mMCTXX5eGoOF55GbWAyVhcCKZQ5hGIFPFkwo82F+FxTPTcd1F3FWHg3EAeFGO
	 Tea2AWk7QUDcEGb4QRKiEvlRgeXMl157K/oKMj2e8f8ObCrQ0nzrCoZb3lQozpD52GbNw
	 ROene1jUb9aWAnCLkQHr/U7Ok1KiaSCameRlfk3WF+EDFqj2O9Bov/yRtlBnuzlyAz7P7
	 UKQvXxVCxyEC0oia7Iv9vLiwUC8tsYJaUSOTO1UzOf4XDzrdGOpxGc9kD+HB8cWEliHja
	 R/JEecsRuKhWF+upsmAkrDGICn0FpBwaLlxcHfjUBKIXiV68rlEu1Wo7ig0yU7mjU5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649950;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=vEE971cjQMCmVJI9K3C4VLexO5t8sI5Ebd3qfP95ulY=;
	b=OwW9lJhYvTtSxabfGHwGp2g8/j8nO9DvxX8cOzWd1Ke6/GVy4PrRFWrvYTCtKqCcUIrW
	 Ne7M5CwdxgeXJmVI7D1io3dXr40RE4NGKRhQI6OQw2tCJSB+SofU2ff5IW2coqvLBv2/V
	 ihSbc6JG8zrlsox85bj1awyp9Hbo9nb+3wH/gynoZxi47pkga2wNZAb14Glrb9E0vyZaD
	 PzVkPGnLmQa8VXEMtbEFSfgt+46Yv4k3rDP1L3clRN2+HljsGZ/GcMHSjmdmXOUWw5evx
	 Su1f3KXsXughl01kGh7ZFNZViOZ0MSZ258yF+2QUhZx3YyPhHUIkXCj/7Req31S85Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kQyQZShT;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BE6606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 13:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91BE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kQyQZShT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796649950; x=1828185950;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=vEE971cjQMCmVJI9K3C4VLexO5t8sI5Ebd3qfP95ulY=;
  b=kQyQZShTCP6A8zWDV0cCJWe3Y62m3s3BV3reruzsv1R1/wYLhPwcGwA1
   2m4Uv66mf3/pQQH/M1uzvtBk49T50DWjAXT95PKNYE4UfZcQPiuzMd2G1
   mcaBz9jTonnzd1xPIxdS+compqXH0zgZTJqh6wpkkqf855jtQjwbGrpqJ
   KP3NB3ZfaMxRUINdXSvm/4KDWECplTsVYw27idJDyAHOrCl6vEixnk3Hz
   ASvb3+4hFFnEnYNSUvgbz6pOxDgm+MUEx9q60dW4bUgRdgZfbMgg3sroK
   PDUNVRdU2p5Tpmay3Jw6ehpw6U7PtSmYhWpICP407rXwirb4Q9xEnZmSr
   A==;
X-CSE-ConnectionGUID: WAlqiiQZSKu+8vR8piN+GA==
X-CSE-MsgGUID: qmxCG9oIQ3CzbRJ0ejlwTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5663335"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5663335"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:25:50 -0800
X-CSE-ConnectionGUID: dLWYRnOHQBuXCqTRQOIZWA==
X-CSE-MsgGUID: tA/Y0VWtSiWuziatYDB4hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14588808"
Received: from dnelso2-mobl.amr.corp.intel.com (HELO [10.124.220.129]) ([10.124.220.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 05:25:48 -0800
Message-ID: <43dc5101c864def5b5a207436e5d9f39231ddb71.camel@linux.intel.com>
Subject: Re: [PATCH v3 2/2] HID: intel-ish-hid: Allocate hid_devices for
 MAX_HID_DEVICES entries
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: "Zhang, Lixu" <lixu.zhang@intel.com>, "maoyixie.tju@gmail.com"
	 <maoyixie.tju@gmail.com>, Jiri Kosina <jikos@kernel.org>
Cc: "linux-input@vger.kernel.org" <linux-input@vger.kernel.org>, Benjamin
 Tissoires <bentiss@kernel.org>
Date: Mon, 07 Dec 2026 05:25:46 -0800
In-Reply-To: <SJ0PR11MB5613FD1B5776A4FD296FFAB293572@SJ0PR11MB5613.namprd11.prod.outlook.com>
References: <20261206-ishtp-hid-buffers-v3-0-1dff00637cb7@gmail.com>
	 <20261206-ishtp-hid-buffers-v3-2-1dff00637cb7@gmail.com>
	 <SJ0PR11MB5613FD1B5776A4FD296FFAB293572@SJ0PR11MB5613.namprd11.prod.outlook.com>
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

On Mon, 2026-12-07 at 07:52 +0000, Zhang, Lixu wrote:
> > -----Original Message-----
> > From: Maoyi Xie via B4 Relay
> > <devnull+maoyixie.tju.gmail.com@kernel.org>
> > Sent: Sunday, December 6, 2026 12:07 AM
> > To: Jiri Kosina <jikos@kernel.org>; Srinivas Pandruvada
> > <srinivas.pandruvada@linux.intel.com>
> > Cc: Maoyi Xie <maoyixie.tju@gmail.com>;
> > linux-input@vger.kernel.org;
> > Benjamin Tissoires <bentiss@kernel.org>; Zhang, Lixu
> > <lixu.zhang@intel.com>
> > Subject: [PATCH v3 2/2] HID: intel-ish-hid: Allocate hid_devices
> > for
> > MAX_HID_DEVICES entries
> >=20
> > From: Maoyi Xie <maoyixie.tju@gmail.com>
> >=20
> > process_recv() allocates hid_devices only when it is NULL, with the
> > count of the
> > first ENUM_DEVICES response. It then copies as many entries as each
> > response
> > announces. A later response with a larger count, for example after
> > an ISH reset,
> > can write past the array.
> >=20
> > Allocate the array once for MAX_HID_DEVICES entries, the size of
> > the other
> > per-device arrays. The array is never reallocated, because
> > hid_ishtp_cl_init() and the request paths read it without a lock.
> >=20
> > Found with a CodeQL-based static analysis tool that we are
> > developing.
> > Reproduced in a userspace harness under AddressSanitizer. Not
> > tested on
> > hardware.
> >=20
> > Fixes: 0b28cb4bcb17 ("HID: intel-ish-hid: ISH HID client driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
>=20
> Reviewed-by: Zhang Lixu <lixu.zhang@intel.com>
> Tested-by: Zhang Lixu <lixu.zhang@intel.com>

Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

>=20
> > ---
> > v3:
> > - Allocate MAX_HID_DEVICES entries instead of U8_MAX, as Zhang Lixu
> > =C2=A0suggested.
> > - Rebase on hid.git for-next.
> > - Change the subject to name MAX_HID_DEVICES.
> >=20
> > I used an LLM to help write the harness and this patch.
> > ---
> > drivers/hid/intel-ish-hid/ishtp-hid-client.c | 2 +-
> > 1 file changed, 1 insertion(+), 1 deletion(-)
> >=20
> > diff --git a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
> > b/drivers/hid/intel-ish-
> > hid/ishtp-hid-client.c
> > index d521c520178b..47cc2fb71810 100644
> > --- a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
> > +++ b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
> > @@ -128,7 +128,7 @@ static void process_recv(struct ishtp_cl
> > *hid_ishtp_cl,
> > void *recv_buf,
> > 			if (!client_data->hid_devices)
> > 				client_data->hid_devices =3D
> > devm_kzalloc_objs(cl_data_to_dev(client_data),
> >=20
> > struct device_info,
> > -
> > client_data->hid_dev_count);
> > +
> > MAX_HID_DEVICES);
> > 			if (!client_data->hid_devices) {
> > 				dev_err(cl_data_to_dev(client_data
> > ),
> > 				"Mem alloc failed for hid device
> > info\n");
> >=20
> > --
> > 2.34.1
> >=20
