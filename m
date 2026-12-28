Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462706;
	b=J3SeAyys/oIQ/tpq842KWxR8enLbMMx80IHXxAgyfb/5kP3EVMB4v3TVzWQH/Emh1Jhq
	 lAoFxsOHBke5UCSMP7FZWgUdiKRoTwHLF76YRyp29q6ZvdTkclfAJCf2J8TUJ4PhvQ2Va
	 FB4EFQfCGZvHKJfD3qNWU1yY9aXYFBvIhEM/GQ0GHbUH07jtaKipFP0EDjRUw3VQB4UBf
	 P+Wus7Us4UeYAyWMjuc+iqA69/q6Fvpn0bHKcPvGfTlFPvSW4mrIzVvFa0hVh4vmY5mCo
	 V0Tvm76iApU5apPZvIhNzxzbetgxKTRu8516i6ga7LKUxPbgdl8DtkJCFi3kagXdRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462706;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3cNCwFEtV21i8bYij6SO1V3lh1YV/GvCQzYad7q90IE=;
	b=O13VyHapyQJzdr1u9gMTzbbHYwtkdiVrDy2vZ3KyHfnqX4+uqCmFN3znZ+AsJ24hGVcO
	 dF5E8BXQN4afFFL8nwg9NgRYEqYICgkCIw/3VZb11zC+gJ9ZBuGlwgWfgpd7xBcIVRk95
	 Bwn/8NGraU3TdV6OxhSK1b+5n57fXIswkvQYlanHJC2YR+qcnjnkRENTaPWQZnGTtS4m6
	 bMMBHYcQ4sbRgA8whL/anoOil7MKCb/ctjPIJNjp23PRZJYYC1cLpku5QN0hcL8+SChuz
	 WWGbFvB0CHe19IM4fUjEB6PI9qJvfUjXlLs2xejBL88tQfSw3+kGEdINknT0JWBmqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XspI7Gee;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B6D606A698;
	Mon, 28 Dec 2026 12:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B6D606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XspI7Gee
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=3c
	NCwFEtV21i8bYij6SO1V3lh1YV/GvCQzYad7q90IE=; b=XspI7GeePT8HnRrd/G
	YF0FMFmdc1EFu5B3gpVEq3UHXklPRqKyqq85ALr6ZKPd3K7vobodfIQHE9lrpVzL
	oRS59reWQdeuCCZdZ5MgnxI2spZFwpzFa8of8iKDKFuUY2jRn19VTXuCqPiCX69g
	s3tAWr/bJOk56imF8KgfqXNR0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgDn10PEXDJrD8F+Og--.10604S2;
	Mon, 28 Dec 2026 20:57:41 +0800 (CST)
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
Subject: [RFC PATCH 8/9] input: nt36523: restore vendor firmware reload on WDT recovery
Date: Mon, 28 Dec 2026 20:57:36 +0800
Message-ID: <20261228125736.4131-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PigvCgDn10PEXDJrD8F+Og--.10604S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFyxJr4DAFyxZr1kGFWxJFb_yoW3Crg_Cr
	yjgan7Xr1YkFZFyr98Kr1fZr92yF4Du3s7Cw1Yqr45Jry8W3yDJa45Zan3ArykCF1xGr4D
	Gr12gF1kA392qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8RRRtUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AWvs2syXMUTjQAA3r

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touchscreen/nt36523/nt36xxx.c
index 440434bba..765d21183 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -1059,7 +1059,8 @@ static irqreturn_t nvt_ts_work_func(int irq, void *data)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
-		NVT_ERR("WDT all-0xFD/0xFE frame; leaving touch recovery to the next resume");
+		NVT_ERR("WDT all-0xFD/0xFE frame; reloading firmware");
+		nvt_update_firmware(ts->fw_name);
 		goto XFER_ERROR;
 	}
 #endif /* #if NVT_TOUCH_WDT_RECOVERY */
-- 
2.43.0

