Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617729;
	b=JEjhcr70yXIPOuO3DKBVBrEIj9nZCfLV/XTPiR/sv/13p665eUEDAci5wSd/STc+6bZ0
	 VUTAnMLqxSHCP1XaQrtSk3poGcZyk2Lq26IQbkGRWI9YUZ7fvuFDJPSQCj1nA713K6aSW
	 NwihQ9AhzcKkSxT2VkMaQEV8PgaawD0BjbNKExB1m5GTbc5DWJuLHO0oaN6xDSqBonGFO
	 vv/qIB2r77ZuMwpqZtkIJIMnLmrLUCmdLkBTb0bUGU1cxNbfnKiAOq3+a62aPho3sUct2
	 NMUhXWefTL/eq1xEQwqBXkeTGJuF4rWQaz5jiWPNuejpoFj9m1RYayHILCONMAu7ebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mMc4JJKjQrIF+vfJ80CQiR2vl4z+PymszMGx4vzZ59c=;
	b=SWBYWT9ifEUmJ9xhRf19BsNLiE+as87jqHK/gFZaMcV6gFtYQnScNhuUXhaTDEJzk7lT
	 bN9/N6aVp17F3lWCx73l89Sj3wZpKUXrJQD4SvfgwGRdtNeAASHC/EaF1iR56Zjm3zaZH
	 6p7HH9+mUBBQ+D28g6Nb0dBjZm0jhGLOiqJv6kWTbHBKxdNaBEdYv6u+5IGuTrc5dI1F+
	 MbK3QHWvTmR4ygY0gxCxsmorpg1Gxb47HVq1qk3LJx3nGxAIyfq2DF63jtMkQX99WaVM1
	 SLG0pcff6uJuXMRrihithNSysogMs+n8amXb79uBNBKDpEMEtX/eMScWP/YekQ59ZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YJ8tulru;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50734606A683;
	Wed, 30 Dec 2026 08:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50734606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YJ8tulru
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=mMc4JJKjQrIF+vfJ80CQiR2vl4z+PymszMGx4vzZ59c=;
	b=YJ8tulruYE7YfvAZEegznghgY/4pH51ggc6Cpc/2syyA+eYqJNcVmWzk3ggPk5
	wHf/N10VXYaP13cJSn+e85m2IBOTFxj7dzDPb2j1v/sO84hAL/KinM1al6ui8V+H
	PMPrTH1Q/fYJj7qVNmCter3L0j51v5vnLccbRGqk+wKb4=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09VujRrbi41Tg--.61086S6;
	Wed, 30 Dec 2026 16:01:34 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [RFC PATCH v3 4/6] input: nt36523: remove noncompliant panel reinit recovery
Date: Wed, 30 Dec 2026 16:01:34 +0800
Message-ID: <179861769412.17124.4688279267857209377@163.com>
In-Reply-To: <179861768606.17124.13496759685606759675@163.com>
References: <179861768606.17124.13496759685606759675@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3l09VujRrbi41Tg--.61086S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxAryUJF48AF1xKF43Gw1UAwb_yoWrZw4fpF
	45JF92krWUJF4Ig3Wjv3yDZFy5KFn3Kr9rKan8Kw18tF15C3ZYqF1xKF9IvFy5trW09F4S
	qr4YvFy3Z3Zav3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jPa9-UUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B6tsWs0ul5f0AAA3a

The panel reinit work called drm_panel_disable/unprepare/prepare/enable
directly from the touch workqueue, bypassing the DRM modeset state
machine. Remove that noncompliant recovery path; the touch driver keeps
its normal resume handling.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 56 +--------------------
 drivers/input/touchscreen/nt36523/nt36xxx.h |  3 --
 2 files changed, 1 insertion(+), 58 deletions(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touc=
hscreen/nt36523/nt36xxx.c
index 7a0fa67b1..440434bba 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -61,7 +61,6 @@ static int nvt_drm_notifier_callback(struct notifier_block =
*self, unsigned long
=20
 static int32_t nvt_ts_suspend(struct device *dev);
 static int32_t nvt_ts_resume(struct device *dev);
-static void nvt_schedule_panel_reinit(struct nvt_ts_data *ts, const char *wh=
y);
 #if defined(CONFIG_DRM_PANEL)
 static struct drm_panel_follower_funcs nt36xxx_panel_follower_funcs;
 #endif
@@ -1060,7 +1059,7 @@ static irqreturn_t nvt_ts_work_func(int irq, void *data)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
-		nvt_schedule_panel_reinit(ts, "WDT all-0xFD/0xFE frame");
+		NVT_ERR("WDT all-0xFD/0xFE frame; leaving touch recovery to the next resum=
e");
 		goto XFER_ERROR;
 	}
 #endif /* #if NVT_TOUCH_WDT_RECOVERY */
@@ -1346,52 +1345,6 @@ static void nvt_resume_work(struct work_struct *work)
 	nvt_ts_resume(&ts_core->client->dev);
 }
=20
-static void nvt_schedule_panel_reinit(struct nvt_ts_data *ts, const char *wh=
y)
-{
-	if (ts->reinit_pending)
-		return;
-	if (ts->reinit_attempts >=3D 10) {
-		NVT_ERR("%s: panel reinit attempts exhausted (%d)\n", why,
-			ts->reinit_attempts);
-		return;
-	}
-
-	ts->reinit_attempts++;
-	ts->reinit_pending =3D true;
-	NVT_ERR("%s; scheduling panel reinit attempt %d\n", why,
-		ts->reinit_attempts);
-	schedule_work(&ts->reinit_work);
-}
-
-static void nvt_panel_reinit_work(struct work_struct *work)
-{
-	struct nvt_ts_data *ts =3D container_of(work, struct nvt_ts_data,
-					      reinit_work);
-	struct drm_panel *panel;
-
-	if (!ts->is_panel_follower) {
-		ts->reinit_pending =3D false;
-		return;
-	}
-	panel =3D ts->panel_follower.panel;
-	if (!panel) {
-		ts->reinit_pending =3D false;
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
-	ts->reinit_pending =3D false;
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
=20
 #if NVT_USE_MI_DRM_NOTIFIER
 	ts->drm_notif.notifier_call =3D nvt_drm_notifier_callback;
@@ -2040,12 +1992,6 @@ static int32_t nvt_ts_resume(struct device *dev)
 	ret =3D nvt_check_fw_reset_state(RESET_STATE_NORMAL_RUN);
 	if (ret) {
 		NVT_ERR("firmware not NORMAL_RUN (ret=3D%d)\n", ret);
-		nvt_schedule_panel_reinit(ts, "firmware not NORMAL_RUN");
-	} else if (ts->reinit_attempts) {
-		dev_info(&ts->client->dev,
-			 "touch firmware reached NORMAL_RUN after %d panel reinit attempt(s)\n",
-			 ts->reinit_attempts);
-		ts->reinit_attempts =3D 0;
 	}
=20
 	if (!ts->db_wakeup && !ts->irq_enabled) {
diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.h b/drivers/input/touc=
hscreen/nt36523/nt36xxx.h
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
--=20
2.43.0

