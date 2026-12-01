Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098376;
	b=FVHwKE2GYOWvP97vmWTpr0V3pBHr4yEcSVo1q73/YWiQlL0qehgeEgTNj8cCFIKeTIVK
	 Ncfwiv3uRV0Lra4MGj2c6eDOTuVXyo7Tp5ZWeu6opy/JOEIX1yDHE9hge/bRKkToKwN3z
	 QoqMyBT96RRq6LmGvUD/8bxBA50aKJUPSbRqSXAkDIiVVbFvpNDJH8jSZal7jlmpXlzZa
	 EOKXi7KiHoOcc/CbKvDU8WqFfVEvplGUTjrop+UU7viGj0dTsoX0iL5121RkOirubsA9k
	 dVSvHvqt35EAoHw7rlIpr3ffvmjcks24YGnht+oTo4BGmZGDn43ZUL+hCAuJosclSYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098376;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=Oyk62QVMpDDkXQFTv0psF1Vcv9WtTiHxU8wZXGeKPP4=;
	b=F8G9Qd+lvvj6MGb4bRx39cW5YEk8r1mpHyLBIIDLvOo8BW9kL/u9bL+qFGND9sJ0qUs1
	 /SlCM01aZLXJ7YO/OPhTgBnWR/HmYU/dr6IsfaCYsY3moxzPY/nSM0W/3qfwPXekb3OQx
	 ZhYq0rllMApmmLQBXAmihMRdBDgqoyjM7nDsAK8IUAnetKYbtnxpgGZEIcopducjSz1SP
	 GHH2gdL+i7Cr5sZIMiAySOqCL7q2j7hk7nFErU/btNodWeksuWSLoocOIZdsXZpxhC/GK
	 PDdli1zu1Wl75cLdxfN/IzO4k+DbpuR9kbmZS8IHVS9fUffNnr2Hdqnb4vf/quonFtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fqwqf.xyz;
	spf=pass smtp.mailfrom=send.fqwqf.xyz;
	dkim=pass header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=HX3QoDUp;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=OR2crf+C;
	arc=none smtp.remote-ip=23.251.234.57
