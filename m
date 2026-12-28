Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474882;
	b=0O1BNPkSVlaVBWA+f0vMGvgr7UMetSmF/uyPNX2PQCRJ6y/yE5kM4D58k1QPTpD0m65B
	 qs/sZs1ot5cak+6Qi20Go3JCwI8cFnNEWdz6FI/+yqKpMtnWRKHMhYACvrrMAhb1INLqh
	 o77z5+9Ca9sqTJRLHSpFNR1XolsDoQAVtsCX3HukXhoBXckxTGkUYWytx9iVRrHG9ItKi
	 s5jYaLGmQyKswlsWFz1p3Lj9ITjKg9YZdlYySLU3WmZ2oxRxLfo46rWYJOVJJp1FQ2VwQ
	 DDB4deFKtQNxKf2S2J/cA4JPNQpKCI/n/RisD1CQcSlEwZSmGSGtPfFGJP2wNDEPygA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474882;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=L8MLyGIz4hZhUoPUoB3VpzV7D8mCv9adLSHRXy/poU4=;
	b=ySIkjmn50NJdPolztNyanlHkPWaR5Wlih6mMYh3cy8OtwPekbu5t2CH9oC3Z/d8rTdKu
	 uDdjISE7BbELXJU9QLbHXGDFUFqekZKg23P+KJLRl/aUFFS8ZfL047wj+Usip9XxROoBZ
	 aC6wIX6gEUacPs3TCP9BEgoMSc5N1TJ5aLPI1ssQTMxs59LJlIN+GkRwI14obIRs/+R+H
	 F3Z7726C18CwaMaWIexH1esY0oJcA2uKi3brHySFRa9iHuzGiTyk34BpgRmm4GVEwi4mS
	 n6n50SHlm5IQhYy9gUQQLmQDtnMboUhuhCGUpvjhxcrF6J6YTvn+xwYu/OZpQxHrKQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TCtIykp8;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C4A606A31F;
	Mon, 28 Dec 2026 16:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C4A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TCtIykp8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=L8
	MLyGIz4hZhUoPUoB3VpzV7D8mCv9adLSHRXy/poU4=; b=TCtIykp84H/evRAMAd
	prX0nuWMcXyJyiWyvaMSkmYfCtYLhmnvEzwPmSNHhSf/yfRoPokwcDnz+CsFnj4z
	RK86CgifP3TYLjkLzW7OpYJIVOuxhnA0Mbk/jcE953EGH/S7ZBwhxcSPzJ1DphVL
	5CA52uN+hdDCQwCkxWK251QLM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3X8hbjDJrFImZRw--.10532S2;
	Tue, 29 Dec 2026 00:20:44 +0800 (CST)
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
Subject: [RFC PATCH v2 5/9] input: touchscreen: nt36523: serialize post-resume pen SPI
Date: Tue, 29 Dec 2026 00:20:43 +0800
Message-ID: <20261228162043.6520-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wD3X8hbjDJrFImZRw--.10532S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKF4UXrWDWFyrCFWDAry8uFg_yoW3tFb_Wr
	W0gFn3Wr4jkF4UtF15Kwn3uryvkw4kZa48Z398KrW5J34UW39rX3W3Zan3ZrykZF4xCF1D
	Gr17KFyIk34xKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1F4iUUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xyhpWsyjFxOqwAA3f

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index 9525abb57..f619d984d 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -2058,9 +2058,10 @@ static int32_t nvt_ts_resume(struct device *dev)
 
 	bTouchIsAwake = 1;
 
-	mutex_unlock(&ts->lock);
-
+	/* keep SPI set_page+write under ts->lock; IRQ handler does set_page+read */
 	disable_pen_input_device(false);
+
+	mutex_unlock(&ts->lock);
 	if (likely(ts->ic_state == NVT_IC_RESUME_IN)) {
 		ts->ic_state = NVT_IC_RESUME_OUT;
 	} else {
-- 
2.43.0

