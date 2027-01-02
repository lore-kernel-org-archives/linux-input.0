Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798922732;
	b=OPxGfT9OGBCoH8DmaFT+1gioPHZlGuqYZgCLQzPUy/BJG7/eFgZ4a1rg+mEFYBTkdtrY
	 T/jDavAK00ZSWQ97vbKhqQrKC7O8M4noUd7tbF31OlGbaUaZL8m+zLbk1WWUd1cF6Gkb4
	 Y+H2DnpJvY5MCOFBh8ePl905YeSOeUx2X71/pZvFsShi2KfYi5wUXfA6X+opPagA8O9t/
	 ibnoOP1M7U3S+VQvKniIzgSUsraUpq6o/wQUb+AsQaNrIBmf2buMube4Efv+mEXOZwBE2
	 BTRSulkLTCyYhk2CDZzOBkzNnHsbjrJMuDwYv+A3C2xhJLoxAKnX9c8yDetvkPnhtSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798922732;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=WmAUDMunpSdsfzgPkpyQ5FQWu6bdb8xD2snYiU8tZrM=;
	b=5SOc4Nx5HInPszM9j57T6BsFw6tvvSDUbYauGfh1aYGcAIS6oYhAFqL+XSZ7FbxzafTZ
	 6681sIsRd6MnCb6GbBUYjdLOj9axBNuhoryV8okuDxQYK2nahrT81/OUzfd5foAQsUd/4
	 vUEf8APsAmZD9/4/g6DFCZ6qZ7RCRri4Z7RJu3mYit+ScLxhC3Rq1VdL/3FPUEHFARvIV
	 DuLfiefY94tQujCocLHWfulOYXemZE/3Mo/qPAmEQ38lb4NsBSzGwpT6OLGH+4rhqDbA3
	 6q8UZEmPTtGmaMKvo3WpprsNf6FgDeMqYCsS6KpbvBXm7aFiQBetPs1yn1K98NvEAlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UzJh2Nub;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A19606A687;
	Sat,  2 Jan 2027 20:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A19606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UzJh2Nub
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798922732; x=1830458732;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=WmAUDMunpSdsfzgPkpyQ5FQWu6bdb8xD2snYiU8tZrM=;
  b=UzJh2Nub71KRCTSUNATSAf7srmIF8/HJrUuI2bC9nEgMn5+ZAGrzEKAf
   dJ6OyER/ExQxkljuXaFuCJzfiYxluP7mpfJaw1hVvHVbxSnKbE/6M2vjh
   P1a7RCgz7H1ByGn3lk2+Rt4got//S4dpLgCmwpZRamDIjfjdaIETnwQYX
   6DNu3OGSBNmIV9l0obha4vFDj7hk1Ck3KdNeUZEV2rgpIx0QIaqCs1Pxt
   qqCx75JNu8fwtg7MnUM5mhzCZBS0QFgVA+Fj8OIf7vbxbiMI+vhM0IAwM
   m1f+LMm9iHh7McPPXMC1QB7DRwmBCEGTfaM6Pc4W0fNQzUJHWKALYkOsQ
   Q==;
X-CSE-ConnectionGUID: WBMZ9/b6S260GeqI3Zde7A==
X-CSE-MsgGUID: 752Tj0kPSHm0FjL4nIfreA==
X-IronPort-AV: E=McAfee;i="6800,10657,12013"; a="7614669"
X-IronPort-AV: E=Sophos;i="6.29,143,1794902400"; 
   d="scan'208";a="7614669"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 12:45:31 -0800
X-CSE-ConnectionGUID: WQ5NA6O9TFCW+gG4/tY3ww==
X-CSE-MsgGUID: fwU5vwGoR9i54onhQs4aFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,143,1794902400"; 
   d="scan'208";a="21569947"
Received: from cooperst-gp83.amr.corp.intel.com (HELO [10.124.220.202]) ([10.124.220.202])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 12:45:29 -0800
Message-ID: <8b42bbf4225e0d8eba141b242a2cce3daaad41a4.camel@linux.intel.com>
Subject: Re: [PATCH 0/3] iio: hid-sensors: Fix the unit constants and the
 report interval
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Ignacio Gallegos =?ISO-8859-1?Q?S=E1nchez?= <igallaecus@gmail.com>, 
 Jonathan Cameron
	 <jic23@kernel.org>, Jiri Kosina <jikos@kernel.org>, Zhang Lixu
	 <lixu.zhang@intel.com>
