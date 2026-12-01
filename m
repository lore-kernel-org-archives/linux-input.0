Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136624;
	b=kX+/g4s0q5UgSq5nFPrQpA7TyEgCYIJfPcB9W+7RMYAUktIyDFD4cj11O7Rl7d2Bf/Ag
	 BcJamsMG5hf+BOkn7+JfSNFX2hicuWNUJ8nJ7NIDapc3jH+hUlovLoTcYWOwIiZMVrPj4
	 LeFnhYa1i/EvLJfHQ0fQpU4n4FbxRKXasTulateEnhKUZRNn3BCPc7XY0i81WIhcTy/mr
	 6lHIuC2BnMSnc1idPUlhID7PPjBY/wMTV8Oqe6y4y9FCzeWGIpeMsLdlCLgbj/eW8ZJxO
	 hsfHaOL13l21Jsg5vhqilfy4VPMtjS6hxiydz2j6I3hFHmLbmSplUhN+fo5AX/pZLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136624;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:
	 In-Reply-To:References:Subject:Message-Id:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=3xS9V3L2UQ7AK0gP6nFStoX3VXP4u6dQ/5d9ZMYXyZs=;
	b=j8GhdyvaxzZpXqXza0ik3rLSUxyb8HFi/uBY7XyzuY/eABcwyyDip7uc0YQZa6/SOkca
	 DSCfBvr8AT5nEFA2CO5s57O7zEUosYIqDVyZQiqlwUQvGxyn7rJxgAd+oJ2zWMGqgrHo2
	 UXw5R4wKr3+5gGVMzLfxF51XjOIMeAqtGfvXfyyHFtGDkXwAE8bkqbYGnUf+MLgQAfkug
	 qd5qZ3hvMf6vwdKgHZGWdnUjB6fjNLC+26kNv7shRpnREAz1Av9PL99/bSml/N8YI8NsA
	 +Qtc2zuKvnmDrABjGpo8XAXEqAnTV4j+8NMhJLdnSbCU/DaxdUTfvbt7SWO4IggHQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7Ovk0EN;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40214606A320;
	Tue,  1 Dec 2026 14:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40214606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X7Ovk0EN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796136625; x=1827672625;
  h=from:to:cc:in-reply-to:references:subject:message-id:
   date:mime-version:content-transfer-encoding;
  bh=3xS9V3L2UQ7AK0gP6nFStoX3VXP4u6dQ/5d9ZMYXyZs=;
  b=X7Ovk0EN1CukAr3CKVCjImm746V4SCJU1712+0C6L/rsvaMrVavWBD7u
   XXsOZpTMcihRutV81Apdvm9UKjSZf0bIlm36U0hme102TQk6ceWwRTjy3
   eUTr5lJzb5Tjb73nb8w4OykuimI7ypZxPmgii/xdpSQxeRxSWWEyNjQ49
   JnL/d/0Uxl0FpKJEGspsya3tSR5TWN71JaNI5frM7XgoIwEDR73J+kfb/
   yaH4YRImApSlrGb6Ebvz+SOfRvRaXEIRd+ud6lWkuBCUci5VIsW6mOCBO
   Z44+m0oPK5Z8cn1jf18d1e4o5ibAsnXroJoNJ0dvHwkQXyT/uiGrSu0vS
   g==;
X-CSE-ConnectionGUID: sqIQPsJoTrWCzE3He7rsQA==
X-CSE-MsgGUID: OBgZCOMfSieJQUpaGeRqBQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4909784"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4909784"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:24 -0800
X-CSE-ConnectionGUID: vP1rFwYuRk+k6xGH/tA65A==
X-CSE-MsgGUID: 6OC7bY7eQgW94ZQAK1FvXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13389427"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:50:19 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Ike Panhc <ikepanhc@gmail.com>, Hans de Goede <hansg@kernel.org>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Ciro Pedrini <ciro.pedrini@gmail.com>
Cc: David Cemin <dcemin@nvidia.com>, 
 Werner Sembach <wse@tuxedocomputers.com>, 
 Aaron Erhardt <aer@tuxedocomputers.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-input@vger.kernel.org
In-Reply-To: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
References: <20261127-legion-lighting-rfc-v3-0-15c55d9f15b7@gmail.com>
Subject: Re: [PATCH v3 0/2] Keyboard backlight for the Lenovo Legion Pro 7
 Gen 10
Message-Id: <179613661357.15932.15717913600902478576.b4-ty@b4>
Date: Tue, 01 Dec 2026 16:50:13 +0200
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

On Fri, 27 Nov 2026 01:11:10 +0000, Ciro Pedrini wrote:

> This is v3 of the Legion keyboard backlight series. It has the changes
> Ilpo and Rong asked for on v2, and one fix I found while testing them.
> 
> Short background: on my laptop the keyboard backlight never turned on
> under Linux. The keyboard controller (048d:c197) stores a brightness from
> 0 to 9 behind a vendor feature report (0x07), it was 0 from the factory,
> and nothing on Linux could change it. That brightness dims every LED of
> the machine. Fn+Up/Down/Space are handled by the firmware, which sends
> the new level on a vendor input report.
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
[1/2] platform/x86: ideapad-laptop: Ignore keyboard backlight hotkeys
      commit: eb119fefaae67a2213250f5486c8a62a39ffc09b
[2/2] HID: lenovo-legion: Add keyboard backlight driver for Legion Gen 10
      (no commit info)

--
 i.

