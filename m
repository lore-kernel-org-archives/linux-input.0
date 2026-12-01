Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137126;
	b=0IgpzqRogh4js1U8MnANSnUCMH+pOdS21OplYVoUFyOt2iu8DtJmzLiriG/keCSOFaSN
	 3JP/oWM+xa/WmoMLaHf/azb0fdhdJHSZc9WfQ/1Y09HFIcrKPClPIzVaJQTMm9VruXw9s
	 OOJ4f0frcxiXI9g83fDXSxtH6nAIkuIjMyqgYnW7pzrNjzHLbJTCsNBlaIFMs6FcqRIus
	 nkg7deeuoeAfn/6SVScVj4XfTTF3UyD3BgLumTstccT43hJfYS/pxHrDYOWI11LLJSisP
	 /tNslgBbboHABR7LNIWUYjBNSohE3PW65utwxLFLy8rmwGIHZb46EjR/gqKwt3SO5fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137126;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:To:cc:
	 Subject:In-Reply-To:Message-ID:References:MIME-Version:Content-Type;
	bh=sVY0994ejMMAvF1sQ/XLSesv9SFsZoTa3T71cEK8XmM=;
	b=hSk7+z87++FZf9kN3qgWTn/Y0lBCTXrB9hgycIIG67IkDJPq59r3b+CFwCapa+SfVa5x
	 9yU0/q2AuZsLsCHw2OQK6LL0mMNNobLkk7T2esJ+HrnRqNDW+tossmDO7+hr1OSY0p84O
	 /fWrlw7Sb4FCyKbgLktgzjpm9r+57mJz5R3TQhH48rd/12aQtU1n6yHdEY+E0ajuVXdKG
	 h2188U4QIBb9R7zvTPqhajad4SXDCHFl6hx/q5DffX7SbY601W6wnvX7vwKwTDDZXPx/i
	 O2RjRywJIjnFMdPQ3qcUVk+VoQwdZlfNpk3JNonmcNtsIOAC7xYqedmClq71aUBzmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WOzdJlrS;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99118606A32D;
	Tue,  1 Dec 2026 14:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99118606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WOzdJlrS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796137126; x=1827673126;
  h=from:date:to:cc:subject:in-reply-to:message-id:
   references:mime-version;
  bh=sVY0994ejMMAvF1sQ/XLSesv9SFsZoTa3T71cEK8XmM=;
  b=WOzdJlrS4qn4jSeurOfSaRXKqQaqoT/wkk5S35sK7DHHVHDs4ZxJexho
   gvU73asU1mPcqL+LBr7qYZMoMnXXkJ05dfyXfOct0fFDiq9p+SD08Xvc4
   Y/TCEMTDouVmzx1yajUA3qt7i5ahY8uk4Kfmu8aKocnL3E2Ju9f12KLiv
   UOJLDBw3tvnavCez5nU5sCreEm8ySQTF7Xe2nfvljzc3TTPXAgFdtPEgI
   YNTonn/QspldJeXeMG9W6jOZ9626H/M086tTSfDwqaSasFNbhCMhROCL5
   ngjUMoYvUV45KfGRdg/+3axX30bEn3DxQ0Csyjq9Wp1hON58q72Q6hXs8
   g==;
X-CSE-ConnectionGUID: I6+dxs8WRcWntr7FGb2urg==
X-CSE-MsgGUID: YuiNZ2dmQ0GtuZCWnHt6Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4923861"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4923861"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:58:46 -0800
X-CSE-ConnectionGUID: LlYKtGHzRPG5QyHh2VX8qQ==
X-CSE-MsgGUID: IfNhXQtTQlieH2m9bp6C+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13493756"
Received: from pgcooper-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.21])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 06:58:41 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Date: Tue, 1 Dec 2026 16:58:37 +0200 (EET)
To: Jonathan Corbet <corbet@lwn.net>
cc: linux-doc@vger.kernel.org, TAKANO Mitsuhiro <takano32@gmail.com>, 
    Shuah Khan <skhan@linuxfoundation.org>, 
    Randy Dunlap <rdunlap@infradead.org>, 
    Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
    Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
    linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
    Vadim Pasternak <vadimp@nvidia.com>, platform-driver-x86@vger.kernel.org, 
    LKML <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2 0/3] docs: ABI: report a symbol that one file describes
 twice
In-Reply-To: <877bhtgifb.fsf@trenco.lwn.net>
Message-ID: <97567413-940f-f5d4-b1cb-3ba7c8acb73b@linux.intel.com>
References: <20261125221758.2535044-1-takano32@gmail.com> <179613666138.15932.15969604689082412217.b4-ty@b4> <877bhtgifb.fsf@trenco.lwn.net>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323328-2095550546-1796137117=:1168"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323328-2095550546-1796137117=:1168
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Tue, 1 Dec 2026, Jonathan Corbet wrote:

> Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com> writes:
>=20
> > On Wed, 25 Nov 2026 22:17:55 +0000, TAKANO Mitsuhiro wrote:
> >
> >> check_issues() compares a symbol across files, but it skips the case
> >> where one file describes the same symbol twice: the loop returns as
> >> soon as the symbol has one file.  The ABI parser keys every entry on
> >> its own, so a repeated symbol on one file is visible as two entries
> >> that point at the same file.  Compare at that level.
> >>=20
> >> Doing so surfaces two entries that claim the same ABI:
> >>=20
> >> [...]
> >
> > Thank you for your contribution, it has been applied to my local
> > review-ilpo-next branch. Note it will show up in the public
> > platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> > local branch there, which might take a while.
> >
> > FYI [if applicable to your patch], as per Linus' policy change, also
> > fixes are mostly routed through for-next unless the fix is for a
> > commit introduced in the most recent cycle or is clearly a regression
> > fix.
> >
> > The list of commits applied:
> > [1/3] docs: ABI: mlxreg-io: Drop the second shutdown_unlock entry
> >       commit: deb5935bf1d96df6f48ad94496255299b7fd3564
> > [2/3] docs: ABI: hid-lenovo-go: Point one entry at the top-level attrib=
ute
> >       (no commit info)
> > [3/3] docs: python: abi_parser: Detect a symbol repeated on one file
> >       (no commit info)
>=20
> Um ... this is a docs build-system patch.  Why is that going through
> your tree?

I only took the first patch, rest is b4 making mess out of it in it's=20
automatic thankyou emails. That "(no commit info)" there's no=20
corresponding match in my tree for that change.

Does that satisfy your concern or are you also worried over the first=20
patch? I can drop the first patch if these are wanted in as a series?

--=20
 i.

--8323328-2095550546-1796137117=:1168--
