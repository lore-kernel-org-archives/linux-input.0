Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617745;
	b=AU6QYlL+I2H3/Alg1/00Zeuiap8//9tmIUky36dOmfAJ0ysSMUs5WvQZ+bRVObjtk1cm
	 BEku+NP1dgDFhNYd65jiTEgwJD/lK4M4Qv6n4MrW3naIDG3cAIbJ+POsTP8o/l85FT9Yv
	 L8hScKf7DKQ/2vtD+q5czISDymEKmP+g//9jTkaDMuLWTKzZA7Hc4CMvL2X8+CVJlHJCj
	 TK8eEObpVEkTpepZKqivhWh3JuPfsCqbW5tiSe3z5veuDEPGKBWKKtwwIVkNxOAgfswaL
	 IoMzPELggtxffUC2YO4I2tvLNaHOgR2WIJIM827Iy9qCxUwlsBYDH6f+3pZ/ev5taMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617745;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=m18oCXsErvcygvmfJaEjvS+o5lYRCJ6uxGNGiSNorYI=;
	b=HOZ01B1rSZ7oAlYVU5gkv7dqQ3YDOsOArywhKCzApotpn2dh9mGR+dd2vsbks0fYWsB3
	 gPH6uF4viptpyCNAY81rnksFWqUX0yC/V4nOiLem6Nzatm5xehyEQ+n5iZ6I3ZYV6kQHu
	 JdhQiqz9Z/6HTDUN9Cvv4D6m79D6RfVb/TzyW3wpHlMLYC20lCYdcmMGfz/nHPcA31IZJ
	 hF7eKtFZqa5QpFSPEgwjlo4Ue15yLEoRIRlt/tZTPJ5KJzMtnzzi80YLWUf6yGEvJzqzX
	 MByt+xRhE5gHtS/4mS2425bP/c00xUURXiFBl375If2GjzIsbgWby75Tfv1ZDRDqPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OYpGm82L;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6E4C606A682;
	Wed, 30 Dec 2026 08:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6E4C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OYpGm82L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=m18oCXsErvcygvmfJaEjvS+o5lYRCJ6uxGNGiSNorYI=;
	b=OYpGm82L47E90WHmRlVH3nyU9YxGrql6dTtM/FTXDSM7OGJM4j5LjyrVHnZV8m
	kOsLvfJvE6UH3f+NK3k2GNjRQB9wTg98HmW3/6KVmm93Tw9wnRKnoiX+bunyDe71
	H1PABGeCUyLqzYvixqyuNVfLQzceDL7Vdgi67ohTPtkRQ=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09VujRrbi41Tg--.61086S5;
	Wed, 30 Dec 2026 16:01:32 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org, j@metarealtyinc.ca,
 sakari.ailus@linux.intel.com, i@seaslug.moe, gregkh@linuxfoundation.org,
 linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 3/6] input: touchscreen: nt36523: allow up to 2s for
 NORMAL_RUN after resume
Date: Wed, 30 Dec 2026 16:01:31 +0800
Message-ID: <179861769161.17124.30917425257822254@163.com>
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
X-CM-TRANSID:_____wD3l09VujRrbi41Tg--.61086S5
X-Coremail-Antispam: 1Uf129KBjvJXoW7JryDZFyxuF48tr1UXr45Awb_yoW8Jr18pF
	WrJ3WIgrW5X3WfJw13ta1Dua45C3WxtasrKFyqqw18W3W5ArZYkrnxtFZ2yr1qkrW3JrW3
	AF4UAw4a93WkC3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jJvtXUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BytsWs0ulxfOwAA3x

The NORMAL_RUN check waits only 500 ms, which is occasionally shorter
than the REK baseline handshake after resume and triggers a needless
reinit. Allow up to 2 s for NORMAL_RUN on resume.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/input/touchscreen/nt36523/nt36xxx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/input/touchscreen/nt36523/nt36xxx.c b/drivers/input/touc=
hscreen/nt36523/nt36xxx.c
index f619d984d..7a0fa67b1 100644
--- a/drivers/input/touchscreen/nt36523/nt36xxx.c
+++ b/drivers/input/touchscreen/nt36523/nt36xxx.c
@@ -552,7 +552,11 @@ int32_t nvt_check_fw_reset_state(RST_COMPLETE_STATE chec=
k_reset_state)
 	uint8_t buf[8] =3D {0};
 	int32_t ret =3D 0;
 	int32_t retry =3D 0;
-	int32_t retry_max =3D (check_reset_state =3D=3D RESET_STATE_INIT) ? 10 : 50;
+	/*
+	 * NORMAL_RUN waits for REK baseline; 500ms occasionally misses it and
+	 * triggers a reinit that then races with the next system suspend.
+	 */
+	s32 retry_max =3D (check_reset_state =3D=3D RESET_STATE_INIT) ? 10 : 200;
=20
 	//---set xdata index to EVENT BUF ADDR---
 	nvt_set_page(ts->mmap->EVENT_BUF_ADDR | EVENT_MAP_RESET_COMPLETE);
--=20
2.43.0

