Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058980;
	b=4RuqYoGMn2kZggWN07F7u09LZCZkAvO6Nl/AStzhds7u4lXYZtWZJkNk/bqxky+BGXGe
	 QcKABeb25mM+snVSodJ9Gaf60kiycJ1ICLjcMX0JLlqbGaXNY7/rlH0gbnPLTBsMycGV9
	 StMz30v3XrufmKIUwjS/Cocrnpdd3VbV6jpTCeMtLK+nPeh4afa7DulBI07x2g5e+SpPL
	 48gbDcwEO1cSC89SK5/B6ptLByPqvkQBU5kS2RoLZMQnKsw6o273z0924W+6ZcyXYgYEk
	 yT6iprBHxyxqEQ0uDBq5hzVkHCNMMZS7uhs2Aogq7+8IxozWx7lrFTA9oJEdxpQD9jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=sFHAdXD4Bid+cqzYB3ZkZqNF3HdDGl8LmrpRbW/IeCs=;
	b=F/EeNHRfwx0s24Vhokw7nA78hmcH2V7f13o8H8XZJVnfcM3oQr/SZWaXmFc7ErwkQD94
	 I+4CPDd/qDxHZvz+As0p3w6rNRje8gBV8/Kl9XQ8UwxsE/avlKhFBlKc7dFBOqsa73N3T
	 q7xFvNDjLMPIOMnxXmOEAAhEqMBccU8fqxQll4yP/tJEeCiiin/CcfOKrRn70cp60HmUy
	 cvghOLsPDfZ9crtZYmGrVR2yK/9XyUpTZZJEGSvp6mcnoV6v8os7TiosMzkQC8uSRKeDE
	 M0y+D1/9rGGt4BdT/JKnon4DpykUhZZedp0UbJ2ZcJxlRxTbbn3tdk4IDAgTznkBe/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gIKMZJ0Y;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856CE606A31C;
	Mon, 30 Nov 2026 17:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 856CE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gIKMZJ0Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796058980; x=1827594980;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=sFHAdXD4Bid+cqzYB3ZkZqNF3HdDGl8LmrpRbW/IeCs=;
  b=gIKMZJ0YaT3CU9AizISbfQMHcyro5IZuVgPWhVaV+wl8dUCqjkdEbp5Y
   ulBdNgoqLQZQ2BEvLY0yp/ApPLM7XVve5RhC1fWIgawQOpPhjpxRNpP8J
   lX97WS3opTJ4SfDBGb4ZbdcF/Ha7xOIJy8MQT0IbVKa4bIbXgzrJUoSeX
   y8d5gRYoj5CaX6cZjmvsv3x4JmD3AKREQfcmuBfRDS+P9OakH/K+o+HVK
   8mXRAOr5bJKnZENHhueGEravME5VJUMfOA2OxE4dySXGIZAJYV2oiLEFw
   WgnmlPV5ejl1PWvUH1m/rkbtBecTPS6WNMqhp4qLijDZGxVmtdPZW9exm
   Q==;
X-CSE-ConnectionGUID: uX1N9QvJQ9OblniYlWRUSg==
X-CSE-MsgGUID: CRHioe6hSne10SqW7+naQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4902222"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4902222"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:16:19 -0800
X-CSE-ConnectionGUID: 5ozZUYWaRCuFBzvFx8WuLg==
X-CSE-MsgGUID: OFFsNe1ERkmH+bgVAPI3fA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="12828932"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:16:17 -0800
Date: Mon, 30 Nov 2026 19:16:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Sanjay Chitroda <sanjayembeddedse@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/7] iio: magnetometer: hid-sensor-magn-3d: drop
 redundant probe error messages
Message-ID: <aw2vXdjLY4UGy-8P@ashevche-desk.local>
References: <20261127-19-oct-hid-iio-unified-print-framework-v2-0-3f476fe1a940@gmail.com>
 <20261127-19-oct-hid-iio-unified-print-framework-v2-3-3f476fe1a940@gmail.com>
 <awlkzVRCTNaA4-gJ@ashevche-desk.local>
 <6D3C4DCD-559F-4552-ABAB-C37BCB84F6AD@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6D3C4DCD-559F-4552-ABAB-C37BCB84F6AD@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Nov 30, 2026 at 10:34:24PM +0530, Sanjay Chitroda wrote:
> On 27 November 2026 4:39:01 pm IST, Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> >On Fri, Nov 27, 2026 at 04:03:58PM +0530, Sanjay Chitroda via B4 Relay wrote:

...

> >> -	if (attr_count <= 0) {
> >> -		dev_err(&pdev->dev,
> >> -			"failed to find any supported usage attributes in report\n");
> >> +	if (attr_count <= 0)
> >>  		return  -EINVAL;
> >> -	}
> >
> >What is the meaning of attr_count < 0 value? Does it hold the error code already?
> >
> 
> attr_count is not the error code. it's incremented for each supported
> magnetic channel usage found in the HID report.

What is the negative meaning?

...

> >> static int magn_3d_parse_report(struct platform_device *pdev,
> >
> >> -	if (*chan_count <= 0) {
> >> -		dev_err(&pdev->dev,
> >> -			"failed to find any magnetic channels setup\n");
> >> +	if (*chan_count <= 0)
> >>  		return -EINVAL;
> >> -	}
> >
> >Same question here.
> 
> *chan_count is the number of IIO channels successfully configured from the
> discovered HID attributes.

It doesn't answer the question.

-- 
With Best Regards,
Andy Shevchenko


