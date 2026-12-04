Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418107;
	b=uL4B29Y8Kr1lZ6WdThNqbLqwwxGk+8/aeDw5Ah4xXTzAArtMoJ30PGSEJOB38w65flW9
	 SSh3kepSVz4TEJWJQW1XlP13rJFIrBnkqDtxhD03mpKphVvvTD+F5SiaClJz7mIz0EWsK
	 FEb6Xns/VcNprEfepJ417JZMI+rBg9TnoVBFM6NiyAzCfMSk054pCJB+qv1ueGnLrWgms
	 8C6dFrZ6qWfb4QbMYYPg1PU/17UXObYUFkX/UwK8YVZGPdVU4sFu4YzyBeuxemFClj0X1
	 qKwSz31cgPCXl1/pRrNamhVVypcU/L5Y9awi26AFz0fA5hBhSQrL8cgIr1wJwyw23cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418107;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=wySl/abc4R5+TjNq70bOxpwimy9aHr/Mod0xtSjSp/E=;
	b=0oO2j7Bu2GsPuLfJh/BYGC26OsrJB+G8Y/4SYVJIGRG5ITMM7VIfIMzbj/N4NXMvmfYa
	 s4AT2XRAvjfboetD99OqgnSwtD5e4nU1xPAI9THRsEw+q2WfoUghsbgOQvgKcbwI91m4k
	 OksDHwa+/ZwMLHyw9os5Ezb0MMOR3bh8HyuMldMEtQTmTv2UPDcT9cl89A7CgVg+gnOVt
	 7T5GfiXNdqyjN/MFfwMiZc/aXUmC+Kf79caZV5p+iZcqa+KirggbDsJE5OqWx9KhSRicr
	 TTsMx/cVDDaaIdyzoVOczDuFlMci997vGUTA3wyyTl9GKHvPt9vVHvigBwfygg5sVWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jttkXFdM;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F823606A322;
	Fri,  4 Dec 2026 21:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F823606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jttkXFdM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796418107; x=1827954107;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=wySl/abc4R5+TjNq70bOxpwimy9aHr/Mod0xtSjSp/E=;
  b=jttkXFdM5XHIQ6rpSsnla5bYkdwW5A2klDWJSFdeXkX2eD9zDO3TJZDS
   RaRtjeC8bEpUZ0eLuXCC8GFZGPdVyspAHP+uwSqbNf+frptzL96fL8cx5
   GjEeITjEW1e6EgNF0SdisZl0TgGdlH7CG8dfaxl1RiTD355sdBcz9yQIE
   qE1Y4hNEQDRLskhiYJdNlrB/53sy3QWgResWLxjA3e+pfXUWwkhuy58k+
   wphV7eoqToHeFiIp2npK34y7Lk99IaOFBh29P5lyOZaPmK//sPItBYiQj
   gmiQx6nHptmj9ZpOFXfcF21LN0vtKZWvIX7eHb8iRzYjqpZesyKzyh+kV
   A==;
X-CSE-ConnectionGUID: rfImBNFSRmq4zNxLpmz8wA==
X-CSE-MsgGUID: 58njWRcRRJmDRi2ZS1xnww==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5428211"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5428211"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:01:46 -0800
X-CSE-ConnectionGUID: 6jQtO8TbRlCfqnvyA2yCtg==
X-CSE-MsgGUID: 0qiNt9Q8QTGq8w1ylkRDFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14068837"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:01:42 -0800
Date: Fri, 4 Dec 2026 23:01:39 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Cristian Mazzotta <cmmazzo@icloud.com>, Armin Wolf <W_Armin@gmx.de>,
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org, Tim Guttzeit <tgu@tuxedocomputers.com>,
	Werner Sembach <wse@tuxedocomputers.com>,
	Hans de Goede <hansg@kernel.org>, Pavel Machek <pavel@ucw.cz>,
	Andy Shevchenko <andy@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via
 hid-lamparray helper
Message-ID: <axMqM3u0nPJyk3A2@ashevche-desk.local>
References: <20261020-hid-lamparray-v7-0-47418b667b47@tuxedocomputers.com>
 <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
 <CANiq72ne4Fs37BXwDM0qQvcHB+1k_Nzs1cAXsjPnPgADgOAOjw@mail.gmail.com>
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
In-Reply-To: <CANiq72ne4Fs37BXwDM0qQvcHB+1k_Nzs1cAXsjPnPgADgOAOjw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 01, 2026 at 01:24:05PM +0100, Miguel Ojeda wrote:
> On Tue, Dec 1, 2026 at 12:27 PM Aaron Erhardt <aer@tuxedocomputers.com> wrote:
> > Am 20.10.26 um 11:51 schrieb Aaron Erhardt:
> > > Add a new hid-lamparray helper module and integrate it with the
> > > hid-generic driver.
> >
> > Since this has been sitting around for a while without any feedback by a
> > maintainer I think it's valid to raise the question whether this will ever be
> > merged or what changes would be required to get it merged.
> >
> > In particular, I would like to know whether this implementation is going into
> > the right direction and what blockers there are. If the feedback is that
> > LampArray should rather be handled by userspace, I'd be fine with that. Either
> > way, I just want some clarity to move forward.
> >
> > +Cc: Miguel Ojeda, Hans de Goede, Pavel Machek and Werner Sembach who were part
> > of the original LampArray discussion:
> > https://lore.kernel.org/all/1fb08a74-62c7-4d0c-ba5d-648e23082dcb@tuxedocomputers.com/

Your reply there and HID approach sounds good to me. I briefly read the last
several messages in that 2 y.o. discussion and I have nothing to add. Seems all
people agreed on the LampArray approach.

> Cc'ing Andy and Geert as well who take care of auxdisplay nowadays.

Thanks, Miguel!

-- 
With Best Regards,
Andy Shevchenko


