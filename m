Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098360;
	b=txJiHKAhHKdFadoPcWnpzW/LHQDV1gmwSXS7lmiz9ZmF4YTav3pVEIVbBb6FgTC5zHdR
	 NhkFCAktN2tr3Ff/iyvpnQTwuDCFZFropgSflXv5veugKL7NjdKOW4BEC1QBj/k8D19zh
	 8FV6DI96Ri89nv1fAQF5iThPnPJw8EXFamSVx5n6HrFn0RrJOq6iKWlFJ/y8b5HqGRUpW
	 4J4iYaAv0WGukdSXXzpzc4pK76JAetc228QF0fRll5OCIPcBC52UoFBwdot+uIGRFYoce
	 PXCVEDM0zpNgxXYWWJIst9mUhFr8al9sBgfPQyqSsGybMTOCj5SfmQXSE2rQ9LSG7bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098360;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=3Fr2rxWjOCa0Yh23xlGIlcBmuOfRvXHkmSbeoOk2tb4=;
	b=LqoBC1mDU1g3t5mVLgTwQHKjzUV1Td6wQVgRwgWeisLFNuHNz7PkyUoi7pemuqX6raKc
	 tmT4T4HYDRwG3csdoyqTIebxK9eV/0OBIfCZJYe8lJheIGI3M0PZg22wknOQVqe2tUIXb
	 tpA9kkLvUEzOVYCJI/YbcDCpQKrT3ZXmAmDf7HTqL8/AP+Y9ig5PIkxjgUWs5aieXchK6
	 N+9Pp1jau1COopQUarUu4LW1XE3vtqTJWoJXHUO7yGJQXJKZGt/VLWL9cgzG7dUOCUsxJ
	 bqTsSbKWAGG2rPJR+KU7PNUHy9ervTi1COB/cxTabMb4xaPLwLXe6RK00M4prQBUY7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=hmRSIXjk;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NlOmejru;
	arc=none smtp.remote-ip=23.251.234.50
