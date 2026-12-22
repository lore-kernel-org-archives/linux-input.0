Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940914;
	b=3/34TRCGW6P/Nspg3v662Gu84RD9mMYZrDsxoJ1V6GBcjdIk1EKhg19DVEWC3UZIM/5E
	 IDiC0aJUVZc2JSRCxKAow7+PqxYLGIZXxkcgyFENhH1EMcRNULFfiNRNgWsBVPn8HIuXv
	 Q8SFAhJ3qooNI1rxT4hw2nEV8vQiIEwiq57PZMLgmFo2ImjOLUNlSELKC7ArTYvGH91EM
	 6ajnizLscHYVuTtHwr3F2qqn18WXOPelzx07bAN9g7bZXDGCboGzhpU7y5FDp7ms2UIeL
	 5/rSHEiNrjXCACsMUh/injcCUnnYDIZaOoEuyTwIBFhb6jYObfBWl9fENIC0dLpSZqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940914;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tHCPZDzsLVb4Z4iojSB/QbNrYu0PIRD2Xe4mrBbeE/o=;
	b=cLzq+BaGS7rvXe+jOzOp39DvIxgc079vL1+A5LiurLs81MR8crE+hYPa0cO5pKQmVaFA
	 SEg2S+wbLK9C+Ozw131dAe3ZNYLWZ83QB/799Q8pJss6XUoS+b3xEsls0e6X7cIRXniz2
	 znaoHYlm/gmJRUrr96bqGDv51B2dZYgpOSQi55MYmST+0/VTCTz2oWkfTAESCXODcrD8m
	 CXRq6KMHJhjmOJffazcA+WHhrZNEwLD+matzXeRzLiQ5+CgYAYI9P+s8dAPbL5q89uARI
	 gpN9xCMfxGD+8WtAZDYug7wSvqWWNbJHvXPfz+qmAg8FoDjwuxMnGI60bLz0feZdW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bjGA3XVp;
	arc=none smtp.remote-ip=115.124.28.124
Received: from out28-124.mail.aliyun.com (out28-124.mail.aliyun.com [115.124.28.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7517606A31A;
	Tue, 22 Dec 2026 12:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7517606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=bjGA3XVp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797940909; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tHCPZDzsLVb4Z4iojSB/QbNrYu0PIRD2Xe4mrBbeE/o=;
	b=bjGA3XVphs2K1rQSOjoZxvRrCoNMC+piJ4OkHqMguagO914V0BXMlv2kMgX5ZYMI0GU3MmYWAxnW2/w0F3dh0UWGwGsq1DwNSM8pWSk8tK8W2Z6YRVIZIPzZGIAWILGtwrLVoORXrQYV23uXXqBBCVdIOiBDpqRfIatTdMk0Fso=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2645312|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00323911-0.00132285-0.995438;FP=16507433287611377466|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kTajqZA_1797940908;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTajqZA_1797940908 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 20:01:48 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Nick Dyer <nick@shmanahar.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] Input: atmel_mxt_ts - validate T37 debugfs matrix size
Date: Tue, 22 Dec 2026 20:01:48 +0800
Message-ID: <20261222120148.2874076-1-liuwb@xiaopeng.com>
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

mxt_get_debug_value() uses the device-reported matrix geometry. The
buffer is sized with data->xsize and info->matrix_ysize, while lookups
use data->xsize and data->ysize.

A ysize larger than matrix_ysize, or an mXT1386 matrix_ysize not
divisible by MXT1386_COLUMNS, causes an out-of-bounds read or division
by zero.

Validate the geometry in mxt_debug_init() before allocating the buffer.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 2786489f324e ("[media] Input: atmel_mxt_ts - read touchscreen size")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/input/touchscreen/atmel_mxt_ts.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/touchscreen/atmel_mxt_ts.c
index 35b7eaf12ae8..47b9c5c11f25 100644
--- a/drivers/input/touchscreen/atmel_mxt_ts.c
+++ b/drivers/input/touchscreen/atmel_mxt_ts.c
@@ -2706,6 +2706,13 @@ static void mxt_debug_init(struct mxt_data *data)
 
 	dbg->t37_address = object->start_address;
 
+	if (!info->matrix_ysize || data->ysize > info->matrix_ysize ||
+	    (info->family_id == MXT_FAMILY_1386 &&
+	     info->matrix_ysize % MXT1386_COLUMNS)) {
+		dev_err(&data->client->dev, "Invalid matrix size\n");
+		goto error;
+	}
+
 	/* Calculate size of data and allocate buffer */
 	dbg->t37_nodes = data->xsize * data->ysize;
 
-- 
2.50.1

