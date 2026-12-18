Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587539;
	b=zWSVy6gQdAtYoqaYlbam6BZqprgdF9ON59ebcLs5MljBdhl9GPYcjGCltEiia3svRof3
	 vhKFQJAz1iHCCRluptnVEHWZz4wkVX3Np1L9qJLZDbi6K3V6BZBSGrsgBIkQ8+c1FA7+l
	 Pn/0TIUa/c5rSiUqqGEIpGABupKQu7MzKmw8uVXyUG8QQp3jPy6qkGCJ7d6PmgUt+RYaQ
	 z0ICcJNPnSqy7fH6+PjN0CQwe0CkRBZDrLCw7XdVPzqROyFELGQACdbmtX5kQ4wEl3fOT
	 oH5hmj+aTp9du7NTrkkCU3i1LqHxwDMxwyuVXeK01XYacCuVthqM/nVzSVv0omlIVPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ViqgagK4fKEIqYBnXEzsTETUnwPfJ3+OrLHomTJjkUw=;
	b=XwKLUIWJ7cx2Bbr5JFNk6LOct5J+acBafkbRrZHMAZNkift/LJZMwnr4fKDX/0FCJeVw
	 JiRVxXfLGBO7230bJKKq+/RdzCiMi0EdFQzQc3UwaPo+Epz6M6W3Y/LgeCfOTA5sjzuPf
	 2kRrmguj/nQmGqhD4c6+BgKjq/QgPWmcPONnoBH/t084OFev7nOfX5VdPAoSkAAXshoqt
	 cnzQY/IWTRQovzPQraa5r4p6VNELpCT5/h5Ks4xnOBL6ZVGqBbiVeFbTs6ZK+5iEgCIVj
	 lelxH0gSga+zoXToY6gWTDt/ovtol1wScDeDU8r7xi1zr3I8wUVOJIOYrRZTU225crQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yve5Z8Z1;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49791606A32D
	for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 09:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49791606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yve5Z8Z1
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ec07a5ecf1so180200f8f.1
        for <linux-input@vger.kernel.org>; Fri, 18 Dec 2026 01:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797587538; x=1798192338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ViqgagK4fKEIqYBnXEzsTETUnwPfJ3+OrLHomTJjkUw=;
        b=yve5Z8Z1wdGmGhBxf5xEHZox6J9Icn+Of7GCjwdhzWDkPTC8KBwm0fVxCXhuyw2WpA
         ApL0KNcYkXZ+V/PPOH+SiXcQklq5/YSstT19IZ7nnWFUeAvX/A1OHh03jA+Xh7wBUCDy
         7DL+FV8MS/Bw+6P0h9+oHrI2k9LLd8w4gj/fJLB5xEONBDO/S9OfiaFVDs797fYGp/Xk
         J4Os+kOoW/QvbOzxy/kFNbsKhQ/dGrnIr+pU8Kc6ySnzRkEMq5yWPzMsGfVw5D7tROAU
         ttAPGLIfPnqMMw8bY/Rv+mBNTGulnI87oNbsWFokmL9KvccBXcSr8NmBsvOa29g7exFr
         AV8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587538; x=1798192338;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ViqgagK4fKEIqYBnXEzsTETUnwPfJ3+OrLHomTJjkUw=;
        b=cmf4CN8qgUNZBbt70dlqsnAc7g9wlQYfRv9i5B8ICSWh1HBu3QKwb3oqNSMfTcynWZ
         7FpJQDIrh/PMLwXt72hN2o9R/Cd3eBOmEiYZlfy/8ok49kg+DB1e+TcuR2ar9xBQ7PRB
         GM5ljYyH505KVM+byLaqwKJrlsLtE5rqi52Bj5mpvlB9xWrJLvVO2+HmAgjZLghwvM/W
         y+0Hl01aL6lg8OdYtzmyhZzQYprQ1aJXCIy+kWfYVG8qrJcAELoiz4RBPLbRuvxflcH6
         Lyh9tENXJq5ELCX//4Rq+Su6aF/5kNZKAmApZSyMwvuLUwM72IPOwMHsoo17fPEcUe2r
         zCKA==
