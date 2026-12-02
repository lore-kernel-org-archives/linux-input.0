Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796236782;
	b=W/wlHovK4juFW5PcVwz74h/uTU340EQDR3tJtZCmJt0x5+qDq3BuWUZnOMU06O5WP5e2
	 lu4AFYXI6U9csgJFwPQFvEqNJiwLrTdZ8feOrzRxQvPrvcFRIHCouW6NAQK0pWRDqdmEL
	 4NPiqI0cUn4GGhXjZWVm8hIbpVa38zDPyP5/EVlMAmYbTfOJZbfV/8VbsW3/fAQWvoI5b
	 DMGdQ+6N6Wz98XbakThYXkU8CG3gBo9qGsQzwTUKGN4DThRCuLW/Jsm4maMzesw0x3WuJ
	 KLnnkwUTD5M98hFcLvfsIhh3xxW1Ma2BOg6qkRm53ai78kdLk8r3RixT0pnddL+dndg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796236782;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=XyQOZCulqGLKMkHHCpLmpaZ2NmJxhdOod2/BbLFcbXM=;
	b=Dvthjz9zzJRVqe3Aq28KdFacr19MDAHt+Uv8Djc+UX1pWVKXTc4KleX73QVQ0t0yObxO
	 GHeSmE8BSb+UI7WiozlSFRy4bkRoqTyxR6h2k5ieQW7n+uRXwoYjmGAkwL/IJ0eJ5cR+i
	 Rk/LtltNo/ZXn5bWEaji+SuZTtn3itERPecaZnG3ScGIXBNcNlxXYGA2j9Ub1wzDGt2IL
	 siGJuap0Scj7NyY0SarqAqvCxiw44slGSWuSISjZgL5ITp87IiSCNwp8c3qvq9vTRAB+Q
	 7MkzAlHUCYpWw26F0yyBlMHp9qQE4JCiKl40t7s4rnTPWStn9obGpMAiXNY+UVepp1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RximE1ne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.112
Received: from sender6-pp-f112.zoho.com (sender6-pp-f112.zoho.com [165.173.180.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB97606A6BA;
	Wed,  2 Dec 2026 18:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB97606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=RximE1ne
ARC-Seal: i=1; a=rsa-sha256; t=1796236461; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=awirtlbD8GYPhSGUfiCt37o3JShQUOyfYSkWUKgTYnV5l27g6zfQEX+CBN+s9e2g1xOi+QXnl531D9zjfIX5e5sxNnC9waJgQCns8BZay+1Hb3GhAfOpI5bf1LWo7/ASlEiawgcamyKbsNnSyV7QSHcTftZkNSeSISbAxrpWCro=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796236461; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=XyQOZCulqGLKMkHHCpLmpaZ2NmJxhdOod2/BbLFcbXM=; 
	b=IfD7pKFTFAdHDuggS/J8h2j1fXlMx830RExto8m0de5wAMQ5nNMFYIBDVZgMJrv3ABzrF338SICDLc/NeaKEUEAk7eCF+gTR4fODuuxtZKfEGPeT6BGiLQ7ZhPsYTzlDHJChjcnsODAVdDDKteCuIP+KxDPEmM0fuYAP0CCr1FI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=RximE1ne6mIPVUMBSc/o9vhsNNVNrsUXbD79fJszmfYUB6Fap82eyWdGlJsMjGkWbcHB/D15CXRNZ2AwkOqUJWWHNYZOztr7sNyJz49w7KEdvrRKe9Shxx/mBq2giJ52+DyQQYEZpE1mD37lqG+WR75UDPAIZYaPCD0bUwxIuIVgmkXDkUPmG6pzBYh7JP/yLYAWl8YaLJ5cE1zeLIQsQjPSZDQFaTGWg3cUpuQ6Vvrg6sHPRQ3edBZDj8S7Utlww1Rs15xRoRbGaRFkeqloOMQFLJJTM7bwieRGNrKNGEZjjjBImcjpYdBKlanLjm6d48Mw66jKzAYqN6Q39CeR5g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=XyQOZCulqGLKMkHHCpLmpaZ2NmJxhdOod2/BbLFcbXM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796236459018623.5373680980473;
	Wed, 2 Dec 2026 10:34:19 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Date: Thu, 03 Dec 2026 02:33:29 +0800
Subject: [PATCH v6 13/13] HID: haptic: Add quirk flag for Logitech MX
 Master 4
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
Message-Id: <20261203-hid-haptic-kmod-v6-13-95a1273b9e40@rong.moe>
References: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
In-Reply-To: <20261203-hid-haptic-kmod-v6-0-95a1273b9e40@rong.moe>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Angela Czubak <aczubak@google.com>, Henrik Rydberg <rydberg@bitmath.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Aaron Erhardt <aer@tuxedocomputers.com>, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Rong Zhang <i@rong.moe>
X-Mailer: b4 0.17-dev-ce4c1
X-ZohoMailClient: External

The Logitech MX Master 4 is a mouse with haptic feedback. Its report
descriptor mimics the example in [1], and thus declares Repeat Count and
Retrigger Period usages.

However, its retriggering functionality is completely broken. When
filling Repeat Count with a non-zero value, it simply ignores the report
and plays nothing.

Add HID_HAPTIC_QUIRK_NO_RETRIGGER for Logitech MX Master 4 to prevent
the said field from breaking the FF device.

Note that the Logitech Bolt receiver is also matched, as no other
Logitech device supports HID haptic.

Link: https://learn.microsoft.com/en-us/windows-hardware/design/component-guidelines/input-haptics-implementation-guide [1]
Signed-off-by: Rong Zhang <i@rong.moe>
---
 drivers/hid/hid-haptic.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/hid/hid-haptic.c b/drivers/hid/hid-haptic.c
index 0b75dff9fcc7..5b276215f72b 100644
--- a/drivers/hid/hid-haptic.c
+++ b/drivers/hid/hid-haptic.c
@@ -16,8 +16,15 @@
 #include <linux/types.h>
 
 #include "hid-haptic.h"
+#include "hid-ids.h"
 
 static const struct hid_device_id hid_haptic_quirks[] = {
+	/* Logitech MX Master 4 over Logitech Bolt receiver */
+	{ HID_USB_DEVICE(USB_VENDOR_ID_LOGITECH, USB_DEVICE_ID_LOGITECH_BOLT_RECEIVER),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
+	/* Logitech MX Master 4 over Bluetooth */
+	{ HID_BLUETOOTH_DEVICE(USB_VENDOR_ID_LOGITECH, 0xb042),
+		.driver_data = HID_HAPTIC_QUIRK_NO_RETRIGGER },
 	{ }
 };
 

-- 
2.55.0

