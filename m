Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136673;
	b=Y4VCDq0UroQ86TYnpuHi0HqgjpDmAvBWbihI7v22qjyu/W8FyciaNirO+3Hh+rbdIOBU
	 0N4ET9NuBFBKkW+OT7TAx+qzNlyPWhL9mZO/jFYbBKZtBKX+YXXjDrWh5WUMxhWVWQoOp
	 q4CGsVCeUdbngNG3Cw0mK6gd8dAkXTAPmgWBls/YlTdHm48vywf/MDfTwP6LYiI6Ph/5q
	 xn3Idqz0bfNLbyQOcFwg+YbbhqkHx+6FSwuiN8flJWquvUgQ7go7rulTs83Rx7oiy2C1n
	 hMQhWsze3zBHUad+XOqAjFm5CcnfJnQmx13bz/HJVrQJuTlZekusgopy9apwrOmf6cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136673;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=zmdvQh4MrFw0UQw5lxLPNhf/43qipfrYEWapPh28zJY=;
	b=KI7zeHCP4Tj3KfIXPDB43BPhjS2CEZJx7xiIHIDqSWQE6ZP2BCtmAYt4KoXwn0Ax90O7
	 rhTQDiQErE+w3/dbP9GIMHIYUlxRKE4tHHSqf3O9lQDvtaDM7jLSUEiApMsFXBsepNJSf
	 PhRrRHxMjOHZvbmjnsASe5qIJ0dLLk14fZqL/WxfYxSTMkG/b4wMCumZWdEHt3+aK0R1w
	 9bNuJ44JV39VaRoWz2uHqOPxz9CVsM5tG6nFELYEAHbDXtRR8WshyEg3fqc83SZeOIzBx
	 U8b1mnZaXOEqLfbyVtURf8PhRLPmULfbabi/oMm/AMRFCEDjCUIHDiuhicjk+UVtVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZsNh9m1m;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EB5606A31A;
	Tue,  1 Dec 2026 14:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZsNh9m1m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136672; x=1827672672;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=zmdvQh4MrFw0UQw5lxLPNhf/43qipfrYEWapPh28zJY=;
  b=ZsNh9m1mSdkcKCi4FIfY7DCyjR4d9+buKi7LwvE5HgM5YjaFQIIQ6cQa
   aWN0ytFeonoofwgTRC1EhPt8qtq0B3v23UKDyQ/IufFkicxc6l/OmdlmQ
   QlLE8r5xvnNkZm6HGtjkXZd22t0hhiZVe+HO1T5sPzKDXUtKDqhj6rS6P
   nufhGXOsL7DtkUqDzeosrnnGnaSCZMXG8HnvFSKZRiu3DaSiNzWjGipBx
   MOUphE3oWje48DED4nI1HLPNtbyevYKq+xQ+AKP47vZHirUk6+ASGmoTL
   ThvjgcGtZKfHPZ0xY4qwce5eyV2Sbb8xsvzxaru5pmVoKgbnvdcey+IG7
   g==;
X-CSE-ConnectionGUID: VEwnWGaVQ9C5IFawkxZNxw==
X-CSE-MsgGUID: TXBmxIZRTRuPwbUxbVAkvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5022665"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5022665"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:51:11 -0800
X-CSE-ConnectionGUID: X4tjxTJ2R2KzX5KX+9JsTA==
X-CSE-MsgGUID: hECC2HqBTcmKwXeBNvQtdw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4710637"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:51:07 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
 Vadim Pasternak <vadimp@nvidia.com>, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261125221758.2535044-1-takano32@gmail.com>
References: <20261125221758.2535044-1-takano32@gmail.com>
Subject: Re: [PATCH v2 0/3] docs: ABI: report a symbol that one file
 describes twice
Message-Id: <179613666138.15932.15969604689082412217.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:51:01 +0200
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 25 Nov 2026 22:17:55 +0000, TAKANO Mitsuhiro wrote:

> check_issues() compares a symbol across files, but it skips the case
> where one file describes the same symbol twice: the loop returns as
> soon as the symbol has one file.  The ABI parser keys every entry on
> its own, so a repeated symbol on one file is visible as two entries
> that point at the same file.  Compare at that level.
> 
> Doing so surfaces two entries that claim the same ABI:
> 
> [...]

Thank you for your contribution, it has been applied to my local
review-ilpo-next branch. Note it will show up in the public
platform-drivers-x86/review-ilpo-next branch only once I've pushed my
local branch there, which might take a while.

FYI [if applicable to your patch], as per Linus' policy change, also
fixes are mostly routed through for-next unless the fix is for a
commit introduced in the most recent cycle or is clearly a regression
fix.

The list of commits applied:
[1/3] docs: ABI: mlxreg-io: Drop the second shutdown_unlock entry
      commit: deb5935bf1d96df6f48ad94496255299b7fd3564
[2/3] docs: ABI: hid-lenovo-go: Point one entry at the top-level attribute
      (no commit info)
[3/3] docs: python: abi_parser: Detect a symbol repeated on one file
      (no commit info)

--
 i.

