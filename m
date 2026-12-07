Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658135;
	b=bc8sjBrCgNlRCGfWlSvcUCxDEgY5eECbRuEbWQRb3PD1p8z5P1N1bjMI2+tJB7PLgb66
	 A6KgbR9of7h9GxitnP2U56Bf31z35FvGhZsS51tkD/A1g2rT64k42ebkj72HTSUVVa7OB
	 v1Ys8Vl+d6RwOKXBeig7i3SIhNLu2E0gfBTK6+TRZonSNY+Ig72QCn+GfAhUUKdf99QI6
	 NG/EdBCqlaJYtrf9rVj3S+3rXxOwa8XZISJGqtAmFyTCo9X46P14mhHMyDAdV310CIINa
	 f/6KLKyxjYk5DrZe6O7JEDy/26BnrtVDPfbzxK+Hxnoyb8vIDGD1YV3xDzYOSbAt82g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658135;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=En4/qx89xMWxArPPyYOtvEYsHjcT9JHamkodlWeq9BY=;
	b=yo3ZWZN7mJcE6LTWyeqI5t7EzXhjP8Fdz83D/fbafJ2QgRFb5d/2eakCOJk7EaIduM6w
	 WYKaQW3+Ouq9dl6QlmcM+QBLIwnyoU4ssbJ3QuLrdfLs0QWM+1y0ypmkXAnCIxuEXU566
	 WM6vOkIkcTdiq99LUSbl9m7l7I3BoA/r4FZTiP28HKPwt4NClMRgieSxWliwxAPd61BNj
	 C9iYx3rqldickbwBPq4+xyuT8yX/z+vid2FdHC4OdPXy/wIagUw1OnbTJaOtmOP6PRVi5
	 EAuBiX4FJcYXja04Jj5/QK3ihdnD11ofF7t4QN081dRZaxCt/WfJM1nfh7QGFJLJBGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMfHllaY;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE33F606A31D;
	Mon,  7 Dec 2026 15:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE33F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XMfHllaY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796658135; x=1828194135;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=En4/qx89xMWxArPPyYOtvEYsHjcT9JHamkodlWeq9BY=;
  b=XMfHllaYLozSWB5kXjzDi4OrZXjbHQc8gzJfxV81rs2R+hTv3Y1Xayen
   A/cZPalUM0q//Z80sOY0nbimwodkMs4EzJG8bi98oD6v9UDMOJIk1ME/p
   VnZaWnk2C5pFvy0h2i8fiQ8M+p6krgLHuVvz4vWMybu4d6UrBueA2BvGg
   NJFfpT3JQRA90mOhNHBcX/3Y6K+YBlZy0v2Y2CoDhsgW+5RKD8YORbrSG
   3RAuMR/T5sPpDLDBinldnYP3ccyzxaOd3eYmtd9BqZTAemPZCQhNpOhbM
   YeFTG25PvOXxLth3hma2UVDEWdgzPSyM6MpGlX3tdbIwUcY+t3FYoecSr
   g==;
X-CSE-ConnectionGUID: EFc1zCLOTs2noUvxtJbcPA==
X-CSE-MsgGUID: bI2lwlJgRXyfrqrZpiVMaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5585259"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5585259"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:42:14 -0800
X-CSE-ConnectionGUID: XLkUokdmT/OFMmDE78TN1Q==
X-CSE-MsgGUID: TB3Ic8LAQ6WmIOgdDVD81g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16364990"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:42:10 -0800
Date: Mon, 7 Dec 2026 17:42:06 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: r4nd3l8888@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org, mfd@lists.linux.dev,
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
	Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v8 01/10] units: Add MICROVOLT_PER_MILLIVOLT
Message-ID: <axbTzhnW7JIWjqkQ@ashevche-desk.local>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
 <20261207-axp192-v8-1-26fc6a4890b4@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-axp192-v8-1-26fc6a4890b4@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 01:39:21PM +0100, Molnár Máté via B4 Relay wrote:
> 
> Add a multiplier for converting millivolts to microvolts, next to the
> existing power and energy multipliers. IIO voltage channels report
> millivolts while the power supply class works in microvolts, so drivers
> bridging the two keep open-coding the factor of 1000.

...

> +#define MICROVOLT_PER_MILLIVOLT	1000UL

I think no UL, as voltage can be negative.

-- 
With Best Regards,
Andy Shevchenko


