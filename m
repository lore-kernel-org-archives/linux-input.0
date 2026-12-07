Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658844;
	b=0c+CY+eMeou7SOEHsP8yCMsPTlCdu8geEssSIjWF5zefuHvtm35+wMirJmlIKeFqhDAF
	 vQHuM09iJxG+v+GoksuIkPZkc+WhEiXkTv12vPjUlJDr7guTKwztD20k1Bj2Y354VcCg7
	 bjCY21MNC5R/rgX+hr6XeoAVL/9vtoWF+IdoAV7bJYNgP+om5ODmJ8mI9JL7g8cdnjDRR
	 hbDVwKsQHBneDNa69otIw2ElveIjRHjrWGqzrB8n6Ym0Cw0EnqMm73Touc7lVTEgtABdW
	 UmAz8+CeLMfwSVKsttjFmJpjf4+kcZaRiP3aHhViWpDCdjl3dkdxkgcJ16hxTHyD28A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658844;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=bo5cKuKSmrPkLbWzCDHtL+Gc1MTHgLiZ3yLyuNuG8gE=;
	b=McOmMdj+OWRy53N7+XgsXw79fY331z7ItI1MXnI9F8FIAs2WhdUH4UJE2m80aHQWlVG2
	 VfWf2NJIg0KHIECkl5frugUC+Cx4hH5YKKEau5G0lhB1yIXc0yfazpUlaOY1OFPpWjZZI
	 an22MQIkl2JRse+MsEREcbd7OVJS0+g/hKuSMXiVGDAIfR9a88/EaLCe6veSu2rk5TUSE
	 rYOuDCoSBaDgNVhuxwomqEKBfQa2B/7OUI/7/NUUMaK8Kws5+7jD3lOzKqakVA5hJnMVJ
	 aIH11MZg+j9m3aIqC8B6J1cuNeCoc6H7ryqDalDbXFxNqXC8l4G3B2LDT/Cgca369Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TlXbq17v;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB27A606A31F;
	Mon,  7 Dec 2026 15:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB27A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TlXbq17v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796658844; x=1828194844;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=bo5cKuKSmrPkLbWzCDHtL+Gc1MTHgLiZ3yLyuNuG8gE=;
  b=TlXbq17vRqovppTpXgcP74xXqn+5IpewaMVMbnEHp+LqnXkYgCu2eL+6
   YnIPLvNYCFDFMJuppTb4m2eOKHpkEcUZD8nVL1QGZrFK7e4bIcbCXSU60
   mgJ0oa9LAOVBtooVMUIY+MLY3AIDk2elcTrHRZbGl/8ID2MZgcyj60dVW
   k/JEY/Q8EXjtXfsh5QsDD1DmR54dRLFSDeQmCLW2094IXoCJWGIFtohJL
   J8SgXw7oIA5+Ec2pMmrngIcHRYnxT6rlFBLWrg4Ljq/SPRTpfJZievnrd
   J8pX+l3Fl4OtHnI4AJNSIG2w9+YgxwAIxYjlKWfNSZxOHln9SQmAv5AP/
   Q==;
X-CSE-ConnectionGUID: EyGb3XQ1QY+cDLPTiiTFog==
X-CSE-MsgGUID: dAhNfUfjSiOmKZOpr83gJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5499321"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5499321"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:54:04 -0800
X-CSE-ConnectionGUID: PFg8c9izTKq08pAU5mZ+Pw==
X-CSE-MsgGUID: EQEr30jJRLydRlpBcZBnsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14787625"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:53:56 -0800
Date: Mon, 7 Dec 2026 17:53:53 +0200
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
Subject: Re: [PATCH v8 08/10] power: axp20x_battery: Estimate AXP192 capacity
 from the OCV table
Message-ID: <axbWkYvJCZeyCjp2@ashevche-desk.local>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
 <20261207-axp192-v8-8-26fc6a4890b4@gmail.com>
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
In-Reply-To: <20261207-axp192-v8-8-26fc6a4890b4@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 01:39:28PM +0100, Molnár Máté via B4 Relay wrote:
> 
> The AXP192 has no fuel gauge, so the driver does not report a capacity
> at all. Userspace then has no idea how full the battery is: UPower, for
> example, reads 0% and powers the device off as soon as the battery
> reports discharging.
> 
> Use the OCV table of the monitored battery, when one is given, to
> estimate the capacity from the battery voltage. The voltage is corrected
> for the drop across the battery's internal resistance when the battery
> info has it. The battery info comes from the power supply core, which
> keeps it for the lifetime of the power supply.
> 
> With the capacity in place the AXP192 reports the same properties as
> the AXP20x, so drop its own property list.

...

> +/*
> + * Estimate the capacity from the open circuit voltage for PMICs without a
> + * fuel gauge, using the OCV table of the monitored battery. The OCV is
> + * approximated from the battery voltage and current with the battery's
> + * internal resistance, when it is known.
> + */
> +static int axp20x_battery_ocv_capacity(struct power_supply *psy, int *val)
> +{
> +	struct power_supply_battery_info *info = psy->battery_info;

I would make a temporary variable

	s64 resistance_uOhm = info->factory_internal_resistance_uohm;

> +	union power_supply_propval v, i;
> +	int ret;
> +
> +	if (!info || !info->ocv_table[0])
> +		return -ENODATA;
> +
> +	ret = axp20x_battery_get_prop(psy, POWER_SUPPLY_PROP_VOLTAGE_NOW, &v);
> +	if (ret)
> +		return ret;

> +	if (info->factory_internal_resistance_uohm > 0) {

Can it be negative at all?

	if (resistance_uOhm) {

> +		ret = axp20x_battery_get_prop(psy, POWER_SUPPLY_PROP_CURRENT_NOW, &i);
> +		if (ret)
> +			return ret;

> +		v.intval -= div_s64((s64)i.intval * info->factory_internal_resistance_uohm,
> +				    MICRO);

		v.intval -= div_s64(i.intval * resistance_uOhm, MICRO);

> +	}
> +
> +	/* There is no battery temperature reading, assume 20 C */

We are able to use UTF-8, so 20°C

> +	ret = power_supply_batinfo_ocv2cap(info, v.intval, 20);
> +	if (ret < 0)
> +		return ret;
> +
> +	*val = ret;
> +	return 0;
> +}

-- 
With Best Regards,
Andy Shevchenko


