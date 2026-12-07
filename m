Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635792;
	b=BP4Um6qtp5P8les3CfIaeJ/tNtzyZMED6MwLjH5DV1f/9qqq07XN50aqQJ/NMtP6cXor
	 zaqWRNP8m8TjYLbiXLABH6YSKdSfv25+DASagdFeSr82vRUl9eUjyckMr91ZgivOa4Omk
	 vRkHh5BAln+WFvtbj1vJ54kUz96lPVrpLeo+61TDL8wenwLs5QsUKRKEOF2DVHWnxxH90
	 +7WGkvPUbUMjs+rqIi8yzNReeNrfBIYHZm1ApLaKICH7Td86vB+r300D0ibmK+GqXMsx4
	 e5kH7jmGMI7sYUsFRIjugEy/bIEorGwaI9vfBWiMahtqXhCrKSsmZfCx/N44wFSrbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635792;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tj1aMsAyYzaOGT5q9LfHILxaFxGfrBaE3bC8pi3zMy4=;
	b=aEai8EZHKBh/BOt9Obuq1wPaPhNK2q6M4mFI+jSzmfo6Wm9iOfYS9jZF9XOQVS6oTFuw
	 pTUdUYiwyABzAj4Q35uxHWh52Oq83W5broZSP7mfVboLnW7mLODF00gI2TIK8FtM0wgqE
	 Vi3O7owyTLyVoq8BiwKorwg0rzODC8VaJ80sQoqoihBdnw/OX6s+0hfK0FjrLDLrBVlHa
	 XJadKNed2jKZFHZgc4whxS79jaE81Cy2BsshFPD8uZOYsfqupItga2fWL9f6S9of9Zz3u
	 4FUvlDQhNI5H1KWtKhd1I1ZsctTjbufABr4KvWCEp9yj3b7nABljUdho52A+289VAkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yq3eW9ul;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DAAF606A691
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 09:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DAAF606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yq3eW9ul
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796635786; x=1828171786;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Tj1aMsAyYzaOGT5q9LfHILxaFxGfrBaE3bC8pi3zMy4=;
  b=Yq3eW9ulog6tIN6mOwDANCpIbmNqU+7Wumw+Kj8kdFP2SroAeHGctiYM
   oR3nMiwWrIODYvU8Hp0qk2KJNbRuvwNXdWqo+pAHsT9pHdidwpuZagElZ
   99kgWTu6YQ5dlE/RLK3SCrOC5qvbvbdy+xYFaO2kZmpASFFsacScq1wDo
   AaTHlx9RJSNZOvxlfVs0BUDzmsK1EMqR4NK43vZeMieNv4nBAZ2EGOXFj
   T1cMvceQGyDHRuWp6/dS3nSBUiHYWNdf9FdzsglZOvBpSpiDR5rHfJ1zH
   2XDVlwuw6AUDmn7gjYqEmiMaI44fOj4bCpHdcFWGdef4re3Um2SVliSoq
   w==;
X-CSE-ConnectionGUID: BBCqg0R3Qq6/cr0Jz2pIYA==
X-CSE-MsgGUID: +W3r319oQjqMA4stDI20GA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5546727"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5546727"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:29:45 -0800
X-CSE-ConnectionGUID: ugpz4AjGRA23VjxFaHrnKg==
X-CSE-MsgGUID: pZ/YI0q/QR+KOlTqTpc3lQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15235522"
Received: from black.igk.intel.com ([10.91.253.5])
  by fmviesa010.fm.intel.com with ESMTP; 07 Dec 2026 01:29:44 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id EB06498; Mon, 07 Dec 2026 10:29:43 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Subject: [PATCH v1 1/1] i2c-hid: Combine depends on DRM || !DRM
Date: Mon,  7 Dec 2026 10:29:42 +0100
Message-ID: <20261207092942.3669801-1-andriy.shevchenko@linux.intel.com>
X-Mailer: git-send-email 2.50.1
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

All of the modules under I2C_HID require the same dependency.
Combine it under the menu dependency.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/hid/i2c-hid/Kconfig | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/i2c-hid/Kconfig b/drivers/hid/i2c-hid/Kconfig
index e8d51f410cc1..c387e5b051f9 100644
--- a/drivers/hid/i2c-hid/Kconfig
+++ b/drivers/hid/i2c-hid/Kconfig
@@ -3,13 +3,14 @@ menuconfig I2C_HID
 	tristate "I2C HID support"
 	default y
 	depends on I2C
+	# We need to call into panel code so if DRM=m, this can't be 'y'
+	depends on DRM if DRM
 
 if I2C_HID
 
 config I2C_HID_ACPI
 	tristate "HID over I2C transport layer ACPI driver"
 	depends on ACPI
-	depends on DRM || !DRM
 	select I2C_HID_CORE
 	help
 	  Say Y here if you use a keyboard, a touchpad, a touchscreen, or any
@@ -26,7 +27,6 @@ config I2C_HID_OF
 	tristate "HID over I2C transport layer Open Firmware driver"
 	# No "depends on OF" because this can also be used for manually
 	# (board-file) instantiated "hid-over-i2c" type i2c-clients.
-	depends on DRM || !DRM
 	select I2C_HID_CORE
 	help
 	  Say Y here if you use a keyboard, a touchpad, a touchscreen, or any
@@ -43,7 +43,6 @@ config I2C_HID_OF
 config I2C_HID_OF_ELAN
 	tristate "Driver for Elan hid-i2c based devices on OF systems"
 	depends on OF
-	depends on DRM || !DRM
 	select I2C_HID_CORE
 	help
 	  Say Y here if you want support for Elan i2c devices that use
@@ -59,7 +58,6 @@ config I2C_HID_OF_ELAN
 config I2C_HID_OF_GOODIX
 	tristate "Driver for Goodix hid-i2c based devices on OF systems"
 	depends on OF
-	depends on DRM || !DRM
 	select I2C_HID_CORE
 	help
 	  Say Y here if you want support for Goodix i2c devices that use
@@ -74,7 +72,5 @@ config I2C_HID_OF_GOODIX
 
 config I2C_HID_CORE
 	tristate
-	# We need to call into panel code so if DRM=m, this can't be 'y'
-	depends on DRM || !DRM
 endif
 
-- 
2.50.1

