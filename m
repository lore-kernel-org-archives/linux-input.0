Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181814;
	b=5nGV511TTZFVXSrnw2Z71wCl8AI8wyBFHXa57y+zD7HG2Fs/H6n5Cv13KyICLH6G19+L
	 7/D01SQgdDpTM6gg2fzDDrIFY03RbjeGymw9NxT+M2uJ17Peokm7sOvDcapiKaiNIKJ+E
	 YPU0Ccl60MMgn3W4TcbgONZlNM2Ijl47kdXtnGMS7/lehgAp+kA/BZs9VARO4MZ+b+02b
	 YdDa+iJFEraE/QvzuqwmOsWU6cFmlm2HLFV+p9zul9ejSGsXOF6R6gHkmjVGlgu1DfLzQ
	 mLiEBb9mAoTovB+ixMOfRgQi6h8/7ZbUt0j48JLietOnxrKLtlrpW8Gc0GBx8trOvQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=z04+MmMO2HXaplYs5DJKlaFLLP+ZEJSlYdwe0yUAx9U=;
	b=LR6dfqJrC7QAe/4tF58my5rjwixOg8Wi7fiAhIyOks+U2v1NeLCGWjkyk9RWDWGNmPPs
	 xm6XJMOaISezVdNLSv5+MZPFZr2T0gxRsO13MkAfyZvgLougiR2AQDdL05Iq8TLcHchQ4
	 ToMiuNcqmyjeBtLQTZGkNVh2s+rbNmsj+1oF8wVi+sVVkQqaWm3GBnwZlKnK6XdIpLIlX
	 PIayGT9bGrzIvKGvNlAUZE6XSrW0uE9LaAp0rtKVuIiIGrb75n6T+7xX3eQSyefURQjhk
	 g7X7MmWoa5jTaWETrqEOUnzZb2sY1GJbJtBFAGlpfyoGe50DNNGC8NV2i75R3BGXGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilBqZKzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883EC606A32F;
	Sun, 13 Dec 2026 17:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilBqZKzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0ED61F01569;
	Sun, 13 Dec 2026 17:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181814;
	bh=z04+MmMO2HXaplYs5DJKlaFLLP+ZEJSlYdwe0yUAx9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ilBqZKzrPubT2/OJtmx545In350Xsq3cTV0+hkciDFItEx0so84CDDfNkp+/hx3B4
	 ApNGB/w3sPO0FO2SP2Jy5PNrvUJbxAqNIoV+j10ijnXhhqL5GHIKLmzxtirHPNIxST
	 5i8IFlU2BO4M8q5+agFZeFQPsGEQavKsgxkYIRlPLZyL01NRS0As18G3lJZnt4WyPN
	 ZhBYZZsBXim32fXvlWXoun9J15o0VQqR8PdnQxI8976jciSug5qoBzkNGQpo6cgL76
	 IR3PvYuZlncOqh/HMkJKc2aYBRg+9bK5+aXV4i0legb7zD+pz5L9stLxaXggcMKDX+
	 gHf+AC7mxNuGg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Pan Chuang <panchuang@vivo.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Charles Wang <charles.goodix@gmail.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 7/9] HID: hid-goodix-spi: Validate package sizes in goodix_hid_irq()
Date: Sun, 13 Dec 2026 17:08:15 +0000
Message-ID: <20261213170910.3500930-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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

goodix_hid_irq() reads incoming SPI reports into the 95-byte
ts->event_buf heap buffer.  For the coordinate package, pkg->size is
only checked against the 2-byte minimum header size with no upper bound
check against GOODIX_HID_COOR_PKG_LEN (84 bytes), allowing an
out-of-bounds read of up to 65533 bytes via hid_input_report().  For
the trailing attachment package, neither the minimum header size nor
the remaining report byte count is checked, allowing both a 32-bit
unsigned length underflow when pkg->size < 2 and an out-of-bounds read
past ts->event_buf.

Validate that the coordinate package size does not exceed
GOODIX_HID_COOR_PKG_LEN, that the remaining report bytes hold a full
package header before reading the attachment, and that the attachment
package size lies within [GOODIX_HID_PKG_LEN_SIZE, rem_size].

