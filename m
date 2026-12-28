Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462673;
	b=Dvrqp/dx8yhiG0NvHrYD/UTlyQPDJpDkskBLEmjBYWyefYJlR8mMg4MhpZTeNvFQqSDB
	 B1wHDk7IOTXRcZOv89r4koPdtFQ8+vL1Ctlmk+c3LpZJVdgWENsucRtBCrYRdip7riIkU
	 OKvGAMSY3Y2odI3PcmARLJrOwtupadpS5jI3mie+yPsmHR9WKrngro0HWcC3PNYSD32hR
	 oEejoTCpSheFuXNDO4Gc6FkqBYcwtUITu+vbBggavsFlLP7oF99pOOZoogdYWAtLoGbLs
	 r0tWK/U9PMtog/6JXvdNB7inlS4GaiB3Ud6DYPI3I47ffjy5qgiPsbFWA1aXyGbKgMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462673;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XIjHapXbNeMmXkpnhqDHs1dhXijBojAYOuU8W8pxFog=;
	b=euZ7aEpaCf70cAAhNhnb7VnRmPmTcJGjOiekZULyKFHnOR0+EesfPmRH4X6XA9oYNlDt
	 YRf3qu42km5VoODD0qUV0QhixrieEBJh3LA7XUzNxXg/c9Q5OtIs3XX/L6OIvInCxPVAB
	 c4kOwnV7E8ZazX6mefjXgIoXDTKUYRu6bGeJ2zWMS8aISzAtFGafsgMT6XvfIfFT2vwOK
	 pRL5+U6Y3hENwNsLG9XzWvS1bMXHHXTLFe/nZPyXXd0yIHHvvaSkE7N7UCi5Rx6TJe5yH
	 Qm/hBfrmiXj/0A6OL94zl3CRoFrzeZoC+e95qn6j+/c3qNMP5gd5YlWypFX4qKAXjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YYHHyur3;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49D1606A31F;
	Mon, 28 Dec 2026 12:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B49D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YYHHyur3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=XI
	jHapXbNeMmXkpnhqDHs1dhXijBojAYOuU8W8pxFog=; b=YYHHyur3fFJkN+qIxK
	Ut3C8NfkdVtToB5O2+JxsG1mHFRA+9qkHBiaUOzlTgOjV3OjX+F7izl0LvNfys+z
	m/NN3da5dBYrIJU5yK9SL9rgA2Hu2bZW9CAroRzsWPbTPU0KXPM4gpvGUIvJJP6h
	jKJaeGqRipTApvh2E71QqnQtk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAnVBuGXDJreC5uNg--.17905S2;
	Mon, 28 Dec 2026 20:56:38 +0800 (CST)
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
Subject: [RFC PATCH 6/9] input: touchscreen: nt36523: allow up to 2s for NORMAL_RUN after resume
Date: Mon, 28 Dec 2026 20:56:34 +0800
Message-ID: <20261228125634.4103-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PSgvCgAnVBuGXDJreC5uNg--.17905S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr47Aw1kZw45Kw13CrykXwb_yoWkKFXE9r
	WYyFs5Wr15CF4UtFyqkw43ZryIyF4qv3Z7Crn8Gr40yry2g397JF909an7Jr97WF17XFyU
	CF17KF1S9ws2vjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1pnQUUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wefo2syXIfcdwAA35

The 50x10ms NORMAL_RUN wait can expire while the firmware is still doing
REK/baseline (observed buf[1]=0xA1 at retry51).  That schedules a panel
reinit which may then race the next system suspend (DSI -22, SPI -108).
Wait up to 200x10ms.
---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index f619d984d..7a0fa67b1 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -552,7 +552,9 @@ int32_t nvt_check_fw_reset_state(RST_COMPLETE_STATE check_reset_state)
 	uint8_t buf[8] = {0};
 	int32_t ret = 0;
 	int32_t retry = 0;
-	int32_t retry_max = (check_reset_state == RESET_STATE_INIT) ? 10 : 50;
+	/* NORMAL_RUN waits for REK baseline; 500ms occasionally misses it and triggers
+	 * a reinit that then races with the next system suspend. */
+	int32_t retry_max = (check_reset_state == RESET_STATE_INIT) ? 10 : 200;
 
 	//---set xdata index to EVENT BUF ADDR---
 	nvt_set_page(ts->mmap->EVENT_BUF_ADDR | EVENT_MAP_RESET_COMPLETE);
-- 
2.43.0

