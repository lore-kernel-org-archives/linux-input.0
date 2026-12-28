Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475057;
	b=2DL2QWzokAKecXJtWiRaxcCjWIZX9VxrDLalKrtCt7DP8EIo+UR1krBfNqZfU/PJRzMe
	 pzRxP1qdxWviZl3yuO/WBPPtt+Jtmsn8ydJR4SCTmmjfAb/egngkDjzC7vCMsryR+lARY
	 hQgkoouneljRVKjfHXKoe8T68ujsKxFXZuKdShK4ac3U0yAiSapOHcK7uJcaEe72U5aWz
	 37iun4+H0SbYp5Mi0611YG5P7AN+eT4aPZBQhEYFzdDRwt1aNAwkda7N/CKYqvVfFtQ+1
	 lMbntB3fp4YghlUZ2QFOae0AmhfGxH7dwH7Xb0EzcxX53EzIgzv6gxj7qcuXzDMHuBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475057;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=wi/LxmksYCpF2irHN1mH0IYrICCdIEPByO62FXSLyJ4=;
	b=IS/cHgX1NlTeIAEHCv2hAxpfUkm+eDVetVmzWPzwoxFwQe1s+P8jbospUG85Zk5EJfYz
	 JRKQNA7rZY7v3g5ZK7Ltlhlb7mhDWz1yLzqdRP22aDw6exM0QphBAGC8UemxK2udQWK/3
	 MRjP6jaRJrMzK21qcKxoPG876wY1ePw9Ml7xep8bCPfQxubWEea3MtVpACP6lRS+1xm0D
	 rX2iiWHrkp8PD7JZBqAcGMJ+FpvuEjLEU2a8dAkP/Jr8Rx2YaKt9C+xZWDc8FKwmBKZTf
	 ovQbJbiHiiDcSp3KRXOxWgY2Edxj+dkXZQrgvHQODWcMYamvIxsven8hewsdgjpV6vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PwNfaMP8;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83469606A335;
	Mon, 28 Dec 2026 16:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83469606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PwNfaMP8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wi
	/LxmksYCpF2irHN1mH0IYrICCdIEPByO62FXSLyJ4=; b=PwNfaMP8ii1FF+OvxJ
	Ybwvgg5rTLfNMSwfxqUQAE5oa0NSOgQx2c/ZQu/d8Wcecnho2DKsmy/7UrDRLS0i
	4+ilb3SHxMGn4vOPIwnn2V3B4vWavq2yeQeaWmUfxv3bwJNP5SlHf2YtcgclM4ET
	FJqpl8/H1F9jkXsx5R29BTfKo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDXH6fYjDJrWVmeRg--.52314S2;
	Tue, 29 Dec 2026 00:22:48 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org,
	j@metarealtyinc.ca,
	sakari.ailus@linux.intel.com,
	i@seaslug.moe,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 9/9] input: nt36523: restore vendor 0xFE WDT reset sequence before
Date: Tue, 29 Dec 2026 00:22:47 +0800
Message-ID: <20261228162247.6576-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-v2-07-input-cover-20261228@163.com>
References: <river-v2-07-input-cover-20261228@163.com>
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
X-CM-TRANSID:_____wDXH6fYjDJrWVmeRg--.52314S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF48trWxWFy8ZrykKF13twb_yoWfGwb_CF
	yruFn3Xr4YkFWDtr90krnxZr9ayr4UZ3s7u3WYqr45J34xW3yDJas8Zan3A34kAryxGr1D
	Gr13KFnY934SvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1FoGPUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BnAxGsyjNmM9gAA3H

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index 765d21183..90ca9c7dd 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -1059,6 +1059,11 @@ static irqreturn_t nvt_ts_work_func(int irq, void *data)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
+		if (point_data[1] == 0xFE) {
+			NVT_ERR("WDT 0xFE: SW reset before firmware reload");
+			nvt_write_addr(SWRST_N8_ADDR, 0xAA);
+			usleep_range(15000, 20000);
+		}
 		NVT_ERR("WDT all-0xFD/0xFE frame; reloading firmware");
 		nvt_update_firmware(ts->fw_name);
 		goto XFER_ERROR;
-- 
2.43.0

