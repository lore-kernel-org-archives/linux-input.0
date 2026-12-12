Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072087;
	b=ZeWnUd2vI5yrP7CxuWmf/7t3xt8YuFvKtUkrvuyQV8Yu0KO8GkdZdbMgpJS14APjL8D7
	 IZnqyZlDtaeSaeTvW+kniP1qjmuoT1ABAdnHzpRrbrwoFtuLoBV5JIMkw7GYpsXBjGcsA
	 587OJ8pOAHwGMjQ5PRP5ZeaS/HjbB7n/iMYZJcUns67NGU5suOETCjMKO5UEGnvrIkzVT
	 xJ3gc+vOXwsPWexMbzTMgUhEe54Jh+lq7JBOzB45QAzEmJasOGl6qJWurVLab0Jcwj4MY
	 gYkarefwcJbtWaDvqWVvh8uNtKD3MqfoTVXGgaMJE8yszOE10xBBkSDBuHQ6qTB9qXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072087;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=i0IjAxEtC8T/YXQ1Z2vWIDD14ITVrrONyEKIxLb45LE=;
	b=rYwyO3d8Uz0a9nBu3NpdlKsGW9P6ot7H8k8DzU4u/q1/dV6mSDYC/5ZH1/DQuwRc3d9X
	 2WimFGUNpIjE4gioijPpGfSZBozW6VMmP+jYxw0+m8HHQDeZ26+p/L+AlR0vL9nv80eUv
	 JO5GQZKXm8DGDRCT6ZqQca3W/GPWNmp3XbvU1Yma/XmX3QJwFr81fRXVredN5F1yHgnCB
	 rDXEXsa1CobC5Rr9W0ZjrAels86A2R7Vk7DxWB4I0cMEQQ8IvgnuqFkHeK3rBhVxSk9Mj
	 nyq9FvWS3GPVDK5FJTmzphVmGvEjaZyaYv6+yg+tD+BbaLjD8i4OxCiAM+EA0n27RRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T9xyDMfA;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF56B606A31A;
	Sat, 12 Dec 2026 10:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF56B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T9xyDMfA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797072086; x=1828608086;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=i0IjAxEtC8T/YXQ1Z2vWIDD14ITVrrONyEKIxLb45LE=;
  b=T9xyDMfApC5zgLH3RqxBc7/BVL/PzqMpM+fyLPfu9P6muVDIqXL9MN1y
   tjzHIBZ8wgEXqoDcZZnZG4PT0FM4+h6ldQ56Hl8y1ykdmTx9DJ41dtZXv
   sjTq7D0rPMVVGnQwqEaTcFwhXatUnsAXIfST3S4MLJePwBknGr4ZrvHbr
   usbSgjQ/zh/+BSDdXBqnCri/WIBHuQhDs/ygG1XWIIX8oJh9POxlAZVWn
   zHqF2V3yAGbdFxr5aNjBVacu9QS5YYe9e5aMw8VxxQI3s9n7rJPyh2Asi
   eSggbheXuZYZBlqo3l0wCsZFRSJLu4wTfGCRdVgUd5YIV4PzWUJ0RpjmS
   g==;
X-CSE-ConnectionGUID: vOXh5j9cQhOmAsm1k3D0EQ==
X-CSE-MsgGUID: eZWHmf2dRg2MGXzDFAITcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6100930"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6100930"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:41:24 -0800
X-CSE-ConnectionGUID: 8Pvq2yxmRbyZiI3nrmpmag==
X-CSE-MsgGUID: gBvwwCPOTs6rMhVmJOJOog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="18054595"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.48])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 02:41:16 -0800
Date: Sat, 12 Dec 2026 12:41:13 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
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
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax0kyTI7xO0DvpnX@ashevche-desk.local>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sat, Dec 12, 2026 at 02:02:05AM -0800, Ethan Nelson-Moore wrote:
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

Okay, let's be straight: we kill one more device for retro-computing.

> Numerous sound drivers contain gameport support code, and the kernel
> also contains input drivers for many gameport joysticks. There are also
> a few standalone gameport drivers that are not coupled to a sound
> driver. This adds up to almost 10,000 lines of code that likely sees
> almost no use in the real world.
> 
> Reduce future maintenance workload and eliminate this dead weight by
> removing all gameport drivers, documentation, and support code from the
> kernel.

I'm not fan of this series, TBH, but I'm not one who has a burden on
maintaining this and more important to be responsible for the above mentioned
(and not only) users to make their lives miserable.

-- 
With Best Regards,
Andy Shevchenko


