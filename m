Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635765;
	b=fQjd3oSwnTisQCg+oQRHCPAyVIsFI21S6P6xobMIQqfTlzu2EBPWOy0nPUwQpAsr4a88
	 UdNSEYCcW1fiAoK4+WvHVBwP8MuFNp/0UEwIS8dxdzy8FIXGBQfew+w1BEqbGDKkulAKI
	 sWrljw0i7qgkKpPynJ32xW9VKdCY9hbJZyHV+MNYNJJnE1MOnSJTDCuWfjelvWVlWfZhO
	 M5MKRwY/IGFt2qGzVycFihrJKcHCYZGVXQfT04COjvAztQ1K+wEBgJ0+oQlCQh1n5bZ49
	 mIdy2uEcujtE1soqsxR45CdH+KLJ/HIrWuMKToO01BFKSibx/ZxGO/D1ZXCk+/zegLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RidK5nueJsTwFfulelXtcLA5mJh8UQfnJNibcBuPh2A=;
	b=rGdbVwT/jBjPzf27TgoT5FNc4BeMRfhMZ6JQj7WJxic9zdxQ22o5ert1Rii6HcDCeK1n
	 MwH52RnJrCyF09XcfjZ1EPEQUX83OVQ1Ly7MSAKoYjxCwV0j/zhH1dHlGYBJ19x9BN+f0
	 jJEq5NlWwu58jfEcNCQJIpR2cCzJkjhGszzG3gDpy5zF8XPxjQ2b0Z4/3mqIweX96Rsig
	 v26H7ti+P8tcsTwxPyQM6TStKVjJ37oWUV64FP70XKR+HhNJyjN9XzOtfOFkVsVDC/Ime
	 UbjuQ3LXQYlBVSRHlAz0Shupwu1hQrAOzJ2UVK70FfrTqSaBhEUYBvWJFSgG5CL4osw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ON8PSGbj;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E129606A688
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 09:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E129606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ON8PSGbj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796635757; x=1828171757;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=RidK5nueJsTwFfulelXtcLA5mJh8UQfnJNibcBuPh2A=;
  b=ON8PSGbjliMAz8li7i0WIKU8CB3j7W3U4qhBPetvMacN4Am1a3EtEb7s
   BE462e+JBWm/SumfV6K6yLDUA/BmELLIEPN3SZ+ILPvgvWEiiIB6z1WCX
   YpMFGs1l8Xf8mzwsuuvJITREiUf+TACOao3eZngwXWq4APmrV/1sfLjU3
   T4vICbdCOrxdfKUhyU0HIcjaOkCD8cldRiEQlw+BfWs9302k3QbdV1PA9
   lWEoP/lzQNT5JbDCtpL/yP7+eZn7AAaJXciIdOXaeJZKiHWQEw97WKiOq
   3gnDbVouenvRQqOFuMGLyA/7o96wOtHynppRaJJ1TgCPqzasQ52dHJ+8d
   A==;
X-CSE-ConnectionGUID: kSAkqxf8T668+hRiBZnfXA==
X-CSE-MsgGUID: ftqR1jg8SWaCIojiBA0Ldw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5481048"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5481048"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:29:16 -0800
X-CSE-ConnectionGUID: 819FKJQATEixF3PKcmnKNg==
X-CSE-MsgGUID: U6xdwobqSHuLTyrcPHpjAA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14573442"
Received: from black.igk.intel.com ([10.91.253.5])
  by orviesa006.jf.intel.com with ESMTP; 07 Dec 2026 01:29:15 -0800
