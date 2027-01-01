Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.251.229.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820542;
	b=n2PPDMPB+bqoH64bYgWGuUpUsMmVHdrdyL0lHflZHEH8tu25QBX1TXbDxGZQet+WGu96
	 eFW/7upTNNPU+G+Awvjv2i8hV+t7MTDS8lZ8sjLBtPRAt/vXE77WU1Y+ooOIbKLwjR5sY
	 y0LV71+Fu7VpzsoLxC4GesKGKBeCKy2lyt0+yTzfO0JOF80pP+MZBl3Clo4nAQg28LuSd
	 w+Osg08fvifGl7S1OrjAfFtyicXRrTA06FKREZAVwuMEiaq/rdBnAoZLC+A2wNljr8/Tj
	 +iwe4QTR1B9mq0MJ6HO+CdcyC75uVADmFks5kcrYLwebI/Ba/ARXBH0bfJfiV36/DpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820542;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=Mr+ELChnfhbAPnLx902Fx41AFwjOmP8xe7MhBkLVlbI=;
	b=QFu40p+2wL6Uwbn4FUyYnLKWPeiqVUYbk6PMk8c2XAQjsFbXwhoHG4blTvJ5uGIX3YTN
	 GhExQ3uzlK2cX+kCvzXCHZ5b+duNXuVUr3E+FyxsWP57Vk6dsey3m9EKmtXeNnYFrqTnb
	 +f60zQC9SlvJm56KEUpzVGfBdqzjUe3u3EPa3IMtnsbBZXQoOEdfg2Q4cbTZY5VYzmk1g
	 KBO/j0SOfBIGZNbdAQiEw9OQ6A5lbOzlIvFxVDt44wmjTaCFYiIK3PGZSUHKn9cQKBn6S
	 bDO9Org1rapkeGcX9Vl/MHUCzbWgPe9X3PrCX7a9d5VDKWdQXDfdth4JtqFq6B9c09A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nabladev.com;
	spf=pass smtp.mailfrom=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=L7cS0SQO;
	arc=none smtp.remote-ip=178.251.229.89
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A53606A31F
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 16:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nabladev.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nabladev.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=L7cS0SQO
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 48806102705;
	Fri, 01 Jan 2027 17:22:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1798820535; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=Mr+ELChnfhbAPnLx902Fx41AFwjOmP8xe7MhBkLVlbI=;
	b=L7cS0SQOB1saxowZyDlE+ihjZWYBAvySUH0vgZIKIZr//niQoU9n6xhKnSF8d7YdZk8mXO
	yi4Zdr8HARz3qLG6hEP1TYUmXBAltdTlMAK8KO1fTQ8QW6XiABd9LthzHMWewGE1LGwDU7
	dL5f7dKngnb+Rr9IQ1HGZrSEpvKQk9Sa7VRKIveKyNb+gOegx1rK9HDpaS1BOrXL5xmZti
	wjPgR0alHp2XcbZXYvCy0MyN28gW9IsmnsRFerC/CUMiqULYNIPiA3bPjkngBbkDz+Cg10
	vPYhZrCIM9tmRwcAEPpOE4PhMRL7D6/qoKC8UQ3ROnSuR6bhfKbOOnLBzprDqw==
From: Marek Vasut <marex@nabladev.com>
To: linux-input@vger.kernel.org
Cc: Marek Vasut <marex@nabladev.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Arnd Bergmann <arnd@arndb.de>,
	Boerge Struempfel <bstruempfel@data-modul.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Ferass El Hafidi <funderscore@postmarketos.org>,
	Hendrik Noack <hendrik-noack@gmx.de>
Subject: [PATCH] Revert "Input: Fix spelling mistake in Kconfig "Modul" -> "Module""
Date: Fri,  1 Jan 2027 17:21:58 +0100
Message-ID: <20270101162213.75594-1-marex@nabladev.com>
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
X-Last-TLS-Session-Version: TLSv1.3

This reverts commit ca595ac271688cc168da722e6f70fcf6ae4266f6.

There is no spelling mistake in the Kconfig text. Fix it.

The company name is Data Modul , https://www.data-modul.com

Reported-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Boerge Struempfel <bstruempfel@data-modul.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Ferass El Hafidi <funderscore@postmarketos.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Hendrik Noack <hendrik-noack@gmx.de>
Cc: linux-input@vger.kernel.org
---
 drivers/input/touchscreen/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/Kconfig b/drivers/input/touchscreen/Kconfig
index 9b9ae8ac3f7fd..3aab901c3414f 100644
--- a/drivers/input/touchscreen/Kconfig
+++ b/drivers/input/touchscreen/Kconfig
@@ -968,7 +968,7 @@ config TOUCHSCREEN_USB_COMPOSITE
 	  - JASTEC USB Touch Controller/DigiTech DTR-02U
 	  - Zytronic controllers
 	  - Elo TouchSystems 2700 IntelliTouch
-	  - EasyTouch USB Touch Controller from Data Module
+	  - EasyTouch USB Touch Controller from Data Modul
 	  - e2i (Mimo monitors)
 
 	  Have a look at <http://linux.chapter7.ch/touchkit/> for
-- 
2.53.0

