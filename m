Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020504;
	b=2us9P1DA5fqSyZyxMbhSZER/FUxxWkJ5gaxN7ECAv0M1+0NEjzrdTEkDWzi0oe/W42QO
	 +zrrPm1CBila9JzH2cnJusYw9/Tvbd1gLLZtjPLn3K/tuzAUp5XNcmZGRL70NXpWREGxe
	 ALf6yZG92A01nZPhRAXfKLbq/hL06PrvZ8z3HbhRCIF5gooOkZGAjOOfWGkywakwwg1Pt
	 wGKy4vJQJLb5ritr7pPM2F0+eTUF7XzjGVZ76sgEAgAYEnvjFvQ44yrHUKoj1mIe1Tat/
	 Z/j7NJx2SLRmZ397n99t+vC3vnNeKEULKBSwSZGKrp+QqdubC3VvRouu/bxYlJbboWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020504;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=eSpmedm4zXv2gogCI35nhbiz72fFS0ExmGqCmDS/N+4=;
	b=AP4cRxxpPObZaBDnBnS3+TdGvu9SKEaxoIzIf9KD3CcvDF8rZmzDExjPkEL+AwBKo7SO
	 Y0IUlhgmA98m4S7n3sQ5eH5+8SMkbUbp7XkkBNUHA17BNxmArUCAW8d4SmQ6qmePddW/J
	 SKk97UK15+ytOOH9Wc8OtWlOv3kjmP01BACQx4p0XFic0+1uEEj8+uN23aav2sYY3Uzpq
	 HCSVCnhGRL3InKWSFOvI9WdMGalWnBEC5ZvMdo0Bn6GFT1AK5QZzj+Ck5fjb5pfoqsOmA
	 toAC1JU8C6zw8kfZ7Lxne3Y+JSmoGtYqHp5gK2h+aH8auDn/3E9xVRkWV4snefFWs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JSssVawF;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32ECD606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 20:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32ECD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JSssVawF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797020505; x=1828556505;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eSpmedm4zXv2gogCI35nhbiz72fFS0ExmGqCmDS/N+4=;
  b=JSssVawFX//aq8YZfC4VO11JOorlyBuwzdcPeHswDndgOc9hnKA/Jpo4
   FQ26QZT9vfbi1QHC5dam94ag1CMeyKmjTJfiP4l/sf6tE3NZMujVl/yQB
   +F5yjlPnPOwyfciZCuPlT0gYIaWRaleu0K8dbbrEM8jgewn9aijRiEU8q
   Wlc1cZGv2F+NXrmg/0/go7Eq39tTqVHD/5J0LVgcPzdGXc4EaREPGQYRM
   T2YWIApo3/0zCpF0cHp2xt+4wS9oD263S7/t23sTzpozNPsAv0u89OVAQ
   vZbwlA5wbUcuHjyg69d/iuJ9yH44B7OYPuBt2fMgKNkL2yKlwT4e5hsxP
   g==;
X-CSE-ConnectionGUID: nv2l0WRARj6CjKeuPKreKA==
X-CSE-MsgGUID: B6TVCkJ8Q4Gdy5gr1udYcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6076140"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6076140"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:21:44 -0800
X-CSE-ConnectionGUID: DpDRikkXSxiM5YkhesYNlw==
X-CSE-MsgGUID: EFXlJ6baTxmbd74vIpJj5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17917224"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 12:21:43 -0800
Date: Fri, 11 Dec 2026 22:21:40 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: linux-input@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH v1 1/1] i2c-hid: Combine depends on DRM || !DRM
Message-ID: <axxbVLqEQt6S6sdz@ashevche-desk.local>
References: <20261207092942.3669801-1-andriy.shevchenko@linux.intel.com>
 <ns175762-o356-pn3q-o01r-pp6508n1oo44@xreary.bet>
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
In-Reply-To: <ns175762-o356-pn3q-o01r-pp6508n1oo44@xreary.bet>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 11, 2026 at 05:55:03PM +0100, Jiri Kosina wrote:
> On Mon, 7 Dec 2026, Andy Shevchenko wrote:
> 
> > All of the modules under I2C_HID require the same dependency.
> > Combine it under the menu dependency.
> > 
> > Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
> 
> Applied, thanks.
> 
> Please don't forget next time to add 'HID: ' prefix to the shortlog.

Oh, sure, thanks for reminder!

-- 
With Best Regards,
Andy Shevchenko


