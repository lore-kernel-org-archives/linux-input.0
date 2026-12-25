Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221615;
	b=qA8ny8MRZS0bxlutGZMVoHZ6rE0hxh4rsp/D7efmAWEVEY2wWzpQ2bgz1R3ncr886w4k
	 yfZVoDuzJoHteqN9xJF/aSf+u9tSuDHzLFJhAcT74ErTXbl4OETAlQZhr67RYhJAZnFxN
	 q/484wXuynkTZ7eevOT8rGgHoyEMSfmZMfCRpaDRnU3PmmVCParJRTgMh3U53Dsr97Hfo
	 Qz4GNa4gRxjrn8MRTf/oqnNZbYvw7a9f5Pu9ILwBrLK/vsnscawoCFIwadiW0WSGlW7pd
	 3C+Ld9DUDpZwTey2/VX5T71Kk3kgtkJ/BOppO7X6bnjMD5PfbYmDb7rG3p422KkpxAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221615;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=+Oow19EbborvBiUD4gqlTnEjP1CbMIFKOtbF0uEPkqM=;
	b=QyFQDyKZ5+n+saVGKfmr/9N+Or+TRXRyjO3dyBtwvTSrGJy89y7BAwh+VSxUyauBjSn5
	 5pULr8B/WcWJE+Jp9xV5DFFMMi8vpIp9UYAqwceC0YjCsaSU8PFOwMq2Y0SUdXNGOP5z1
	 gHrqGeDaqzdjCITCBWyiizESA8tX+rfGQb8ly3+IIJeAZIRVK/XdYWBcXdEC3ab9HUVbS
	 44BWftA98JGrtlHbztz5KPEphf0GfnY56hbfGGZfGzj557MW/UPfT5RepeobvzkKpOj/p
	 mMcsazLKe6KNQTP+jP2CuN06ddAp8onfI+fOwx4/15RtcKiN7BZjlqIXRs5qkmswgIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aljVQ9gV;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699B2606A321;
	Fri, 25 Dec 2026 18:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 699B2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aljVQ9gV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798221614; x=1829757614;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=+Oow19EbborvBiUD4gqlTnEjP1CbMIFKOtbF0uEPkqM=;
  b=aljVQ9gVsYoAsXkboI3M/8sK5QBnuAORSkJHFk3o64T2BRJtC9XctKpU
   k7hu7u/7BX1/5U5YNJVzPKhX6cQ+g+RiR6tmyfe6jPL4c88tCnj807LGX
   WYDDwBhR3sn5uPQw2PPrVuf6SqGfxk/cZwNQMY+vqAybkskB/jzvrrdEQ
   AmNGuodAtDMLJqQmEXwOeFABtKOPALV19CjFkOAUREd4BtC9d2h8lLuC5
   RWxAkxsMcv8MjYnC77DmKWIfsajQ2XjuWfBeOnhf2oElp7xTFJCUcvnTZ
   C3bIqtu+ZU0NdjNGvrJfhiNogQRG+ffWJttyeMhynpsaQ8tx8sg/qxi0Q
   Q==;
X-CSE-ConnectionGUID: LlqfzCeVTV+sHmZnYhfN3Q==
X-CSE-MsgGUID: LyEJWvrPTQiI/bnFg4/ilw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7148641"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7148641"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:00:13 -0800
X-CSE-ConnectionGUID: O+EML6zASHyswQgw1orJqA==
X-CSE-MsgGUID: 82YnLvluS0aZ5vWMU2m79A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="19703938"
Received: from gabaabhi-mobl2.amr.corp.intel.com (HELO [10.124.223.236]) ([10.124.223.236])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 10:00:13 -0800
Message-ID: <9d60b4463a362a9d8789394a0af23bfd1cbfc1fe.camel@linux.intel.com>
Subject: Re: [PATCH 1/3] HID: hid-sensor-hub: Reject feature values that
 don't fit in the field
From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
To: Ignacio Gallegos =?ISO-8859-1?Q?S=E1nchez?= <igallaecus@gmail.com>
Cc: jic23@kernel.org, jikos@kernel.org, bentiss@kernel.org,
 dlechner@baylibre.com, 	nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, 	linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, lixu.zhang@intel.com
Date: Fri, 25 Dec 2026 10:00:11 -0800
In-Reply-To: <20261225164830.45959-1-igallaecus@gmail.com>
References: <20261222094123.30757-1-igallaecus@gmail.com>
	 <20261222094123.30757-2-igallaecus@gmail.com>
	 <3a22302a30f76ea9f03fc8b9098f332539c6cfe4.camel@linux.intel.com>
	 <20261225164830.45959-1-igallaecus@gmail.com>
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

On Fri, 2026-12-25 at 17:48 +0100, Ignacio Gallegos S=C3=A1nchez wrote:
> On Fri, 25 Dec 2026 05:53:01 -0800, Srinivas Pandruvada wrote:
> > Better to add
> > include <linux/bits.h>
>=20
> Will do in v2.
>=20
> > The return error value can be consistent in both cases (-EINVAL)
> > instead of -1 and -EINVAL.
>=20
> Totally agree. The -1 comes from hid_set_field(), which returns it
> for
> all its errors, so I would rather change it to return -EINVAL there,
> in
> a separate patch, than convert the value in the sensor hub. What do
> you
> think?
>=20
You can do in V2 this patch without changing hid_set_field() output
(Any non zero return will be -EINVAL here). I am still looking at other
changes, so wait for sometime as this holiday time! For the unit
descriptor changes, we need to check we have any of those used in ISH.

Thanks,
Srinivas


> Thanks for the review,
> Ignacio