Received: from e234-50.smtp-out.ap-northeast-1.amazonses.com (e234-50.smtp-out.ap-northeast-1.amazonses.com [23.251.234.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A0C606A320;
	Tue,  1 Dec 2026 04:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A0C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=hmRSIXjk;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NlOmejru
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098358;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=8WslzwoSXcmR1uTYnCnvqmitqwcu/xugja3M1t8/Mw4=;
	b=hmRSIXjkWkWGZ0gvCXmPcCvgPwgPqxg2rP/wPJXZqEbv7j6YTAC0l/WytIGC4pig
	0EnskCDgnK8KN1+DWLwrh4GpQq2VIs31LaGFJYdMjgIBvHF562mzufdcy9py4TdNDPu
	mO3PnPIZHazDb6eGO8SSisYiW4JA9kQHtE0jXKxc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098358;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=8WslzwoSXcmR1uTYnCnvqmitqwcu/xugja3M1t8/Mw4=;
	b=NlOmejrudnBi0HkEJ6uySZGBJR1F7ImuJbecYoKkydrPmNso6CdEFy1yl0M6kIbe
	LEPEcMmLtm1i5u4+GSbqJxQ8bXhQoFfbUGy36K3V5wpSEbKpiDtiVuqclJBoEskuv1T
	LCIBKa6hS/g2VSFya9D66iJjh68HbPZi7DhjOML0=
In-Reply-To:
 <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
References:
 <010601a22fcab279-8d1e3d0c-e1a6-41ab-8841-3108078d406a-000000@ap-northeast-1.amazonses.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Jingyuan Liang <jingyliang@chromium.org>
Cc: jikos@kernel.org, bentiss@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	daleyo@gmail.com, broonie@kernel.org, u.kleine-koenig@baylibre.com, 
	linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Subject: [RFC PATCH v4 1/5] HID: spi-hid: isolate DMA transfers from
 protocol buffers
Message-ID: <010601a22fcdfd0b-f430ecea-23d6-4a94-a299-80778f7e80ff-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 04:12:38 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.01-23.251.234.50

SPI controllers may DMA-map the transfer buffers. Pointers into the
protocol buffers do not guarantee DMA alignment or isolation from
adjacent data during cache maintenance.

Allocate a separate transfer =
buffer with explicitly aligned TX and RX
regions, and copy protocol data =
into and out of it under io_lock. Keep
the original allocation pointer for =
managed ownership and publish the
new capacity only after allocation =
succeeds.

Reserve the full five-byte read approval before RX, rounded up =
to the
DMA alignment, including when that alignment is smaller than five.

Link: https://lore.kernel.org/all/sashiko-outbox-199924@kernel.org/
Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 drivers/hid/spi-hid/spi-h=
id-core.c | 34 ++++++++++++++++++++++++------
 drivers/hid/spi-hid/spi-hid-=
core.h |  3 +++
 2 files changed, 31 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/spi-hid/spi-hid-core.c b/drivers/hid/spi-hid/spi-h=
id-core.c
index f2b21066003cbe2fc78a2afafdef31ee98e36155..=
0754ce81c585f62da934a51206fe8e7814ec4b39 100644
--- =
a/drivers/hid/spi-hid/spi-hid-core.c
+++ b/drivers/hid/spi-hid/spi-hid-core=
.c
@@ -67,6 +67,7 @@
 /* Protocol message size constants */
 #define SPI_HID_READ_APPROVAL_LEN		5
 #define SPI_HID_OUTPUT_HEADER_LEN		8
+#define SPI_HID_RX_OFFSET	ALIGN(SPI_HID_READ_APPROVAL_LEN, =
ARCH_DMA_MINALIGN)
=20
 /* flags */
 /*
@@ -193,14 +194,19 @@ static void =
spi_hid_populate_output_header(u8 *buf,
 static int =
spi_hid_input_sync(struct spi_hid *shid, void *buf, u16 length,
 			      bool is_header)
 {
+	u8 *rx =3D shid->xfer_buf + =
SPI_HID_RX_OFFSET;
 	int error;
=20
-	shid->input_transfer[0].tx_buf =3D =
is_header ?
-					 shid->read_approval_header :
-					 =
shid->read_approval_body;
+	if (length > shid->xfer_size - =
SPI_HID_RX_OFFSET)
+		return -EMSGSIZE;
+
+	memcpy(shid->xfer_buf, =
is_header ? shid->read_approval_header :
+					 shid->read_approval_body,
+	       SPI_HID_READ_APPROVAL_LEN);
+	shid->input_transfer[0].tx_buf =3D =
shid->xfer_buf;
 	shid->input_transfer[0].len =3D SPI_HID_READ_APPROVAL_LEN=
;
=20
-	shid->input_transfer[1].rx_buf =3D buf;
+	shid->input_transfer[1].=
rx_buf =3D rx;
 	shid->input_transfer[1].len =3D length;
=20
 	spi_message_init_with_transfers(&shid->input_message,
@@ -217,12 +223,17 @@ static int spi_hid_input_sync(struct spi_hid *shid, =
void *buf, u16 length,
 		return error;
 	}
=20
+	memcpy(buf, rx, length);
 	return 0;
 }
=20
 static int spi_hid_output(struct spi_hid *shid, const =
void *buf, u16 length)
 {
-	return spi_write(shid->spi, buf, length);
+	if (length > shid->xfer_size)
+		return -EMSGSIZE;
+
+	memcpy(shid->xfer_buf, buf, length);
+	return spi_write(shid->spi, =
shid->xfer_buf, length);
 }
=20
 static const char *spi_hid_power_mode_stri=
ng(enum hidspi_power_state power_state)
@@ -1203,6 +1214,7 @@ static int =
spi_hid_alloc_buffers(struct spi_hid *shid, size_t report_size)
 	int inbufsize =3D round_up(sizeof(shid->input->header) +
 				 sizeof(shid->input->body) + report_size, 4);
 	int outbufsize =3D =
round_up(sizeof(shid->output->header) + report_size, 4);
+	size_t xfer_size;
 	void *tmp;
=20
 	tmp =3D devm_krealloc(dev, =
shid->output, outbufsize, GFP_KERNEL | __GFP_ZERO);
@@ -1220,8 +1232,18 @@ static int spi_hid_alloc_buffers(struct spi_hid =
*shid, size_t report_size)
 		return -ENOMEM;
 	shid->response =3D tmp;
=20
-	if (!shid->output || !shid->input || !shid->response)
+	/* io_lock serializes the separate, DMA-aligned TX and RX regions. */
+	xfer_size =3D ALIGN(max(inbufsize, outbufsize), ARCH_DMA_MINALIGN) +
+		    SPI_HID_RX_OFFSET;
+	/* Keep ownership separate from the explicitly =
aligned DMA view. */
+	tmp =3D devm_krealloc(dev, shid->xfer_alloc,
+			    xfer_size + ARCH_DMA_MINALIGN - 1,
+			    GFP_KERNEL | =
__GFP_ZERO);
+	if (!tmp)
 		return -ENOMEM;
+	shid->xfer_alloc =3D tmp;
+	shid->xfer_buf =3D PTR_ALIGN(tmp, ARCH_DMA_MINALIGN);
+	shid->xfer_size =3D xfer_size;
=20
 	shid->bufsize =3D report_size;
=20
diff --git a/drivers/hid/spi-hid/spi-hid-core.h b/drivers/hid/spi-hid/spi-h=
id-core.h
index 28e9880ad464eab48b970c165f6660030586c210..=
3419472844c8b5b86fbed5d1b4d2c16bec8118b1 100644
--- =
a/drivers/hid/spi-hid/spi-hid-core.h
+++ b/drivers/hid/spi-hid/spi-hid-core=
.h
@@ -44,6 +44,9 @@ struct spi_hid_device_descriptor {
=20
 /* Driver context */
 struct spi_hid {
+	void *xfer_alloc;
+	u8 *xfer_buf;
+	size_t xfer_size;
 	struct spi_device	*spi;	/* spi device. */
 	struct hid_device	*hid;	/* pointer to corresponding HID dev. */
=20
