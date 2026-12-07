Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638190;
	b=MB77Qb3rMV6CEAu3715DlaS5D0WUO12iJMwdfEAoF/WtsrG3XTFNiPM51S5IBawiu+Le
	 +mE4queWchMkUt/rkGldnl8u9o1V7Q3kFtrTTIysudHm61ezeXOLb9w18iFPZIbLUj0g0
	 q4O+B/+5v8XhGEV0nBICaL7Qu9X/f74VwvKc2xwbNWL0liO5OEugkEVbqcJZ3K5eMzTIL
	 vtvHk36itImcbyLLOG9H2b5TgWgpJu1+JJuVQME08dsu9V1yb62QbJczHQAj6Dyw9xMLi
	 rD2nElCU8+VysPpVsQyD33O3nSXXXa2i1SDm4snyp5Gn2+PlmkaBvQ8bGzCluALAk0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638190;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=JUfWuGk81yrNTb5HKpQR+Htl66pnlG8DxdjlHV8xJPA=;
	b=iIpO0r3ZL1HHyoat/olxYGw2kB3WF0TUrYkU7QywS22gvi8epbETz3GXjifbbiOMmxta
	 XgrS75+1dCtCNMJe9Qh0PD5YOPXoW6ce/hnUMRCoS0QzbUTA4E0W9y4QirUclQ6HAu+OT
	 RWzc2a7l7GnO5fb7RyLbv3bEBC97A2E4KHxPTco3p9LD7FDV+Ifdvff6qiLhksbSFLncZ
	 uVBVPqRjs94APluSyReYeSuHRGvbHOpNPQKF08dgiDnchnj4Uc+OFbLDwrr79HhhVFmw0
	 xVs8+fjA2qGY/hUY+c7EMRMtcE6V2Jds/TcBemGT8EuWPgWFXHqW+CPZmEme6g6IX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X26yikF4;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A960606A31F;
	Mon,  7 Dec 2026 10:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A960606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X26yikF4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638190; x=1828174190;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=JUfWuGk81yrNTb5HKpQR+Htl66pnlG8DxdjlHV8xJPA=;
  b=X26yikF4dhjlb3SJHHCCOh1d7TivvxgYEDq8aAZcOX0owXa/Kb9jx3+n
   xcy9aZD6xIzvPqx88OARPpenqmgVvpPVfqFZp1Vy17k5X7diLwgxpvoE/
   8oL7nodkA86x33n+1+ap6VfXI89kir9aFdIo/QKkkW3ELYg6hhti7TSE8
   /4CuW1sSJMXrZfubof/I06AL5htFZat4BxZrUQRpnN0vkKnEVX0qY52aT
   qgltvAYec2VNIomRFpciXmtYd+4CsIf1aBEjNwGVzWSWicssf0h0a+VBL
   FzuC/aZDe8USYElq0RDfjBBu1btmXbUQPyc1QDkm8pMqqq4Bme7ZShArG
   A==;
X-CSE-ConnectionGUID: zimvQlHpRAKUAMl1SfUniQ==
X-CSE-MsgGUID: TegeklXFRA2ZRginthea8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5553490"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5553490"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:09:49 -0800
X-CSE-ConnectionGUID: cZfxVjAvToW9l6jc1JR2+A==
X-CSE-MsgGUID: bHs7jvzlRvmeJN5GvvJ9bA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14562012"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:09:44 -0800
Date: Mon, 7 Dec 2026 12:09:42 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: matemolnar88@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Lee Jones <lee@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org,
	mfd@lists.linux.dev, Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
	Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 5/9] power: axp20x_battery: Support battery status
 without fuel gauge
Message-ID: <axaF5ihuR6nVOJoc@ashevche-desk.local>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-5-0200fc77da53@gmail.com>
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
In-Reply-To: <20261206-axp192-v7-5-0200fc77da53@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 04:08:57AM +0100, Molnár Máté via B4 Relay wrote:
> From: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
> 
> Add a "has_fg" flag to indicate that the chip has a fuel gauge.
> Report battery full status on chips with no fuel gauge using the
> battery voltage.

...

>  	struct axp20x_batt_ps *axp20x_batt = power_supply_get_drvdata(psy);
> -	int ret = 0, reg, val1;
> +	int ret = 0, reg, val1, val2;

It's better not to mix up semantically different values, I would split

	int reg, val1, val2;

(also, why the above are signed?)

	int ret = 0;

...

> +		/*
> +		 * If the chip does not have a fuel gauge, we check battery full status
> +		 * using voltage instead.
> +		 */
> +		if (!axp20x_batt->data->has_fg) {
> +			ret = axp20x_batt->data->get_max_voltage(axp20x_batt, &val1);
> +			if (ret)
> +				return ret;
> +
> +			ret = iio_read_channel_processed(axp20x_batt->batt_v, &val2);
> +			if (ret)
> +				return ret;
> +
> +			/* IIO subsystem reports voltage in mV but we need uV */
> +			val2 *= 1000;

In IIO we use (MICRO / MILLI), but better to introduce MICROVOLT_PER_MILLIVOLT
in units.h and use it.

> +
> +			/*
> +			 * According to the AXP192 datasheet, charging will restart if
> +			 * the battery voltage drops below V_rch = V_tgt - 0.1 V, so we
> +			 * report the battery is full if its voltage is at least V_rch.
> +			 */
> +			if (val2 >= val1 - 100000)
> +				val->intval = POWER_SUPPLY_STATUS_FULL;
> +			else
> +				val->intval = POWER_SUPPLY_STATUS_NOT_CHARGING;
> +			break;
> +		}

-- 
With Best Regards,
Andy Shevchenko


