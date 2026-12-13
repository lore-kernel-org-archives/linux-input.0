Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177283;
	b=AICDYmS/tmKprq0DRZQWt8Box2Ikp9uw94m2rZOY70efARqEkSXb1Kdu8vvecxU4OV9i
	 gaBlyJid6yTs4AINDrcCnyyiJJYsHrtrCMLWhlMNJ4L0lbhRlOgm3dgAkLmzPomdHMNXx
	 TPLVmk3B0CDb6F62ohsm63NsgaMo+Fp4d56ARRhOKBtHTUwHYBS95yjOPVPWXiU0sn84H
	 GVjCcuZFUNQ07ZDRSExqzv7Iw/9HMFgUwWCiZo5HTqrotUsiuPEKrfzgm5cxb0GyrTZ/W
	 +tXAWo+d3ru7R9Q+Ss62gKZnCUQ6O8kg/wIG8oA2DIcCOU3wVnHfMnAkIHrHsm9GtrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177283;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8HhXQut5f9emH4T1AOh1Sq1xc7S6uh+76wBC5FxTEtc=;
	b=SBmQoVr/daEILJoGTC2s4M7MXzl4jWq8c4XSxIWyPO9vXvzatWuBVPU046MT49PkHtRk
	 lDwBKUqSqNk87GN6r2NoCcNdYseNgSqulgZWLYaHIipmq2l8wKgmlMp8HfS6bAZ2Ws+3k
	 tSmD6JbMCtjTOFexAf0ycA2cA/ni6nWR3qWQuE7fhzC+6mVuiSAZ5Y0E9fkFHN3nUtqgX
	 fzw0vcgRngUSU7y3WdXrG8EXCuTVpoIoj9dIcZhZwWqWsGWyvgnwQBeGyF53qUw+Dq3q0
	 fE4CSmqzDoW7GiBK05gLmUgmfpWxbEE1DJseDVQG2VOmqrs3M0Gqv555jsWbktg78BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O1MW0sa5;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5793C606A327;
	Sun, 13 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5793C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O1MW0sa5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797177282; x=1828713282;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=8HhXQut5f9emH4T1AOh1Sq1xc7S6uh+76wBC5FxTEtc=;
  b=O1MW0sa5d/z+qf5TpHKxmpitPqFoig8BCPDeL1zhUne7wDAfyPpxNQ7S
   XGgvPRkirb+kTid0ZWmQdkSiBettf37BmoiB/QlnaHhjb4NMiuOkuBctR
   j22U+PattDKlLKNdVUFXXw2W0q2o3w2XHtx655M2MwKsZxpvTwotAw3vc
   xZZKZNJJxlPKUvtKJuB6q8MhH0q1eGgmNAhP+jvqSn64suxDcmCXqE1sl
   9R/Rij68A1gCkSw6674TgRWv2bnF75vHpZhdcCvVdJ3w0E+aTmwQkB4aC
   wjUD4eVemcHz3MRyN13P53dHX7rLSmuRXAL/pakXCDuvlObcwXrluwfPL
   Q==;
X-CSE-ConnectionGUID: kc/hhzD+RseJbD4e2PMDrQ==
X-CSE-MsgGUID: saPPpnVITSWTyU4sN94f3A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6081871"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6081871"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 07:54:41 -0800
X-CSE-ConnectionGUID: vNo2AjY/ReKkjBtlTR4cXQ==
X-CSE-MsgGUID: l0Hy9VqjTxK1mPh+SwvJoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18047308"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 13 Dec 2026 07:54:38 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcluF-00000000EwF-1w7e;
	Sun, 13 Dec 2026 15:54:35 +0000
Date: Sun, 13 Dec 2026 23:53:40 +0800
From: kernel test robot <lkp@intel.com>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Matthias Schiffer <matthias.schiffer@ew.tq-group.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-input@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Shujath Mohd <shujath@outlook.in>
Subject: Re: [PATCH v2 2/3] Input: synaptics-rmi4: Support drm_panel_follower
Message-ID: <20261213235002.Dtyz8HoM-lkp@intel.com>
References: <20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041@oss.qualcomm.com>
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
In-Reply-To: <20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041@oss.qualcomm.com>

Hi Konrad,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 9506959bd8b31926e29de94eb4edadf4ff2b1653]

url:    https://github.com/intel-lab-lkp/linux/commits/Konrad-Dybcio/dt-bindings-input-syna-rmi4-Allow-panel-property/20261209-180146
base:   9506959bd8b31926e29de94eb4edadf4ff2b1653
patch link:    https://lore.kernel.org/r/20261209-topic-rmi4_panel_follower-v2-2-726a9bfd2041%40oss.qualcomm.com
patch subject: [PATCH v2 2/3] Input: synaptics-rmi4: Support drm_panel_follower
config: x86_64-rhel-9.4-ltp (https://download.01.org/0day-ci/archive/20261213/20261213235002.Dtyz8HoM-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213235002.Dtyz8HoM-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213235002.Dtyz8HoM-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/input/rmi4/rmi_i2c.c:46 struct member 'panel_follower' not described in 'rmi_i2c_xport'
>> Warning: drivers/input/rmi4/rmi_i2c.c:46 struct member 'powered' not described in 'rmi_i2c_xport'
>> Warning: drivers/input/rmi4/rmi_i2c.c:46 struct member 'transport_registered' not described in 'rmi_i2c_xport'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
