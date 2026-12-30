Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617736;
	b=bv8R32cib4j6hFOI0iE664BNZDD0zeR0lYvQN7ekLLLWgNiZn9ujG7hSNd3H6v7XC5AC
	 /ZMVKhGaCDICP9axrPHyHhalP5bFjfMzwzmCwu/A6XjmnZs7DO1cYamcIK6pW8fD4wM0V
	 h5UnZtVpWqnPlGYHzFfTAGYRJEoRjd0iHhyyfqGn6bWhwuMg6FQ9YqyzLUaLJhyZjbwSt
	 R8AIaRV+itCr7YGP/dPTaciwU4FpAphGJyqrJShshRos6NJGjfcfDSjzQW4Pwbgxwjb6Q
	 gcx7J/lbj3bw5aj3yF9TmGKHJV3dfepC1uOuRsuZ1caMle/kG3zqzyOtYXGoYIJxXqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617736;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=/RunfYES4NcWUT4dTcDo1vMehthaKzPjOSFvnVNpgL0=;
	b=uROfk8PYEQms2fm7zR+NjL71i/C6xbH8dGu83rHuJtjvBZ4kO+UQgUYFJjgFzvcKf44A
	 zfqXYlZlkw5PN6l54r1PobU0jdnhw8Htap//kk3qVpgYUY0sQ7rdAls7waK1KiVpe9mXV
	 2q5equMPwC83epLqdNEcZFaz+bDRzN4P+/AgPfahtV92j8aXdAgsn1Wy3wB97Rlne8PFw
	 RBBol9V04ZiSrodmryPBBlVuQnTsL9MX2YC2+3sIS2wCYZjM0VTBh8Fo9RC/u4cMDrGT1
	 ftsl8OUv7iuTI7EXyOhO9RmEOGsdlLMb/j06GnHYt+krt7V+Dvb2sRXGitzIxd0E/1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YHfIYyqL;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5E0606A68E;
	Wed, 30 Dec 2026 08:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5E0606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YHfIYyqL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=/RunfYES4NcWUT4dTcDo1vMehthaKzPjOSFvnVNpgL0=;
	b=YHfIYyqLgt76xzDBew/uXZpcbaW7bSsX+PO3b88oHkVC9PaeMhNKf/NRLUxyv/
	sF6EwVSoqwLZ48UmYoRTYzQMNSS8PuU/0VFs/Ool+4B74nd3xthGdIE4DZj0ngr1
	AWdfcJ4QTbNgz5xQUC7OJXFJOfyhoRWZqIIDy8SNzvVgY=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09VujRrbi41Tg--.61086S7;
	Wed, 30 Dec 2026 16:01:37 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 5/6] input: nt36523: restore vendor firmware reload on
 WDT recovery
Date: Wed, 30 Dec 2026 16:01:36 +0800
Message-ID: <179861769665.17124.3688422392066023405@163.com>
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
X-CM-TRANSID:_____wD3l09VujRrbi41Tg--.61086S7
X-Coremail-Antispam: 1Uf129KBjvdXoWruw1DJw45JrW3Jw4fWr1UAwb_yoWDuFc_Cr
	yUG3Z7Xw1jkFZFyas8Kr1fZr9FyF1Du3s7Cwn0qr43try0q3yDJ3W5A3W5ZrykuF97Gr4D
	Gr42gF1vy3s2qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnq9aPUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wGusms0umFjxwAA3W

Restore the vendor firmware reload in the WDT recovery path. The
previous cleanup left only a message and deferred recovery to the next
resume, which leaves the touch controller unusable in the current
session.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touc=
hscreen/nt36523/nt36xxx.c
index 440434bba..765d21183 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -1059,7 +1059,8 @@ static irqreturn_t nvt_ts_work_func(int irq, void *data)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
-		NVT_ERR("WDT all-0xFD/0xFE frame; leaving touch recovery to the next resum=
e");
+		NVT_ERR("WDT all-0xFD/0xFE frame; reloading firmware");
+		nvt_update_firmware(ts->fw_name);
 		goto XFER_ERROR;
 	}
 #endif /* #if NVT_TOUCH_WDT_RECOVERY */
--=20
2.43.0

