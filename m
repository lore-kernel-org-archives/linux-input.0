Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474962;
	b=2v8NSCmWKqZ/TWtroIxgvfJYEIy86c2a9T6A/ZWTMkoKfAfxO/kcZNOHgVEAvsIZx2Fv
	 q/id3uysGJZMr/7bBzXTSt86juB7gyLNp0DF1nbwNAD5rxYNosFvv9oJrU8uJZogXIS7b
	 iNRUQUGr+k34K/yHLj0Cn68Rkif+CDbp5qraZBX4pVxhKaWEyC9llyfklGvLLpMSJ3+XL
	 TUW1c06XaUXoz5HsWiBZJLzk5zcTJJLkbqSUOY1U5EtY80x6R/O4ieGRYlo0J5taw2tm2
	 UrnOSLPK3EiLHSLHyeBxFkWPwTM0eHxOc5WZTUvt9Nt8anftQaZs1ljnGDD50eCUKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474962;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VXmfbTFDW+swYzuLWWxVQg16JY/tMdPEjSd7HBcgriU=;
	b=mkAuFri2tAKZDOmiOZUBRfoRtqpeiaWXwoAWwQ4pGpnkg64UicC2BgQ6DvEtids5D2kA
	 cM+yPIM2pScNoUiafQHHXbloVB6sqXqNxchYID6uzHzrGvjDnktPe+yi1LlGIr7SZoIwB
	 DCk5ORaEazXyBCXolZLNPSKSydDWawdz7DAs9PJfaKzA4tc3HGZtY4gPb+VZWTtCB7uqX
	 dklzEOthT35VeWZIoRrzsdwUqhJiSnNa6gjHuKYpMH2+qdrhmUx+rKu7gfNkc8iaL+7Ro
	 vpaC+RLIXgYMd2ady28Q5s7v3k1cttc5j+nmLEm5/ODfFYnwqwtAY71FPPDIsJ/kZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R5ocdYyl;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF4D606A31F;
	Mon, 28 Dec 2026 16:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R5ocdYyl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VX
	mfbTFDW+swYzuLWWxVQg16JY/tMdPEjSd7HBcgriU=; b=R5ocdYyltqVmvnA3p0
	U4wq6clsIQqT5sBXu91oniwh47t5cx/sdJp4zHtahx1xqPGeN+oTuWpPDE3/V/2p
	OY4fPDbOwbEasZDYcxSeKLfifkf0O64g/czbxeMrBq2aQM30r1cbHYkHsn0Whn8/
	cC+FB/q6JDKWXbzkFx9RZVBqY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDXSHCajDJr2g8OOg--.1808S2;
	Tue, 29 Dec 2026 00:21:46 +0800 (CST)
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
Subject: [RFC PATCH v2 7/9] input: nt36523: remove noncompliant panel reinit recovery
Date: Tue, 29 Dec 2026 00:21:45 +0800
Message-ID: <20261228162145.6548-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PygvCgDXSHCajDJr2g8OOg--.1808S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAryUJF48AF1xKF43Gw1UAwb_yoWrAw1DpF
	45JF92krW5JF40g3Wjv3yDZFy5Kas3Kr9rKan8K34rtF15C3ZYqF1xKF9IvFy5trW09F4F
	qr4YvFy3Z3Zav3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joJP_UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xqwtGsyjJpWHQAA3x

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 56 +--------------------
 drivers/input/touchscreen/nt36523/nt36xxx.h |  3 --
 2 files changed, 1 insertion(+), 58 deletions(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index 7a0fa67b1..440434bba 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -61,7 +61,6 @@ static int nvt_drm_notifier_callback(struct notifier_block *self, unsigned long
 
 static int32_t nvt_ts_suspend(struct device *dev);
 static int32_t nvt_ts_resume(struct device *dev);
-static void nvt_schedule_panel_reinit(struct nvt_ts_data *ts, const char *why);
 #if defined(CONFIG_DRM_PANEL)
 static struct drm_panel_follower_funcs nt36xxx_panel_follower_funcs;
 #endif
@@ -1060,7 +1059,7 @@ static irqreturn_t nvt_ts_work_func(int irq, void *data)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
-		nvt_schedule_panel_reinit(ts, "WDT all-0xFD/0xFE frame");
+		NVT_ERR("WDT all-0xFD/0xFE frame; leaving touch recovery to the next resume");
 		goto XFER_ERROR;
 	}
 #endif /* #if NVT_TOUCH_WDT_RECOVERY */
@@ -1346,52 +1345,6 @@ static void nvt_resume_work(struct work_struct *work)
 	nvt_ts_resume(&ts_core->client->dev);
 }
 
