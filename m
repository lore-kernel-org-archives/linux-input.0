Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795937578;
	b=ZA6U7KZTSVlQwZxvT0VLBIn21WoMy9HunYK90rZmZ+QtPJ5MZjBsdwgOTqUx2KXoYmU4
	 sMQym+xeNmFA3f1dRb8tYiCssYN0clPJl4WlnJWnuNXQ4KdkkuyjS6ozxnqR0wGpq4EnB
	 ZEh2ANImI43mvujbsV37Zhc87QISnuYhIUpnR9ITlsLlREQ4OGCItc2Pp+kvWPcLsCVTe
	 P89oWabSLavnOuGO+UZAliu3x5vyxsypcLRC3SaxYv9liPo2046JKE9F2WoEwCKbAgdOP
	 PnaJ/PNoOOvViWjIX3gF2NLOtnwS48IwzVd8wLhb2mznG4JvqHwsIPE0hjItthNfiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937578;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uVYW8BankVX4zx4qLJDBJq5C0yocbTv+MKeulxzXSwU=;
	b=yhMxH7nRsu/Z5wzHgTU+TPxhQubnnPeTOcJ5ASv0oHisLA8fTNMJHV9kCw4FwbnCbLDp
	 m/4iJXNJYzEEAEHPTYvFPeIXThQkYL9+pqTVAtw9hJWKq7UkMuLDGhNJ791kykxbIfKVN
	 WCRRl8DOv8YRP1RjkLAN5rrN76vz8ryyieIPldT+KNS4MS2IUEas9Dv/8kfOnYb7cVZds
	 fzdzPYlRJ2ZzpshRztcGsMJMWRUEyvEV1T3B/tVbd4O20VEWVcVQcUNT6kp4eQVocXWJE
	 DQ9rYqqK0839H66I89jJWfvReI95ykWoxXghbLtxjY6WVUqt8IZcdMmoAYxQCHcA17A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=MZl2Y52d;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1E6FF606A31C;
	Sun, 29 Nov 2026 07:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6FF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=MZl2Y52d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=MZl2Y52dbSI/tROAIxAhhBF0TuE4gyeHKlj8qYyBBTXWoJzzCSyb7s09XOdNkoYKGDtBFks8ZAfFj
	 GMxUiua2wO0eOD1fbY0i5m8ts0nIB/vTwundKVWuPp9iBvewP8tfI0F5khftpxOFbrYX0Q5Wr0xfs9
	 0CSFq6kbxF9I1iJg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b0bd51cde6-3c340;
	Sun, 29 Nov 2026 15:32:52 +0800 (CST)
X-RM-TRANSID:2ee36b0bd51cde6-3c340
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from FHD-W7400297 (unknown[10.55.1.70])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b0bd5215c2-ca82f;
	Sun, 29 Nov 2026 15:32:52 +0800 (CST)
X-RM-TRANSID:2ee56b0bd5215c2-ca82f
From: Aibing Chen <chenaibing@cmss.chinamobile.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Input: ili210x - avoid shifting 16-bit values by 16
Date: Sun, 29 Nov 2026 15:32:49 +0800
Message-ID: <20261129073249.1622-1-chenaibing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.50.1.windows.1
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

ili251x_firmware_write_to_ic() builds the write command with the upper
byte of the 16-bit address and CRC:

	(end >> 16) & 0xff, ...
	(crc >> 16) & 0xff, ...

Shifting a 16-bit value by its own width is undefined behavior, and
smatch has been reporting it since the firmware update support was
added:

  drivers/input/touchscreen/ili210x.c:719 ili251x_firmware_write_to_ic()
    warn: right shifting more than type allows 16 vs 16

Both values are 16-bit, so the upper byte is always zero, but the shift
itself has to be defined.  Promote the values to unsigned int before
shifting them, which keeps the emitted command unchanged.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/all/202112071130.VjoibOrG-lkp@intel.com/
Signed-off-by: Aibing Chen <chenaibing@cmss.chinamobile.com>
---
 drivers/input/touchscreen/ili210x.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index 03e4451d6..94e6db4d9 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -716,8 +716,10 @@ static int ili251x_firmware_write_to_ic(struct device *dev, const u8 *fwbuf,
 	/* Unlock write to either AC (application) or DF (dataflash) area */
 	u8 cmd_wr[10] = {
 		REG_WRITE_ENABLE, 0x5a, 0xa5, dataflash,
-		(end >> 16) & 0xff, (end >> 8) & 0xff, end & 0xff,
-		(crc >> 16) & 0xff, (crc >> 8) & 0xff, crc & 0xff
+		((unsigned int)end >> 16) & 0xff,
+		(end >> 8) & 0xff, end & 0xff,
+		((unsigned int)crc >> 16) & 0xff,
+		(crc >> 8) & 0xff, crc & 0xff
 	};
 
 	error = i2c_master_send(client, cmd_wr, sizeof(cmd_wr));