Cc: Benjamin Tissoires <bentiss@kernel.org>, David Lechner	
 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?= <nuno.sa@analog.com>, 
 Andy Shevchenko	 <andy@kernel.org>, linux-iio@vger.kernel.org,
 linux-input@vger.kernel.org, 	linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 12:45:27 -0800
In-Reply-To: <20261222094123.30757-1-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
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
> Most of the unit constants in hid-sensor-ids.h don't match the values
> in
> HUTRR39b, so sensors that declare those units get a scale of 1 and
> their
> Unit Exponent is ignored. Patch 3 fixes the constants.

Lixu tested this series, the current ISH implementations are affected
by those units, so no regressions are observed.

You can post v2.

Thanks,
Srinivas


>=20
> Patch 2 has to go before it. Once the constant for seconds is right,
> sensors that declare the report interval in milliseconds, as seconds
> with
> an exponent of -3, would get an interval 1000 times too long. Please
> don't
> backport patch 3 without it.
>=20
> Patch 1 fixes an older problem in hid-sensor-hub that is easier to
> hit
> with patch 2. A 16-bit interval in microseconds can't hold 10 Hz, and
> the
> value was truncated without returning an error.
>=20
> The series is based on the fixes-togreg branch of iio.git, because
> patch 2
> touches the code added by "iio: hid-sensors: Limit the poll interval
> when
> powering on".
>=20
> I tested it on 7.3.6 with the light sensor of a MacBookPro16,1, and
> with
> virtual sensors created through uhid. Those cover lux, degrees/s,
> rad/s,
> Gauss, m/s^2 and Pascal, and report intervals with exponents from -8
> to 1,
> reading and writing the sampling frequency, including values that
> can't be
> expressed as an interval or don't fit in the field. The virtual
> sensors
> only show that the kernel handles the descriptors as HUTRR39b
> describes.
> The light sensor is the only real one I have.
>=20
> Two things I'd like your opinion on:
>=20
> - A sensor that declares lux as 0x01 or degrees/s as 0x15, the old
> values,
> =C2=A0 works today and would get a scale of 1 with patch 3. They are not
> valid
> =C2=A0 HID units and I haven't confirmed that any real sensor declares
> them, so
> =C2=A0 I didn't keep them.
>=20
> - In the base HID specification 0xe011 is cm/s^2, and table 16 of
> HUTRR39b
> =C2=A0 lists m/s^2 with an exponent of 2. If a sensor declares m/s^2 that
> way,
> =C2=A0 its scale goes from 1 to 100 with patch 3. I don't think that
> column is
> =C2=A0 meant to be declared, because it also has 2 for lux and 5 for
> Pascal,
> =C2=A0 while the lux examples use -1 for tenths of a lux and the text
> gives
> =C2=A0 millibars as Pascal with an exponent of 2. There is no example for
> =C2=A0 m/s^2, though, so I can leave that constant out if you prefer.
>=20
> Commit c72dcaeaabd6 ("iio: hid-sensor: Fix scale for magnetic north
> heading") fixed the same symptom for a usage that was missing from
> the
> table.
>=20
> Ignacio Gallegos S=C3=A1nchez (3):
> =C2=A0 HID: hid-sensor-hub: Reject feature values that don't fit in the
> field
> =C2=A0 iio: hid-sensors: Apply the unit exponent to the report interval
> =C2=A0 HID: hid-sensor-hub: Fix the values of the unit constants
>=20
> =C2=A0drivers/hid/hid-sensor-hub.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 19 =
++-
> =C2=A0.../hid-sensors/hid-sensor-attributes.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 109 ++++++++++------
> --
> =C2=A0.../common/hid-sensors/hid-sensor-trigger.c=C2=A0=C2=A0 |=C2=A0 15 =
+--
> =C2=A0include/linux/hid-sensor-ids.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 40 +++----
> =C2=A04 files changed, 103 insertions(+), 80 deletions(-)