Received: from e234-57.smtp-out.ap-northeast-1.amazonses.com (e234-57.smtp-out.ap-northeast-1.amazonses.com [23.251.234.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBA4606A325;
	Tue,  1 Dec 2026 04:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBA4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.fqwqf.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=HX3QoDUp;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=OR2crf+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=fqwqf.xyz; t=1796098374;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=GPkvrBsXbIYstx/2Xy1kal2OrsTCLqDIeBtlmp0mbyI=;
	b=HX3QoDUp52qv3Etj0DGYdfky6B2hJ3sbn6+hg2tvri38xpZwG48DMm9cI68qgpF2
	Z33iGEpEhnx92fnttXVZKrjKZZfQ3Ol8GNFK4CuSYFL4Sk/BgYPtI8CR2JIyt5KF0b/
	uVgkxuknBmbto+cgfpEg3sfxsctov1kfEWlhbDa8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796098374;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=GPkvrBsXbIYstx/2Xy1kal2OrsTCLqDIeBtlmp0mbyI=;
	b=OR2crf+CkMsLIutmmTprNaFvZOWLGsexKWIV3G9WcUi09hcSbfMMOPWKMmhdb37n
	Kek2XPSXUHFymy/iBbP9SRhWQLoA1k8AiKFN3ZtQT7+rEyy3fc+vWsFMpZw3gvl6cOi
	12Le60ktrKM0CQq7PkdiiPjXQL5Fy1F7NPIUVkgI=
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
Subject: [RFC PATCH v4 3/5] HID: spi-hid: assemble bounded fragmented input
 reports
Message-ID: <010601a22fce3a11-584054a1-e95d-465b-8719-29cd7dbe7ede-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Tue, 1 Dec 2026 04:12:54 +0000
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
X-SES-Outgoing: 2026.12.01-23.251.234.57

The driver rejects every report split across multiple wire fragments.
Assemble DATA fragments before passing a complete report to the HID
layer, checking the declared length, final padding and inter-fragment
timeout. Command responses remain atomic.

Limit report_size to 8 KiB =
before allocating buffers and discard partial
reports on suspend and =
recovery. Preserve minimum-body validation and
check each wire fragment =
against max_fragment_length independently of
the complete input-report size=
.

Signed-off-by: Jizhou Tong <fqwqf@fqwqf.xyz>
---
 drivers/hid/spi-hid/spi-hid-core.c | 64 +++++++++++++++++++++++++++---
 drivers/hid/spi-hid/spi-hid-core.h |  4 ++
 2 files changed, 63 =
insertions(+), 5 deletions(-)

diff --git a/drivers/hid/spi-hid/spi-hid-cor=
e.c b/drivers/hid/spi-hid/spi-hid-core.c
index 666fb9238b50163b3b513d104428=
6040c118ecee..49fb3b0a85e7a400065209a0be8208a6d9afa489 100644
--- a/drivers/hid/spi-hid/spi-hid-core.c
+++ b/drivers/hid/spi-hid/spi-hid-=
core.c
@@ -147,7 +147,6 @@ static void spi_hid_parse_dev_desc(const struct =
hidspi_dev_descriptor *raw,
 	desc->max_input_length =3D =
le16_to_cpu(raw->max_input_len);
 	desc->max_output_length =3D =
le16_to_cpu(raw->max_output_len);
=20
-	/* FIXME: multi-fragment not =
supported, field below not used */
 	desc->max_fragment_length =3D =
le16_to_cpu(raw->max_frag_len);
=20
 	desc->vendor_id =3D =
le16_to_cpu(raw->vendor_id);
@@ -331,6 +330,7 @@ static int =
spi_hid_suspend(struct spi_hid *shid)
=20
 	/* disable_irq() waits for a =
running IRQ thread. */
 	disable_irq(shid->spi->irq);
+	shid->fragment_len =3D 0;
=20
 	guard(mutex)(&shid->power_lock);
 	if (!device_may_wakeup(dev)) {
@@ -462,6 +462,7 @@ static void =
spi_hid_error_handler(struct spi_hid *shid)
 		return;
=20
 	disable_irq(shid->spi->irq);
+	shid->fragment_len =3D 0;
=20
 	if (shid->reset_attempts++ >=3D SPI_HID_MAX_RESET_ATTEMPTS) {
 		dev_err(dev, "unresponsive device, aborting\n");
@@ -1036,6 +1037,48 @@ static int spi_hid_process_input_report(struct =
spi_hid *shid,
 	return 0;
 }
=20
+/* Only DATA reports may be fragmented; =
command responses remain atomic. */
+static int spi_hid_accept_fragment(str=
uct spi_hid *shid,
+				   const struct spi_hid_input_header *header)
+{
+	struct spi_hid_input_report body;
+	u16 len =3D header->report_length;
+	unsigned int total;
+	int error;
+
+	if (shid->fragment_len &&
+	    time_after(jiffies, shid->fragment_time + msecs_to_jiffies(1000)))
+		goto invalid;
+	if (!shid->fragment_len) {
+		if =
(header->last_fragment_flag)
+			return spi_hid_process_input_report(shid, =
shid->input);
+		spi_hid_populate_input_body(shid->input->body, &body);
+		if (body.report_type !=3D DATA || body.content_length > shid->bufsize)
+			goto invalid;
+		shid->fragment_expected =3D HIDSPI_INPUT_BODY_SIZE(bod=
y.content_length);
+	}
+	total =3D shid->fragment_len + len;
+	if (total > round_up(shid->bufsize + HIDSPI_INPUT_BODY_HEADER_SIZE, 4) ||
+	    (!header->last_fragment_flag && total >=3D shid->fragment_expected) =
||
+	    (header->last_fragment_flag && total !=3D ALIGN(shid->fragment_exp=
ected, 4)))
+		goto invalid;
+	memcpy((u8 *)shid->fragment + =
offsetof(struct spi_hid_input_buf, body) +
+	       shid->fragment_len, =
shid->input->body, len);
+	shid->fragment_len =3D total;
+	shid->fragment_time =3D jiffies;
+	if (!header->last_fragment_flag)
+		return 0;
+
+	memcpy(shid->fragment->header, shid->input->header, =
HIDSPI_INPUT_HEADER_SIZE);
+	put_unaligned_le16((total / 4) | BIT(14), =
&shid->fragment->header[1]);
+	error =3D spi_hid_process_input_report(shid,=
 shid->fragment);
+	shid->fragment_len =3D 0;
+	return error;
+invalid:
+	shid->fragment_len =3D 0;
+	return -EPROTO;
+}
+
 static int =
spi_hid_bus_validate_header(struct spi_hid *shid,
 				       struct =
spi_hid_input_header *header)
 {
@@ -1071,9 +1114,11 @@ static int =
spi_hid_bus_validate_header(struct spi_hid *shid,
 		return -EMSGSIZE;
 	}
=20
-	if (header->last_fragment_flag !=3D 1) {
-		dev_err(dev, =
"Multi-fragment reports not supported\n");
-		return -EOPNOTSUPP;
+	if (shid->desc.max_fragment_length &&
+	    header->report_length > =
shid->desc.max_fragment_length) {
+		dev_err(dev, "Input fragment size %u >=
 max expected of %u\n",
+			header->report_length, shid->desc.=
max_fragment_length);
+		return -EMSGSIZE;
 	}
=20
 	if (header->sync_const=
 !=3D SPI_HID_INPUT_HEADER_SYNC_BYTE) {
@@ -1153,6 +1198,7 @@ static int =
spi_hid_set_request(struct spi_hid *shid, u8 *arg_buf, u16 arg_len,
 /* Schedule a reset to recover from an error in the IRQ handler. */
 static irqreturn_t spi_hid_irq_error(struct spi_hid *shid)
 {
+	shid->fragment_len =3D 0;
 	set_bit(SPI_HID_ERROR, &shid->flags);
 	schedule_work(&shid->reset_work);
=20
@@ -1229,7 +1275,7 @@ static =
irqreturn_t spi_hid_dev_irq(int irq, void *_shid)
 		}
 	}
=20
-	error =3D spi_hid_process_input_report(shid, shid->input);
+	error =3D spi_hid_accept_fragment(shid, &header);
 	if (error) {
 		dev_err(dev, "Failed to process input report: %d\n", error);
 		return spi_hid_irq_error(shid);
@@ -1247,6 +1293,9 @@ static int =
spi_hid_alloc_buffers(struct spi_hid *shid, size_t report_size)
 	size_t xfer_size;
 	void *tmp;
=20
+	if (report_size > SZ_8K)
+		return -EMSGSIZE;
+
 	tmp =3D devm_krealloc(dev, shid->output, =
outbufsize, GFP_KERNEL | __GFP_ZERO);
 	if (!tmp)
 		return -ENOMEM;
@@ -1262,6 +1311,11 @@ static int spi_hid_alloc_buffers(struct spi_hid =
*shid, size_t report_size)
 		return -ENOMEM;
 	shid->response =3D tmp;
=20
+	tmp =3D devm_krealloc(dev, shid->fragment, inbufsize, GFP_KERNEL | =
__GFP_ZERO);
+	if (!tmp)
+		return -ENOMEM;
+	shid->fragment =3D tmp;
+
 	/* io_lock serializes the separate, DMA-aligned TX and RX regions. */
 	xfer_size =3D ALIGN(max(inbufsize, outbufsize), ARCH_DMA_MINALIGN) +
 		    SPI_HID_RX_OFFSET;
diff --git a/drivers/hid/spi-hid/spi-hid-core.h =
b/drivers/hid/spi-hid/spi-hid-core.h
index 768d900bc7e8d34262c4bf26391d36c6=
1547b427..a65a764d0b812bc70109467cddf2ceca16347b85 100644
--- a/drivers/hid/spi-hid/spi-hid-core.h
+++ b/drivers/hid/spi-hid/spi-hid-=
core.h
@@ -61,6 +61,10 @@ struct spi_hid {
 	struct spi_hid_output_buf =
*output;	/* Output buffer. */
 	struct spi_hid_input_buf *input;	/* Input =
buffer. */
 	struct spi_hid_input_buf *response;	/* Response buffer. */
+	struct spi_hid_input_buf *fragment;
+	u16 fragment_len;
+	u16 fragment_expected;
+	unsigned long fragment_time;
=20
 	struct drm_panel_follower panel_follower;
 	bool	is_panel_follower;
