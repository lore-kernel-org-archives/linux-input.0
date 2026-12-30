Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617767;
	b=zx83p3GAovsKlAXTIYFMBSxFFiZ/Tnvrywminrk7zMSB4DEKVsQB6kRA9UuhF4SL8CCW
	 AFioWXVJCnumw0rQHmhd0IbBUR1lTnwsknYYXAYBK4QI+oYMpemItuY/6Fai2q0P0Ftf5
	 trqJOB0+/aMH+eVEkdA5NF1DSj9Z0QCq/JnhBCyj+SqXUYP16QiH5OZIBX+Nsy9ROWlSU
	 fpsrX08nyNXulB4Xr33WBwQ5YMAi3kVjMXVX0MnN9+bnF1a7MyDgPSMcv2LXlTCpLSHT5
	 h1qqyNak5n0a8c32Zig2n+quKKlHqyfU3rTCH1Yo2gRmDY0BAOWlXJavDcj9MoCj3Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617767;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7ppd62Lz5MzE6wpECUOzG168BmuYEYQkcojVS3Kzw9s=;
	b=ILAAutBvKAfcrmAGlqOg2fcQoIbPeQJtDqn7VO+tlBRgrCySXvQA6gOGG3x7gv94q80d
	 DpwEYwy0Na8tcJgHUc72YpONV5O9+ATpAeoAjpOTC7Gy5k797dLV/J4m3Red5z4RM8wf0
	 soTKvnQMObnzJBlEvfLvV0j/brEPGIXpJnOyyZVQm1eHUl7IycjtM7nFeg+EgHD3DTTGI
	 B2YoVVJjwfXNpanhQQA5Et/9vU97CK7FGpSOouiNs3kb/+RnNvutsHVYqqodaTAw0ny75
	 sA9rOOu5p0j29qaqSndNYyUEBq8Ww+kjrDhWWvEvd7UwHB7pSV3NTvB2rPBI7VqMwUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f0ipAJDl;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3FD606A335;
	Wed, 30 Dec 2026 08:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3FD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=f0ipAJDl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=7ppd62Lz5MzE6wpECUOzG168BmuYEYQkcojVS3Kzw9s=;
	b=f0ipAJDlMtDwhSG39Mi8hFMBY+fMqc+H6A+nmhMoV+eMtjd7HlvFR3rGuGUlB8
	NE+ur6Z5v+DusUabeHlaZ1Rww3D6vSctzypdAS/ioxfw6fIEzOAuzRWbWodZnNYf
	jPkl8ujS+RuIkyqUM0ek+fp9IBGRZh1uBDiniPLHi0lpQ=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09VujRrbi41Tg--.61086S8;
	Wed, 30 Dec 2026 16:01:39 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 6/6] input: nt36523: restore vendor 0xFE WDT reset
 sequence before firmware reload
Date: Wed, 30 Dec 2026 16:01:39 +0800
Message-ID: <179861769917.17124.10681380433957134435@163.com>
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
X-CM-TRANSID:_____wD3l09VujRrbi41Tg--.61086S8
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrWkGFWkKFyfuF1xCF1rZwb_yoWDuFX_Cr
	y8uF4kXr1YkFWDtFyDCrn3ZrySyr45Z34kWw1Yqr45J347X3yDJas8Zan3Z34kAr97GryD
	Gr13KF1v9wnaqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnq9aPUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AOusms0umNg9gAA3j

When the WDT recovery sees a 0xFE frame, issue the vendor software reset
before reloading firmware. This matches the vendor sequence and gives
the firmware loader a clean controller state.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touc=
hscreen/nt36523/nt36xxx.c
index 765d21183..90ca9c7dd 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -1059,6 +1059,11 @@ static irqreturn_t nvt_ts_work_func(int irq, void *dat=
a)
 			NVT_ERR("Dump FW history:\n");
 			nvt_dump_fw_history();
 		}
+		if (point_data[1] =3D=3D 0xFE) {
+			NVT_ERR("WDT 0xFE: SW reset before firmware reload");
+			nvt_write_addr(SWRST_N8_ADDR, 0xAA);
+			usleep_range(15000, 20000);
+		}
 		NVT_ERR("WDT all-0xFD/0xFE frame; reloading firmware");
 		nvt_update_firmware(ts->fw_name);
 		goto XFER_ERROR;
--=20
2.43.0

