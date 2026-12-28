Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475057;
	b=YZxjiRbZzEc0/mieb1Dl6mQJ9KH5+ZjL3G33qLoYp2sUfCbEtlayO6Im313PX3BlXKI8
	 vwPHaMlIuDrxB+ZOGV7KDV5jttSytDi7Y9c6srmXTOjFlWiFNNRaW76M1lxIGN0B2iBWy
	 Lo/g8xK1jUr+1JeA1yp0ZszSthM2/3nt54clDjtvP6KCqB3sTN32ECYahBEkZAyneVIy7
	 jG4UtYuvKBXJRVEt5WZ8oAGLnfqtfH66APjcnERdUBRVu0z8VhpcxHmKBR0WYpnxKWIFt
	 uKs/SsU/mhfnMfFo+QUwPJ1O3o8Wmp8vf+3F+8f63JBQAW1pcWwyEROKz9080nhIYeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475057;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2IL15s2/O/FUqTGFalMQyJ19tN+fo/Li8p+BIXLho3U=;
	b=EIo50niVf0xo5OrgPYCwYJ0VPsHgSoVsm9rshOAGb8PNX3AJlBCnFmfqAlj3pNKoHWVa
	 XQqk2ITpQ9noWQtCaNOfunvVoCg0HX0M84PqaXIDlwS7HPSMJqbskSS2lCO8nO1fDfDl1
	 eCBDYv5WRt59nyXE2SUkVCLPjj49pWTX4y4Ms+kSNI3TMUe4anBj+oJkt+WjsVDoQaz9U
	 82sEtPZWBQQE1fVgPaFZXGQIC6wjDuCY9GO49LQf3QCitF1YjyR8cDLHDOsxXL+jRMzg4
	 99W5VSGHm4quS1L490TN30nq4TMEaKRcqrIwjJo4YwgODF6mQR7FW0B+TK3OdrMrCug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KezVuCXY;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEA6606A682;
	Mon, 28 Dec 2026 16:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAEA6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KezVuCXY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2I
	L15s2/O/FUqTGFalMQyJ19tN+fo/Li8p+BIXLho3U=; b=KezVuCXYQoDi1nVEbM
	/Yi0/YnBFnNr6+cJgsw8VZDjOOLwv7la9YauRtDicPHucMZnSCkJUZ0R7VILL79W
	YZSA6C/DvfSShushkF9c3qMtJdiQM1npFLfYWURkLQh4aSQLmekfyo+sp4U7H+jy
	ltTXDdk3HaMXmTJEmx+BUaDTk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDHpSK5jDJrJ8WZRw--.16445S2;
	Tue, 29 Dec 2026 00:22:17 +0800 (CST)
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
Subject: [RFC PATCH v2 8/9] input: nt36523: restore vendor firmware reload on WDT
Date: Tue, 29 Dec 2026 00:22:16 +0800
Message-ID: <20261228162216.6562-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wDHpSK5jDJrJ8WZRw--.16445S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF1kWrW3ZF45uw43XF47urg_yoW3Kwb_Cr
	yjgan7Xr1YkFZFyr90kr4fZr92ya1Du3s7Cw1Yqr45tryIg3yDJa45Zan3ArykuFyxGr4D
	Gr12gF1vy392qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8pbyJUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xq4vGsyjLpZlQAA3W

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index 440434bba..765d21183 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -1059,7 +1059,8 @@ static irqreturn_t nvt_ts_work_func(int irq, void *data)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
-		NVT_ERR("WDT all-0xFD/0xFE frame; leaving touch recovery to the next resume");
+		NVT_ERR("WDT all-0xFD/0xFE frame; reloading firmware");
+		nvt_update_firmware(ts->fw_name);
 		goto XFER_ERROR;
 	}
 #endif /* #if NVT_TOUCH_WDT_RECOVERY */
-- 
2.43.0

