Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462637;
	b=VKpx4O76bBW9S/P3HnizAJve/6iYmsU+G2ExxbUbV6in83IhRTJAs6vUg0OoTC+d2FV4
	 x0FpYs8AmjhRi7lZALiVNbAipgLqriI+5PG14rf+sWPNXpRhX2xageK4QZW3szTlx+39X
	 XKFYHtb5az8D09GCxKbGT4Gf0ywZmZ9oEfS6F8uRnHlUOYw6vbvDYMP1kGS2tlsuG+DCq
	 2VvoTY/aR025WgbSOGxSsBOOhfkfVG3vU/WoxeXiCi+Js++OZXeZ51UiWAaZGXfTePAky
	 ERPA3Qg8Vkku+pZ2/P4+0Lk7GqGGvHnGPY4KThfdAAfPZqS3TjnjEtYXWucj+/8gPhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462637;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KiGjNRjRFIqirI0ZP4e9qDcym4qKq8OtsA3FL2H1d6w=;
	b=XZNJE/IlH2a0AnsaDbzlK+kNJbNQ7GuPL0ub8jmYPO4rRxFUDZhEDXeDzhos2fvjGvOV
	 0qOsURw6qyhUla3F32LwMn31W2pHuZlWrI+gu1cAZmmrPa1mi8fsIgSKwu1yCXP53t1Z6
	 Ny4OMQyQc6Xk6YAgJ5M+l2i6m127DLzz+E9UDfVKMyQY/Gd/QDw7o41n3iw4V5kUb0Wy4
	 QDzNVff1YI9+YbRS4w3hNBS2ET20xx0ssy3yeb73saV9SuR3BK1L7eJNhufMfwePyKWAF
	 drLNp6GgwnADBXb20O8anf6lzAGr95hB5tbtDmzzPXSbbrHvZLdkzhh7+dk0meejM3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Hs+5gLE3;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C03606A683;
	Mon, 28 Dec 2026 12:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C03606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Hs+5gLE3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ki
	GjNRjRFIqirI0ZP4e9qDcym4qKq8OtsA3FL2H1d6w=; b=Hs+5gLE3DlsvuJezYZ
	BNR6ZDIKgiePJJs/NfaEjEkJL9nXGUjMoFVVxgYFwGYZ4IaP1SkMKY2y8ILwPTqy
	X55ZJ9mGzJVgxgDptzWxt1raNO6IJT0u8DE+HqO5N1VzoKnP55/2w5RmDN8T51z+
	gPFz8KV/75uwDCyIMEq/RSI/4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3WX5mXDJrl6X0OQ--.64218S2;
	Mon, 28 Dec 2026 20:56:07 +0800 (CST)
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
Subject: [RFC PATCH 5/9] input: touchscreen: nt36523: serialize post-resume pen SPI with touch IRQ under ts->lock
Date: Mon, 28 Dec 2026 20:56:03 +0800
Message-ID: <20261228125603.4089-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PygvCgA3WX5mXDJrl6X0OQ--.64218S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw4xtF43AryxtF1rur45Jrb_yoW3Wwb_Gr
	W0gFn3Ww4jkan8tF13Kwn3uryvkaykZa48Z395KrW5J34UW39rX3W3Zan3ArykuF48C3WD
	GrnrKFyIk3s7KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1pnQUUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6weXm2syXGfYxwAA3d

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

