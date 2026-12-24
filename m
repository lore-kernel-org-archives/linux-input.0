Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127221;
	b=W2Iek0Sb3dOicn4GTTt+tMr11XNPcskmqVtQ1Zi+myGTYVNPhZBpfoC8xhziYGoifAhb
	 n6fI3+Ur0qqYn5Qxr25dy89W+Ebv1UiafySRSJPjqm7PfEPoxNpahsz5w9peewMH2AMl/
	 pdDB1iSlXOVEPTviuEyHysoaXTU+eREBAhgBGJPD4P5be566+LM1y9Oc7vSlNQp6nOB7N
	 yNJ0lbbjsdi7rZHtjNzQMCU89YgLF20sUTkcvy5auoaSrzoz/uNjK1wW59sDG+FeKBHn1
	 nAUF+T69zWriJ9ULQp6gW6zMGitY4XzK4Lio4Kr9Yppam/hf9Q9xFytqXHAQqGx2uoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127221;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/eDlZuHmXLm54bhV1GvW3RwPy02JjVNMr8t3GMTwco=;
	b=p2SNhhd5u/pdCrBaBrmuT5lyi/6tLltbcLYD+VaQ++bNWvkBWfMt1SfCG6RTu3jDZMtt
	 61/XyoWEwXUdB53B3bftZ8MA8d7EfBt3j1VwWYHxfA8XXH+lScfPxv1Z6LRlCsFTKm8z7
	 Vgzps1u8xWZDXVnpvlyi8bn3vAVYvhzWKX7xx73KRVuqlFW4I0PtdT6xuT5A1WR4D2pq6
	 lVc6AWlJiIuOEYl6bIzSNju3g2liqdOsn19vSHG+y/FNibbHDNX7Q7armVHerROd3Nc7K
	 2SZTK5ONzWf7geoq46U2oqOE2Y6OngAsS2Ik2Wq8PFXtwQzkfETWYn9BwSjg+e0Zitw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=JO9wpAV+;
	arc=none smtp.remote-ip=115.124.28.5
Received: from out28-5.mail.aliyun.com (out28-5.mail.aliyun.com [115.124.28.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1701606A31A
	for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 15:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1701606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=JO9wpAV+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798127208; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=b/eDlZuHmXLm54bhV1GvW3RwPy02JjVNMr8t3GMTwco=;
	b=JO9wpAV+9GaXM5gidj8Gj1DeGLkKKo/kD6YqaqbEZmGa41WFC5l+InIp5NVrwqkwXj/tmWip0lw3J+xO1zjgx/okrUF1EXVU+R0GEGLJI49KattDj/hZA4Yklcs6xgG+86YZpP+yn1cTCCK59ZhmpyXLjwoNpBEz92TwAjuqFzw=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1912685|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00408779-0.00118516-0.994727;FP=17083899519085143610|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037028158;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kVKfPG7_1798127207;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kVKfPG7_1798127207 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 24 Dec 2026 23:46:48 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Nick Dyer <nick@shmanahar.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org
Subject: [PATCH v2] Input: atmel_mxt_ts - validate T37 V4L2 matrix size
Date: Thu, 24 Dec 2026 23:46:47 +0800
Message-ID: <20261224154647.3107101-1-liuwb@xiaopeng.com>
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

mxt_get_debug_value() uses the device-reported matrix geometry. For non-
mXT1386 parts the T37 buffer is sized from data->xsize and
info->matrix_ysize, while lookups use data->xsize and data->ysize.

A zero xsize or ysize, a ysize larger than matrix_ysize, or an mXT1386
matrix_ysize not divisible by MXT1386_COLUMNS causes a 0x0 V4L2 device,
an out-of-bounds read, or division by zero.

For mXT1386 the buffer is fixed at 24 pages (512 u16 nodes per column),
so an xsize times matrix_ysize / MXT1386_COLUMNS exceeding that capacity
also reads past the buffer.

Validate these bounds in mxt_debug_init() before allocating the buffer.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 2786489f324e ("[media] Input: atmel_mxt_ts - read touchscreen size")
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---

v2:
 - reject zero xsize/ysize
 - bound mXT1386 per-column nodes to the fixed 8-page buffer
 - describe the T37 interface as V4L2; drop Cc: stable

 drivers/input/touchscreen/atmel_mxt_ts.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/input/touchscreen/atmel_mxt_ts.c b/drivers/input/touchscreen/atmel_mxt_ts.c
index 35b7eaf12ae8..101b23054e62 100644
--- a/drivers/input/touchscreen/atmel_mxt_ts.c
+++ b/drivers/input/touchscreen/atmel_mxt_ts.c
@@ -2706,6 +2706,17 @@ static void mxt_debug_init(struct mxt_data *data)
 
 	dbg->t37_address = object->start_address;
 
+	if (!data->xsize || !data->ysize || !info->matrix_ysize ||
+	    data->ysize > info->matrix_ysize ||
+	    (info->family_id == MXT_FAMILY_1386 &&
+	     (info->matrix_ysize % MXT1386_COLUMNS ||
+	      data->xsize * (info->matrix_ysize / MXT1386_COLUMNS) *
+		      sizeof(u16) >
+	      MXT1386_PAGES_PER_COLUMN * sizeof(dbg->t37_buf->data)))) {
+		dev_err(&data->client->dev, "Invalid matrix size\n");
+		goto error;
+	}
+
 	/* Calculate size of data and allocate buffer */
 	dbg->t37_nodes = data->xsize * data->ysize;
 
-- 
2.50.1