-static void nvt_schedule_panel_reinit(struct nvt_ts_data *ts, const char *why)
-{
-	if (ts->reinit_pending)
-		return;
-	if (ts->reinit_attempts >= 10) {
-		NVT_ERR("%s: panel reinit attempts exhausted (%d)\n", why,
-			ts->reinit_attempts);
-		return;
-	}
-
-	ts->reinit_attempts++;
-	ts->reinit_pending = true;
-	NVT_ERR("%s; scheduling panel reinit attempt %d\n", why,
-		ts->reinit_attempts);
-	schedule_work(&ts->reinit_work);
-}
-
-static void nvt_panel_reinit_work(struct work_struct *work)
-{
-	struct nvt_ts_data *ts = container_of(work, struct nvt_ts_data,
-					      reinit_work);
-	struct drm_panel *panel;
-
-	if (!ts->is_panel_follower) {
-		ts->reinit_pending = false;
-		return;
-	}
-	panel = ts->panel_follower.panel;
-	if (!panel) {
-		ts->reinit_pending = false;
-		return;
-	}
-
-	NVT_ERR("panel reinit attempt %d after touch resume failure\n",
-		ts->reinit_attempts);
-	if (panel->enabled)
-		drm_panel_disable(panel);
-	if (panel->prepared)
-		drm_panel_unprepare(panel);
-	msleep(20);
-	drm_panel_prepare(panel);
-	drm_panel_enable(panel);
-	NVT_LOG("panel reinit attempt %d done\n", ts->reinit_attempts);
-	ts->reinit_pending = false;
-}
-
 /*******************************************************
 Description:
 	Novatek touchscreen driver probe function.
@@ -1710,7 +1663,6 @@ static int32_t nvt_ts_probe(struct spi_device *client)
 	}
 	INIT_WORK(&ts->resume_work, nvt_resume_work);
 	INIT_WORK(&ts->suspend_work, nvt_suspend_work);
-	INIT_WORK(&ts->reinit_work, nvt_panel_reinit_work);
 
 #if NVT_USE_MI_DRM_NOTIFIER
 	ts->drm_notif.notifier_call = nvt_drm_notifier_callback;
@@ -2040,12 +1992,6 @@ static int32_t nvt_ts_resume(struct device *dev)
 	ret = nvt_check_fw_reset_state(RESET_STATE_NORMAL_RUN);
 	if (ret) {
 		NVT_ERR("firmware not NORMAL_RUN (ret=%d)\n", ret);
-		nvt_schedule_panel_reinit(ts, "firmware not NORMAL_RUN");
-	} else if (ts->reinit_attempts) {
-		dev_info(&ts->client->dev,
-			 "touch firmware reached NORMAL_RUN after %d panel reinit attempt(s)\n",
-			 ts->reinit_attempts);
-		ts->reinit_attempts = 0;
 	}
 
 	if (!ts->db_wakeup && !ts->irq_enabled) {
diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.h b/drivers/input/touchscreen/nt36523/nt36xxx.h
index dac630388..f487b8960 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.h
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.h
@@ -171,9 +171,6 @@ struct nvt_ts_data {
 	struct workqueue_struct *event_wq;
 	struct work_struct suspend_work;
 	struct work_struct resume_work;
-	struct work_struct reinit_work;
-	int reinit_attempts;
-	bool reinit_pending;
 	int result_type;
 	int panel_index;
 	uint32_t spi_max_freq;
-- 
2.43.0

