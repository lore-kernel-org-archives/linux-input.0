Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797474889;
	b=bAGNj3fJZT1xhaLxUz4ILWKwdAOdIXOS7nzx1kG5I8tXc7m0v1N47IVVcZiFKmYAPp8T
	 SjU2kmzbYYcWX9jTHf7vCA43Of4zQSVAJlpjN65Ek+uwf5YoiRtbpoZ+kn+4ACYSO/tKU
	 iuVey2AdOxLv/u2dsyORkaBoOgzC6dm1JYeNvVzhCy0TFKnzttAxvNE7yDib5FdPMGZnX
	 menpJD68CCrnV6Kw5LgR/16pRgVO9F3LZfVEM18uVljZaoj89/TQd7bTthTd64RRwndM/
	 KYRz9zTqxAyY85vxvG7oKiGw9HuAtNgVQ8RO3YKENleV0xsDli+ECw+EuHhBBSifctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797474889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=u6Uu9L/LOaVwLWGXXHCiQXXJxiaCs7WCeB0AABzy2TQ=;
	b=ncpI4lQt3qdIPxJ97h5KEfnoQ4ts1mKPU0sNLRJJJ8pMRPWiy6BhVa1x47TIAcNjOjDl
	 926LLlLGww3jjIIA8BT4gKGNufEuT+C2RyagGF5As1h/MZ/zOiDhX2uhs7h5EM/YaW1LQ
	 xGLsg/LZFOzkS1KE1AIctVdbhQ6Q6JNzBJBfXBCvrH2VUZfZM3AhFURFOudiCMy6rRGY+
	 uci1WX7NB7dIT0RZ/OqMw/ORBhqEwYHPd/17YxXi03jbn4Fu1/pAwrsf/2KEBvqxNv7e7
	 PlUwOHhd5SELdLNXaH4mcFi3ZI2/ybkbJJLukjcj7oTsPsewl9DoLOHAfhjTp8lxOQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cF3zfyB7;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5479606A31D;
	Thu, 17 Dec 2026 02:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5479606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cF3zfyB7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797474889; x=1829010889;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=u6Uu9L/LOaVwLWGXXHCiQXXJxiaCs7WCeB0AABzy2TQ=;
  b=cF3zfyB7DkpOlzeZ7Pfxa+ACjNhFfAmnVQELISsz2rAb+nA7cCdWOjBJ
   wbDk1wKHDnJX3LzEaTNehxmizkvEIrdxY3mROG/aYS67i57Xu2uos0bm/
   YE4CvjGSnXRmcpmZOvFn5l3g4WeRp8aZNKgZW1YNQ6mWgnIJcYEMReCOM
   x6tICoX/1wKuS59pnpCETyILcPeKjypzC+GSCvOSckbZFg+p0A6WVn/ZF
   /0ty0x8RCEDggmHDs28jYp0JhqQ3ozZwbpD8as7TZ2xxYvTD8lX8fstlE
   TftvhVcUkPLxj0OeTn8QC/uSwTrAatS1kxZJgCuizbBTUxkw0QSvn7ukl
   Q==;
X-CSE-ConnectionGUID: DMVO3GG2RxGxl26WXPIKEQ==
X-CSE-MsgGUID: VR47an3MT2GFdVoL8dWB4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6607641"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6607641"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 18:34:48 -0800
X-CSE-ConnectionGUID: BDhGZUyqSJqZ7fcFmt/xDw==
X-CSE-MsgGUID: N88HzHqjTpGhlWGZBY0TDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17495076"
Received: from shsensorbuild.sh.intel.com ([10.239.132.194])
  by fmviesa004.fm.intel.com with ESMTP; 16 Dec 2026 18:34:47 -0800
From: Even Xu <even.xu@intel.com>
To: bentiss@kernel.org,
	jikos@kernel.org
Cc: srinivas.pandruvada@linux.intel.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Even Xu <even.xu@intel.com>
Subject: [PATCH 0/2] Fix THC Wake-on-Touch Dependency Issue
Date: Thu, 17 Dec 2026 10:36:07 +0800
Message-ID: <20261217023610.1419268-1-even.xu@intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The THC Wake-on-Touch feature depends on the wake GPIO providing
interrupt functionality. In rare cases, the THC driver may be probed
before the pinctrl driver is loaded. The wake GPIO lookup then fails,
leaving Wake-on-Touch unavailable even after the pinctrl driver becomes
available.

This patch set checks the wake GPIO lookup result to distinguish an
unavailable GPIO provider from a system with no wake GPIO resource.
If the provider is not ready, the driver returns -EPROBE_DEFER so the
kernel can retry probing later to let Wake-on-Touch function working
properly. In other cases, the driver logs a warning that Wake-on-Touch
is unavailable because the GPIO resource could not be found.

Even Xu (2):
  HID: Intel-thc-hid: Intel-thc: Change thc_wot_config() to return
    -EPROBE_DEFER
  HID: Intel-thc-hid: Defer probe until the wake GPIO is ready

 .../intel-quicki2c/pci-quicki2c.c             | 10 ++++---
 .../intel-quickspi/pci-quickspi.c             | 10 ++++---
 .../intel-thc-hid/intel-thc/intel-thc-wot.c   | 29 +++++++++++++------
 .../intel-thc-hid/intel-thc/intel-thc-wot.h   |  2 +-
 4 files changed, 33 insertions(+), 18 deletions(-)

-- 
2.43.0

