Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617731;
	b=d/iHrU2uSMQos/w0B0koOOTRseLohUm5CKcpkAibKbxjmKF3bpef74dKV2zmaUAwEw2R
	 LWLY7aRImbfhB/pyP1kZapSn+SfWI4IzbS/x6FXQFeRAx83xw80hgs3PuYSriMw2iHJph
	 8XsOjpxvSLSB1ifHRpByr+OPQNwNFlc52gx4LzeDtT2zNEAyAEZtuAKpTKRUsWizNepjO
	 gMdjHBWSFPR8h6PTfIkqD1uDBgNAIDQTONLXlfGohd74GcQlRb7gJsnafGVnvsb0iVreX
	 P+DoVdZ1QIbk+zAkXLMs3LL7U2Lsk3Kb0+OcGioYDEQ1jbPwR3hl+YjSC+cD+9jqD8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g+pi4L+c00dQkZNwk8BAg5/LUKuDbMSp6D/Gi6UtGJA=;
	b=pI6uyhXm9/uaff90oMVaR9KESQsjV//MMF3eR0Lmh2OGHNi+cFbHoiXjmTwsZjF9io9+
	 X4ZRzea/VRT67Or4pSi0b3tFYcbaMrhX+RgoAdD/srpKbkm1HaR7PG7SXTuLHgCqbqqiK
	 hmqYOZrCV9wOK8idGh+3bDaDjGBLkZlRp0p33ZCiVLDGLgOM68MhzT6LglTTXN91L0msg
	 qslsmRRsVqsNuesCjz4xFtCJIusmVKavAF68kGWe8QSXM+PMXf62F8bmgNWCUPy6koBjs
	 zew+Gtd++QcZ3ofWy1orCG9XF0f9paKoR8pM+bVS4jBqgLx8lsOWXRB9gvxtdmNGvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p4CF9TGy;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D76606A690;
	Wed, 30 Dec 2026 08:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D76606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p4CF9TGy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=g+pi4L+c00dQkZNwk8BAg5/LUKuDbMSp6D/Gi6UtGJA=;
	b=p4CF9TGydt1AXFpg7x1AUDVFMDVa5qMfbLIszipkRM9KW3vWe5ReXgfkbMliAG
	GDWThYONDBm7nfBkiAUy2BBC/mQINIH+gcFTnX+r8lzd/gIdwaOWiOY7Q8RJOkvg
	Kpl+D7SxIHbZ1gEAr1hdxC20aVBJOOs4ovdoeLa7zbvrg=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09VujRrbi41Tg--.61086S4;
	Wed, 30 Dec 2026 16:01:29 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 2/6] input: touchscreen: nt36523: serialize post-resume
 pen SPI with touch IRQ
Date: Wed, 30 Dec 2026 16:01:29 +0800
Message-ID: <179861768909.17124.10071847725152314556@163.com>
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
X-CM-TRANSID:_____wD3l09VujRrbi41Tg--.61086S4
X-Coremail-Antispam: 1Uf129KBjvdXoWrtry8Xw1UAw48XFykKFyfWFg_yoWDAFg_Wr
	W0gFn3Wr1jkF1UtFnxKwn3uryvkaykZ348ZasYgFW5J34UW39rX3WDZan3AryDWF47CF1k
	GrnrKFyIk3srKjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU0iqXPUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BmssGs0ullejgAA3F

The post-resume pen SPI transaction runs outside ts->lock while the
touch IRQ handler may concurrently access the same SPI bus. Hold
ts->lock around the pen setup so both paths are serialized.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touc=
hscreen/nt36523/nt36xxx.c
index 9525abb57..f619d984d 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -2058,9 +2058,10 @@ static int32_t nvt_ts_resume(struct device *dev)
=20
 	bTouchIsAwake =3D 1;
=20
-	mutex_unlock(&ts->lock);
-
+	/* keep SPI set_page+write under ts->lock; IRQ handler does set_page+read */
 	disable_pen_input_device(false);
+
+	mutex_unlock(&ts->lock);
 	if (likely(ts->ic_state =3D=3D NVT_IC_RESUME_IN)) {
 		ts->ic_state =3D NVT_IC_RESUME_OUT;
 	} else {
--=20
2.43.0

