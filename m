Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462611;
	b=PB0se82UMx5bzJ08JFELoneuxktvER2dNkyTEU44/KINpU9PQc4TySGvl9XLAY3Avpmp
	 VMIJSr304ItcaUlbw51piK7pPVmcYutOXKgpRMFhGFipIhQ+o5e1giSh3vg1X32qjCZp1
	 YF/lwz3YOtkOa/AjuAxY2e7kgr8TQLkxfMy9VD96fgzQT1rjI1W8DZZDxP0D+WgWtUQ4e
	 BIgcTtGKIIMiqG/csqZwrAZMq1R9DPmeDzq3wLe4Q6UcykYZqCByY+fF3MJjXLCJAU5pb
	 gvYCOQGaZrtc7957D4Qgts2YEpdknoacE6HcNTQK5xEVFDYsTNGYpsl8KoIQ3TEI98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462611;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=f7xFkIIbrYZddii80hThNe4KmmXvbj1d+/cD/gn/bFs=;
	b=zjY17E9BLKCgq9i+x0CyOoCiCBiYa+koWp/R8KKio9QaeaQYMmcPuw0qAUD56w5fwBrb
	 iIEaKwE4XYOlKpqh0EPjgX6TcdHrcNB1/4aKYygR3dOr9+DQRcQZB60rZWnvxcNTbq2yu
	 /gUrMLrbEaAFe33lOvVa3jYyr4Elo8H6frjSBI4qv5t8/ab8bo4XvNbUC7T51MVli4z4k
	 QMev0EFnykKMoDxijXBc6QxVqVghEtnFHssL2ylGX4ewD0jCj+T0hKZjcmnz7b6vQMrQR
	 dVjTcoI94u8bUrPIJ/xv1jNZs0Z00vg8mB+90rXfzOA5VtSeVS05BcGb1wXE4Ohvp4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ag+P5tu7;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C0F606A683;
	Mon, 28 Dec 2026 12:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C0F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ag+P5tu7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=f7
	xFkIIbrYZddii80hThNe4KmmXvbj1d+/cD/gn/bFs=; b=Ag+P5tu7hxADNHLTbM
	T8tX3SJTVgDOaZExKC4e8T65XGZdj7zaMh5qtRpv8+gYFfLVgaCfwPqfEAiINXGF
	BqwCaFpDOeAvoV/nfrtDYqFSXJ4TJg98MmlqVX5MydpmKU/iCHUrJ9VArhw0s1Rg
	vpR3OdDTzcRoIAB7SVNkLK2F8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXn4RHXDJrg7LGSA--.55256S2;
	Mon, 28 Dec 2026 20:55:36 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org,
	j@metarealtyinc.ca,
	sakari.ailus@linux.intel.com,
	i@seaslug.moe,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 4/9] input: touchscreen: nt36523: always re-upload firmware on resume (revert 0078 skip)
Date: Mon, 28 Dec 2026 20:55:32 +0800
Message-ID: <20261228125532.4075-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <river-07-input-cover-20261228@163.com>
References: <river-07-input-cover-20261228@163.com>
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
X-CM-TRANSID:_____wDXn4RHXDJrg7LGSA--.55256S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw45GF4kKr13Xr4UtF48tFb_yoW8Zw1xpF
	43J3Z7KrWUXw1rXw17tw4kZF1Yya1ktFyUWF4UC34xGF15Aws3try2yF97Ar98KrW7try3
	JF47Ar43uFnYyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7jjDUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AiQlGsyXEgFbwAA3H

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 32 ++-------------------
 1 file changed, 3 insertions(+), 29 deletions(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index 863b12bc7..9525abb57 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -582,18 +582,6 @@ int32_t nvt_check_fw_reset_state(RST_COMPLETE_STATE check_reset_state)
 	return ret;
 }
 
-static bool nvt_fw_is_in_normal_run(void)
-{
-	uint8_t buf[6] = {0};
-
-	nvt_set_page(ts->mmap->EVENT_BUF_ADDR | EVENT_MAP_RESET_COMPLETE);
-	buf[0] = EVENT_MAP_RESET_COMPLETE;
-	if (CTP_SPI_READ(ts->client, buf, 6))
-		return false;
-
-	return buf[1] >= RESET_STATE_NORMAL_RUN && buf[1] <= RESET_STATE_MAX;
-}
-
 /*******************************************************
 Description:
 	Novatek touchscreen get novatek project id information
@@ -2043,23 +2031,9 @@ static int32_t nvt_ts_resume(struct device *dev)
 	if (ts->reset_gpiod)
 		gpiod_set_value_cansleep(ts->reset_gpiod, 1);
 #endif
-	/*
-	 * The TDDI keeps its firmware across s2idle (rail retained); after a
-	 * normal resume its reset state is already NORMAL_RUN.  Re-uploading
-	 * the firmware every resume is unnecessary and was the path that
-	 * occasionally got stuck in INIT/REK.  Only reload when the state is
-	 * not NORMAL_RUN (for example on first boot).
-	 */
-	if (nvt_fw_is_in_normal_run()) {
-		ret = 0;
-		NVT_LOG("firmware already in NORMAL_RUN; skipping firmware upload\n");
-	} else {
-		NVT_LOG("firmware not NORMAL_RUN; reloading firmware\n");
-		ret = nvt_update_firmware(ts->fw_name);
-		if (ret)
-			NVT_ERR("download firmware failed\n");
-		ret = nvt_check_fw_reset_state(RESET_STATE_NORMAL_RUN);
-	}
+	ret = nvt_update_firmware(ts->fw_name);
+	if (ret)
+		NVT_ERR("download firmware failed\n");
 
 	ret = nvt_check_fw_reset_state(RESET_STATE_NORMAL_RUN);
 	if (ret) {
-- 
2.43.0

