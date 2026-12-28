Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462775;
	b=aC9nc6uiYpE1+0TjXLt7lyWWv2NeyPMDBEwTolwmG/nS21igjWPavZR5rUklkvOZy+gO
	 eTej5ukxGlGzstfWS6lWHKRabMk+BW55Wndllkxg7AuEEvmbfDMUiYx7lPeZ3Z8knoP0N
	 N1wbpPOFrDuI/bkCQU+k/N0WM6Y2gONVp0x2+XigBVTNKiOAeZG/HEEdN/8uyqVojhT92
	 YGOS2HWB4H5Wu1BdW13nj9LG1fOAGZmRpAl4Fu05qxfR+YrfI+AVBNrx75XcLVA9RvoF/
	 5hkBXA6CjMnG4tQ1PapZoMmWXPdu8mg4CBrge9M9sT1M4xW/sSE9nqJbFCdR9XPD0LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462775;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Y+JLojPTjvrVZjZdQKtP9MWLeaRaFPtY5B3XCmlIIcY=;
	b=b2eOPr84r2wocgiE0aE3drlTdlDiSEnl4FHKvzC1PKBSUYwbPzufIisdeVntW27tpy5Q
	 IvvrzL3wvZs0H+cFp1QJZ+WKYJSVlpRmG2yomik6IRhEmCpkhmKGSNElejwK7YtfmMmcs
	 gU/1M6tGXs6oCfRvI1ucnZcOtjeI1taa+lrAZArrJtbfxOjCHD+vWOpWUXyCQ0IDjmx/L
	 2B1TiTZQDOFrm3rO1Y0e6kgtPxPA6FH12RybzfqsycckNrSy1ty4sr7qhBWnRCrfSAdpv
	 g7gsgOF5bwTw8UzMgWo6uYd/ohcBlt4RgEiDpHGNsmUuPtd4/62ikWSWFd3hvv3NhVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="nJ/BEllP";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D7E606A684;
	Mon, 28 Dec 2026 12:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D7E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nJ/BEllP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Y+
	JLojPTjvrVZjZdQKtP9MWLeaRaFPtY5B3XCmlIIcY=; b=nJ/BEllPOmvBXj8n+A
	pWOcZsVKIizibjLPG2iJxldynv0X97LgiRGIoJ+eeX5u+zGEJQHwLBA/e3uYkJls
	LNu1XsZ3LNwqIh/9vmTuuAxbVf4CijnOFoeRCUU+wySGjklIx33nL2e/7i+V/cQM
	i10BQLSfNM5gaMn1ybhVF7Rxk=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA3IJPjXDJrPeb0OQ--.1030S2;
	Mon, 28 Dec 2026 20:58:12 +0800 (CST)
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
Subject: [RFC PATCH 9/9] input: nt36523: restore vendor 0xFE WDT reset sequence before firmware reload
Date: Mon, 28 Dec 2026 20:58:08 +0800
Message-ID: <20261228125808.4145-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PygvCgA3IJPjXDJrPeb0OQ--.1030S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Wr17Zw1fKryfJrW7Ww1xKrg_yoW3CFX_GF
	yF9Fn3Xr1YkFWDtr90kr13Zr9ayF4UX3s7ua4Yqr4rJ34xW39rJas8Zan3A34kAFyxGr1D
	Gr13KFn5u34IvjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8RRRtUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AS3u2syXOQXuAAA3q

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index 765d21183..90ca9c7dd 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -1059,6 +1059,11 @@ static irqreturn_t nvt_ts_work_func(int irq, void *data)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
+		if (point_data[1] == 0xFE) {
+			NVT_ERR("WDT 0xFE: SW reset before firmware reload");
+			nvt_write_addr(SWRST_N8_ADDR, 0xAA);
+			msleep(15);
+		}
 		NVT_ERR("WDT all-0xFD/0xFE frame; reloading firmware");
 		nvt_update_firmware(ts->fw_name);
 		goto XFER_ERROR;
-- 
2.43.0