Received: by black.igk.intel.com (Postfix, from userid 1003)
	id 84CCD98; Mon, 07 Dec 2026 10:29:13 +0100 (CET)
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: =?UTF-8?q?=E8=B0=A2=E8=87=B4=E9=82=A6=20=28XIE=20Zhibang=29?= <Yeking@Red54.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-input@vger.kernel.org
Cc: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Hans de Goede <hansg@kernel.org>
Subject: [PATCH v1 1/1] i2c-hid: acpi-prp0001: Fix the OF ID table handling and related
Date: Mon,  7 Dec 2026 10:24:26 +0100
Message-ID: <20261207092912.3667738-1-andriy.shevchenko@linux.intel.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver has a messy approach on how to handle enumeration on
ACPI based platforms via OF ID table. First of all, the of_match_ptr()
is a cargo cult which is not needed. Sashiko was even right in the
assumption to drop it completely but the author went with a comment
to shut Sashiko up with unclear reason why. Moreover, the header
inclusion section is a mess, which needs to be fixed in order to
have ACPI and device property APIs available. Fix all this here.

Signed-off-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---

I'm truly do not understand what the problem with i2c-hid-of.c to incorporate
this "driver" as a whole? Since i2c-hid-of is already FW agnostic, there is
nothing wrong to handle the quirk for ACPI there. Perhaps the problem is the
name of the i2c-hid-of?

Yes, I briefly read the discussion and I'm surprised we have this ugly "driver"
to begin with. Like Hans told in the first messages that expanding i2c-hid-of is
least ugly solution.

Cc: Hans de Goede <hansg@kernel.org>
Cc: =?UTF-8?B?6LCi6Ie06YKmIChYSUUgWmhpYmFuZyk=?= <Yeking@Red54.com>

 drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c b/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c
index d2cf4714ae7f..f92e3da35c92 100644
--- a/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c
+++ b/drivers/hid/i2c-hid/i2c-hid-acpi-prp0001.c
@@ -10,11 +10,15 @@
  * Copyright (C) 2026 谢致邦 (XIE Zhibang) <Yeking@Red54.com>
  */
 
+#include <linux/acpi.h>
 #include <linux/delay.h>
-#include <linux/device.h>
+#include <linux/device/driver.h>
+#include <linux/dev_printk.h>
+#include <linux/errno.h>
 #include <linux/i2c.h>
 #include <linux/module.h>
-#include <linux/of.h>
+#include <linux/property.h>
+#include <linux/types.h>
 
 #include "i2c-hid.h"
 #include "i2c-hid-acpi.h"
@@ -67,7 +71,7 @@ static int i2c_hid_acpi_prp0001_probe(struct i2c_client *client)
 
 static const struct of_device_id i2c_hid_acpi_prp0001_of_match[] = {
 	{ .compatible = "hid-over-i2c" },
-	{},
+	{ }
 };
 MODULE_DEVICE_TABLE(of, i2c_hid_acpi_prp0001_of_match);
 
@@ -82,21 +86,13 @@ static struct i2c_driver i2c_hid_acpi_prp0001_driver = {
 		.name	= "i2c_hid_acpi_prp0001",
 		.pm	= &i2c_hid_core_pm,
 		.probe_type = PROBE_PREFER_ASYNCHRONOUS,
-		/*
-		 * of_match_ptr() makes this NULL when CONFIG_OF=n, but that's
-		 * fine: the I2C id_table with "hid-over-i2c" handles matching
-		 * via client->name (set by acpi_set_modalias() from the _DSD
-		 * compatible property).
-		 */
-		.of_match_table = of_match_ptr(i2c_hid_acpi_prp0001_of_match),
+		.of_match_table = i2c_hid_acpi_prp0001_of_match,
 	},
-
 	.probe		= i2c_hid_acpi_prp0001_probe,
 	.remove		= i2c_hid_core_remove,
 	.shutdown	= i2c_hid_core_shutdown,
 	.id_table	= i2c_hid_acpi_prp0001_id,
 };
-
 module_i2c_driver(i2c_hid_acpi_prp0001_driver);
 
 MODULE_DESCRIPTION("HID over I2C driver for PRP0001 devices missing hid-descr-addr");
-- 
2.50.1

