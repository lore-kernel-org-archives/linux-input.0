Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474932;
	b=UFdBpczji9D+yaNYxBpNXfJw3OQQui6z8B4KxYWj+VYFicUnwACsaT09abQ4RuBPjcTV
	 a+CchsfEFayXku1axN1QZAKC7P/SAJHMQEIGRtKnsBSUltAk9WL3+kcK78Ll9MTPL6rkK
	 FLqlCcGwt5wSTvKu3lNhrIjojYHA7PcRU/rxBDnzEIdrz0CczelraqGAnybfR0k2/CM4o
	 i4dJH0mD8XGQU0vWbTq76gtFdl0w5ethi6VWQbq76GKfOb0LZ0edSWEkbbNd4xrSQwS67
	 eRePoGrWCG52C5RncI4LCqYc4h18zvZcDSA7MxPomhWVBM6mZLXs/VIZlP0ERqF796g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474932;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=wP2rvUy/UUznPN5eHxKrW9kQWZ48owFQHD1dBhsdXTU=;
	b=ow84DrmgsXIUqy1RbakgOwbyxqHfFke5Bllyckd8nBCiHEQGASVMXCRz0RPkFE1AFQK1
	 +6e441Sb7eQmIwlIQXLfqKeaPa36ydHKs7vrEoB+8Q/a/8MRXg7ZaI3/4rgS2gz/fn1cn
	 6H1JAuGb+VoMIojDS8jlrlhzEGRDLe58Ypbc1+w4xQsgyN8BneeK7e10tXoQ8qNuNETkm
	 WvLFJlpaTAqA9dWWu/FF8TMm0O2gBwMVBJqv44gEnkjJE0lyQG9p5CgJWP4uY9NkAsv/J
	 qgLl6xoUw5Z/+N3LijjOoHQ+NH2+livPB4JHYuQYyCP2zolFLR9n7/haks2ZHSkoE7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Es/4na00";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B46A606A31F;
	Mon, 28 Dec 2026 16:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B46A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Es/4na00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=wP
	2rvUy/UUznPN5eHxKrW9kQWZ48owFQHD1dBhsdXTU=; b=Es/4na00bcARpPw8bq
	md8DIX71cWrLBItw8z/HuVVjvNkyWVJI9jpoLn8lxab68VBdfz44GZvD2dmgqE7O
	kGWziTmCyMLUYsmr4k5ftWG4nsy/mhZoEuRBNPsukm1A7mHsGzyjZWpCzBD4MmMH
	blA+OhEgwLUddD9wU9ly/yeiY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD338Z6jDJraCwJRA--.49751S2;
	Tue, 29 Dec 2026 00:21:15 +0800 (CST)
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
Subject: [RFC PATCH v2 6/9] input: touchscreen: nt36523: allow up to 2s for NORMAL_RUN
Date: Tue, 29 Dec 2026 00:21:14 +0800
Message-ID: <20261228162114.6534-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wD338Z6jDJraCwJRA--.49751S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF48Gw4rZr1fZr43JFW3trb_yoWDAFb_Wr
	WYyFs5Wr1YyFWUtFyqkw1Svry0yF4qvwn7Cwn8Kr4FyryIg39rJasruanrJrykWFy7JFyU
	Cr17KFyS93yIyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1FoGPUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BuorGsyjHuCPQAA3i

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index f619d984d..7a0fa67b1 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -552,7 +552,11 @@ int32_t nvt_check_fw_reset_state(RST_COMPLETE_STATE check_reset_state)
 	uint8_t buf[8] = {0};
 	int32_t ret = 0;
 	int32_t retry = 0;
-	int32_t retry_max = (check_reset_state == RESET_STATE_INIT) ? 10 : 50;
+	/*
+	 * NORMAL_RUN waits for REK baseline; 500ms occasionally misses it and
+	 * triggers a reinit that then races with the next system suspend.
+	 */
+	s32 retry_max = (check_reset_state == RESET_STATE_INIT) ? 10 : 200;
 
 	//---set xdata index to EVENT BUF ADDR---
 	nvt_set_page(ts->mmap->EVENT_BUF_ADDR | EVENT_MAP_RESET_COMPLETE);
-- 
2.43.0