Fixes: 75e16c8ce283 ("HID: hid-goodix: Add Goodix HID-over-SPI driver")
Closes: https://sashiko.dev/#/bug/linux-07f163f5-b48d-4fd5-addc-ba577c30fc6e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/hid/hid-goodix-spi.c | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-goodix-spi.c b/drivers/hid/hid-goodix-spi.c
index a2c6b92f74ee..c8c158a74235 100644
--- a/drivers/hid/hid-goodix-spi.c
+++ b/drivers/hid/hid-goodix-spi.c
@@ -574,7 +574,7 @@ static irqreturn_t goodix_hid_irq(int irq, void *data)
 	struct goodix_ts_data *ts = data;
 	struct goodix_hid_report_event *event;
 	struct goodix_hid_report_package *pkg;
-	u16 report_size;
+	u16 report_size, pkg_size, rem_size;
 
 	if (!test_bit(GOODIX_HID_STARTED, &ts->flags))
 		return IRQ_HANDLED;
@@ -600,13 +600,15 @@ static irqreturn_t goodix_hid_irq(int irq, void *data)
 		return IRQ_HANDLED;
 
 	pkg = (struct goodix_hid_report_package *)event->data;
-	if (le16_to_cpu(pkg->size) < GOODIX_HID_PKG_LEN_SIZE) {
-		dev_err(ts->dev, "invalid coordinate event package size, %d",
-			le16_to_cpu(pkg->size));
+	pkg_size = le16_to_cpu(pkg->size);
+	if (pkg_size < GOODIX_HID_PKG_LEN_SIZE ||
+	    pkg_size > GOODIX_HID_COOR_PKG_LEN) {
+		dev_err(ts->dev, "invalid coordinate event package size, %u\n",
+			pkg_size);
 		return IRQ_HANDLED;
 	}
 	hid_input_report(ts->hid, HID_INPUT_REPORT, pkg->data,
-			 le16_to_cpu(pkg->size) - GOODIX_HID_PKG_LEN_SIZE, 1);
+			 pkg_size - GOODIX_HID_PKG_LEN_SIZE, 1);
 
 	report_size = le16_to_cpu(event->hdr.size);
 	/* Check if there are other packages */
@@ -614,22 +616,34 @@ static irqreturn_t goodix_hid_irq(int irq, void *data)
 		return IRQ_HANDLED;
 
 	if (report_size >= ts->hid_max_event_sz) {
-		dev_err(ts->dev, "package size exceed limit %d vs %d",
+		dev_err(ts->dev, "package size exceed limit %d vs %d\n",
 			report_size, ts->hid_max_event_sz);
 		return IRQ_HANDLED;
 	}
 
+	rem_size = report_size - GOODIX_HID_COOR_PKG_LEN;
+	if (rem_size < GOODIX_HID_PKG_LEN_SIZE) {
+		dev_err(ts->dev, "invalid attachment data length, %u\n", rem_size);
+		return IRQ_HANDLED;
+	}
+
 	/* Read the package behind the coordinate data */
 	pkg = goodix_get_event_report(ts, ts->hid_report_addr + sizeof(*event),
-				      ts->event_buf,
-				      report_size - GOODIX_HID_COOR_PKG_LEN);
+				      ts->event_buf, rem_size);
 	if (!pkg) {
-		dev_err(ts->dev, "failed read attachment data content");
+		dev_err(ts->dev, "failed read attachment data content\n");
+		return IRQ_HANDLED;
+	}
+
+	pkg_size = le16_to_cpu(pkg->size);
+	if (pkg_size < GOODIX_HID_PKG_LEN_SIZE || pkg_size > rem_size) {
+		dev_err(ts->dev, "invalid attachment package size, %u vs %u\n",
+			pkg_size, rem_size);
 		return IRQ_HANDLED;
 	}
 
 	hid_input_report(ts->hid, HID_INPUT_REPORT, pkg->data,
-			 le16_to_cpu(pkg->size) - GOODIX_HID_PKG_LEN_SIZE, 1);
+			 pkg_size - GOODIX_HID_PKG_LEN_SIZE, 1);
 
 	return IRQ_HANDLED;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

