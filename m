Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617729;
	b=S2KEUCoMZWL7SXXvJnVA8nsAFdzOlwks9snOszB+qyGSLQJUdXV6/5uKrcF5cxTie2SG
	 6E3NC2nCPXHPvV5/dj/j05cxEiR1nA1tHr5ZF1thJ4seiXsauD9ErT9UEeOY2bxBVUkXE
	 KVgtdAYlrma2qbgwPXBc44Ca8HMI3E070jcZsA2TWXZ5SjPfpbZ8HcHRRj/hXdNxTi3FI
	 NhgvfJ+QUKUNoVA5C+/mLxZIv0iKo24Rk10TdKsRnm9jsAs08CcP61jZNyE/lfkYwdDqZ
	 fzOGHHCfPLA5S6/7RoaVpAK14dNE6eMSRPT2SGm/D4M1N611zeZSyU1rCd30a0BjmPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=w7OEPKzYVbBM9GN32Xl8X/XivzyVhH8GZ/7mKdA7Oek=;
	b=Yl5lTSeeMhH7ubqTUtWnDZIYHgOnKw8pgu7LCcdoNOMS46c1pG/FdtZThNmwi+SKg62/
	 fv0jD3a+4iDb2tHN+ceenmbV4SGFu/nx1dlhUcJ1BwoXjl3NZQDdcnXoqatmhax2rzkag
	 REGBQcx7buj0/thmt3MW/ybCY6TDm+LiMmkp9bZdvZamUS9VwM5xhMhz/gRTJE20mhMym
	 w6mdGpMqlXVb+IDW3ajq2Gjh3HlkdrgoxMTggYV0jRH068faAUPSWJfsklaYeoboDmP5/
	 6zfNfyNs8TpnGVRooHmIKYgOTsP3yctNOVoQNGhxxRSG203cnn9ORzJHzOSIe5Vn3wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B8bMTcDY;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E110606A682;
	Wed, 30 Dec 2026 08:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E110606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B8bMTcDY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=w7OEPKzYVbBM9GN32Xl8X/XivzyVhH8GZ/7mKdA7Oek=;
	b=B8bMTcDYNfVMmU9I+HGJEo3CJfrSUs6vN+NYLomvSbChqNBU/TO6vcQrH39koH
	zDiyyJn7xoYmc1V5s6EtUiEJ+oMN/8z1Ep3NBB1MMkhR+DjyDYxuAs6t/N8Qk/eE
	l0Kg+l9DF5OOVTlo9fabNqrRbXrqKF3QMDqKfZtth6k9A=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09VujRrbi41Tg--.61086S3;
	Wed, 30 Dec 2026 16:01:26 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 1/6] input: touchscreen: nt36523: always re-upload
 firmware on resume
Date: Wed, 30 Dec 2026 16:01:26 +0800
Message-ID: <179861768657.17124.13675921411852631779@163.com>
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
X-CM-TRANSID:_____wD3l09VujRrbi41Tg--.61086S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1xWF1ftFyrZFyxZw45GFg_yoW8Kr1xpF
	W3Jan7KrWUXw1rX347tw4kZF1Y9an5tFyUWF4DC348G3W5Aws5try2yrZ7AF98KrW7tr13
	tF47Ar43uFnYyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJiSdUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Berr2s0uldd7wAA3-

Always reload the touch firmware on resume instead of trusting an
already-running firmware image. The resume path needs a fresh firmware
state after the panel and touch power rails have been reinitialised.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 32 ++-------------------
 1 file changed, 3 insertions(+), 29 deletions(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touc=
hscreen/nt36523/nt36xxx.c
index 863b12bc7..9525abb57 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -582,18 +582,6 @@ int32_t nvt_check_fw_reset_state(RST_COMPLETE_STATE chec=
k_reset_state)
 	return ret;
 }
=20
-static bool nvt_fw_is_in_normal_run(void)
-{
-	uint8_t buf[6] =3D {0};
-
-	nvt_set_page(ts->mmap->EVENT_BUF_ADDR | EVENT_MAP_RESET_COMPLETE);
-	buf[0] =3D EVENT_MAP_RESET_COMPLETE;
-	if (CTP_SPI_READ(ts->client, buf, 6))
-		return false;
-
-	return buf[1] >=3D RESET_STATE_NORMAL_RUN && buf[1] <=3D RESET_STATE_MAX;
-}
-
 /*******************************************************
 Description:
 	Novatek touchscreen get novatek project id information
@@ -2043,23 +2031,9 @@ static int32_t nvt_ts_resume(struct device *dev)
 	if (ts->reset_gpiod)
 		gpiod_set_value_cansleep(ts->reset_gpiod, 1);
 #endif
-	/*
-	 * The TDDI keeps its firmware across s2idle (rail retained); after a
-	 * normal resume its reset state is already NORMAL_RUN.  Re-uploading
-	 * the firmware every resume is unnecessary and was the path that
-	 * occasionally got stuck in INIT/REK.  Only reload when the state is
-	 * not NORMAL_RUN (for example on first boot).
-	 */
-	if (nvt_fw_is_in_normal_run()) {
-		ret =3D 0;
-		NVT_LOG("firmware already in NORMAL_RUN; skipping firmware upload\n");
-	} else {
-		NVT_LOG("firmware not NORMAL_RUN; reloading firmware\n");
-		ret =3D nvt_update_firmware(ts->fw_name);
-		if (ret)
-			NVT_ERR("download firmware failed\n");
-		ret =3D nvt_check_fw_reset_state(RESET_STATE_NORMAL_RUN);
-	}
+	ret =3D nvt_update_firmware(ts->fw_name);
+	if (ret)
+		NVT_ERR("download firmware failed\n");
=20
 	ret =3D nvt_check_fw_reset_state(RESET_STATE_NORMAL_RUN);
 	if (ret) {
--=20
2.43.0

