Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246571;
	b=ePP9DS0BniJ1+o6gsCQE0ua+wSkfF3NYFlg9N+/5/0QuSZ/Va5l/j5S+FZnvAvwf3rla
	 y2wHB53WlLXskUsPxsnNHeJ/oHBIJndftTo5WZqHcnzOCUtw/cJbiOX/k8bWpjBhT8LkH
	 lZ7Z2/2JlvH5CBE8lPPs9WBuuHUUUk1dQH7VlVETajvBEwMGJf2L5J1j075wX8vjH4mrW
	 CNVO5ZEkV1/JLT1nNLmNvCCD7/7m/a6D8Au2TFSXbpg7fAkSvYguT6TFEExo7BWPOWddv
	 chRAPxofNK5TBPt4agw8nMCy4y18oMppC5Biu+mBDZLwjp7leRCA14dEmNRy4hdCChA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=i9X2d62EBu3pn/dwXPjO9sJRilN8s03VSmmGdGOC3u4=;
	b=ZDpNDa4/EkfSgEtKqnTmpjzRbUdIo66FhHdCC9hQFpOwRxA6ppaJK+m9PiDs9C/LJGBe
	 3Iz60mN2nvmNFvT3mx2BxYGFGI5sLBRmnXPY7GssBRnCcYRwX9k6NPW4yT565HCxzu3+V
	 D7wj3+Lr9ExSBvJfzTkkoCkUTFp38AYiivtO3AV8DoRYUWmnxbQA7C1X2TYJHms0Tev/0
	 MD3FjX5IhibdZPHTdlZT4wOZwRZGW96vbXkfPzsnLhR2maWH+blFzsm7R3ilT2NMZDPH7
	 j/98AHexzOzH8yF1U84tNcxQ9TNibunPH+YhXDh76zSIVROugkGTTDIIVVX+VAX4Zig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O9FPc2bV;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECF2606A6B6;
	Mon, 14 Dec 2026 11:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BECF2606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O9FPc2bV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797246571; x=1828782571;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=i9X2d62EBu3pn/dwXPjO9sJRilN8s03VSmmGdGOC3u4=;
  b=O9FPc2bVQ8pZ5Bg6tkkPP3SKJ5OnYuDxyMsQuN12iYf9Grii7MTVyICi
   TYo0wsfinwMyrfkwepBSbzg+UXZzZjXdaHkFJqsiWAw7ZfT+4hBep8W4E
   2ayvD38mDY08B2JEpJWmepFzo7AdekZCmm381h4nyP+WEH8xTIX5Kf3Ch
   vWm5o38ZwvmgmpjnQLVJoOKNygSRo82jxhUibQ8R5YJrn2QL5orfPymXD
   sCQEdLeGYpCx6Em1xC/Gn3yphcfAvnWJxL8+xRXR4oHMn5GgNObZm6Bib
   GvdSzdNwgEO0/adg9NCt8ITx/NfY5mJIfsIqcykNfMOCzTi8NruzgOqaa
   A==;
X-CSE-ConnectionGUID: ajmpJmFNSXSYPz3dSLrimA==
X-CSE-MsgGUID: KAFnZGzIRAG54wwUmOOrQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6282609"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6282609"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:29 -0800
X-CSE-ConnectionGUID: IezxYk9wSvmrZwoAS63rAw==
X-CSE-MsgGUID: qzhyNcHaQiapFZJsDfMcKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18332901"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 03:09:20 -0800
Date: Mon, 14 Dec 2026 13:09:17 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Vladimir Oltean <vladimir.oltean@nxp.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Simon Horman <horms@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>, Takashi Iwai <tiwai@suse.de>,
	Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>,
	=?iso-8859-1?Q?C=E1ssio?= Gabriel <cassiogabrielcontato@gmail.com>,
	Jude Gyimah <jude.gyimah87@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Arnd Bergmann <arnd@arndb.de>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Zhao Dongdong <zhaodongdong@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>, linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	cocci@inria.fr, linux-parisc@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax_OXWKbQ1Shu9C6@ashevche-desk.local>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
 <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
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
In-Reply-To: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 06:49:52PM +0100, Linus Walleij wrote:
> On Sat, Dec 12, 2026 at 11:03 AM Ethan Nelson-Moore
> <enelsonmoore@gmail.com> wrote:
> 
> > The gameport is an ISA-era analog controller/joystick port which last
> > appeared on sound cards in the early 2000s. Its analog nature causes
> > issues with accuracy and calibration which were bothersome even in its
> > heyday, and it is unlikely that many people are choosing to use it over
> > a modern controller. Furthermore, gameport to USB adapters are
> > available which do not require specialized drivers.
> 
> I have one of those USB adapters that I used with a Wingman Extreme
> joystick for MAME.
> 
> It *still* requires very tiresome calibration every time I use it...
> 
> So the above seems to give the impression that a USB adapter
> solves some problems related to "analog" joysticks, they don't
> really, the only problem they solve is to make it a HID USB
> device class problem.
> 
> But that is indeed nicer than trying to use a gameport.

FWIW, I have under my table my nice Intel HX Pentium-I Dual CPU machine which
has among others floppy drive and game port :-) And yes, I just was lucky to
buy 256Mb of RAM before the AI rush started, so I'm able to boot a new kernels
on it.

-- 
With Best Regards,
Andy Shevchenko


