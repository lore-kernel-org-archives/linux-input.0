Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474854;
	b=egV37ivIM0W79swL9aDsfaZwu8ISRqYZmVdBOrbT62SoCBUdHWrgr+TOM7i/vjzwY9vF
	 33OnTrpyCgejkXzQMfXq8V8n1WdGM8mq/m/GaGr9ODtV52dCZDLqKY09By0snVIeyHRWQ
	 j7L8jIEtYNwv0Yro1WfKALSXNqlKLPaea55pXk7WJcVWhc+BGGAHJz6jgiBjorsS8frOp
	 zaSapZUTnf5pgpUve6RqPq1q1yPlsjHaaraXH+0XeSmoHdJZW5C9CjUXvloxg+zwzpwGG
	 wM4Vt66oB2eEHwl00SKh9Xy6XIp+Itbmb/9MnIkZyBo8oNs/0hI6z/lAwnmC/k8CvxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474854;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=WRaaluY1fijgL43AgWjLvtfL2vFq6bMAACi27FviFX8=;
	b=nuvsMgoxnKDXKxeBYK2iZefOMcKlpO8asGXnzW35n2tcnpOGyMxX6aW0sEfNF48pfZSB
	 I6TDTJ3VHMQ31ltR2YrE7Rsp8rha2LvKXl2mWKGaZ8NuJmb3Na4HJhNAj0RKMmqFfeXli
	 FFRNJ8gDqKPhvyhdqNs9l1TfNvdjNPaeFxyvNZuvMV6qDvchiBPGmPlaFlNLSL5m7t9Qh
	 5QafGJDh30fopv/GZiMWKnXm1QjEcgTfCAehxLVoVqF6xUUUajP18GMTVwFY4iDPQPbLI
	 DUnSUdLHZZlqDMnP4AGY7166Y2bQDEkLIAZeEhLTjKO6JZe8NVX81Hwf0HTDXmZNGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="hY/hzdlB";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49319606A31F;
	Mon, 28 Dec 2026 16:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49319606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hY/hzdlB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=WR
	aaluY1fijgL43AgWjLvtfL2vFq6bMAACi27FviFX8=; b=hY/hzdlB0eRfDV1FO1
	w+m7lLvZIsr8/ZyS8MqS+7lVl2lVaBJLhhZLGwglqUVn/iWYfWlAd7yMxYrU3dKt
	UEuylyKnRwE9knz7iBBIxofO4WyadYFV1TQ60AjOHJLrGu7BTDj7KRFP4PApn3Bw
	YzLLlOy6DQ5OcfGN4QZMsy4fs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgA3O3c8jDJrFz7aMw--.23258S2;
	Tue, 29 Dec 2026 00:20:13 +0800 (CST)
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
Subject: [RFC PATCH v2 4/9] input: touchscreen: nt36523: always re-upload firmware on
Date: Tue, 29 Dec 2026 00:20:12 +0800
Message-ID: <20261228162012.6506-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PCgvCgA3O3c8jDJrFz7aMw--.23258S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw45GF4kKr13Xr4UtF48tFb_yoW8urW8pF
	W3J3Z7KrW8Xw1rXw17tw4kZF1Yva1ktFyjgF4DC348GF15Aws3try2yF97Ar98KrW7try3
	JF47Ar43uFnYyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UWxRDUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B2ZnWsyjD16ngAA35

Signed-off-by: River Zhou <riverzhou2000@163.com>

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

