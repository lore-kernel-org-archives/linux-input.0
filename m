Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646805;
	b=rhz+rW6p3AZ5PPQ9Xp6TZcJ0/bv49A6Y2yuex/l4HZlhvBewa2aSejaLmPH3KedXk9WL
	 FuvhU+ZTsMYeBID8+S34fMuMYy1VeervSt4hxak7rL1bNtimiSFjTZaP7yg/20LurHL9z
	 l9U11WxkQDyigt7yqnTUSGnlk1WgEYJtRiDQQNDtRNQ3SIbTpDtP/+OOaYYgu47pJ2kCQ
	 DaW65KLFEO98lb3BY9nQcgpz/eEWgHIqevC8aXOnXkLOqUKqCgcjhwb2eu7o5+Axy8Ldd
	 Ndw5Dr4XNw+H6ttY+4U1AYlnuAc2FkNN91LD7bdamoVak6GjHhoKbsoWL6H1ewtDBFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646805;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ubZXMZrZWVrpqHUoG6TDLGnjehttOALRO9ewMgfePiM=;
	b=itAVewtosIuVPHkiUOMwS9ZiVUri0QwYnk86RdBg6qLaJawoT90Tth0Dmol/4aJ5re3L
	 RxIsEmDaVe3uvHKDLhT3CeF2LNHqIfWmkdgiL8aTKHP6FlakCJyhs88yiZtz0UP4JK2ME
	 RLLULYOq4Z2ypeF8dLGB+ivswNOV7K0UOajKqeEJxD8tPDUr1UgGdBkgTZljeR2Rzu20L
	 KMG4ojAecFiCv6gy7LG1USO38rv/RdhjSYokfUvvuP+DuVRMHKvDze8a3IeUzhNZiMOef
	 unSIOYOFuJ3qsME8g/4i73ipdo7E+vor4i5EF4ItavYYezNZg9BSm0voq+whYPuemzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pgxx2Cc7;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F327F606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 12:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F327F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pgxx2Cc7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796646804; x=1828182804;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ubZXMZrZWVrpqHUoG6TDLGnjehttOALRO9ewMgfePiM=;
  b=Pgxx2Cc7Wr/7OY1RecGtMUfYLZlCF6OKxL+cP9nFkXRy5oM+OXGjn2rK
   GwZ9h8Mj6I9+O48Ly19ndfFLIwhzze6Mlyg8pDlf4WFP8vepnZ9Ni19gZ
   dzYJtDHkYug17aFj6Ln0AvCmwXdMlxfsV+VAEnlH+zUWSFOFwttZw4SNK
   1Le5jIYZYzE0kjcm5nLTGukzoWtqRWjtZMM2tECEvdwZxMzJTtRZ1jII8
   me66dM7zhHRlvIUWBD1cgDNcqdLu6fEs0Ce5SfIkE7yBIJrVr5hqG+Uv3
   7Uy6eKWEvdYqYB+aw9Hv/zeqtiZQT6j645n+Aac5i0BlMAx2rp4kigY8y
   A==;
X-CSE-ConnectionGUID: FqlJiHrARNuytI5GZ58Nlg==
X-CSE-MsgGUID: zYBNStHJRlmKv2W9MhmHlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5537159"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5537159"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:33:24 -0800
X-CSE-ConnectionGUID: +I8XFo+/RnGYmA2iCb3Ocg==
X-CSE-MsgGUID: XGnaoOGaQ+aZPuGB/M3ZTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15159862"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:33:22 -0800
Date: Mon, 7 Dec 2026 14:33:20 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
Subject: Re: [PATCH v1 1/1] i2c-hid: acpi-prp0001: Fix the OF ID table
 handling and related
Message-ID: <axankOfiTK2DSWoO@ashevche-desk.local>
References: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
 <sashiko-outbox-253714@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-253714@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 09:39:37AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] i2c-hid: acpi-prp0001: missing Fixes trailer for fd7c67d05fb6
> - [Low] i2c-hid: acpi-prp0001: commit log omits technical rationale for
>   change
> --
> 
> commit 1816832c2074e4a35ea6568d7b5a2c5f3f473270
> Author: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> 
> > i2c-hid: acpi-prp0001: Fix the OF ID table handling and related
> >
> > The driver has a messy approach on how to handle enumeration on
> > ACPI based platforms via OF ID table. First of all, the of_match_ptr()
> > is a cargo cult which is not needed. Sashiko was even right in the
> > assumption to drop it completely but the author went with a comment
> > to shut Sashiko up with unclear reason why. Moreover, the header
> > inclusion section is a mess, which needs to be fixed in order to
> > have ACPI and device property APIs available. Fix all this here.
> 
> [Severity: Low]
> Could the commit message explain the concrete bug being fixed instead of
> referencing prior review commentary?

> acpi_driver_match_device() calls acpi_of_match_device() even when
> CONFIG_OF is disabled, so wrapping .of_match_table in of_match_ptr()
> leaves it NULL on CONFIG_OF=n kernels and breaks PRP0001 matching when
> "hid-over-i2c" is not the first compatible string.
> 
> >
> > Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> 
> [Severity: Low]
> This fixes broken CONFIG_OF=n ACPI PRP0001 matching introduced when the
> driver was added.  Should this include:
> 
>   Fixes: fd7c67d05fb6 ("HID: i2c-hid: Refactor _DSM helper and add i2c-hid-acpi-prp0001 driver")

Okay, I have nothing against these. I can do it in v2.

-- 
With Best Regards,
Andy Shevchenko