X-Forwarded-Encrypted: i=1; AL+hErFZk40CrZmxZ1rCNkHKyZ9/vRAgILkQamuJ7zVErGoWinhAYVPr/qAj6MJlHLhct9rcXg49/jP82ivisQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+GOlrlBHcJCIpv6muv5DQyrAxyvyCZUo4b5748qQG2Tw7GujL
	TI0nM+Ivt1AC1vpupe5SR84+D0axEV9DN4zdHNRtjMGfGQLSrjVwHQ+d84HGvA==
X-Gm-Gg: AZFdTZfU/Nk8hPAbRN2XNxgdv/IMpsaDtlipbzy9VDQ8M1ob92CBN4IO9MBojR4gfjA
	va/rpRx31K1U0Od6HeVwC7n0xlrWamobbJFjStmsiiiSNT0jX7fHs9KKOxY6UuTOvYSltqS0TT1
	XUKz1lj/C9UfeH6thXfEEsiHz0dOVdhMoFlPrmVf+AFtl1dpEMP7Omb1RK8K0BuLwR2vP2Ke4g1
	buegAbJjjFs/cflmNOPAZX8bMGGiD43dcQi4RBD5KnB6o/WDzN3ApDrX9upvevp19yA7Dw8swJW
	BD8rhBWjVvF8L7K5vmmR9Zbxw6yY/sUTKpLkWbXuUEsvjMjhbNauZtaLr3+BJNqgfahnMj0IzGg
	4yRTZoZfEMOLzd9fZ5T61fDObYC+6hal883kp7ip7Bp8XOVDCYP1KERQpqPqMIlp61cLlDNnvbi
	XQzGygAWjnOC3BljgVLEi5E/MaSmpv5LvxpvkabwiCI53Gxv8oulGnvvSUMxy8lBc0Pa5VCGL+V
	Qw+VSxqlXbrYUuMt2IPkN5t9+dxuejFnT8uDW4XgRUUbZrXtuO3URrWfq/iSTQU85TlplJCYPHm
	kJRGXhZGa90St/hlD+/O+5qmlE8RLFmlnfRoXbYeF7imFUgaePnVBFTG5SEiSctc5wAqCLjBPpl
	mY1BXo/c7w4JfqN3x5ak+VPmT3/2HHoVqY4rlhDSC
X-Received: by 2002:a05:6000:29cd:b0:4e5:b38:b722 with SMTP id ffacd0b85a97d-4ec1d5af221mr5887841f8f.4.1797587537478;
        Fri, 18 Dec 2026 01:52:17 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm13540954f8f.25.2026.12.18.01.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:52:17 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Support Opensource <support.opensource@diasemi.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Adam Thomson <Adam.Thomson.Opensource@diasemi.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-input@vger.kernel.org (open list:INPUT (KEYBOARD, MOUSE, JOYSTICK, TOUCHSCREEN)...)
Subject: [PATCH] Input: da9055_onkey - free the right IRQ on remove
Date: Fri, 18 Dec 2026 10:52:09 +0100
Message-ID: <20261218095211.58689-1-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The probe function requests the IRQ returned by
platform_get_irq_byname(), but da9055_onkey_remove() still passes it to
regmap_irq_get_virq(). This reads out of the bounds of the regmap IRQ
table and the handler is not freed. The data used by the IRQ handler
is freed leading to a possible use after free in da9055_onkey_irq().

Drop the remaining call to regmap_irq_get_virq().

Fixes: 06491e84f0f9 ("Input: da9055_onkey - remove use of regmap_irq_get_virq()")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/input/misc/da9055_onkey.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/input/misc/da9055_onkey.c b/drivers/input/misc/da9055_onkey.c
index e2cc101e4c12..66fec5183d9b 100644
--- a/drivers/input/misc/da9055_onkey.c
+++ b/drivers/input/misc/da9055_onkey.c
@@ -137,7 +137,6 @@ static void da9055_onkey_remove(struct platform_device *pdev)
 	struct da9055_onkey *onkey = platform_get_drvdata(pdev);
 	int irq = platform_get_irq_byname(pdev, "ONKEY");
 
-	irq = regmap_irq_get_virq(onkey->da9055->irq_data, irq);
 	free_irq(irq, onkey);
 	cancel_delayed_work_sync(&onkey->work);
 	input_unregister_device(onkey->input);
-- 
2.53.0

