Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638290;
	b=XXjZSZk1w6LCjDFi+S9qR4wRbExGj2sKBPHlQ+2PpeH52GsxkZaJ8p0TWDI0ihhw6vRT
	 /p1OSGDWw/YcFitwiPyYB9lQMEUB2ZZMM70HUlgBIdAGGKJY2XJjuyvGmWJiDAZ7kkJJB
	 7C7nzLt6c5Ss8nLtex8xqlilLxRlyzX1EBqlReh9gpc7zj8kTYOug26kq38li5+ZSaZET
	 YaPG2Xd1ovlfzvB6JrqnKx6VXxO8r1zXtz5k0AzNiOLzDpJpn8JWXXT+Z3W46ta0agcpC
	 u6/JpVZxd2+xfCZodgve6zAKbXR0ZbDbI9sEb33HFLM0/wnb+8iyieo9hWSUu/4WbWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638290;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=mS3hz5MivnIDXfMdZXE29awDtPDvexVhD82wuLYNn5g=;
	b=p6IarE99F0xskoT/CYkr5h3wkg+bXBlLE/bU4pqbyHtniuJ8EPQPYsrq9NdrbwXTqe8N
	 prZLONuXnlQJX7Gz9bOjBQ9/1fyETKSMyULxTXqC700gL2JwlxiIsPJiSXGhHdDv/czsW
	 gY+xcyrd08LR+K5QjT0jEgv9bqF6mdUe1MQT6vf61ilF8WPvFt3UE0j4Rl965hDclbr6C
	 ecW+thCXVhNKpzesdepJNQ0M4kZqNs0MOuBq/GAleXER50huthnzwJKmFtqY5xca/DSis
	 iZNR/ZDmu5GAC7Mf/i/hShJpMj2em4oirZu/r3KUh5EkwXzedrJncXbR/07V0t8nRgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ON2frIPw;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2D3606A31F;
	Mon,  7 Dec 2026 10:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ON2frIPw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796638291; x=1828174291;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=mS3hz5MivnIDXfMdZXE29awDtPDvexVhD82wuLYNn5g=;
  b=ON2frIPwD6bx+IFIHjQsXK4gBHgyQ/XwQYqx3CfhUW/qs1GoAUu5SkGD
   piEz8v/vUKyapqo38hbGzpLY78ddM2UdJLv3vYQk+qR+EVBwVuk5DYz5w
   aqP94IfVHrbDzcbenhNcKSpV2k81E/mjbJrl3mw73p1M8/qfSBPM4wJIj
   Du4dSz2LO+ehA/URLGftRr0V7L+e6fnlaKVkOWYaBUJ45ObVSAzwWcptP
   y20kUHKhcOrFzn3FPyC6WPHCX/Xq+ZEjxoJws2cmgABDRjSGsipvccChW
   8VyhxB1VkmSyrtLQY/eW0iJvat0KjR6F83ebZAmyLHrOUOUJE9PsVwH4J
   g==;
X-CSE-ConnectionGUID: o/6L4ORyT+6CpAw6HH5l8w==
X-CSE-MsgGUID: j5WKhfSFQP202uikDk687g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5432961"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5432961"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:11:30 -0800
X-CSE-ConnectionGUID: H7WnqIrLQW+mKCwQTGCfgg==
X-CSE-MsgGUID: pNNL+abbQHaZdVtu0gvrFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14810953"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 02:11:25 -0800
Date: Mon, 7 Dec 2026 12:11:23 +0200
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
Subject: Re: [PATCH v7 7/9] power: axp20x_battery: Estimate AXP192 capacity
 from the OCV table
Message-ID: <axaGSyZynh_QVRGO@ashevche-desk.local>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-7-0200fc77da53@gmail.com>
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
In-Reply-To: <20261206-axp192-v7-7-0200fc77da53@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 04:08:59AM +0100, Molnár Máté via B4 Relay wrote:
> 
> The AXP192 has no fuel gauge, so the driver does not report a capacity
> at all. Userspace then has no idea how full the battery is: UPower, for
> example, reads 0% and powers the device off as soon as the battery
> reports discharging.
> 
> Use the OCV table of the monitored battery, when one is given, to
> estimate the capacity from the battery voltage. The voltage is corrected
> for the drop across the battery's internal resistance when the battery
> info has it. Keep the battery info around for this on PMICs without a
> fuel gauge instead of releasing it after probe.

...

> +		v.intval -= div_s64((s64)i.intval *
> +				    info->factory_internal_resistance_uohm,
> +				    1000000);

MICRO?
(from units.h)

-- 
With Best Regards,
Andy Shevchenko


